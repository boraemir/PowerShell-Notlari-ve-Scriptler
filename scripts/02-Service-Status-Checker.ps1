<#
.SYNOPSIS
    Belirtilen Windows servisinin güncel çalışma durumunu kontrol eder.

.DESCRIPTION
    Kullanıcıdan servis adını alır (örneğin: Spooler), Get-Service ile sorgular
    ve servisin çalışıyor (Running), durdurulmuş (Stopped) veya geçiş durumunda
    olduğunu renkli çıktılarla raporlar. Salt okunurdur (read-only), sistemde değişiklik yapmaz.

.EXAMPLE
    .\02-Service-Status-Checker.ps1

.NOTES
    Uyumluluk : Windows PowerShell 5.1+
    Kategori  : IT Support / Sistem İzleme
#>

# 01 - Service Status Checker
# Purpose: Check a Windows service and explain its current state.
# Compatible with Windows PowerShell 5.1. Read-only: no services are changed.

Clear-Host
Write-Host "=== IT Support | Servis Durumu Kontrolu ===" -ForegroundColor Cyan

$serviceName = Read-Host "Kontrol edilecek servisin adini girin (ornek: Spooler)"

if ([string]::IsNullOrWhiteSpace($serviceName)) {
    Write-Warning "Servis adi bos birakilamaz."
    return
}

try {
    $service = Get-Service -Name $serviceName -ErrorAction Stop

    Write-Host "`nServis: $($service.DisplayName) ($($service.Name))"
    if ($service.Status -eq 'Running') {
        Write-Host "Durum: CALISIYOR" -ForegroundColor Green
    }
    elseif ($service.Status -eq 'Stopped') {
        Write-Host "Durum: DURDURULMUS" -ForegroundColor Yellow
        Write-Host "Not: Bazi servisler ihtiyac olmadiginda normal olarak durabilir."
    }
    else {
        Write-Host "Durum: $($service.Status)" -ForegroundColor Magenta
        Write-Host "Servis gecis durumunda veya farkli bir durumda olabilir."
    }
}
catch {
    Write-Warning "Servis sorgulanamadi. Servis adini ve erisim izinlerini kontrol edin."
    Write-Host "Teknik ayrinti: $($_.Exception.Message)"
}
