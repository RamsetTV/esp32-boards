<#
SPDX-FileCopyrightText: 2026 RamsetTV
SPDX-License-Identifier: Apache-2.0

Thread Border Router V1.1 - builds the RCP (ESP32-H2) and the border router (ESP32-S3) for one or both backbones.

Requirements: ESP-IDF v5.5.6 installed (install.bat esp32s3,esp32h2), git.

Example (Windows PowerShell):
  .\build.ps1 -IdfPath D:\esp\esp-idf-v5.5.6 -WorkDir D:\esp\tbr_work -OutDir D:\esp\tbr_out
  .\build.ps1 -IdfPath D:\esp\esp-idf-v5.5.6 -WorkDir D:\esp\tbr_work -OutDir D:\esp\tbr_out -Variants eth

The sources are copied into WorkDir and built there. The esp-thread-br SDK is cloned into
WorkDir\host\deps\esp-thread-br at the fixed commit below, esp-serial-flasher into
WorkDir\host\deps\esp-serial-flasher at its tag.
#>
param(
    [Parameter(Mandatory = $true)][string]$IdfPath,
    [Parameter(Mandatory = $true)][string]$WorkDir,
    [Parameter(Mandatory = $true)][string]$OutDir,
    [string]$IdfToolsPath = $env:IDF_TOOLS_PATH,
    [string]$ComponentCachePath = '',
    [string[]]$Variants = @('eth', 'wifi'),
    [string]$EspThreadBrRepo = 'https://github.com/espressif/esp-thread-br.git',
    [string]$EspThreadBrCommit = '19fa16788f4a098563f66cbdcdf3cb8fd3505413',   # main; release v1.3 does not build with ESP-IDF 5.5.6 (see README)
    [string]$SerialFlasherRepo = 'https://github.com/espressif/esp-serial-flasher.git',
    [string]$SerialFlasherTag = 'v1.11.0'
)

# Native tools write progress to stderr; errors are detected through the exit codes.
$ErrorActionPreference = 'Continue'
$Src = $PSScriptRoot
$Name = 'Thread-Border-Router_V1.1.0'

