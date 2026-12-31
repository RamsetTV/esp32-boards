#!/usr/bin/env python3
"""Checks the content of this repository. Only the standard library of Python is used.

Everything is read from the git objects of one commit, so a checkout of the large files is not
needed. In a partial clone the required files are downloaded in one request.

    python .github/scripts/check_repo.py                  all checks, every SHA256SUMS file
    python .github/scripts/check_repo.py --base <commit>  SHA256SUMS only where files changed

Checks:
  links          relative links, images and anchors in all Markdown files
  listed files   file names in the "File" column of the tables in README files
  checksums      SHA256SUMS files
  manufacturing  required files of every revision with a folder "manufacturing"

Links to other web sites are not checked.
"""
import argparse
import hashlib
import os
import posixpath
import re
import subprocess
import sys
from urllib.parse import unquote


class Repo:
    """The files of one commit."""

    def __init__(self, rev="HEAD", cwd="."):
        self.cwd = cwd
        self.rev = rev
        self.files = {}
        out = self.git("ls-tree", "-r", "-z", "--full-tree", rev)
        for entry in out.split(b"\0"):
            if entry:
                meta, path = entry.split(b"\t", 1)
                self.files[path.decode("utf-8", "surrogateescape")] = meta.split()[2].decode()
        self.dirs = {""}
        for path in self.files:
            parts = path.split("/")[:-1]
            for i in range(len(parts)):
                self.dirs.add("/".join(parts[: i + 1]))

    def git(self, *args, data=None):
        return subprocess.run(["git", "-C", self.cwd, *args], input=data, check=True,
                              stdout=subprocess.PIPE).stdout

    def changed(self, base):
        """Paths that differ between base and this commit, or None if base is not available."""
        if not base or not base.strip("0"):
            return None
        try:
            out = self.git("diff", "--name-only", "--no-renames", "-z", base, self.rev, "--")
        except subprocess.CalledProcessError:
            return None
        return {p.decode("utf-8", "surrogateescape") for p in out.split(b"\0") if p}

    def prefetch(self, paths):
        """Downloads the content of the paths at once (only needed in a partial clone)."""
        partial = subprocess.run(["git", "-C", self.cwd, "config", "--get", "remote.origin.promisor"],
                                 stdout=subprocess.PIPE).stdout.strip() == b"true"
        oids = sorted({self.files[p] for p in paths})
        if partial and oids:
            self.git("-c", "fetch.negotiationAlgorithm=noop", "fetch", "origin", "--no-tags",
                     "--no-write-fetch-head", "--recurse-submodules=no", "--filter=blob:none",
                     "--stdin", data="".join(o + "\n" for o in oids).encode())

    def read(self, paths):
        """Yields (path, content) for every path."""
        paths = list(paths)
        self.prefetch(paths)
        proc = subprocess.Popen(["git", "-C", self.cwd, "cat-file", "--batch"],
                                stdin=subprocess.PIPE, stdout=subprocess.PIPE)
        try:
            for path in paths:
                proc.stdin.write((self.files[path] + "\n").encode())
                proc.stdin.flush()
                size = int(proc.stdout.readline().split()[2])
                content = proc.stdout.read(size)
                proc.stdout.read(1)
                yield path, content
        finally:
            proc.stdin.close()
            proc.wait()


# ---------------------------------------------------------------- Markdown

