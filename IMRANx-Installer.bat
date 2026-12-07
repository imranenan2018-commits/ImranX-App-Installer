
@echo off
setlocal EnableExtensions
chcp 65001 >nul
title IMRANx PC APP INSTALLER
color 0B

set "LOG=%~dp0IMRANx_Install_Log.txt"

where winget >nul 2>&1
if errorlevel 1 (
 echo.
 echo [ERROR] WINGET NOT FOUND!
 echo Install Microsoft App Installer first.
 pause
 exit /b
)

:: ==================================================
:: MAIN MENU
:: ==================================================

:MAIN
cls
echo.
echo ==================================================
echo             IMRANx PC APP INSTALLER
echo                  VERSION 2.0
echo ==================================================
echo.
echo  [1]  INTERNET ^& BROWSERS
echo  [2]  AI TOOLS
echo  [3]  MEDIA ^& VIDEO PLAYERS
echo  [4]  PROGRAMMING ^& DEVELOPMENT
echo  [5]  GAMING
echo  [6]  COMMUNICATION ^& SOCIAL
echo  [7]  OFFICE ^& PRODUCTIVITY
echo  [8]  CLOUD STORAGE
echo  [9]  GRAPHICS ^& DESIGN
echo  [10] SCREEN RECORDING ^& STREAMING
echo  [11] KEYBOARD ^& LANGUAGE
echo  [12] DOWNLOAD ^& ARCHIVE TOOLS
echo  [13] SECURITY ^& ANTIVIRUS
echo  [14] SYSTEM UTILITIES
echo  [15] JAVA ^& RUNTIME
echo.
echo --------------------------------------------------
echo  [90] INSTALL ALL APPS
echo  [91] UPDATE ALL APPS
echo  [92] CHECK WINGET
echo  [93] OPEN INSTALL LOG
echo.
echo  [0] EXIT
echo ==================================================
set /p "choice=Select Option: "

if "%choice%"=="1" goto BROWSERS
if "%choice%"=="2" goto AI
if "%choice%"=="3" goto MEDIA
if "%choice%"=="4" goto DEV
if "%choice%"=="5" goto GAMING
if "%choice%"=="6" goto COMM
if "%choice%"=="7" goto OFFICE
if "%choice%"=="8" goto CLOUD
if "%choice%"=="9" goto GRAPHICS
if "%choice%"=="10" goto RECORD
if "%choice%"=="11" goto KEYBOARD
if "%choice%"=="12" goto ARCHIVE
if "%choice%"=="13" goto SECURITY
if "%choice%"=="14" goto SYSTEM
if "%choice%"=="15" goto JAVA
if "%choice%"=="90" goto INSTALLALL
if "%choice%"=="91" goto UPDATEALL
if "%choice%"=="92" goto CHECK
if "%choice%"=="93" goto OPENLOG
if "%choice%"=="0" exit /b
goto MAIN

:: ==================================================
:: 1. INTERNET & BROWSERS
:: ==================================================

:BROWSERS
cls
echo.
echo ========== INTERNET ^& BROWSERS ==========
echo.
echo [1] Google Chrome
echo [2] Mozilla Firefox
echo [3] Brave Browser
echo [4] Opera Browser
echo [5] UC Browser
echo [6] Samsung Internet
echo [7] Vivaldi Browser
echo.
echo [90] INSTALL ALL AVAILABLE BROWSERS
echo [91] UPDATE BROWSER APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Google.Chrome "Google Chrome"
if "%c%"=="2" call :INSTALL Mozilla.Firefox "Mozilla Firefox"
if "%c%"=="3" call :INSTALL Brave.Brave "Brave Browser"
if "%c%"=="4" call :INSTALL Opera.Opera "Opera Browser"
if "%c%"=="5" call :UNAVAILABLE "UC Browser"
if "%c%"=="6" call :UNAVAILABLE "Samsung Internet"
if "%c%"=="7" call :INSTALL Vivaldi.Vivaldi "Vivaldi Browser"

