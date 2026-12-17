# PowerShell – Update Help

### **🧠 Benzetme**

> Bir cihazın kullanım kılavuzunun yeni sürümünü indirmek gibidir. Cihaz değişmez, ancak nasıl kullanılacağını anlatan bilgiler güncellenir.

### **📌 Ne?**

**Update-Help**, PowerShell komutlarına ait yardım dosyalarını güncellemek için kullanılan bir cmdlet'tir.

- Komutların ne işe yaradığını açıklar.
- Komutların parametreleri hakkında bilgi sağlar.
- Komutların kullanım örneklerini günceller.
- **PowerShell'in kendisini veya Windows'u güncellemez.** Yalnızca yardım içeriklerini günceller. Microsoft Learn

### **⚙️ Neden Kullanılır?**

Örneğin `Get-Service` komutunu öğrendin ama hangi parametreleri kullanabileceğini bilmiyorsun.

```powershell
Get-Help Get-Service -Full
```

Bu komut, `Get-Service` hakkında ayrıntılı yardım gösterir.

Ancak yardım dosyaların eksik veya eskiyse yeterli açıklama göremeyebilirsin. Bu nedenle `Update-Help` kullanılır.

## **🌐 1. Online Güncelleme**

İnternet bağlantısı bulunan bilgisayarda çalıştırılır.

```powershell
Update-Help
```

- Desteklenen PowerShell modüllerinin güncel yardım dosyalarını internetten indirir.
- İndirilen dosyaları bilgisayara yükler.
- Windows PowerShell 5.1 ortamında sistem modüllerinin yardımını güncellemek için PowerShell'i yönetici olarak açmak gerekir.

**Faydalı parametreler:**

```powershell
Update-Help -UICulture en-US
```

İngilizce (ABD) yardım dosyalarını indirir. Türkçe yardım dosyası bulunmayan modüllerde işe yarar.

```powershell
Update-Help -Force
```

Normalde uygulanan günlük güncelleme kontrolünü aşarak yardım dosyalarını yeniden güncellemeyi dener.

---

---

## **💾 2. Offline Güncelleme**

İnternet bağlantısı olmayan sunucuların yardım dosyalarını güncellemek için kullanılır.

**1. İnterneti olan bilgisayarda:**

```powershell
Save-Help -DestinationPath C:\PSHelp 
```

Desteklenen modüllerin yardım dosyalarını belirtilen klasöre indirir.

**2. Dosyaları internetsiz sunucuya aktar:**

USB bellek veya güvenilir bir ağ paylaşımı kullanılabilir.

**3. İnternetsiz sunucuda:**

```powershell
Update-Help -SourcePath C:\PSHelp 
```

İnternete bağlanmadan, önceden indirilmiş yardım dosyalarını yükler. Hedef sunucunun ilgili modüllerine uygun yardım paketleri bulunmalıdır.

### **💡 IT Support / Specialist İçin Örnekler**

| Komut | Görevi |
| --- | --- |
| `Update-Help` | Yardım dosyalarını günceller. |
| `Save-Help` | Yardım dosyalarını belirtilen konuma indirir. |
| `Get-Help Get-Service` | Komutun yardım bilgilerini gösterir. |
| `Get-Help Get-Service -Examples` | Komutun kullanım örneklerini gösterir. |
| `Get-Help Get-Service -Online` | Komutun çevrimiçi yardım sayfasını açar. |

### **⚠️ Kritik Bilgiler**

- `Update-Help` çalıştırılırken bazı modüller için hata alınabilir. Bunun nedeni internet bağlantısı, eksik dil desteği veya yardım paketinin bulunmaması olabilir.
- Bütün PowerShell modüllerinin güncellenebilir yardım dosyası bulunmayabilir.
- Offline yöntemde `Save-Help` dosyaları indirir, `Update-Help -SourcePath` ise bu dosyaları yükler.

![image.png](images/image-3.png)

- Burada help kısmını update yaptık ama bazılarında hata aldık bunların nedeni eksik dil desteği veya yardım paketinin bulunmamasıdır.

---

![image.png](images/image-4.png)

- PowerShell üzerinde `Get-Help Get-Service -Full` komutunu çalıştırarak `Get-Service` komutunun detaylı yardım dokümanını görüntülüyoruz. Buradan komutun kullanımını, parametrelerini ve açıklamalarını inceleyerek öğrendiğimiz bilgileri farklı komutlarla uygulamalı olarak test ediyoruz.

![image.png](images/image-5.png)

**ÖNEMLİ :** 

`Get-Service` komutunda `-Name` parametresi **Position 0 (Konum 0)** özelliğine sahip olduğu için parametre adını yazmadan da kullanabiliriz. (Get-Help üzerinden gördük)

Örneğin, `Get-Service -Name Spooler` ve `Get-Service Spooler` komutları aynı sonucu verir. Her iki komut da Print Spooler servisinin bilgilerini görüntüler.

---

⬅️ [Önceki Ders: Cmdlets (Komutlar)](02-cmdlets.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Parametreler](04-parametreler.md) ➡️
