@echo off
REM One function dossier. Replace the address argument as needed.
REM Each invocation re-analyses the image (~30 min): budget one per question.
set GHIDRA_INSTALL_DIR=E:\ghidra\ghidra_12.1.4_PUBLIC
set JAVA_HOME=E:\ghidra\jdk-21
set REA_GHIDRA_STARTUP_TIMEOUT_MS=14400000
set REA_GHIDRA_DISABLED_ANALYZERS=Decompiler Parameter ID,Decompiler Switch Analysis,Non-Returning Functions - Discovered
cd /d E:\overwatch-client-rs\dev\data\offline_recover\analysis\rea
del fn.done 2>nul
call rea function "E:\overwatch-client-rs\dev\data\offline_recover\Overwatch_clean.exe" %1 --format md --token-limit 2000 > fn_%2.md 2>> fn.log
echo EXIT=%ERRORLEVEL% %TIME% >> fn.log
echo DONE > fn.done