if "%c%"=="90" (
 call :INSTALL Google.Chrome "Google Chrome"
 call :INSTALL Mozilla.Firefox "Mozilla Firefox"
 call :INSTALL Brave.Brave "Brave Browser"
 call :INSTALL Opera.Opera "Opera Browser"
 call :INSTALL Vivaldi.Vivaldi "Vivaldi Browser"
)
if "%c%"=="91" (
 call :UPDATE Google.Chrome
 call :UPDATE Mozilla.Firefox
 call :UPDATE Brave.Brave
 call :UPDATE Opera.Opera
 call :UPDATE Vivaldi.Vivaldi
)
if "%c%"=="0" goto MAIN
pause
goto BROWSERS

:: ==================================================
:: 2. AI TOOLS
:: ==================================================

:AI
cls
echo.
echo ========== AI TOOLS ==========
echo.
echo [1] ChatGPT
echo [2] Claude
echo [3] Google Gemini
echo [4] DeepSeek
echo [5] Grok
echo.
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select AI Tool: "

if "%c%"=="1" start "" "https://chatgpt.com"
if "%c%"=="2" start "" "https://claude.ai"
if "%c%"=="3" start "" "https://gemini.google.com"
if "%c%"=="4" start "" "https://chat.deepseek.com"
if "%c%"=="5" start "" "https://grok.com"
if "%c%"=="0" goto MAIN
pause
goto AI

:: ==================================================
:: 3. MEDIA & VIDEO PLAYERS
:: ==================================================

:MEDIA
cls
echo.
echo ========== MEDIA & VIDEO PLAYERS ==========
echo.
echo [1] VLC Media Player
echo [2] KMPlayer
echo.
echo [90] INSTALL ALL MEDIA APPS
echo [91] UPDATE MEDIA APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL VideoLAN.VLC "VLC Media Player"
if "%c%"=="2" call :INSTALL PandoraTV.KMPlayer "KMPlayer"
if "%c%"=="90" (
 call :INSTALL VideoLAN.VLC "VLC Media Player"
 call :INSTALL PandoraTV.KMPlayer "KMPlayer"
)
if "%c%"=="91" (
 call :UPDATE VideoLAN.VLC
 call :UPDATE PandoraTV.KMPlayer
)
if "%c%"=="0" goto MAIN
pause
goto MEDIA

:: ==================================================
:: 4. PROGRAMMING & DEVELOPMENT
:: ==================================================

:DEV
cls
echo.
echo ===== PROGRAMMING & DEVELOPMENT =====
echo.
echo [1] Visual Studio Code
echo [2] Notepad++
echo [3] GitHub Desktop
echo [4] Docker Desktop
echo.
echo [90] INSTALL ALL DEVELOPMENT APPS
echo [91] UPDATE DEVELOPMENT APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Microsoft.VisualStudioCode "Visual Studio Code"
if "%c%"=="2" call :INSTALL Notepad++.Notepad++ "Notepad++"
if "%c%"=="3" call :INSTALL GitHub.GitHubDesktop "GitHub Desktop"
if "%c%"=="4" call :INSTALL Docker.DockerDesktop "Docker Desktop"
if "%c%"=="90" (
 call :INSTALL Microsoft.VisualStudioCode "Visual Studio Code"
 call :INSTALL Notepad++.Notepad++ "Notepad++"
 call :INSTALL GitHub.GitHubDesktop "GitHub Desktop"
 call :INSTALL Docker.DockerDesktop "Docker Desktop"
)
if "%c%"=="91" (
 call :UPDATE Microsoft.VisualStudioCode
 call :UPDATE Notepad++.Notepad++
 call :UPDATE GitHub.GitHubDesktop
 call :UPDATE Docker.DockerDesktop
)
if "%c%"=="0" goto MAIN
pause
goto DEV

:: ==================================================
:: 5. GAMING
:: ==================================================

