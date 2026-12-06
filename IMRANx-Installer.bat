@echo off
setlocal EnableExtensions
title IMRANx PC APP INSTALLER
color 0B
mode con: cols=94 lines=46

set "LOG=%~dp0IMRANx_Install_Log.txt"

if not exist "%LOG%" echo IMRANx PC APP INSTALLER LOG>"%LOG%"

:START
cls
echo.
echo  ============================================================================
echo                          IMRANx PC APP INSTALLER
echo  ============================================================================
echo.
echo   [01] Google Chrome             [02] VLC Media Player
echo   [03] 7-Zip                     [04] Visual Studio Code
echo   [05] Discord                   [06] Spotify
echo   [07] OBS Studio                [08] Microsoft PowerToys
echo   [09] Steam                     [10] Epic Games Launcher
echo   [11] Minecraft Launcher        [12] EA App
echo   [13] GIMP                      [14] Blender
echo   [15] Brave Browser             [16] Opera
echo   [17] Telegram                  [18] WhatsApp
echo   [19] Zoom                      [20] Microsoft Teams
echo   [21] Google Drive              [22] Dropbox
echo   [23] Notepad++                 [24] LibreOffice
echo   [25] ShareX                    [26] WinRAR
echo   [27] GitHub Desktop            [28] Docker Desktop
echo   [29] Malwarebytes              [30] Avast
echo   [31] AVG                       [32] Bitdefender
echo   [33] Kaspersky                 [34] ESET
echo   [35] Avro Keyboard             [36] Mozilla Firefox
echo   [37] ChatGPT                   [38] Claude
echo   [39] Gemini                    [40] DeepSeek
echo   [41] Grok                      [42] Oracle Java SE JDK 25
echo.
echo  ----------------------------------------------------------------------------
echo   [43] INSTALL ALL SOFTWARE
echo   [44] CHECK WINGET
echo   [45] OPEN INSTALL LOG
echo   [0]  EXIT
echo  ----------------------------------------------------------------------------
echo.

set "choice="
set /p "choice=  Enter your choice: "

