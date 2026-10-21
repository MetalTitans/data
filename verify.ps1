# Check unit files for legal designs: Metal Titans' unit verifier
# (tools/verify_unit.gd), as verify.txt describes.
#
#   .\verify.ps1 <file> [<file> ...] [--options <UnitVerifierOptions.xml>] [--out <report>]
#
# Files may be given relative to where you are. The game is looked for at
# ..\metal-titans, beside this folder; METAL_TITANS points elsewhere, and
# GODOT names the Godot executable when it is not the game's godot.exe.
# Exits 0 when every file is valid, 1 otherwise.

$ErrorActionPreference = "Stop"

$project = if ($env:METAL_TITANS) { $env:METAL_TITANS } else { Join-Path $PSScriptRoot "..\metal-titans" }
$project = [System.IO.Path]::GetFullPath($project)
$godot = if ($env:GODOT) { $env:GODOT } else { Join-Path $project "godot.exe" }
if (-not (Test-Path (Join-Path $project "project.godot"))) {
    Write-Host "Metal Titans not found at $project (set METAL_TITANS to its folder)"
    exit 1
}
if (-not (Test-Path $godot)) {
    Write-Host "Godot not found at $godot (set GODOT to the executable)"
    exit 1
}
if ($args.Count -eq 0) {
    Write-Host "usage: verify.ps1 <file> [<file> ...] [--options <UnitVerifierOptions.xml>] [--out <report>]"
    exit 1
}

# Every file named as a full path, since Godot runs from the game's folder.
function Full([string] $path) {
    if ([System.IO.Path]::IsPathRooted($path)) { return $path }
    return [System.IO.Path]::GetFullPath((Join-Path (Get-Location).Path $path))
}

$toolArgs = @()
$userOut = $null
for ($i = 0; $i -lt $args.Count; $i++) {
    $arg = [string] $args[$i]
    if ($arg -eq "--out" -and $i + 1 -lt $args.Count) {
        $userOut = Full ([string] $args[$i + 1])
        $i++
    } elseif ($arg -eq "--options" -and $i + 1 -lt $args.Count) {
        $toolArgs += @("--options", (Full ([string] $args[$i + 1])))
        $i++
    } elseif ($arg.StartsWith("--")) {
        $toolArgs += $arg
    } else {
        $toolArgs += (Full $arg)
    }
}

# GODOT ON WINDOWS IS A WINDOWED PROGRAM, so nothing it prints reaches this
# window; the report is written to a file and shown from there.
$report = [System.IO.Path]::GetTempFileName()
$log = [System.IO.Path]::GetTempFileName()
try {
    $quoted = (@("--headless", "--path", $project, "--script", "res://tools/verify_unit.gd", "--",
        "--out", $report) + $toolArgs) | ForEach-Object { '"' + ($_ -replace '"', '\"') + '"' }
    $proc = Start-Process -FilePath $godot -ArgumentList $quoted -PassThru -NoNewWindow -Wait `
        -RedirectStandardOutput $log -RedirectStandardError "$log.err"
    if (Test-Path $report) {
        Get-Content $report | ForEach-Object { Write-Host $_ }
        if ($userOut) { Copy-Item $report $userOut -Force }
    }
    if ((-not (Test-Path $report)) -or ((Get-Item $report).Length -eq 0)) {
        Write-Host "the verifier wrote nothing; Godot's log:"
        Get-Content $log, "$log.err" -ErrorAction SilentlyContinue | Select-Object -Last 20 | ForEach-Object { Write-Host $_ }
        exit 1
    }
    exit $proc.ExitCode
} finally {
    Remove-Item $report, $log, "$log.err" -ErrorAction SilentlyContinue
}