:GAMING
cls
echo.
echo ========== GAMING ==========
echo.
echo [1] Steam
echo [2] Epic Games Launcher
echo [3] Minecraft Launcher
echo [4] EA App
echo.
echo [90] INSTALL ALL GAMING APPS
echo [91] UPDATE GAMING APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Valve.Steam "Steam"
if "%c%"=="2" call :INSTALL EpicGames.EpicGamesLauncher "Epic Games Launcher"
if "%c%"=="3" call :INSTALL Mojang.MinecraftLauncher "Minecraft Launcher"
if "%c%"=="4" call :INSTALL ElectronicArts.EADesktop "EA App"
if "%c%"=="90" (
 call :INSTALL Valve.Steam "Steam"
 call :INSTALL EpicGames.EpicGamesLauncher "Epic Games Launcher"
 call :INSTALL Mojang.MinecraftLauncher "Minecraft Launcher"
 call :INSTALL ElectronicArts.EADesktop "EA App"
)
if "%c%"=="91" (
 call :UPDATE Valve.Steam
 call :UPDATE EpicGames.EpicGamesLauncher
 call :UPDATE Mojang.MinecraftLauncher
 call :UPDATE ElectronicArts.EADesktop
)
if "%c%"=="0" goto MAIN
pause
goto GAMING

:: ==================================================
:: 6. COMMUNICATION & SOCIAL
:: ==================================================

:COMM
cls
echo.
echo ===== COMMUNICATION & SOCIAL =====
echo.
echo [1] Discord
echo [2] Spotify
echo [3] Telegram
echo [4] WhatsApp
echo [5] Zoom
echo [6] Microsoft Teams
echo.
echo [90] INSTALL ALL COMMUNICATION APPS
echo [91] UPDATE COMMUNICATION APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Discord.Discord "Discord"
if "%c%"=="2" call :INSTALL Spotify.Spotify "Spotify"
if "%c%"=="3" call :INSTALL Telegram.TelegramDesktop "Telegram"
if "%c%"=="4" call :INSTALL WhatsApp.WhatsApp "WhatsApp"
if "%c%"=="5" call :INSTALL Zoom.Zoom "Zoom"
if "%c%"=="6" call :INSTALL Microsoft.Teams "Microsoft Teams"
if "%c%"=="90" (
 call :INSTALL Discord.Discord "Discord"
 call :INSTALL Spotify.Spotify "Spotify"
 call :INSTALL Telegram.TelegramDesktop "Telegram"
 call :INSTALL WhatsApp.WhatsApp "WhatsApp"
 call :INSTALL Zoom.Zoom "Zoom"
 call :INSTALL Microsoft.Teams "Microsoft Teams"
)
if "%c%"=="91" (
 call :UPDATE Discord.Discord
 call :UPDATE Spotify.Spotify
 call :UPDATE Telegram.TelegramDesktop
 call :UPDATE WhatsApp.WhatsApp
 call :UPDATE Zoom.Zoom
 call :UPDATE Microsoft.Teams
)
if "%c%"=="0" goto MAIN
pause
goto COMM

:: ==================================================
:: 7. OFFICE & PRODUCTIVITY
:: ==================================================

:OFFICE
cls
echo.
echo ===== OFFICE & PRODUCTIVITY =====
echo.
echo [1] LibreOffice
echo [2] Microsoft Office
echo [3] Microsoft PowerToys
echo.
echo [90] INSTALL ALL OFFICE APPS
echo [91] UPDATE OFFICE APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL TheDocumentFoundation.LibreOffice "LibreOffice"
if "%c%"=="2" call :INSTALL Microsoft.Office "Microsoft Office"
if "%c%"=="3" call :INSTALL Microsoft.PowerToys "Microsoft PowerToys"
if "%c%"=="90" (
 call :INSTALL TheDocumentFoundation.LibreOffice "LibreOffice"
 call :INSTALL Microsoft.Office "Microsoft Office"
 call :INSTALL Microsoft.PowerToys "Microsoft PowerToys"
)
if "%c%"=="91" (
 call :UPDATE TheDocumentFoundation.LibreOffice
 call :UPDATE Microsoft.Office
 call :UPDATE Microsoft.PowerToys
)
if "%c%"=="0" goto MAIN
pause
goto OFFICE

:: ==================================================
:: 8. CLOUD STORAGE
:: ==================================================

:CLOUD
cls
echo.
echo ========== CLOUD STORAGE ==========
echo.
echo [1] Google Drive
echo [2] Dropbox
echo.
echo [90] INSTALL ALL CLOUD APPS
echo [91] UPDATE CLOUD APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Google.Drive "Google Drive"
if "%c%"=="2" call :INSTALL Dropbox.Dropbox "Dropbox"
if "%c%"=="90" (
 call :INSTALL Google.Drive "Google Drive"
 call :INSTALL Dropbox.Dropbox "Dropbox"
)
if "%c%"=="91" (
 call :UPDATE Google.Drive
 call :UPDATE Dropbox.Dropbox
)
if "%c%"=="0" goto MAIN
pause
goto CLOUD

