$taskName = "\MinorProject5-K8s-Deploy"

Write-Host "Triggering Kubernetes deployment..."

schtasks.exe /Run /TN $taskName

if ($LASTEXITCODE -ne 0) {
    throw "Could not trigger Kubernetes deployment task."
}

Write-Host "Waiting for Kubernetes deployment..."

Start-Sleep -Seconds 8

Write-Host "Checking Kubernetes deployment status..."

$taskResult = (Get-ScheduledTaskInfo -TaskName "MinorProject5-K8s-Deploy").LastTaskResult

if ($taskResult -ne 0) {
    throw "Scheduled task failed. Result: $taskResult"
}

Write-Host "Kubernetes deployment task completed successfully."
Write-Host "Deployment verification will be checked in the cluster."
