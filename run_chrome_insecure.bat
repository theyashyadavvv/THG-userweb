@echo off
echo Starting Chrome with Web Security Disabled...
echo This is required to bypass CORS issues when running Flutter Web locally against a production API.
echo.
echo Please close all existing Chrome windows before running this script, or this will open a new independent instance.
echo.

"C:\Program Files\Google\Chrome\Application\chrome.exe" --user-data-dir="C:/ChromeDev" --disable-web-security

if %errorlevel% neq 0 (
    echo.
    echo Could not find Chrome at default location. Trying Program Files (x86)...
    "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" --user-data-dir="C:/ChromeDev" --disable-web-security
)
