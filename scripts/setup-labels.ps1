# One-time: creates the pipeline labels in your private tracker repo.
# Usage: powershell -ExecutionPolicy Bypass -File scripts/setup-labels.ps1 -Repo yourname/job-tracker
# Needs GitHub CLI: winget install --id GitHub.cli ; then: gh auth login
param([Parameter(Mandatory = $true)][string]$Repo)
$repo = $Repo
$labels = @(
  @('found',              'C5DEF5', 'Finder logged it'),
  @('skipped',            'D4D4D4', 'Gatekeeper: not a fit'),
  @('review',             'FBCA04', 'Gatekeeper: you decide'),
  @('scored-pass',        '0E8A16', 'Gatekeeper: worth applying'),
  @('scored-pass-queued', '7DCEA0', 'Passed, over daily cap'),
  @('intake-done',        '1D76DB', 'Questions answered, ready to tailor'),
  @('tailored',           '5319E7', 'Lala made the resume'),
  @('written',            '8E44AD', 'Cover letter / answers ready'),
  @('applied',            '006B75', 'Submitted'),
  @('interview',          'B60205', 'Interview or recruiter call'),
  @('rejected',           '6A737D', 'Rejected'),
  @('no-response',        'BFBFBF', 'No reply after 30 days'),
  @('needs-you',          'D93F0B', 'Waiting on you'),
  @('blocked',            '000000', 'An agent got stuck')
)
foreach ($l in $labels) {
  gh label create $l[0] --color $l[1] --description $l[2] --repo $repo --force
}
Write-Output "Labels ready on $repo"