if "%choice%"=="1"  (call :InstallApp "Google Chrome" "Google.Chrome" & goto AFTER)
if "%choice%"=="2"  (call :InstallApp "VLC Media Player" "VideoLAN.VLC" & goto AFTER)
if "%choice%"=="3"  (call :InstallApp "7-Zip" "7zip.7zip" & goto AFTER)
if "%choice%"=="4"  (call :InstallApp "Visual Studio Code" "Microsoft.VisualStudioCode" & goto AFTER)
if "%choice%"=="5"  (call :InstallApp "Discord" "Discord.Discord" & goto AFTER)
if "%choice%"=="6"  (call :InstallApp "Spotify" "Spotify.Spotify" & goto AFTER)
if "%choice%"=="7"  (call :InstallApp "OBS Studio" "OBSProject.OBSStudio" & goto AFTER)
if "%choice%"=="8"  (call :InstallApp "Microsoft PowerToys" "Microsoft.PowerToys" & goto AFTER)
if "%choice%"=="9"  (call :InstallApp "Steam" "Valve.Steam" & goto AFTER)
if "%choice%"=="10" (call :InstallApp "Epic Games Launcher" "EpicGames.EpicGamesLauncher" & goto AFTER)
if "%choice%"=="11" (call :InstallApp "Minecraft Launcher" "Mojang.MinecraftLauncher" & goto AFTER)
if "%choice%"=="12" (call :InstallApp "EA App" "ElectronicArts.EADesktop" & goto AFTER)
if "%choice%"=="13" (call :InstallApp "GIMP" "GIMP.GIMP" & goto AFTER)
if "%choice%"=="14" (call :InstallApp "Blender" "BlenderFoundation.Blender" & goto AFTER)
if "%choice%"=="15" (call :InstallApp "Brave Browser" "Brave.Brave" & goto AFTER)
if "%choice%"=="16" (call :InstallApp "Opera" "Opera.Opera" & goto AFTER)
if "%choice%"=="17" (call :InstallApp "Telegram" "Telegram.TelegramDesktop" & goto AFTER)
if "%choice%"=="18" (call :InstallApp "WhatsApp" "WhatsApp.WhatsApp" & goto AFTER)
if "%choice%"=="19" (call :InstallApp "Zoom" "Zoom.Zoom" & goto AFTER)
if "%choice%"=="20" (call :InstallApp "Microsoft Teams" "Microsoft.Teams" & goto AFTER)
if "%choice%"=="21" (call :InstallApp "Google Drive" "Google.GoogleDrive" & goto AFTER)
if "%choice%"=="22" (call :InstallApp "Dropbox" "Dropbox.Dropbox" & goto AFTER)
if "%choice%"=="23" (call :InstallApp "Notepad++" "Notepad++.Notepad++" & goto AFTER)
if "%choice%"=="24" (call :InstallApp "LibreOffice" "TheDocumentFoundation.LibreOffice" & goto AFTER)
if "%choice%"=="25" (call :InstallApp "ShareX" "ShareX.ShareX" & goto AFTER)
if "%choice%"=="26" (call :InstallApp "WinRAR" "RARLab.WinRAR" & goto AFTER)
if "%choice%"=="27" (call :InstallApp "GitHub Desktop" "GitHub.GitHubDesktop" & goto AFTER)
if "%choice%"=="28" (call :InstallApp "Docker Desktop" "Docker.DockerDesktop" & goto AFTER)
if "%choice%"=="29" (call :InstallApp "Malwarebytes" "Malwarebytes.Malwarebytes" & goto AFTER)
if "%choice%"=="30" (call :InstallApp "Avast" "Avast.Avast" & goto AFTER)
if "%choice%"=="31" (call :InstallApp "AVG" "AVG.AVG" & goto AFTER)
if "%choice%"=="32" (call :InstallApp "Bitdefender" "Bitdefender.Bitdefender" & goto AFTER)
if "%choice%"=="33" (call :InstallApp "Kaspersky" "Kaspersky.Kaspersky" & goto AFTER)
if "%choice%"=="34" (call :InstallApp "ESET" "ESET.ESET" & goto AFTER)
if "%choice%"=="35" (call :InstallApp "Avro Keyboard" "OmicronLab.Avro" & goto AFTER)
if "%choice%"=="36" (call :InstallApp "Mozilla Firefox" "Mozilla.Firefox" & goto AFTER)
if "%choice%"=="37" (call :InstallStore "ChatGPT" "9PLM9XGG6VKS" & goto AFTER)
if "%choice%"=="38" (call :OpenPage "Claude" "https://claude.com/download" & goto AFTER)
if "%choice%"=="39" (call :OpenPage "Gemini" "https://gemini.google.com/app" & goto AFTER)
if "%choice%"=="40" (call :OpenPage "DeepSeek" "https://chat.deepseek.com/" & goto AFTER)
if "%choice%"=="41" (call :OpenPage "Grok" "https://grok.com/" & goto AFTER)
if "%choice%"=="42" (call :InstallOracleJava & goto AFTER)

if "%choice%"=="43" goto INSTALL_ALL
if "%choice%"=="44" goto CHECK_WINGET
if "%choice%"=="45" goto OPEN_LOG
if "%choice%"=="0" goto EXIT

echo.
echo  Invalid choice! Please try again.
timeout /t 2 >nul
goto START

:AFTER
echo.
pause
goto START

:INSTALL_ALL
cls
echo.
echo  ============================================================================
echo                          INSTALLING ALL SOFTWARE
echo  ============================================================================
echo.
echo  Installing regular applications...
echo.