FENCE = re.compile(r"^[ \t>]*(`{3,}|~{3,})")
CODE_SPAN = re.compile(r"(?<!`)(`+)(?!`)(.+?)(?<!`)\1(?!`)")
COMMENT = re.compile(r"<!--.*?-->", re.S)
INLINE_LINK = re.compile(r"\]\(\s*(<[^<>\n]*>|(?:[^()\s]|\([^()\s]*\))*)(?:\s+(?:\"[^\"\n]*\"|'[^'\n]*'))?\s*\)")
REF_LINK = re.compile(r"^ {0,3}\[[^\]\n^]+\]:[ \t]+(<[^<>\n]*>|\S+)", re.M)
HTML_LINK = re.compile(r"<[a-zA-Z][^<>]*?\s(href|src|srcset)\s*=\s*(\"[^\"]*\"|'[^']*')", re.S)
HTML_ATTR = re.compile(r"\s(href|src|srcset)\s*=\s*(\"[^\"]*\"|'[^']*')")
HTML_TAG = re.compile(r"<[a-zA-Z][^<>]*>")
ANCHOR = re.compile(r"<[a-zA-Z][^<>]*?\s(?:id|name)\s*=\s*[\"']([^\"']+)[\"']")
HEADING = re.compile(r"^ {0,3}#{1,6}[ \t]+(.*?)[ \t]*#*[ \t]*$")
HTML_HEADING = re.compile(r"<h[1-6]\b[^>]*>(.*?)</h[1-6]>", re.S | re.I)


def blank(match):
    return re.sub(r"[^\n]", "x", match.group(0))


def strip_code(text):
    """Returns the lines without fenced code blocks, and the text without any code or comment.
    Line numbers stay the same."""
    lines = text.split("\n")
    fence = None
    for i, line in enumerate(lines):
        mark = FENCE.match(line)
        if fence:
            if mark and mark.group(1).startswith(fence) and not line[mark.end():].strip():
                fence = None
            lines[i] = ""
        elif mark:
            fence = mark.group(1)
            lines[i] = ""
    plain = COMMENT.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), "\n".join(lines))
    return lines, CODE_SPAN.sub(blank, plain)


def slug(heading):
    """The anchor that GitHub creates for a heading."""
    spans = []

    def keep(match):
        spans.append(match.group(2))
        return "\x00%d\x00" % (len(spans) - 1)

    text = CODE_SPAN.sub(keep, heading)
    text = re.sub(r"!\[[^\]]*\]\([^)]*\)", "", text)
    text = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", text)
    text = HTML_TAG.sub("", text)
    text = re.sub(r"(?<!\w)(_{1,2})(?=\S)(.+?)(?<=\S)\1(?!\w)", r"\2", text)
    text = re.sub("\x00(\\d+)\x00", lambda m: spans[int(m.group(1))], text)
    text = re.sub(r"&[a-z]+;", "", text.strip().lower())
    return re.sub(r"[^\w\- ]", "", text).replace(" ", "-")


def anchors(text):
    lines, _ = strip_code(text)
    body = COMMENT.sub("", "\n".join(lines))
    found, count = set(), {}
    headings = []
    previous = ""
    for line in body.split("\n"):
        match = HEADING.match(line)
        if match:
            headings.append(match.group(1))
        elif re.match(r"^ {0,3}(=+|-+)[ \t]*$", line) and previous.strip() \
                and not re.match(r"^\s*([|>#<*+-]|\d+\.)", previous):
            headings.append(previous.strip())
        previous = line
    headings += HTML_HEADING.findall(CODE_SPAN.sub(blank, body))
    for heading in headings:
        name = slug(heading)
        number = count.get(name, 0)
        count[name] = number + 1
        found.add("%s-%d" % (name, number) if number else name)
    found.update(ANCHOR.findall(CODE_SPAN.sub(blank, body)))
    return found


def links(text):
    """Yields (line number, target) for all links and images."""
    _, plain = strip_code(text)

    def line(pos):
        return plain.count("\n", 0, pos) + 1

    for regex in (INLINE_LINK, REF_LINK):
        for match in regex.finditer(plain):
            yield line(match.start(1)), match.group(1).strip("<>")
    for tag in HTML_TAG.finditer(plain):
        for match in HTML_ATTR.finditer(tag.group(0)):
            value = match.group(2)[1:-1]
            values = [v.split()[0] for v in value.split(",") if v.split()] \
                if match.group(1) == "srcset" else [value]
            for target in values:
                yield line(tag.start() + match.start(2)), target


def resolve(source, path):
    """Repository path of a relative link, or None if it leaves the repository."""
    if path.startswith("/"):
        full = posixpath.normpath(path.lstrip("/"))
    else:
        full = posixpath.normpath(posixpath.join(posixpath.dirname(source), path))
    if full == ".":
        return ""
    return None if full == ".." or full.startswith("../") else full


