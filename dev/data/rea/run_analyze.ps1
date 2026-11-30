$ErrorActionPreference = 'Stop'
$env:REA_GHIDRA_STARTUP_TIMEOUT_MS = '10800000'
$env:GHIDRA_HEADLESS_MAXMEM = '12G'
$env:REA_GHIDRA_DISABLED_ANALYZERS = 'Function Start Search,Aggressive Instruction Finder,Call-Fixup Installer,Shared Return Calls,Subroutine References,Decompiler Parameter ID,Non-Returning Functions - Discovered,Non-Returning Functions - Known,PDB Universal,x86 Constant Reference Analyzer'
$env:REA_LOG_LEVEL = 'debug'
$log = 'E:\overwatch-client-rs\dev\data\rea\analyze-2026-11-15.log'
$target = 'E:\overwatch-client-rs\dev\data\offline_recover\Overwatch_clean.exe'
$snapshot = 'E:\overwatch-client-rs\dev\data\rea\ow_clean.snapshot'
$args = @('/d', '/c', "rea analyze `"$target`" --snapshot `"$snapshot`" --provider ghidra --format json > `"$log`" 2>&1")
$p = Start-Process -FilePath 'C:\WINDOWS\system32\cmd.exe' -ArgumentList $args -WindowStyle Hidden -PassThru
Write-Output "started cmd pid $($p.Id)"
