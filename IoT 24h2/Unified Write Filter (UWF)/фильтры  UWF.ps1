Write-Host "Настройка буфера на диск (20 ГБ) и порогов уведомлений..." -ForegroundColor Cyan
uwfmgr.exe overlay set-type Disk
uwfmgr.exe overlay set-size 20480
uwfmgr.exe overlay set-warningthreshold 16384
uwfmgr.exe overlay set-criticalthreshold 19456

Write-Host "Защита системного диска C:..." -ForegroundColor Cyan
uwfmgr.exe volume protect C:

Write-Host "Создание и исключение папки для портативных программ..." -ForegroundColor Cyan
New-Item -Path "C:\Portable" -ItemType Directory -Force | Out-Null
uwfmgr.exe file add-exclusion "C:\Portable"

Write-Host "Исключение пользовательских папок, Корзины и общих данных программ..." -ForegroundColor Cyan
uwfmgr.exe file add-exclusion "C:\Users"
uwfmgr.exe file add-exclusion 'C:\$Recycle.Bin'
uwfmgr.exe file add-exclusion "C:\ProgramData"

# UWP
# Каталог установки UWP-приложений (глобальный)
uwfmgr.exe file add-exclusion "C:\Program Files\WindowsApps"

# База данных регистрации UWP-приложений (критически важно, без этого приложения не запустятся)
uwfmgr.exe file add-exclusion "C:\ProgramData\Microsoft\Windows\AppRepository"

# Раздел реестра службы Appx
uwfmgr.exe registry add-exclusion "HKLM\Software\Microsoft\Windows\CurrentVersion\Appx"
uwfmgr.exe registry add-exclusion "HKLM\SYSTEM\CurrentControlSet\Services\AppXSvc"

Write-Host "Защита буфера от фоновых логов и кэша обновлений..." -ForegroundColor Cyan
uwfmgr.exe file add-exclusion "C:\Windows\System32\winevt\Logs"
uwfmgr.exe file add-exclusion "C:\Windows\SoftwareDistribution"

Write-Host "Исключения реестра (Wi-Fi, Bluetooth, часовой пояс)..." -ForegroundColor Cyan
uwfmgr.exe registry add-exclusion "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\WlanSvc"
uwfmgr.exe registry add-exclusion "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList"
uwfmgr.exe registry add-exclusion "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\BTHPORT\Parameters\Devices"
uwfmgr.exe registry add-exclusion "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\TimeZoneInformation"

Write-Host "Включение фильтра защиты..." -ForegroundColor Green
uwfmgr.exe filter enable

Read-Host "Готово! Перезагрузите компьютер. Нажмите Enter для выхода"
