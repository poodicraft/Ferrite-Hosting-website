@echo off
setlocal
rem Ferrite Hosting website: rebuilds the files behind the download buttons.
rem Run it after rebuilding the app (source\build-all.cmd).
cd /d "%~dp0"
if not exist downloads mkdir downloads
set "STAGE=%TEMP%\ferrite-zip-%RANDOM%"
set "APP=%STAGE%\Ferrite Hosting"
mkdir "%APP%\resources\playit" || goto fail
copy /y "..\Ferrite Hosting.exe" "%APP%\" >nul || goto fail
copy /y "..\resources\playit\playit.exe" "%APP%\resources\playit\" >nul || goto fail
> "%APP%\README.txt" echo FERRITE HOSTING
>> "%APP%\README.txt" echo.
>> "%APP%\README.txt" echo Start the app: double-click Ferrite Hosting.exe
>> "%APP%\README.txt" echo Keep the resources folder next to the app - it holds the playit.gg agent.
>> "%APP%\README.txt" echo Needs Windows 10 or 11 with the free .NET 8 Desktop and ASP.NET Core runtimes.
>> "%APP%\README.txt" echo Java and server files are downloaded automatically when you need them.
if exist "downloads\Ferrite Hosting.zip" del "downloads\Ferrite Hosting.zip"
"%SystemRoot%\System32\tar.exe" -a -c -f "downloads\Ferrite Hosting.zip" -C "%STAGE%" "Ferrite Hosting" || goto fail
rmdir /s /q "%STAGE%"
echo Updated downloads\Ferrite Hosting.zip  (Windows app + playit.gg agent)
copy /y "..\release\Ferrite Hosting.apk" "downloads\Ferrite Hosting.apk" >nul && echo Updated downloads\Ferrite Hosting.apk
goto done
:fail
echo Something went wrong - check that the app was built first.
if exist "%STAGE%" rmdir /s /q "%STAGE%"
:done
echo.
pause
