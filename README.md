# ⚡ PowerShell Ders Notları ve Örnek Scriptler

![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=flat&logo=powershell&logoColor=white)
![Windows Server](https://img.shields.io/badge/Windows%20Server-Active%20Directory-0078D6?style=flat&logo=windows&logoColor=white)
![Dil](https://img.shields.io/badge/Anlatım-Türkçe-E30A17?style=flat)

Bu repo, Windows Sistem Yönetimi ve IT Altyapı çalışmaları kapsamında hazırladığım **Türkçe PowerShell ders notlarını** ve pratik **`.ps1` otomasyon/sorgulama scriptlerini** içerir. Hem hızlı bir başvuru kaynağı (cheat sheet) olması hem de PowerShell öğrenen öğrencilere ve IT adaylarına ekran görüntüleriyle desteklenmiş düzenli bir Türkçe kaynak sunması amacıyla oluşturulmuştur.

---

## 📁 Klasör Yapısı

```text
PowerShell-Notlari-ve-Scriptler/
├── README.md        # Repo rehberi ve içindekiler
├── notes/           # Konu sırasına göre düzenlenmiş 25 ders notu (.md)
│   └── images/      # Ders notlarına ait ekran görüntüleri
└── scripts/         # Kullanıma hazır 5 örnek PowerShell scripti (.ps1)
```

---

## 📚 Ders Notları (`notes/`)

### 1. Temel Kavramlar ve Komut Yapısı
1. [PowerShell Console vs PowerShell ISE](notes/01-console-vs-ise.md)
2. [Cmdlets (Komutlar)](notes/02-cmdlets.md)
3. [Update-Help ve Yardım Sistemi](notes/03-update-help.md)
4. [Parametreler](notes/04-parametreler.md)
5. [Aliases (Takma Adlar)](notes/05-aliases.md)
6. [Modules (Modüller)](notes/06-modules.md)
7. [Get-Member](notes/07-get-member.md)

### 2. Veri İşleme, Filtreleme ve Pipeline
8. [Sıralama ve Seçme İşlemleri (Select & Sort)](notes/08-siralama-ve-secme.md)
9. [Sonuçların Biçimlendirilmesi (Formatting Output)](notes/09-sonuclarin-bicimlendirilmesi.md)
10. [Sonuçların Dışarıya Aktarılması (Exporting Output)](notes/10-disariya-aktarma-export.md)
11. [Comparison Operators (Karşılaştırma Operatörleri)](notes/11-comparison-operators.md)
12. [Enumeration (Öğeleri Tek Tek İşleme)](notes/12-enumeration.md)
13. [Pipeline: ByValue ve ByPropertyName Teknikleri](notes/13-pipeline-byvalue-bypropertyname.md)

### 3. Scripting Temelleri
14. [Değişkenler (Variables)](notes/14-degiskenler-variables.md)
15. [Snippets Kullanımı ve IF Blokları](notes/15-snippets-ve-if-bloklari.md)
16. [Functions (Fonksiyonlar)](notes/16-functions.md)

### 4. Active Directory ve Sistem Yönetimi
17. [Active Directory'de Kullanıcı Oluşturma](notes/17-ad-kullanici-olusturma.md)
18. [Active Directory Kullanıcı Sorgulamaları](notes/18-ad-kullanici-sorgulama.md)
19. [Active Directory Group Yönetimi](notes/19-ad-group-yonetimi.md)
20. [Bilgisayarı Domain'e Dahil Etme (Add-Computer)](notes/20-domain-join-add-computer.md)
21. [WMI ve CIM Teknolojileri](notes/21-wmi-ve-cim.md)

### 5. Uzaktan Yönetim ve Arka Plan İşleri
22. [PowerShell Remoting Yapılandırması](notes/22-remoting.md)
23. [One-to-One Remoting](notes/23-one-to-one-remoting.md)
24. [One-to-Many Remoting](notes/24-one-to-many-remoting.md)
25. [Background Jobs (Arka Plan İşleri)](notes/25-background-jobs.md)

---

## 💻 Örnek Scriptler (`scripts/`)

Tüm scriptler **Windows PowerShell 5.1** ile uyumludur ve başlarında `Get-Help` uyumlu Türkçe açıklama blokları bulunur.

| Script | Kategori | Açıklama |
| :--- | :--- | :--- |
| [`01-Number-Example.ps1`](scripts/01-Number-Example.ps1) | Temel Scripting | `Read-Host`, `if/elseif/else` ve `try/catch/finally` hata yönetimi örneği. |
| [`02-Service-Status-Checker.ps1`](scripts/02-Service-Status-Checker.ps1) | IT Support | Belirtilen Windows servisinin güncel durumunu salt okunur (read-only) kontrol eder. |
| [`03-Disk-Space-Report.ps1`](scripts/03-Disk-Space-Report.ps1) | Sistem İzleme | Sabit disklerin boş alan oranını hesaplar, kritik/uyarı durumunu belirler ve CSV raporu üretir. |
| [`04-CIM-Query-Examples.ps1`](scripts/04-CIM-Query-Examples.ps1) | Envanter & CIM | Oturum açan kullanıcılar, Uptime, BIOS/Seri No, IP/MAC ve yüklü KB güncellemeleri için CIM sorguları. |
| [`05-WMI-Query-Examples.ps1`](scripts/05-WMI-Query-Examples.ps1) | Troubleshooting & WMI | İşletim sistemi filtreleme, düşük disk alanı, durmuş otomatik servisler, paylaşımlar ve açık süreçler için WQL sorguları. |

---

## 🛠️ Scriptleri Çalıştırma

Scriptleri kendi bilgisayarında veya sanal lab ortamında denemek için PowerShell'i açıp repo klasörüne geçebilirsin:

```powershell
# Yerel script çalıştırma izni (ilk kez çalıştırıyorsan):
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Bir scriptin yardım bilgisini görüntüleme:
Get-Help .\scripts\03-Disk-Space-Report.ps1 -Full

# Örnek çalıştırma:
.\scripts\02-Service-Status-Checker.ps1
```

> **Not:** `04-CIM-Query-Examples.ps1` ve `05-WMI-Query-Examples.ps1` dosyaları varsayılan olarak Active Directory ortamındaki bilgisayarları (`Get-ADComputer`) hedefler. AD olmayan bir bilgisayarda test etmek için script başındaki yerel bilgisayar (`$env:COMPUTERNAME`) satırının yorum işaretini (`#`) kaldırabilirsin.
