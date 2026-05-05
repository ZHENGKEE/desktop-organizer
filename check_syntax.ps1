$ErrorActionPreference = 'Stop'

$scriptPath = Join-Path $PSScriptRoot 'DesktopOrganizer.ps1'
$err = $null
$tokens = $null

[void][System.Management.Automation.Language.Parser]::ParseFile($scriptPath, [ref]$tokens, [ref]$err)

if ($err -and $err.Count -gt 0) {
    $err | ForEach-Object {
        Write-Host ("{0}:{1} {2}" -f $_.Extent.StartLineNumber, $_.Extent.StartColumnNumber, $_.Message)
    }
    exit 1
}

Write-Host 'No syntax errors.'
