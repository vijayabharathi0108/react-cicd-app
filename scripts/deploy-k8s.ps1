
$taskName = "\MinorProject5-K8s-Deploy"

$before = (Get-ScheduledTaskInfo -TaskName "MinorProject5-K8s-Deploy").LastRunTime

Write-Host "Triggering Kubernetes deployment..."

schtasks.exe /Run /TN $taskName
if ($LASTEXITCODE -ne 0) {
    throw "Could not trigger Kubernetes deployment task."
}

$deadline = (Get-Date).AddMinutes(2)

do {
    Start-Sleep -Seconds 2
    $info = Get-ScheduledTaskInfo -TaskName "MinorProject5-K8s-Deploy"
    $task = Get-ScheduledTask -TaskName "MinorProject5-K8s-Deploy"
} while (($info.LastRunTime -le $before -or $task.State -ne "Ready") -and (Get-Date) -lt $deadline)

if ($info.LastRunTime -le $before) {
    throw "Deployment task did not start."
}

if ($task.State -ne "Ready" -or $info.LastTaskResult -ne 0) {
    throw "Kubernetes deployment task failed. Result: $($info.LastTaskResult)"
}

Write-Host "Kubernetes deployment task completed successfully."
