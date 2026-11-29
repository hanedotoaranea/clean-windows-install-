Write-Host "Включение компонента Unified Write Filter..." -ForegroundColor Cyan
dism /online /enable-feature /featurename:Client-UnifiedWriteFilter /all
Read-Host "Нажмите Enter для выхода"
