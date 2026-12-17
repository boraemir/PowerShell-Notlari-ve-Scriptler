<#
.SYNOPSIS
    Yerel sabit disklerin boş alan oranını hesaplar ve CSV raporu oluşturur.

.DESCRIPTION
    CIM (Win32_LogicalDisk) kullanarak yalnızca yerel sabit diskleri (DriveType = 3)
    sorgular. Boş alan yüzdesine göre diskleri KRITIK (<%10), UYARI (<%20) veya
    NORMAL olarak sınıflandırır, ekrana tablo olarak basar ve script ile aynı
    dizine Disk-Space-Report.csv dosyasını kaydeder.

.EXAMPLE
    .\03-Disk-Space-Report.ps1

.NOTES
    Uyumluluk : Windows PowerShell 5.1+
    Kategori  : IT Support / Disk ve Kapasite Raporlama
#>

# 02 - Disk Space Report
# Purpose: Check fixed local disks, classify free space, and export a CSV report.
# Compatible with Windows PowerShell 5.1. Read-only: does not modify drives.

Clear-Host
Write-Host "=== IT Support | Disk Bos Alan Raporu ===" -ForegroundColor Cyan

$computerName = $env:COMPUTERNAME
$criticalLimit = 10  # Free space below 10% -> Critical
$warningLimit  = 20  # Free space from 10% to below 20% -> Warning

try {
    $disks = Get-CimInstance -ClassName Win32_LogicalDisk -Filter 'DriveType = 3' -ErrorAction Stop |
        Where-Object { $_.Size -gt 0 }

    if (-not $disks) {
        Write-Warning "Uygun sabit disk bulunamadi."
        return
    }

    $report = foreach ($disk in $disks) {
        $totalGB = [math]::Round($disk.Size / 1GB, 2)
        $freeGB = [math]::Round($disk.FreeSpace / 1GB, 2)
        $freePercent = [math]::Round(($disk.FreeSpace / $disk.Size) * 100, 1)

        if ($freePercent -lt $criticalLimit) {
            $status = 'KRITIK'
        }
        elseif ($freePercent -lt $warningLimit) {
            $status = 'UYARI'
        }
        else {
            $status = 'NORMAL'
        }

        [PSCustomObject]@{
            ComputerName = $computerName
            Drive = $disk.DeviceID
            TotalGB = $totalGB
            FreeGB = $freeGB
            FreePercent = $freePercent
            Status = $status
        }
    }

    $report | Format-Table -AutoSize

    # Reports are written beside this saved .ps1 script.
    $csvPath = Join-Path -Path $PSScriptRoot -ChildPath 'Disk-Space-Report.csv'
    $report | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8
    Write-Host "`nCSV raporu olusturuldu: $csvPath" -ForegroundColor Green
}
catch {
    Write-Warning "Disk bilgileri alinamadi veya rapor yazilamadi."
    Write-Host "Teknik ayrinti: $($_.Exception.Message)"
}
