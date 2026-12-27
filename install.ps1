[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$TargetPath
)

$ErrorActionPreference = 'Stop'

$sourceRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$targetRoot = [System.IO.Path]::GetFullPath($TargetPath)

if (-not (Test-Path -LiteralPath $targetRoot -PathType Container)) {
    throw "Target directory does not exist: $targetRoot"
}

if ([System.IO.Path]::GetFullPath($sourceRoot).TrimEnd('\') -eq $targetRoot.TrimEnd('\')) {
    throw 'The target must be a project directory, not the harness directory itself.'
}

$relativeFiles = @(
    '.github\copilot-instructions.md',
    '.github\agents\spec-author.agent.md',
    '.github\agents\spec-implementer.agent.md',
    '.github\agents\spec-reviewer.agent.md',
    '.github\prompts\create-spec.prompt.md',
    '.github\prompts\implement-spec.prompt.md',
    '.github\prompts\verify-spec.prompt.md',
    'specs\README.md',
    'specs\templates\feature.md',
    'scripts\validate-spec.ps1'
)

$conflicts = @()
$copyPlan = @()

foreach ($relativePath in $relativeFiles) {
    $sourceFile = Join-Path $sourceRoot $relativePath
    $targetFile = Join-Path $targetRoot $relativePath
    if (-not (Test-Path -LiteralPath $sourceFile -PathType Leaf)) {
        throw "Harness file is missing: $sourceFile"
    }

    if (Test-Path -LiteralPath $targetFile -PathType Leaf) {
        $sourceHash = (Get-FileHash -LiteralPath $sourceFile -Algorithm SHA256).Hash
        $targetHash = (Get-FileHash -LiteralPath $targetFile -Algorithm SHA256).Hash
        if ($sourceHash -eq $targetHash) {
            continue
        }
        $conflicts += $relativePath
        continue
    }

    $copyPlan += [PSCustomObject]@{
        Source = $sourceFile
        Target = $targetFile
    }
}

if ($conflicts.Count -gt 0) {
    $conflictList = $conflicts -join [Environment]::NewLine
    throw "No files were installed because these paths already contain different content:$([Environment]::NewLine)$conflictList"
}

foreach ($item in $copyPlan) {
    $parent = Split-Path -Parent $item.Target
    if (-not (Test-Path -LiteralPath $parent -PathType Container)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    Copy-Item -LiteralPath $item.Source -Destination $item.Target
}

Write-Host "Installed $($copyPlan.Count) harness file(s) into $targetRoot."
