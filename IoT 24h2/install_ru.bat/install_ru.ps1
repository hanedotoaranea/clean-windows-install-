# Автозапрос прав администратора
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

# Переход в папку, где лежит скрипт
Set-Location -Path $PSScriptRoot

Write-Host "Установка основного языкового пакета..." -ForegroundColor Cyan
Dism /Online /Add-Package /PackagePath:"Microsoft-Windows-Client-Language-Pack_x64_ru-ru.cab"

Write-Host "Установка базовых языковых функций..." -ForegroundColor Cyan
Dism /Online /Add-Package /PackagePath:"Microsoft-Windows-LanguageFeatures-Basic-ru-ru-Package~31bf3856ad364e35~amd64~~.cab"

Write-Host "`nГотово! Перезагрузите компьютер и смените язык в настройках." -ForegroundColor Green
Read-Host "Нажмите Enter, чтобы закрыть окно"