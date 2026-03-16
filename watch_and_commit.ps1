# watch_and_commit.ps1
$folder = "C:\101510\functions"
$debounce = 5  # seconds — batches rapid changes

$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $folder
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true

$timer = New-Object System.Timers.Timer
$timer.Interval = $debounce * 1000
$timer.AutoReset = $false

$action = {
    Set-Location $folder
    git add -A
    $status = git status --porcelain
    if ($status) {
        $msg = "auto: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        git commit -m $msg
        # Don't push yet — just accumulate local commits
    }
}


$onChange = {
    $timer.Stop()
    $timer.Start()  # reset debounce on each change
}

Register-ObjectEvent $timer Elapsed -Action $action
Register-ObjectEvent $watcher Changed -Action $onChange
Register-ObjectEvent $watcher Created -Action $onChange
Register-ObjectEvent $watcher Deleted -Action $onChange
Register-ObjectEvent $watcher Renamed -Action $onChange

Write-Host "Watching $folder ... (Ctrl+C to stop)"
while ($true) { Start-Sleep 1 }