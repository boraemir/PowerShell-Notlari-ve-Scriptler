<#
.SYNOPSIS
    Active Directory veya yerel makine için pratik CIM (Get-CimInstance) sorgu örnekleri.

.DESCRIPTION
    Ağdaki bilgisayarlarda oturum açmış kullanıcılar, son yeniden başlatma zamanı (Uptime),
    BIOS/seri numarası envanteri, aktif ağ kartı IP/MAC bilgileri ve yüklü Windows
    güncellemelerini (HotFix/KB) sorgulamak için hazırlanmış hazır CIM şablonlarını içerir.

.EXAMPLE
    .\04-CIM-Query-Examples.ps1

.NOTES
    Uyumluluk : Windows PowerShell 5.1+ (AD sorgusu için ActiveDirectory modülü gerekir)
    Kategori  : Sistem Yönetimi / Envanter ve CIM
#>

# ==============================================================================
# HAZIRLIK: Hedef Bilgisayar Listesini Oluşturma
# ==============================================================================

# Active Directory ortamında tüm bilgisayarları çekmek için:
$computers = Get-ADComputer -Filter *

# AD olmayan bir ortamda kendi bilgisayarında test etmek istersen üstteki satırı
# yorum satırı yapıp aşağıdakini kullanabilirsin:
# $computers = [PSCustomObject]@{ Name = $env:COMPUTERNAME }


#region 1. Bilgisayarlarda Oturum Açmış Kullanıcıları Listeleme (Ders Örneği)
# Ağdaki hangi bilgisayarda şu an kimin oturumunun açık olduğunu gösterir.
Get-CimInstance -ClassName Win32_ComputerSystem `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-List Name, UserName
#endregion


#region 2. Makinelerin Son Yeniden Başlatma Zamanını (Uptime) Kontrol Etme
# CIM'in en büyük avantajlarından biri: LastBootUpTime doğrudan okunabilir tarih olarak gelir.
# Uzun süredir yeniden başlatılmamış (güncelleme bekleyen) sunucu veya istemcileri bulmak için idealdir.
Get-CimInstance -ClassName Win32_OperatingSystem `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Caption, LastBootUpTime -AutoSize
#endregion


#region 3. Donanım Envanteri: Seri Numarası ve BIOS Bilgisi Çekme
# IT Support / Helpdesk süreçlerinde garanti sorgulama ve envanter takibi için sıkça kullanılır.
Get-CimInstance -ClassName Win32_BIOS `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Manufacturer, SerialNumber, SMBIOSBIOSVersion -AutoSize
#endregion


#region 4. Aktif Ağ Kartlarının IP ve MAC Adreslerini Listeleme
# -Filter parametresi ile sadece IP almış (aktif) ağ bağdaştırıcıları filtrelenir.
Get-CimInstance -ClassName Win32_NetworkAdapterConfiguration `
    -Filter "IPEnabled = 'True'" `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, Description, IPAddress, MACAddress -AutoSize
#endregion


#region 5. Yüklü Windows Güncellemelerini (KB / HotFix) Sorgulama
# Ağdaki makinelerde belirli bir güvenlik yamasının yüklü olup olmadığını kontrol etmek için kullanılır.
Get-CimInstance -ClassName Win32_QuickFixEngineering `
    -ComputerName $computers.Name `
    -ErrorAction SilentlyContinue |
    Format-Table PSComputerName, HotFixID, Description, InstalledOn -AutoSize
#endregion
