# PowerShell – Aliases (Takma Adlar)

![Ekran görüntüsü 2026-11-29 161953.png](images/Ekran_grnts_2026-11-29_161953.png)

### **📌 Ne?**

**Alias (Takma Ad)**, PowerShell komutlarının daha kısa isimlerle çalıştırılmasını sağlayan özelliktir.

Ekran görüntüsünde üç farklı kullanım gösteriliyor:

### **1. Alias (Komut Takma Adı)**

```powershell
Get-Service
gsv
```

- `gsv`, `Get-Service` komutunun kısa adıdır.
- İki komut da aynı işlemi gerçekleştirir.

### **2. Positional Parameter (Konumsal Parametre)**

```powershell
Get-Service -Name BITS
Get-Service BITS
```

- `Name` parametresi **Position 0** olduğu için yazılmadan kullanılabilir.
- Her iki komut da BITS servisinin durumunu gösterir.

### **3. Truncated Parameter Name (Kısaltılmış Parametre Adı)**

```powershell
Get-Service -Name BITS -ComputerName WIN2012

Get-Service BITS -Comp WIN2012
```

- `ComputerName` yerine `Comp` yazılabilir.
- PowerShell, kısaltma başka bir parametreyle karışmıyorsa onu tanır.
- Bu örnek **Windows PowerShell 5.1** için geçerlidir. PowerShell 7'de `Get-Service` komutunun `ComputerName` parametresi bulunmaz.

### **⚙️ Neden Kullanılır?**

- Uzun komutları daha hızlı yazmak.
- Tekrarlanan yönetim işlemlerini kolaylaştırmak.
- PowerShell konsolunda zamandan tasarruf etmek.

### **💡 IT Support Örnekleri**

| Uzun komut | Kısa kullanım |
| --- | --- |
| `Get-Service` | `gsv` |
| `Get-Process` | `gps` |
| `Get-ChildItem` | `gci` |
| `Set-Location` | `sl` |

Mevcut takma adları görüntülemek için:

```powershell
Get-Alias
```

![image.png](images/image-7.png)

Belirli bir takma adın hangi komuta ait olduğunu öğrenmek için:

```powershell
Get-Alias gsv
```

---

⬅️ [Önceki Ders: Parametreler](04-parametreler.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Modules (Modüller)](06-modules.md) ➡️
