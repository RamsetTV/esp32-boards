#!/usr/bin/env python3
"""Selects and builds the ESPHome configurations. Only the standard library of Python is used.

    firmware.py plan --base <commit>   folders with changed ESPHome files, with the ESPHome
                                       version that the folder names
    firmware.py plan --newest          newest revision of every board, with the newest ESPHome
    firmware.py build <folder>         builds one firmware folder (needs the command esphome)

WLED and ESP-IDF firmware is not built.
"""
import argparse
import json
import os
import posixpath
import re
import shutil
import subprocess
import sys
import time
import urllib.request

from check_repo import Repo

SOURCE = (".yaml", ".yml", ".h", ".cpp", ".c", ".py", ".yaml.example", ".csv")
INCLUDE = re.compile(r"(?:!include\s+|\bfile:\s*)[\"']?([\w.\-/]+\.ya?ml)")
VERSION = re.compile(r"^\d{4}\.\d+\.\d+$")


def entry_files(names, texts):
    """The configurations of a folder: YAML files that no other file includes."""
    yaml = [n for n in names if n.endswith((".yaml", ".yml")) and n != "secrets.yaml"]
    included = {m for n in yaml for m in INCLUDE.findall(texts[n])}
    return sorted(n for n in yaml if n not in included)


def esphome_folders(repo):
    """Returns {folder: [file names directly in the folder]} of all ESPHome firmware folders."""
    folders = {}
    for path in repo.files:
        if posixpath.basename(posixpath.dirname(path)) == "firmware":
            folders.setdefault(posixpath.dirname(path), []).append(posixpath.basename(path))
    yaml = [f + "/" + n for f, names in folders.items() for n in names if n.endswith((".yaml", ".yml"))]
    texts = {p: c.decode("utf-8", "replace") for p, c in repo.read(yaml)}
    result = {}
    for folder, names in folders.items():
        mine = {n: texts[folder + "/" + n] for n in names if folder + "/" + n in texts}
        if any(re.search(r"^esphome:", t, re.M) for t in mine.values()):
            result[folder] = names
    return result


def named_version(repo, folder, names):
    """The ESPHome version with which the folder says it was compiled."""
    if "README.md" in names:
        text = next(repo.read([folder + "/README.md"]))[1].decode("utf-8", "replace")
        found = re.search(r"compiled with ESPHome\s+\**(\d{4}\.\d+\.\d+)", text)
        if found:
            return found.group(1)
    for name in names:
        found = re.search(r"ESPHome-(\d{4}\.\d+\.\d+)\w*\.bin$", name)
        if found:
            return found.group(1)
    sys.exit("%s/README.md: no ESPHome version found; expected the words "
             "'compiled with ESPHome <year>.<month>.<patch>'" % folder)


def newest_esphome():
    for attempt in range(1, 4):
        try:
            with urllib.request.urlopen("https://pypi.org/pypi/esphome/json", timeout=60) as answer:
                version = json.load(answer)["info"]["version"]
            break
        except OSError:
            if attempt == 3:
                raise
            time.sleep(20)
    if not VERSION.match(version):
        sys.exit("unexpected ESPHome version on PyPI: %r" % version)
    return version


def newest_revisions(folders):
    """The folder of the newest revision of every board."""
    best = {}
    for folder in folders:
        found = re.match(r"^(.+)/V(\d+)\.(\d+)(?:\.(\d+))?/firmware$", folder)
        if found:
            number = tuple(int(x or 0) for x in found.group(2, 3, 4))
            if number > best.get(found.group(1), ((-1,),))[0]:
                best[found.group(1)] = (number, folder)
    return sorted(folder for _, folder in best.values())


def changed_folders(folders, changed):
    selected = set()
    for path in changed:
        for folder in folders:
            if path.startswith(folder + "/") and path.endswith(SOURCE):
                selected.add(folder)
    return sorted(selected)


def plan(args):
    repo = Repo(args.rev, args.repo)
    folders = esphome_folders(repo)
    latest = None
    if args.newest:
        selected = newest_revisions(folders)
        latest = args.esphome or newest_esphome()
    else:
        changed = repo.changed(args.base)
        if changed is None:
            print("The earlier commit is not available: taking the newest revision of every board.")
            selected = newest_revisions(folders)
        else:
            selected = changed_folders(folders, changed)
    builds = [{"name": f[: -len("/firmware")], "folder": f,
               "esphome": latest or named_version(repo, f, folders[f])} for f in selected]
    for build in builds:
        print("%(folder)s  ESPHome %(esphome)s" % build)
    print("%d build(s)" % len(builds))
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as out:
            out.write("builds=%s\ncount=%d\n" % (json.dumps(builds), len(builds)))


def build(args):
    folder = args.folder
    names = [n for n in os.listdir(folder) if os.path.isfile(os.path.join(folder, n))]
    texts = {}
    for name in names:
        if name.endswith((".yaml", ".yml")):
            with open(os.path.join(folder, name), encoding="utf-8") as handle:
                texts[name] = handle.read()
    entries = entry_files(names, texts)
    if not entries:
        sys.exit("%s: no ESPHome configuration found" % folder)

    secrets = os.path.join(folder, "secrets.yaml")
    example = secrets + ".example"
    if os.path.exists(example) and not os.path.exists(secrets):
        shutil.copyfile(example, secrets)  # placeholders only

    # The configuration with own network data is compiled. The configuration of the neutral
    # image uses the same sources and is only validated.
    main_files = [n for n in entries if not n.endswith("_neutral.yaml")] or entries
    failed = []
    for name in entries:
        command = "compile" if name in main_files else "config"
        print("::group::esphome %s %s/%s" % (command, folder, name), flush=True)
        code = subprocess.run(["esphome", command, name], cwd=folder).returncode
        print("::endgroup::", flush=True)
        if code:
            failed.append("%s/%s: 'esphome %s' failed" % (folder, name, command))
    for message in failed:
        print(message)
        print("::error::" + message.replace("%", "%25"))
    return 1 if failed else 0


def main():
    parser = argparse.ArgumentParser(description="Selects and builds the ESPHome configurations.")
    commands = parser.add_subparsers(dest="command", required=True)
    one = commands.add_parser("plan")
    one.add_argument("--rev", default="HEAD")
    one.add_argument("--base")
    one.add_argument("--newest", action="store_true")
    one.add_argument("--esphome", help="version to use with --newest instead of the newest one")
    one.add_argument("--repo", default=".")
    two = commands.add_parser("build")
    two.add_argument("folder")
    args = parser.parse_args()
    return plan(args) if args.command == "plan" else build(args)


if __name__ == "__main__":
    sys.exit(main())
