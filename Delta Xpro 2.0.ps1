Clear-Host

$validKey = "HxdesX"

function Banner {

Write-Host ""
Write-Host "================================="
Write-Host "          DELTA X PRO"
Write-Host "=================================" -ForegroundColor Cyan

}

function Step($name,$cmd){

Write-Host "[RUNNING] $name" -ForegroundColor Yellow

try {

Invoke-Expression $cmd

Write-Host "[SUCCESS] $name" -ForegroundColor Green

}
catch{

Write-Host "[FAILED] $name" -ForegroundColor Red

}

Start-Sleep -Seconds 1

}

function ShowStatus {

Write-Host ""
Write-Host "=========== CURRENT STATUS ===========" -ForegroundColor Yellow

Write-Host ""
Write-Host "Power Plan:"
powercfg /getactivescheme

Write-Host ""
Write-Host "Mouse Settings:"
Get-ItemProperty "HKCU:\Control Panel\Mouse" | Select MouseSpeed,MouseThreshold1,MouseThreshold2

Write-Host ""
Write-Host "Keyboard Settings:"
Get-ItemProperty "HKCU:\Control Panel\Keyboard" | Select KeyboardDelay,KeyboardSpeed

Write-Host ""
Write-Host "TCP Settings:"
netsh int tcp show global

Write-Host ""
Write-Host "====================================="

}

function InstallMode {

$key = Read-Host "Enter License Key"

if ($key -ne $validKey){

Write-Host "Invalid Key" -ForegroundColor Red
pause
exit

}

Write-Host ""
Write-Host "Key Verified" -ForegroundColor Green
Start-Sleep 1

Step "Setting Power Plan" "powercfg -setactive SCHEME_MIN"
Step "Optimizing Network" "netsh int tcp set global autotuninglevel=disabled"
Step "Enable RSS" "netsh int tcp set global rss=enabled"

Step "Mouse Raw Input" 'reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f'
Step "Mouse Threshold1" 'reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f'
Step "Mouse Threshold2" 'reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f'

Step "Keyboard Delay" 'reg add "HKCU\Control Panel\Keyboard" /v KeyboardDelay /t REG_SZ /d 0 /f'
Step "Keyboard Speed" 'reg add "HKCU\Control Panel\Keyboard" /v KeyboardSpeed /t REG_SZ /d 31 /f'

Step "FPS Menu Delay" 'reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 0 /f'

Step "Disable Telemetry" "sc config DiagTrack start= disabled"

Write-Host ""
Write-Host "INSTALL COMPLETE" -ForegroundColor Green

ShowStatus

}

function CleanInstall {

Step "Restore Power Plan" "powercfg -setactive SCHEME_BALANCED"
Step "Restore Network" "netsh int tcp set global autotuninglevel=normal"

Step "Restore Mouse Speed" 'reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 1 /f'
Step "Restore Mouse Threshold1" 'reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 6 /f'
Step "Restore Mouse Threshold2" 'reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 10 /f'

Step "Restore Menu Delay" 'reg add "HKCU\Control Panel\Desktop" /v MenuShowDelay /t REG_SZ /d 200 /f'

Step "Enable Telemetry" "sc config DiagTrack start= auto"

Write-Host ""
Write-Host "SYSTEM RESTORED" -ForegroundColor Yellow

ShowStatus

}

Banner

Write-Host ""
Write-Host "1 Install"
Write-Host "2 Clean Install"
Write-Host ""

$mode = Read-Host "Select Mode"

switch ($mode){

"1"{InstallMode}
"2"{CleanInstall}

}

Write-Host ""
Write-Host "DELTA X PRO COMPLETE"

pause