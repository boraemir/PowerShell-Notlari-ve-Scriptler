<#
.SYNOPSIS
    Kullanıcıdan alınan sayıyı 100 ile karşılaştıran temel PowerShell scripti.

.DESCRIPTION
    Read-Host ile kullanıcıdan tam sayı (int) girişi alır, if/elseif/else bloklarıyla
    100'den küçük, eşit veya büyük olma durumunu kontrol eder. Hatalı girişleri
    try/catch/finally yapısıyla yönetir.

.EXAMPLE
    .\01-Number-Example.ps1

.NOTES
    Uyumluluk : Windows PowerShell 5.1+
    Kategori  : Temel Scripting (Değişkenler, Koşullar, Hata Yönetimi)
#>

# Basit sayı örneği
cls

try
{
    [int]$number=Read-Host "Enter a number"
    if ($number -lt 100)
    {
        Write-Host "$number is less than 100"
    }
    elseif($number -eq 100)
    {
        Write-Host "$number is equal to 100"
    }
    else
    {
        Write-Host "$number is greater than 100"
    }
}
catch 
{
    Write-Host "Hata: $($_.Exception.Message)" -ForegroundColor Red
}

finally
{
    Write-Host "Good days"
    # Bu her zaman çıktı verir
}
