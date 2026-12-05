sc.exe config ndu start= auto
Set-Service -Name ndu -StartupType Automatic
# Отключение Edge
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v SyncFavoritesBetweenIEAndMicrosoftEdge /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v PreventLiveTileDataCollection /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\Main" /v AllowPrelaunch /t REG_DWORD /d 0 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v PreventTabPreloading /t REG_DWORD /d 1 /f
reg add "HKLM\SOFTWARE\Policies\Microsoft\MicrosoftEdge\TabPreloader" /v AllowTabPreloading /t REG_DWORD /d 0 /f
# Отключение Edge конец

# Screen tint
New-Item -Path "HKCU:\Software\Microsoft\ScreenTint" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Software\Microsoft\ScreenTint" -Name "TintType" -Value 2 -Type DWord -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\ScreenTint" -Name "Active" -Value 1 -Type DWord -Force
Set-ItemProperty -Path "HKCU:\Software\Microsoft\ScreenTint" -Name "TintType" -Value 2 -Type DWord -Force; Set-ItemProperty -Path "HKCU:\Software\Microsoft\ScreenTint" -Name "Active" -Value 1 -Type DWord -Force
# Screen tint конец

# 1. Отключить задачу планировщика (источник процесса CompatTelRunner.exe)
Disable-ScheduledTask -TaskPath "\Microsoft\Windows\Application Experience\" -TaskName "Microsoft Compatibility Appraiser"

# 2. Остановить и отключить службу телеметрии
Stop-Service -Name "DiagTrack" -Force -ErrorAction SilentlyContinue
Set-Service -Name "DiagTrack" -StartupType Disabled

# 3. Установить минимальный уровень телеметрии в реестре (0 = Security/Off, 1 = Basic/Required)
New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Force | Out-Null
Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0 -Type DWord
# Включите автоматическое управление размером файла подкачки
Set-CimInstance -ClassName Win32_ComputerSystem -Property @{AutomaticManagedPagefile=$true}
Set-CimInstance -Query "SELECT * FROM Win32_PageFileSetting WHERE Name='C:\\pagefile.sys'" -Property @{InitialSize=0; MaximumSize=0}
wmic computersystem set AutomaticManagedPagefile=True