def github_page(source, path):
    """True for links such as ../../issues, which lead to a page of the repository on GitHub."""
    # the address of a file is <repository>/blob/<branch>/<path of the file>
    url = posixpath.normpath(posixpath.join("repo/blob/main", posixpath.dirname(source), path))
    return re.match(r"repo/(issues|releases|discussions|pulls|actions|wiki)(/|$)", url) is not None


def check_links(repo, texts, errors):
    cache = {}

    def anchors_of(path):
        if path not in cache:
            cache[path] = anchors(texts[path])
        return cache[path]

    total = 0
    for source, text in texts.items():
        for number, target in links(text):
            if re.match(r"^([a-zA-Z][a-zA-Z0-9+.-]*:|//)", target):
                continue  # other web sites, mail addresses
            total += 1
            path, _, fragment = target.partition("#")
            path = unquote(path.split("?")[0])
            fragment = unquote(fragment)
            if not path:
                if target.startswith("#") or fragment:
                    full = source
                else:
                    errors.append((source, number, "empty link"))
                    continue
            else:
                full = resolve(source, path)
                if full is None:
                    if not github_page(source, path):
                        errors.append((source, number, "link leads out of the repository: " + target))
                    continue
                if full not in repo.files and full not in repo.dirs:
                    errors.append((source, number, "file does not exist: %s (link: %s)" % (full, target)))
                    continue
                if full in repo.files and path.endswith("/"):
                    errors.append((source, number, "link ends with / but is a file: " + target))
                    continue
            if fragment:
                if full in repo.dirs:
                    full = posixpath.join(full, "README.md")
                if full.lower().endswith(".md"):
                    if full not in texts:
                        errors.append((source, number, "anchor in a missing file: " + target))
                    elif fragment not in anchors_of(full):
                        errors.append((source, number,
                                       "anchor #%s does not exist in %s" % (fragment, full)))
    return total


# A name in the "File" column counts as a file name if it has one of these endings.
LISTED = re.compile(r"^[\w.+\-/]+\.(yaml|yml|example|bin|stl|scad|step|csv|zip|pdf|png|jpg|svg|md|"
                    r"patch|ini|txt|py|ps1|h|cpp|c|lock)$")
# written by the user, therefore never part of the repository
NOT_PUBLISHED = {"secrets.yaml"}


def check_listed(repo, texts, errors):
    total = 0
    for source, text in texts.items():
        if posixpath.basename(source) != "README.md":
            continue
        lines, _ = strip_code(text)
        folder = posixpath.dirname(source)
        prefix = folder + "/" if folder else ""
        below = None
        in_table = False
        for number, line in enumerate(lines, 1):
            if not line.lstrip().startswith("|"):
                in_table = False
                continue
            cell = line.strip().strip("|").split("|")[0].strip()
            if not in_table:
                in_table = "head" if cell.strip("* ").lower() in ("file", "files", "datei", "dateien") else "other"
                continue
            if in_table != "head":
                continue
            for name in re.findall(r"`([^`]+)`", cell):
                if not LISTED.match(name) or name in NOT_PUBLISHED or "](" in cell:
                    continue  # a linked name is already checked as a link
                if below is None:
                    below = [p[len(prefix):] for p in repo.files if p.startswith(prefix)]
                total += 1
                if resolve(source, name) not in repo.files \
                        and not any(p == name or p.endswith("/" + name) for p in below):
                    errors.append((source, number, "file named in the table does not exist: " + name))
    return total


# ---------------------------------------------------------------- checksums

