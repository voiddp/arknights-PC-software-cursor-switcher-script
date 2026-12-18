@echo off
setlocal
set "CMD_FILE=%~f0"

powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:CMD_FILE); $i=$t.LastIndexOf('#::PS::'); & ([ScriptBlock]::Create($t.Substring($i+7))); exit $LASTEXITCODE"
set "EXIT_CODE=%ERRORLEVEL%"

echo.
set /p "=Press any key to close..." <nul
pause >nul
exit /b %EXIT_CODE%
#::PS::
$referenceFileHash = 'D520A714E7E3DFF6E4EE952F0B4136A951E36A7DC397B5EA8778C55DAC75262E' #cursor file hash
$targetName = 'a9d41799f1af1868f2db495671227cd4.bin' #cursor file name
$disabledName = "$targetName.disabled"

$currentPath = (Get-Location).Path
$currentName = Split-Path -Leaf $currentPath
$roots = @(Get-ChildItem -LiteralPath $currentPath -Directory -Depth 0 -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match 'Arknights|Yostar' -and $_.Name -notmatch 'Endfield' } |
    ForEach-Object { $_.FullName })
if ($currentName -match 'Arknights|Yostar' -and $currentName -notmatch 'Endfield') { $roots = @($currentPath) + $roots }
$roots = $roots | Select-Object -Unique

if (-not $roots) { Write-Host "Game folders not found. Place this script near Yostar or Arknights named folders."; exit 0 }

$targetFile = $null; $disabledFile = $null
foreach ($root in $roots) {
    Write-Host "Looking through: $root"
    if (-not $targetFile) { $targetFile = Get-ChildItem -LiteralPath $root -Filter $targetName -File -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 }
    if (-not $disabledFile) { $disabledFile = Get-ChildItem -LiteralPath $root -Filter $disabledName -File -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1 }
    if ($targetFile) { break }
}

if (-not $targetFile -and -not $disabledFile) { Write-Output "Neither $targetName nor $disabledName was found."; exit 0 }

if ($targetFile) {
    $file = $targetFile; $newName = $disabledName; $actionLabel = "Disable cursor"; $afterStatus = "Disabled.`nTo restore file run script again."
    $hash = (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash
    $status = if ($hash -eq $referenceFileHash) { "Enabled. Unmodified (reference hash matches)." } else { "Enabled. MODIFIED (hash differs).`nLast update changed cursor file somehow"; $actionLabel = "$actionLabel. If causes errors - run script again to restore" }
} else {
    $file = $disabledFile; $newName = $targetName; $actionLabel = "Restore original cursor"; $afterStatus = "Enabled."
    $status = "Disabled."
}

Write-Output "`nFound software cursor:"
Write-Output $file.FullName
Write-Output "Status: $status`n"
Write-Output "Press number key to pick action:"
Write-Output "1. $actionLabel"
Write-Output "2. Don't do anything"
$null = & choice.exe /C 12 /N /M "Press 1 or 2: "

if ($LASTEXITCODE -eq 1) {
    $dest = Join-Path $file.DirectoryName $newName
    if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Force }
    Rename-Item -LiteralPath $file.FullName -NewName $newName -Force
	Write-Output "`n$newName"
    Write-Output "New status: $afterStatus"
}