call :InstallApp "Google Chrome" "Google.Chrome"
call :InstallApp "VLC Media Player" "VideoLAN.VLC"
call :InstallApp "7-Zip" "7zip.7zip"
call :InstallApp "Visual Studio Code" "Microsoft.VisualStudioCode"
call :InstallApp "Discord" "Discord.Discord"
call :InstallApp "Spotify" "Spotify.Spotify"
call :InstallApp "OBS Studio" "OBSProject.OBSStudio"
call :InstallApp "Microsoft PowerToys" "Microsoft.PowerToys"
call :InstallApp "Steam" "Valve.Steam"
call :InstallApp "Epic Games Launcher" "EpicGames.EpicGamesLauncher"
call :InstallApp "Minecraft Launcher" "Mojang.MinecraftLauncher"
call :InstallApp "EA App" "ElectronicArts.EADesktop"
call :InstallApp "GIMP" "GIMP.GIMP"
call :InstallApp "Blender" "BlenderFoundation.Blender"
call :InstallApp "Brave Browser" "Brave.Brave"
call :InstallApp "Opera" "Opera.Opera"
call :InstallApp "Telegram" "Telegram.TelegramDesktop"
call :InstallApp "WhatsApp" "WhatsApp.WhatsApp"
call :InstallApp "Zoom" "Zoom.Zoom"
call :InstallApp "Microsoft Teams" "Microsoft.Teams"
call :InstallApp "Google Drive" "Google.GoogleDrive"
call :InstallApp "Dropbox" "Dropbox.Dropbox"
call :InstallApp "Notepad++" "Notepad++.Notepad++"
call :InstallApp "LibreOffice" "TheDocumentFoundation.LibreOffice"
call :InstallApp "ShareX" "ShareX.ShareX"
call :InstallApp "WinRAR" "RARLab.WinRAR"
call :InstallApp "GitHub Desktop" "GitHub.GitHubDesktop"
call :InstallApp "Docker Desktop" "Docker.DockerDesktop"
call :InstallApp "Avro Keyboard" "OmicronLab.Avro"
call :InstallApp "Mozilla Firefox" "Mozilla.Firefox"

call :InstallStore "ChatGPT" "9PLM9XGG6VKS"

call :OpenPage "Claude" "https://claude.com/download"
call :OpenPage "Gemini" "https://gemini.google.com/app"
call :OpenPage "DeepSeek" "https://chat.deepseek.com/"
call :OpenPage "Grok" "https://grok.com/"

call :InstallOracleJava

echo.
echo  ----------------------------------------------------------------
echo  SECURITY SOFTWARE NOTICE
echo  ----------------------------------------------------------------
echo  Malwarebytes, Avast, AVG, Bitdefender, Kaspersky and ESET
echo  were skipped in Install All to avoid antivirus conflicts.
echo  Choose only the security software you actually need.
echo.
>>"%LOG%" echo [SKIPPED IN INSTALL ALL] Multiple security products

echo.
echo  ============================================================================
echo                          ALL TASKS COMPLETED
echo  ============================================================================
echo.
echo  Installation log:
echo  %LOG%
echo.
pause
goto START

:InstallApp
echo.
echo  ----------------------------------------------------------------
echo  SOFTWARE: %~1
echo  PACKAGE:  %~2
echo  ----------------------------------------------------------------

where winget >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] WinGet is not available.
    >>"%LOG%" echo [ERROR] %~1 - WinGet unavailable
    exit /b
)

echo  Checking package...
winget show --id "%~2" --exact --source winget >nul 2>&1

if errorlevel 1 (
    echo  [NOT FOUND] Package ID not found in WinGet.
    >>"%LOG%" echo [NOT FOUND] %~1 - %~2
    exit /b
)

echo  Installing...
winget install --id "%~2" --exact --source winget --silent --accept-package-agreements --accept-source-agreements

if errorlevel 1 (
    echo  [FAILED] %~1
    >>"%LOG%" echo [FAILED] %~1 - %~2
) else (
    echo  [SUCCESS] %~1
    >>"%LOG%" echo [SUCCESS] %~1 - %~2
)
exit /b