:: ==================================================
:: 9. GRAPHICS & DESIGN
:: ==================================================

:GRAPHICS
cls
echo.
echo ========== GRAPHICS & DESIGN ==========
echo.
echo [1] GIMP
echo [2] Blender
echo [3] Adobe Photoshop 7.0
echo.
echo [90] INSTALL ALL GRAPHICS APPS
echo [91] UPDATE GRAPHICS APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL GIMP.GIMP "GIMP"
if "%c%"=="2" call :INSTALL BlenderFoundation.Blender "Blender"
if "%c%"=="3" call :UNAVAILABLE "Adobe Photoshop 7.0"
if "%c%"=="90" (
 call :INSTALL GIMP.GIMP "GIMP"
 call :INSTALL BlenderFoundation.Blender "Blender"
)
if "%c%"=="91" (
 call :UPDATE GIMP.GIMP
 call :UPDATE BlenderFoundation.Blender
)
if "%c%"=="0" goto MAIN
pause
goto GRAPHICS

:: ==================================================
:: 10. SCREEN RECORDING & STREAMING
:: ==================================================

:RECORD
cls
echo.
echo ===== SCREEN RECORDING & STREAMING =====
echo.
echo [1] OBS Studio
echo [2] ShareX
echo.
echo [90] INSTALL ALL RECORDING APPS
echo [91] UPDATE RECORDING APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL OBSProject.OBSStudio "OBS Studio"
if "%c%"=="2" call :INSTALL ShareX.ShareX "ShareX"
if "%c%"=="90" (
 call :INSTALL OBSProject.OBSStudio "OBS Studio"
 call :INSTALL ShareX.ShareX "ShareX"
)
if "%c%"=="91" (
 call :UPDATE OBSProject.OBSStudio
 call :UPDATE ShareX.ShareX
)
if "%c%"=="0" goto MAIN
pause
goto RECORD

:: ==================================================
:: 11. KEYBOARD & LANGUAGE
:: ==================================================

:KEYBOARD
cls
echo.
echo ===== KEYBOARD & LANGUAGE =====
echo.
echo [1] Avro Keyboard
echo [2] Bijoy Bayanno
echo.
echo [90] INSTALL ALL KEYBOARD APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL OmicronLab.Avro "Avro Keyboard"
if "%c%"=="2" call :UNAVAILABLE "Bijoy Bayanno"
if "%c%"=="90" call :INSTALL OmicronLab.Avro "Avro Keyboard"
if "%c%"=="0" goto MAIN
pause
goto KEYBOARD

:: ==================================================
:: 12. DOWNLOAD & ARCHIVE TOOLS
:: ==================================================

:ARCHIVE
cls
echo.
echo ===== DOWNLOAD & ARCHIVE TOOLS =====
echo.
echo [1] 7-Zip
echo [2] WinRAR
echo.
echo [90] INSTALL ALL ARCHIVE APPS
echo [91] UPDATE ARCHIVE APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL 7zip.7zip "7-Zip"
if "%c%"=="2" call :INSTALL RARLab.WinRAR "WinRAR"
if "%c%"=="90" (
 call :INSTALL 7zip.7zip "7-Zip"
 call :INSTALL RARLab.WinRAR "WinRAR"
)
if "%c%"=="91" (
 call :UPDATE 7zip.7zip
 call :UPDATE RARLab.WinRAR
)
if "%c%"=="0" goto MAIN
pause
goto ARCHIVE

:: ==================================================
:: 13. SECURITY & ANTIVIRUS
:: ==================================================

