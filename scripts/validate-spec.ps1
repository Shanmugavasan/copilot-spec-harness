[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Path
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
    throw "Spec file not found: $Path"
}

$content = Get-Content -LiteralPath $Path
$requiredSections = @(
    'Problem',
    'Outcome',
    'Scope',
    'Requirements',
    'Acceptance criteria',
    'Constraints and decisions',
    'Verification',
    'Open questions'
)
$errors = @()

if ($content.Count -eq 0 -or $content[0] -notmatch '^# Feature:\s+\S') {
    $errors += 'First line must be "# Feature: <short name>".'
}

foreach ($section in $requiredSections) {
    $escaped = [Regex]::Escape($section)
    if (-not ($content | Where-Object { $_ -match "^## $escaped\s*$" })) {
        $errors += "Missing required section: ## $section"
    }
}

$criteria = @($content | Where-Object { $_ -match '^\s*-\s+\[[ xX]\]\s+AC-\d{2,}:\s+\S' })
if ($criteria.Count -eq 0) {
    $errors += 'Add at least one acceptance criterion in the form "- [ ] AC-01: <testable result>" (or mark it complete with [x]).'
}

$criterionIds = @(
    $criteria | ForEach-Object {
        if ($_ -match '\b(AC-\d{2,}):') {
            $Matches[1]
        }
    }
)
$duplicates = @($criterionIds | Group-Object | Where-Object { $_.Count -gt 1 })
foreach ($duplicate in $duplicates) {
    $errors += "Acceptance criterion ID is duplicated: $($duplicate.Name)"
}

if ($errors.Count -gt 0) {
    foreach ($errorMessage in $errors) {
        Write-Error $errorMessage -ErrorAction Continue
    }
    exit 1
}

Write-Host "Spec structure is valid: $Path"