def check_sums(repo, changed, errors):
    """Checks the SHA256SUMS files. changed = None: all of them."""
    names = [p for p in repo.files if posixpath.basename(p) == "SHA256SUMS"]
    lists, selected = {}, []
    for path, content in repo.read(names):
        entries = []
        for number, line in enumerate(content.decode("utf-8", "replace").splitlines(), 1):
            if not line.strip() or line.startswith("#"):
                continue
            match = re.match(r"^([0-9a-fA-F]{64}) [ *](.+)$", line)
            if not match:
                errors.append((path, number, "line is not of the form '<sha256>  <file>'"))
                continue
            entries.append((number, match.group(1).lower(), resolve(path, match.group(2)), match.group(2)))
        lists[path] = entries
        folder = posixpath.dirname(path)
        prefix = folder + "/" if folder else ""
        if changed is None or any(c.startswith(prefix) for c in changed) \
                or any(e[2] in changed for e in entries):
            selected.append(path)
    wanted = {}
    for path in selected:
        for number, digest, full, name in lists[path]:
            if full in repo.files:
                wanted.setdefault(full, []).append((path, number, digest, name))
            else:
                errors.append((path, number, "file does not exist: " + name))
    for full, content in repo.read(sorted(wanted)):
        real = hashlib.sha256(content).hexdigest()
        for path, number, digest, name in wanted[full]:
            if real != digest:
                errors.append((path, number, "checksum does not match %s (file has %s)" % (name, real)))
    return len(selected), sum(len(v) for v in wanted.values())


# ---------------------------------------------------------------- manufacturing data

REQUIRED = (("Gerber", ".zip"), ("BOM", ".csv"), ("CPL", ".csv"))


def check_manufacturing(repo, errors):
    """Layout with the folders JLCPCB and Other: README.md and both folders complete.
    Older layout without these folders: Gerber, BOM and CPL directly in "manufacturing"."""
    revisions = {}
    for path in repo.files:
        match = re.match(r"^(.*?/V\d+\.\d+(?:\.\d+)?)/manufacturing/(.+)$", path)
        if match:
            revisions.setdefault(match.group(1), []).append(match.group(2))
    for revision, names in sorted(revisions.items()):
        folder = revision + "/manufacturing"
        sub = {n.split("/")[0] for n in names if "/" in n}
        if sub & {"JLCPCB", "Other"}:
            places = ["JLCPCB/", "Other/"]
            if "README.md" not in names:
                errors.append((folder, 0, "README.md is missing"))
        else:
            places = [""]
        for place in places:
            direct = [n[len(place):] for n in names if n.startswith(place) and "/" not in n[len(place):]]
            for start, end in REQUIRED:
                if not any(n.startswith(start) and n.endswith(end) for n in direct):
                    errors.append(((folder + "/" + place).rstrip("/"), 0,
                                   "required file is missing: %s*%s" % (start, end)))
    return len(revisions)


# ---------------------------------------------------------------- main

def escape(text, prop=False):
    text = text.replace("%", "%25").replace("\r", "%0D").replace("\n", "%0A")
    return text.replace(":", "%3A").replace(",", "%2C") if prop else text


def main():
    parser = argparse.ArgumentParser(description="Checks the content of the repository.")
    parser.add_argument("--rev", default="HEAD", help="commit to check")
    parser.add_argument("--base", help="check SHA256SUMS only for files changed since this commit")
    parser.add_argument("--repo", default=".", help="folder of the git repository")
    args = parser.parse_args()

    repo = Repo(args.rev, args.repo)
    changed = repo.changed(args.base) if args.base else None
    errors = []

    markdown = [p for p in repo.files if p.lower().endswith(".md")]
    texts = {p: c.decode("utf-8-sig", "replace").replace("\r\n", "\n") for p, c in repo.read(markdown)}
    count = check_links(repo, texts, errors)
    print("links: %d internal links in %d Markdown files" % (count, len(texts)))
    print("listed files: %d names in README tables" % check_listed(repo, texts, errors))
    print("checksums: %d SHA256SUMS files, %d files" % check_sums(repo, changed, errors))
    print("manufacturing: %d revisions" % check_manufacturing(repo, errors))

    for path, number, message in sorted(set(errors)):
        where = "%s:%d" % (path, number) if number else path
        print(escape("%s: %s" % (where, message)))
        if os.environ.get("GITHUB_ACTIONS"):
            line = ",line=%d" % number if number else ""
            print("::error file=%s%s::%s" % (escape(path, True), line, escape(message)))
    print("%d error(s)" % len(set(errors)))
    return 1 if errors else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.exit(main())