:SECURITY
cls
echo.
echo ===== SECURITY & ANTIVIRUS =====
echo.
echo [1] Malwarebytes
echo [2] Avast
echo [3] AVG
echo [4] Bitdefender
echo [5] Kaspersky
echo [6] ESET
echo.
echo [90] INSTALL ALL SECURITY APPS
echo [91] UPDATE SECURITY APPS
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Malwarebytes.Malwarebytes "Malwarebytes"
if "%c%"=="2" call :INSTALL Avast.Avast "Avast"
if "%c%"=="3" call :INSTALL AVG.AVG "AVG"
if "%c%"=="4" call :INSTALL Bitdefender.Bitdefender "Bitdefender"
if "%c%"=="5" call :INSTALL Kaspersky.Kaspersky "Kaspersky"
if "%c%"=="6" call :INSTALL ESET.ESETSecurity "ESET"
if "%c%"=="90" (
 call :INSTALL Malwarebytes.Malwarebytes "Malwarebytes"
 call :INSTALL Avast.Avast "Avast"
 call :INSTALL AVG.AVG "AVG"
 call :INSTALL Bitdefender.Bitdefender "Bitdefender"
 call :INSTALL Kaspersky.Kaspersky "Kaspersky"
 call :INSTALL ESET.ESETSecurity "ESET"
)
if "%c%"=="91" (
 call :UPDATE Malwarebytes.Malwarebytes
 call :UPDATE Avast.Avast
 call :UPDATE AVG.AVG
 call :UPDATE Bitdefender.Bitdefender
 call :UPDATE Kaspersky.Kaspersky
 call :UPDATE ESET.ESETSecurity
)
if "%c%"=="0" goto MAIN
pause
goto SECURITY

:: ==================================================
:: 14. SYSTEM UTILITIES
:: ==================================================

:SYSTEM
cls
echo.
echo ========== SYSTEM UTILITIES ==========
echo.
echo [1] Microsoft PowerToys
echo [2] Docker Desktop
echo.
echo [90] INSTALL ALL SYSTEM UTILITIES
echo [91] UPDATE SYSTEM UTILITIES
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Microsoft.PowerToys "Microsoft PowerToys"
if "%c%"=="2" call :INSTALL Docker.DockerDesktop "Docker Desktop"
if "%c%"=="90" (
 call :INSTALL Microsoft.PowerToys "Microsoft PowerToys"
 call :INSTALL Docker.DockerDesktop "Docker Desktop"
)
if "%c%"=="91" (
 call :UPDATE Microsoft.PowerToys
 call :UPDATE Docker.DockerDesktop
)
if "%c%"=="0" goto MAIN
pause
goto SYSTEM

:: ==================================================
:: 15. JAVA & RUNTIME
:: ==================================================

:JAVA
cls
echo.
echo ========== JAVA & RUNTIME ==========
echo.
echo [1] Oracle Java SE JDK 25
echo.
echo [90] INSTALL ORACLE JAVA
echo [0] BACK TO MAIN MENU
echo.
set /p "c=Select Software: "

if "%c%"=="1" call :INSTALL Oracle.JDK.25 "Oracle Java SE JDK 25"
if "%c%"=="90" call :INSTALL Oracle.JDK.25 "Oracle Java SE JDK 25"
if "%c%"=="0" goto MAIN
pause
goto JAVA

:: ==================================================
:: INSTALL ALL APPS
:: ==================================================

:INSTALLALL
cls
echo.
echo ================================================
echo             INSTALLING ALL APPS
echo ================================================
echo.

call :INSTALL Google.Chrome "Google Chrome"
call :INSTALL Mozilla.Firefox "Mozilla Firefox"
call :INSTALL Brave.Brave "Brave Browser"
call :INSTALL Opera.Opera "Opera Browser"
call :INSTALL Vivaldi.Vivaldi "Vivaldi Browser"

call :INSTALL VideoLAN.VLC "VLC Media Player"
call :INSTALL PandoraTV.KMPlayer "KMPlayer"

call :INSTALL Microsoft.VisualStudioCode "Visual Studio Code"
call :INSTALL Notepad++.Notepad++ "Notepad++"
call :INSTALL GitHub.GitHubDesktop "GitHub Desktop"
call :INSTALL Docker.DockerDesktop "Docker Desktop"

call :INSTALL Valve.Steam "Steam"
call :INSTALL EpicGames.EpicGamesLauncher "Epic Games Launcher"
call :INSTALL Mojang.MinecraftLauncher "Minecraft Launcher"
call :INSTALL ElectronicArts.EADesktop "EA App"

