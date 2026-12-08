$webhookUrl = $env:SLACK_WEBHOOK_URL
if (-not $webhookUrl) {
    Write-Error "SLACK_WEBHOOK_URL is not set."
    exit 1
}

$payload = @{
    text = "Pipeline Completed Successfully! Repo: azure-devops-slack-automation"
} | ConvertTo-Json

Invoke-RestMethod -Uri $webhookUrl -Method Post -Body $payload -ContentType "application/json"
Write-Host "Slack notification delivered."
