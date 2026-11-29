Write-Host "Отключение защиты UWF..." -ForegroundColor Yellow
uwfmgr.exe filter disable
Read-Host "Защита будет снята после перезагрузки. Нажмите Enter для выхода"