call :INSTALL Discord.Discord "Discord"
call :INSTALL Spotify.Spotify "Spotify"
call :INSTALL Telegram.TelegramDesktop "Telegram"
call :INSTALL WhatsApp.WhatsApp "WhatsApp"
call :INSTALL Zoom.Zoom "Zoom"
call :INSTALL Microsoft.Teams "Microsoft Teams"

call :INSTALL TheDocumentFoundation.LibreOffice "LibreOffice"
call :INSTALL Microsoft.Office "Microsoft Office"
call :INSTALL Microsoft.PowerToys "Microsoft PowerToys"

call :INSTALL Google.Drive "Google Drive"
call :INSTALL Dropbox.Dropbox "Dropbox"

call :INSTALL GIMP.GIMP "GIMP"
call :INSTALL BlenderFoundation.Blender "Blender"

call :INSTALL OBSProject.OBSStudio "OBS Studio"
call :INSTALL ShareX.ShareX "ShareX"

call :INSTALL OmicronLab.Avro "Avro Keyboard"

call :INSTALL 7zip.7zip "7-Zip"
call :INSTALL RARLab.WinRAR "WinRAR"

call :INSTALL Malwarebytes.Malwarebytes "Malwarebytes"
call :INSTALL Avast.Avast "Avast"
call :INSTALL AVG.AVG "AVG"
call :INSTALL Bitdefender.Bitdefender "Bitdefender"
call :INSTALL Kaspersky.Kaspersky "Kaspersky"
call :INSTALL ESET.ESETSecurity "ESET"

call :INSTALL Oracle.JDK.25 "Oracle Java SE JDK 25"

echo.
echo ================================================
echo          INSTALL ALL PROCESS FINISHED
echo ================================================
pause
goto MAIN

:: ==================================================
:: UPDATE ALL APPS
:: ==================================================

:UPDATEALL
cls
echo.
echo ================================================
echo                UPDATE ALL APPS
echo ================================================
echo.
echo Checking for available package updates...
echo.
winget upgrade --all --silent --accept-package-agreements --accept-source-agreements
echo.
echo ================================================
echo              UPDATE PROCESS FINISHED
echo ================================================
echo.
echo Some apps may require their own updater.
pause
goto MAIN

:: ==================================================
:: INSTALL FUNCTION
:: ==================================================

:INSTALL
echo.
echo ------------------------------------------------
echo Installing: %~2
echo ------------------------------------------------
echo [%date% %time%] INSTALL %~2 >> "%LOG%"

winget install --id "%~1" -e --silent --accept-package-agreements --accept-source-agreements

if errorlevel 1 (
 echo [FAILED] %~2
 echo [%date% %time%] FAILED %~2 >> "%LOG%"
) else (
 echo [SUCCESS] %~2
 echo [%date% %time%] SUCCESS %~2 >> "%LOG%"
)
exit /b

:: ==================================================
:: UPDATE FUNCTION
:: ==================================================

:UPDATE
echo.
echo Updating: %~1
echo [%date% %time%] UPDATE %~1 >> "%LOG%"

winget upgrade --id "%~1" -e --silent --accept-package-agreements --accept-source-agreements

if errorlevel 1 (
 echo [INFO] No applicable update or package unavailable.
) else (
 echo [SUCCESS] Update command completed.
)
exit /b

:: ==================================================
:: UNAVAILABLE SOFTWARE
:: ==================================================

:UNAVAILABLE
echo.
echo ------------------------------------------------
echo %~1
echo ------------------------------------------------
echo [NOTICE] A verified Windows Winget package
echo is not configured for this software.
echo Please check the official publisher website.
echo [%date% %time%] NOT CONFIGURED: %~1 >> "%LOG%"
exit /b

:: ==================================================
:: CHECK WINGET
:: ==================================================

:CHECK
cls
echo.
echo ========== WINGET INFORMATION ==========
echo.
winget --version
echo.
winget source list
echo.
pause
goto MAIN

:: ==================================================
:: OPEN INSTALL LOG
:: ==================================================

:OPENLOG
if exist "%LOG%" (
 start "" notepad.exe "%LOG%"
) else (
 echo No installation log found yet.
 pause
)
goto MAIN
