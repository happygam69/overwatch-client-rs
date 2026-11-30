@echo off
REM REA analysis of the project's import artifact (install headers + recovered .text).
REM Re-run only if a fresh overview is needed; it takes ~30 min on this image.
set GHIDRA_INSTALL_DIR=E:\ghidra\ghidra_12.1.4_PUBLIC
set JAVA_HOME=E:\ghidra\jdk-21
set REA_GHIDRA_STARTUP_TIMEOUT_MS=14400000
set REA_GHIDRA_DISABLED_ANALYZERS=Decompiler Parameter ID,Decompiler Switch Analysis,Non-Returning Functions - Discovered
cd /d E:\overwatch-client-rs\dev\data\offline_recover\analysis\rea
del mod_analyze.done 2>nul
call rea analyze "E:\overwatch-client-rs\dev\data\offline_recover\Overwatch_clean.exe" --format json > mod_analyze.json 2> mod_analyze.err
echo EXITCODE=%ERRORLEVEL% > mod_analyze.done
