$ErrorActionPreference = 'Stop'
$env:REA_GHIDRA_STARTUP_TIMEOUT_MS = '10800000'
$env:GHIDRA_HEADLESS_MAXMEM = '12G'
$env:REA_GHIDRA_DISABLED_ANALYZERS = 'Function Start Search,Aggressive Instruction Finder,Call-Fixup Installer,Shared Return Calls,Subroutine References,Decompiler Parameter ID,Non-Returning Functions - Discovered,Non-Returning Functions - Known,PDB Universal,x86 Constant Reference Analyzer'
$env:REA_LOG_LEVEL = 'info'
$log = 'E:\overwatch-client-rs\dev\data\rea\snapshot_miss.log'
$target = 'E:\overwatch-client-rs\dev\data\offline_recover\Overwatch_clean.exe'
$snapshot = 'E:\overwatch-client-rs\dev\data\rea\ow_clean.snapshot'
$args = @('/d', '/c', "rea decompile `"$target`" --procedure 0x140ca7f30 --snapshot `"$snapshot`" --provider ghidra --format json > `"$log`" 2>&1")
$p = Start-Process -FilePath 'C:\WINDOWS\system32\cmd.exe' -ArgumentList $args -WindowStyle Hidden -PassThru
Write-Output "started cmd pid $($p.Id)"
Start-Sleep -Seconds 75
$running = Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -match 'AnalyzeHeadless' }
Write-Output ("ghidra processes after 75s: " + @($running).Count)
Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -match 'rea.mjs decompile' } | ForEach-Object { Write-Output ("killing " + $_.ProcessId + " " + $_.Name); Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 5
Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -match 'AnalyzeHeadless' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
Write-Output "--- log"
Get-Content $log -TotalCount 5