:InstallStore
echo.
echo  ----------------------------------------------------------------
echo  MICROSOFT STORE APP: %~1
echo  ----------------------------------------------------------------

where winget >nul 2>&1
if errorlevel 1 (
    echo  [ERROR] WinGet is not available.
    >>"%LOG%" echo [ERROR] %~1 - WinGet unavailable
    exit /b
)

winget install --id "%~2" --exact --source msstore --silent --accept-package-agreements --accept-source-agreements

if errorlevel 1 (
    echo  [FAILED] %~1
    >>"%LOG%" echo [FAILED] %~1 - Microsoft Store
) else (
    echo  [SUCCESS] %~1
    >>"%LOG%" echo [SUCCESS] %~1 - Microsoft Store
)
exit /b

:OpenPage
echo.
echo  ----------------------------------------------------------------
echo  OPENING OFFICIAL PAGE: %~1
echo  ----------------------------------------------------------------

start "" "%~2"
echo  [OPENED PAGE] %~1
>>"%LOG%" echo [OPENED PAGE] %~1 - %~2
exit /b

:InstallOracleJava
echo.
echo  ============================================================================
echo                     ORIGINAL ORACLE JAVA SE JDK 25
echo  ============================================================================
echo.

set "JAVA_URL=https://download.oracle.com/java/25/latest/jdk-25_windows-x64_bin.exe"
set "JAVA_FILE=%TEMP%\Oracle_JDK_25_Windows_x64.exe"

echo  Downloading Oracle JDK 25 Windows x64...
echo  File size is approximately 185 MB.
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; try { Invoke-WebRequest -Uri '%JAVA_URL%' -OutFile '%JAVA_FILE%'; exit 0 } catch { exit 1 }"

if errorlevel 1 (
    echo  [FAILED] Oracle Java download failed.
    >>"%LOG%" echo [FAILED] Oracle Java download
    exit /b
)

echo.
echo  Verifying Oracle digital signature...

powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=Get-AuthenticodeSignature -FilePath '%JAVA_FILE%'; if($s.Status -ne 'Valid' -or $s.SignerCertificate.Subject -notmatch 'Oracle') {exit 1} else {exit 0}"

if errorlevel 1 (
    echo  [FAILED] Signature verification failed.
    del "%JAVA_FILE%" >nul 2>&1
    >>"%LOG%" echo [FAILED] Oracle Java signature verification
    exit /b
)

echo.
echo  Oracle signature verified.
echo  Starting silent installation...

powershell -NoProfile -ExecutionPolicy Bypass -Command "$p=Start-Process -FilePath '%JAVA_FILE%' -ArgumentList '/s' -Wait -PassThru; exit $p.ExitCode"

if errorlevel 1 (
    echo  [FAILED] Oracle Java installation failed.
    >>"%LOG%" echo [FAILED] Oracle Java JDK 25 installation
) else (
    echo  [SUCCESS] Oracle Java SE JDK 25 installed.
    >>"%LOG%" echo [SUCCESS] Oracle Java SE JDK 25
)

del "%JAVA_FILE%" >nul 2>&1
exit /b

:CHECK_WINGET
cls
echo.
echo  ============================================================================
echo                              WINGET CHECK
echo  ============================================================================
echo.

where winget >nul 2>&1
if errorlevel 1 (
    echo  WinGet is not installed or unavailable.
    echo  Install Microsoft App Installer from Microsoft Store.
) else (
    echo  WinGet is available.
    winget --version
)

echo.
pause
goto START

:OPEN_LOG
if exist "%LOG%" (
    start "" notepad.exe "%LOG%"
) else (
    echo  No installation log found.
    pause
)
goto START

:EXIT
cls
echo.
echo  ============================================================================
echo                    THANK YOU FOR USING IMRANx
echo                        PC APP INSTALLER
echo  ============================================================================
echo.
timeout /t 2 >nul
exit /b
