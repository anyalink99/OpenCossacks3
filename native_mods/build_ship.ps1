<#
.SYNOPSIS
Build and package c3patch with selected plugins.
.EXAMPLE
.\build_ship.ps1 -Plugins anticheat
.EXAMPLE
.\build_ship.ps1 -Plugins anticheat,hp_bars -OutputDirectory packages\my-patch
.EXAMPLE
.\build_ship.ps1 -Plugins all -Mode Build
.EXAMPLE
.\build_ship.ps1 -Plugins anticheat -Mode Ship -NoGui
.EXAMPLE
.\build_ship.ps1 -ListPlugins
.NOTES
Requires Windows PowerShell 5.1+ and the project's MSVC x86 build toolchain.
Paths are relative to this script, regardless of the current directory.
Selected plugins are enabled in the generated INI. Existing output folders
and ZIPs are never overwritten. No existing dist or user config is changed.
#>
[CmdletBinding(DefaultParameterSetName = 'Package')]
param(
    [Parameter(Mandatory = $true, ParameterSetName = 'Package')]
    [string[]] $Plugins,

    [Parameter(ParameterSetName = 'Package')]
    [ValidateSet('BuildAndShip', 'Build', 'Ship')]
    [string] $Mode = 'BuildAndShip',

    [Parameter(ParameterSetName = 'Package')]
    [string] $OutputDirectory,

    [Parameter(ParameterSetName = 'Package')]
    [switch] $NoGui,

    [Parameter(ParameterSetName = 'Package')]
    [switch] $NoZip,

    [Parameter(Mandatory = $true, ParameterSetName = 'List')]
    [switch] $ListPlugins
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$pluginsRoot = Join-Path $projectRoot 'plugins'
$available = @(Get-ChildItem -LiteralPath $pluginsRoot -Directory |
    Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'build.bat') -PathType Leaf } |
    Select-Object -ExpandProperty Name | Sort-Object)

if ($ListPlugins) {
    $available
    return
}

# Accept both PowerShell arrays and a quoted comma-separated list.
$selected = @($Plugins | ForEach-Object { $_ -split ',' } |
    ForEach-Object { $_.Trim().ToLowerInvariant() } | Select-Object -Unique)
if ($selected -contains 'all') {
    if ($selected.Count -ne 1) { throw "Use -Plugins all by itself." }
    $selected = $available
}
if ($selected.Count -eq 0) { throw 'Select at least one plugin.' }
foreach ($plugin in $selected) {
    if ($plugin -notmatch '^[a-z0-9_]+$' -or $available -notcontains $plugin) {
        throw "Unknown plugin '$plugin'. Available: $($available -join ', ')"
    }
}

$components = @('loader', 'host')
$artifacts = @('loader\c3patch.exe', 'host\c3patch.dll')
if (-not $NoGui) {
    $components += 'gui'
    $artifacts += 'gui\c3patch_gui.exe'
}
foreach ($plugin in $selected) {
    $components += "plugins\$plugin"
    $artifacts += "plugins\$plugin\$plugin.dll"
}

$packagePath = $null
$zipPath = $null
if ($Mode -ne 'Build') {
    if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
        $label = if ($selected.Count -eq 1) { $selected[0] } else { 'custom' }
        $OutputDirectory = "packages\c3patch-$label-$(Get-Date -Format 'yyyyMMdd-HHmmss-fff')"
    }
    $packagePath = if ([IO.Path]::IsPathRooted($OutputDirectory)) {
        [IO.Path]::GetFullPath($OutputDirectory)
    } else {
        [IO.Path]::GetFullPath((Join-Path $projectRoot $OutputDirectory))
    }
    $packagePath = $packagePath.TrimEnd([IO.Path]::DirectorySeparatorChar, [IO.Path]::AltDirectorySeparatorChar)
    $zipPath = "$packagePath.zip"
    if (Test-Path -LiteralPath $packagePath) {
        throw "Output already exists: $packagePath. Choose a new -OutputDirectory."
    }
    if (-not $NoZip -and (Test-Path -LiteralPath $zipPath)) {
        throw "ZIP already exists: $zipPath. Choose a new -OutputDirectory."
    }
}

if ($Mode -ne 'Ship') {
    Push-Location $projectRoot
    try {
        foreach ($component in $components) {
            Write-Host "Building $component..."
            & (Join-Path $projectRoot "$component\build.bat")
            if ($LASTEXITCODE -ne 0) {
                throw "Build failed: $component (exit code $LASTEXITCODE)."
            }
        }
    } finally {
        Pop-Location
    }
}

