<#
.SYNOPSIS
    Active Directory veya yerel makine için pratik WMI / WQL (Get-WmiObject) sorgu örnekleri.

.DESCRIPTION
    WQL (WMI Query Language) kullanarak işletim sistemi filtreleme, boş alanı 20 GB'ın
    altına düşen diskleri bulma, otomatik başlaması gerekip durmuş servisleri yakalama,
    paylaşılan klasörleri listeleme ve belirli bir uygulamanın (process) açık olduğu
    makineleri tespit etme örneklerini içerir.

.EXAMPLE
    .\05-WMI-Query-Examples.ps1

.NOTES
    Uyumluluk : Windows PowerShell 5.1 (Get-WmiObject)
    Kategori  : Sistem Yönetimi / Arıza Tespiti (Troubleshooting) ve WMI
#>

# ==============================================================================
# HAZIRLIK: Hedef Bilgisayar Listesini Oluşturma
# ==============================================================================

# Active Directory ortamında tüm bilgisayarları çekmek için:
$computers = Get-ADComputer -Filter *

# AD olmayan bir ortamda kendi bilgisayarında test etmek istersen üstteki satırı
# yorum satırı yapıp aşağıdakini kullanabilirsin:
# $computers = [PSCustomObject]@{ Name = $env:COMPUTERNAME }


#region 1. Tüm Makinelerin İşletim Sistemini Listeleme (Ders Örneği 1)
# Ağdaki erişilebilen tüm bilgisayarların işletim sistemi adını (Caption) getirir.
Get-WmiObject -Query "SELECT * FROM Win32_OperatingSystem" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-List PSComputerName, Caption
#endregion


#region 2. Sadece Windows 10 Yüklü Makineleri Filtreleme (Ders Örneği 2)
# WQL içinde LIKE ve % joker karakteri kullanılarak belirli bir işletim sistemi filtrelenir.
Get-WmiObject -Query "SELECT * FROM Win32_OperatingSystem WHERE Caption LIKE '%Windows 10%'" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-List PSComputerName, Caption
#endregion


#region 3. Disk Alanı Kritik Seviyeye Düşen Makineleri Bulma (Sabit Diskler)
# DriveType = 3 -> Sadece yerel sabit diskleri (HDD/SSD) ifade eder.
# 21474836480 Byte = 20 GB. Boş alanı 20 GB'ın altına düşen diskleri listeler.
Get-WmiObject -Query "SELECT * FROM Win32_LogicalDisk WHERE DriveType = 3 AND FreeSpace < 21474836480" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, DeviceID,
        @{Name = "BosAlan(GB)"; Expression = { [math]::Round($_.FreeSpace / 1GB, 2) } },
        @{Name = "Toplam(GB)";  Expression = { [math]::Round($_.Size / 1GB, 2) } } -AutoSize
#endregion


#region 4. Otomatik Başlaması Gerekip Durmuş Olan Servisleri Yakalama
# Arıza tespitinde (Troubleshooting) altın değerindedir: Başlangıç türü 'Auto' olduğu halde
# şu an çalışmayan (Running olmayan) servisleri tek sorguda bulur.
Get-WmiObject -Query "SELECT * FROM Win32_Service WHERE StartMode = 'Auto' AND State != 'Running'" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Name, DisplayName, State -AutoSize
#endregion


#region 5. Gizli Sistem Paylaşımları Hariç Paylaşılan Klasörleri Listeleme
# Type = 0 -> Disk sürücüsü paylaşımları.
# NOT Name LIKE '%$' -> C$, ADMIN$, IPC$ gibi varsayılan gizli yönetici paylaşımlarını gizler.
Get-WmiObject -Query "SELECT * FROM Win32_Share WHERE Type = 0 AND NOT Name LIKE '%$'" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Name, Path, Description -AutoSize
#endregion


#region 6. Ağda Belirli Bir Uygulamanın (Process) Çalıştığı Makineleri Bulma
# Örnek: Hangi makinelerde Google Chrome açık? (Farklı uygulamalar için '%chrome%' kısmını değiştirebilirsin.)
Get-WmiObject -Query "SELECT * FROM Win32_Process WHERE Name LIKE '%chrome%'" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Name, ProcessId -AutoSize
#endregion
