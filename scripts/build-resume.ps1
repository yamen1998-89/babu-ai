# Turns a resume.md into resume.docx (pandoc + style template) and resume.pdf (Word).
# Usage: powershell -ExecutionPolicy Bypass -File scripts/build-resume.ps1 -Md "..\job-search-data\applications\acme-data-analyst\resume.md"
param([Parameter(Mandatory = $true)][string]$Md)
$ErrorActionPreference = 'Stop'

if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) {
  Write-Output "ERROR: pandoc is not installed. Run: winget install --id JohnMacFarlane.Pandoc"
  exit 1
}

$Md   = (Resolve-Path $Md).Path
$docx = [IO.Path]::ChangeExtension($Md, 'docx')
$pdf  = [IO.Path]::ChangeExtension($Md, 'pdf')
$ref  = Join-Path $PSScriptRoot 'resume-reference.docx'

pandoc $Md -f markdown-auto_identifiers -o $docx --reference-doc $ref
if ($LASTEXITCODE -ne 0) { Write-Output "ERROR: pandoc failed"; exit 1 }

$pages = '?'
$word = $null
try {
  $word = New-Object -ComObject Word.Application
  $word.Visible = $false
  $doc = $word.Documents.Open($docx, $false, $true)
  $pages = $doc.ComputeStatistics(2)
  $doc.ExportAsFixedFormat($pdf, 17)
  $doc.Close($false)
} catch {
  Write-Output "WARNING: PDF not made (Word not available: $($_.Exception.Message)). Use the .docx."
  $pdf = ''
} finally {
  if ($word) { $word.Quit(); [void][Runtime.InteropServices.Marshal]::ReleaseComObject($word) }
}

Write-Output "OK docx=$docx pdf=$pdf pages=$pages"
if ($pages -ne '?' -and $pages -gt 1) { Write-Output "WARNING: resume is $pages pages. Cut words in resume.md and rebuild. Do not shrink fonts or margins." }