# Preflight all inputs before creating a package; Ship cannot silently omit DLLs.
foreach ($artifact in $artifacts) {
    $source = Join-Path $projectRoot $artifact
    if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
        throw "Missing build artifact: $source. Run with -Mode BuildAndShip."
    }
    if ((Get-Item -LiteralPath $source).Length -eq 0) {
        throw "Empty build artifact: $source. Rebuild before shipping."
    }
}
if ($Mode -eq 'Build') {
    Write-Host "Built c3patch with plugins: $($selected -join ', ')"
    return
}

# Copy only selected sections from the template, retaining their explanations.
# Plugins absent from the template get their other defaults from their schema
# when the GUI/host loads them. No DLL needs to be executed during packaging.
$template = @(Get-Content -LiteralPath (Join-Path $projectRoot 'c3patch.ini.example') -Encoding UTF8)
function Get-PluginSection([string] $Name) {
    $lines = New-Object 'System.Collections.Generic.List[string]'
    $inside = $false
    $hasEnabled = $false
    foreach ($line in $template) {
        if ($line -match '^\s*\[([^\]]+)\]\s*$') {
            if ($inside) { break }
            $inside = $Matches[1] -ieq $Name
        }
        if (-not $inside) { continue }
        if ($line -match '^\s*enabled\s*=') {
            $lines.Add('enabled = 1')
            $hasEnabled = $true
        } else {
            $lines.Add($line)
        }
    }
    if ($lines.Count -eq 0) { $lines.Add("[$Name]") }
    if (-not $hasEnabled) { $lines.Insert(1, 'enabled = 1') }
    return ($lines -join [Environment]::NewLine).TrimEnd()
}

$pluginPaths = @($selected | ForEach-Object { "plugins/$_.dll" })
$iniSections = @('[loader]' + [Environment]::NewLine + 'plugins = ' + ($pluginPaths -join ', '))
foreach ($plugin in $selected) { $iniSections += Get-PluginSection $plugin }
$iniText = ($iniSections -join ([Environment]::NewLine + [Environment]::NewLine)) + [Environment]::NewLine

New-Item -ItemType Directory -Path $packagePath | Out-Null
$packagePlugins = Join-Path $packagePath 'plugins'
New-Item -ItemType Directory -Path $packagePlugins | Out-Null
foreach ($artifact in $artifacts) {
    $destination = if ($artifact.StartsWith('plugins\')) { $packagePlugins } else { $packagePath }
    Copy-Item -LiteralPath (Join-Path $projectRoot $artifact) -Destination $destination
}
# Unicode INI preserves the template's non-ASCII comments for Windows INI APIs.
[IO.File]::WriteAllText((Join-Path $packagePath 'c3patch.ini'), $iniText, [Text.Encoding]::Unicode)

$launcher = if ($NoGui) { 'c3patch.exe' } else { 'c3patch_gui.exe' }
$readme = @(
    'c3patch - selected plugin package',
    '',
    "Included plugins: $($selected -join ', ')",
    'Selected plugins are enabled in c3patch.ini. Review their settings before playing.',
    '',
    '1. Extract the whole ZIP to one folder, keeping the plugins subfolder.',
    '2. Start Cossacks 3 through Steam and wait for the main menu.',
    "3. Run $launcher before starting a match.",
    '4. Logs are written to c3patch.log beside c3patch.ini.'
)
if ($selected -contains 'anticheat') {
    $readme += @(
        '',
        'Anticheat waits for the complete starting roster; late attachment waits for the next roster.',
        'With log_roster=1, [ANTICHEAT] roster captured confirms capture.',
        'log_kills, log_roster, log_allow, and log_system control logging only.',
        'Restart the game before replacing an installed anticheat DLL.'
    )
}
$readme | Set-Content -LiteralPath (Join-Path $packagePath 'README.txt') -Encoding UTF8
if (-not $NoZip) {
    $zipInputs = @(Get-ChildItem -LiteralPath $packagePath | Select-Object -ExpandProperty FullName)
    Compress-Archive -LiteralPath $zipInputs -DestinationPath $zipPath -CompressionLevel Optimal
    Write-Host "ZIP: $zipPath"
}
Write-Host "Package: $packagePath"
