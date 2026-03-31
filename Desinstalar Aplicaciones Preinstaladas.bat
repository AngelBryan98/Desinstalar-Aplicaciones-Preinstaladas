@echo off
:: Script para desinstalar aplicaciones preinstaladas en Windows 11
:: Requiere permisos de Administrador

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Este programa debe ser ejecutado como Administrador.
    pause
    exit
)

echo ===================================================
echo   Desinstalar aplicaciones preinstaladas
echo ===================================================

echo Eliminando aplicaciones...

powershell -command "Get-AppxPackage -AllUsers Clipchamp.Clipchamp | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingNews | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingFinance | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingSports | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingWeather | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingTravel | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingHealthAndFitness | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingFoodAndDrink | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.BingSearch | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.3DBuilder | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Print3D | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Microsoft3DViewer | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.News | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.People | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Todos | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Wallet | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.MicrosoftStickyNotes | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.YourPhone | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.SkypeApp | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers MicrosoftTeams | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.ZuneMusic | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.ZuneVideo | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.OneConnect | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.MixedReality.Portal | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.MicrosoftOfficeHub | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.MicrosoftSolitaireCollection | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.PowerAutomateDesktop | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Getstarted | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.GetHelp | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers MicrosoftCorporationII.QuickAssist | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Advertising.Xaml | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Windows.AI.Copilot | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.WindowsCamera | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.WindowsSoundRecorder | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.WindowsMaps | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.WindowsAlarms | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.WindowsFeedbackHub | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.XboxApp | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.XboxGameOverlay | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.XboxGamingOverlay | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.XboxSpeechToTextOverlay | Remove-AppxPackage"
powershell -command "Get-AppxPackage -AllUsers Microsoft.Xbox.TCUI | Remove-AppxPackage"

echo.
echo Desinstalando OneDrive...

if exist "%SystemRoot%\System32\OneDriveSetup.exe" (
    "%SystemRoot%\System32\OneDriveSetup.exe" /uninstall
)

echo.
echo Aplicaciones desinstaladas correctamente.
pause
exit