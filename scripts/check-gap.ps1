$rawIssues = gh issue list --state all --limit 200 --json number,title,labels,body | Out-String
$issues = @($rawIssues | ConvertFrom-Json | ForEach-Object { $_ } | Where-Object { $null -ne $_ })

Write-Host "=== GAP: UC chua lien ket FEAT ==="
$issues | Where-Object {
  $labelNames = @($_.labels | ForEach-Object { $_.name })
  ($labelNames -contains "type:uc") -and ($_.body -notmatch "FEAT-\d+")
} | ForEach-Object { Write-Host "#$($_.number): $($_.title)" }

Write-Host "=== GAP: SUPL chua lien ket UC hoac FEAT ==="
$issues | Where-Object {
  $labelNames = @($_.labels | ForEach-Object { $_.name })
  ($labelNames -contains "type:supl") -and (($_.body -notmatch "UC-[A-Z]+-\d+") -or ($_.body -notmatch "FEAT-\d+"))
} | ForEach-Object { Write-Host "#$($_.number): $($_.title)" }