function Invoke-Idf([string]$Arguments) {
    $tools = "set `"IDF_COMPONENT_CACHE_PATH=$ComponentCachePath`" && "
    if ($IdfToolsPath) { $tools += "set `"IDF_TOOLS_PATH=$IdfToolsPath`" && " }
    $cmd = "$tools call `"$IdfPath\export.bat`" >nul && idf.py $Arguments"
    Write-Host "idf.py $Arguments"
    cmd /c "$cmd 2>&1"
    if ($LASTEXITCODE -ne 0) { throw "idf.py failed: $Arguments" }
}

# Short path for the component cache (archives of the registry contain paths of more than 200 characters; the Windows path limit is 260)
if (-not $ComponentCachePath) { $ComponentCachePath = Join-Path (Split-Path $WorkDir -Parent) "cc" }

# 1. Copy the sources into the work folder (without old build folders)
New-Item -ItemType Directory -Force $WorkDir, $OutDir | Out-Null

# Text files for the output folder: local folders replaced by <IDF_PATH> and <WORK_DIR>
function Copy-Text-Neutral([string]$From, [string]$To) {
    if (-not (Test-Path $From)) { return }
    $t = [System.IO.File]::ReadAllText($From)
    foreach ($pair in @(@($WorkDir, '<WORK_DIR>'), @($IdfPath, '<IDF_PATH>'))) {
        $full = [System.IO.Path]::GetFullPath($pair[0]).TrimEnd('\')
        foreach ($form in @($full, $full.Replace('\', '/'))) {
            $t = [regex]::Replace($t, [regex]::Escape($form), $pair[1], 'IgnoreCase')
        }
    }
    [System.IO.File]::WriteAllText($To, $t)
}
foreach ($part in 'host', 'rcp') {
    $dst = Join-Path $WorkDir $part
    New-Item -ItemType Directory -Force $dst | Out-Null
    robocopy (Join-Path $Src $part) $dst /E /XD build build_eth build_wifi managed_components deps component_cache /XF sdkconfig sdkconfig.old /NFL /NDL /NJH /NJS | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy $part failed" }
}

# 2. esp-thread-br at the fixed commit (web GUI / REST API component esp_ot_br_server)
$br = Join-Path $WorkDir 'host\deps\esp-thread-br'
if (-not (Test-Path (Join-Path $br '.git'))) {
    git clone --quiet --filter=blob:none $EspThreadBrRepo $br 2>&1 | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'git clone esp-thread-br failed' }
}
git -C $br fetch --quiet origin $EspThreadBrCommit 2>&1 | Out-Host
git -C $br checkout --quiet $EspThreadBrCommit 2>&1 | Out-Host
if ($LASTEXITCODE -ne 0) { throw "checkout $EspThreadBrCommit failed" }

# esp-serial-flasher (used by esp_rcp_update to flash the ESP32-H2) from the git tag
$sf = Join-Path $WorkDir 'host\deps\esp-serial-flasher'
if (-not (Test-Path (Join-Path $sf '.git'))) {
    git clone --quiet --depth 1 -b $SerialFlasherTag $SerialFlasherRepo $sf 2>&1 | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'git clone esp-serial-flasher failed' }
}

foreach ($v in $Variants) {
    $rcpDir = Join-Path $WorkDir 'rcp'
    $hostDir = Join-Path $WorkDir 'host'
    $rcpBuild = Join-Path $rcpDir "build_$v"
    $hostBuild = Join-Path $hostDir "build_$v"
    # The configuration is always generated anew from the sdkconfig.defaults* files
    Remove-Item (Join-Path $rcpBuild 'sdkconfig'), (Join-Path $hostBuild 'sdkconfig') -Force -ErrorAction SilentlyContinue

    # 3. RCP for the ESP32-H2
    Invoke-Idf "-C `"$rcpDir`" -B `"$rcpBuild`" -D SDKCONFIG=`"$rcpBuild\sdkconfig`" -D SDKCONFIG_DEFAULTS=`"sdkconfig.defaults;sdkconfig.defaults.$v`" build"
    Invoke-Idf "-C `"$rcpDir`" -B `"$rcpBuild`" -D SDKCONFIG=`"$rcpBuild\sdkconfig`" merge-bin -o rcp_merged.bin"

    # 4. Border router for the ESP32-S3, with this RCP build packed in
    $rcpPathFile = Join-Path $hostDir "sdkconfig.defaults.rcpdir_$v"
    "CONFIG_RCP_SRC_DIR=`"$($rcpBuild.Replace('\', '/'))`"" | Set-Content -Encoding ascii $rcpPathFile
    Invoke-Idf "-C `"$hostDir`" -B `"$hostBuild`" -D SDKCONFIG=`"$hostBuild\sdkconfig`" -D SDKCONFIG_DEFAULTS=`"sdkconfig.defaults;sdkconfig.defaults.$v;sdkconfig.defaults.rcpdir_$v`" build"
    Invoke-Idf "-C `"$hostDir`" -B `"$hostBuild`" -D SDKCONFIG=`"$hostBuild\sdkconfig`" merge-bin -o factory_merged.bin"

    # 5. Results
    Copy-Item (Join-Path $hostBuild 'factory_merged.bin') (Join-Path $OutDir "${Name}_$v`_factory.bin") -Force
    Copy-Item (Join-Path $hostBuild 'ota_with_rcp_image') (Join-Path $OutDir "${Name}_$v`_ota_with_rcp_image.bin") -Force
    Copy-Item (Join-Path $rcpBuild 'rcp_merged.bin') (Join-Path $OutDir "${Name}_$v`_rcp-esp32h2_factory.bin") -Force
    Copy-Text-Neutral (Join-Path $hostBuild 'sdkconfig') (Join-Path $OutDir "sdkconfig_host_$v")
    Copy-Text-Neutral (Join-Path $rcpBuild 'sdkconfig') (Join-Path $OutDir "sdkconfig_rcp_$v")
}
Copy-Text-Neutral (Join-Path $WorkDir 'host\dependencies.lock') (Join-Path $OutDir 'dependencies.lock')

# Check sums of all images in the output folder
$sums = Get-ChildItem $OutDir -Filter '*.bin' | Sort-Object Name | ForEach-Object {
    '{0}  {1}' -f (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLower(), $_.Name
}
[System.IO.File]::WriteAllText((Join-Path $OutDir 'SHA256SUMS'), (($sums -join "`n") + "`n"))
Get-ChildItem $OutDir | Select-Object Name, Length
