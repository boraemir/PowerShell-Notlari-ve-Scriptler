# PowerShell – Sonuçların Dışarıya Aktarılması (Exporting Output)

### **🧠 Benzetme**

> Excel'de hazırladığın verileri TXT veya CSV olarak kaydetmek gibidir. PowerShell'de de komut sonuçlarını dosyalara aktararak saklayabilir ve daha sonra inceleyebilirsin.

### **📌 Ne?**

PowerShell'de komut çıktılarını yalnızca ekranda görüntülemek yerine **TXT, CSV gibi dosyalara kaydedebiliriz.**

### **⚙️ 1. Out-File (Dosyaya Yazdırma)**

Komut çıktısını metin dosyasına kaydeder.

```powershell
Get-Service | Out-File -FilePath C:\services.txt
```

- `Get-Service`: Windows servislerini listeler.
- `Out-File`: Çıktıyı dosyaya yönlendirir.
- `FilePath`: Kaydedilecek dosyanın konumunu belirtir.
- `C:\services.txt`: Oluşturulacak dosya.

**Sonuç:** Servis listesi `services.txt` dosyasına kaydedilir.

### **⚙️ 2. Export-Csv (CSV Dosyasına Aktarma)**

Nesneleri CSV formatında dosyaya kaydeder.

```powershell
Get-Service | Select-Object Name, Status |
Export-Csv -Path C:\services.csv -NoTypeInformation
```

- Servislerin Name ve Status bilgilerini CSV dosyasına kaydeder.
- CSV dosyaları Excel ile açılabilir.
- `NoTypeInformation`, CSV'ye nesne türü bilgisinin eklenmesini engeller.

### **⚙️ 3. ConvertTo-Csv (CSV Formatına Dönüştürme)**

PowerShell nesnelerini CSV biçiminde metin satırlarına dönüştürür.

```powershell
Get-Service | Select-Object Name, Status |
ConvertTo-Csv 
```

**Önemli:** `ConvertTo-Csv` tek başına dosya oluşturmaz; CSV formatındaki çıktıyı üretir.

Dosyaya kaydetmek için:

```powershell
Get-Service | Select-Object Name, Status |
ConvertTo-Csv -NoTypeInformation |
Out-File C:\services.csv
```

### **💡 Diğer Kullanışlı Yöntemler**

| Komut | Görevi |
| --- | --- |
| `Out-File` | Çıktıyı metin dosyasına kaydeder. |
| `Export-Csv` | Nesneleri CSV dosyasına aktarır. |
| `ConvertTo-Csv` | Nesneleri CSV biçimine dönüştürür. |
| `>` | Çıktıyı dosyaya yazar, mevcut içeriği değiştirir. |
| `>>` | Çıktıyı mevcut dosyanın sonuna ekler. |
| `Out-GridView` | Çıktıyı filtrelenebilir tablo penceresinde gösterir. |

**Örnek:**

```powershell
Get-Service > C:\notes.txt
```

Servis listesini TXT dosyasına kaydeder.

```powershell
Get-Process >> C:\notes.txt
```

İşlem listesini aynı dosyanın sonuna ekler.

### **⚠️ IT Support İçin Kritik Bilgiler**

- `Out-File` insan tarafından okunabilir metin raporları için uygundur.
- `Export-Csv` Excel'de analiz edilecek yapılandırılmış veriler için daha uygundur.
- `ConvertTo-Csv` veriyi dönüştürür, `Export-Csv` dönüştürüp dosyaya kaydeder.
- `Out-File` varsayılan olarak mevcut dosyanın üzerine yazar. İçeriği korumak için `Append` kullanılır.
- Dosyaya yazmak için hedef klasörün mevcut olması ve yazma izninin bulunması gerekir.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![Ekran görüntüsü 2026-11-29 210609.png](images/Ekran_grnts_2026-11-29_210609.png)

---

![Ekran görüntüsü 2026-11-29 210937.png](images/Ekran_grnts_2026-11-29_210937.png)

---

![Ekran görüntüsü 2026-11-29 211142.png](images/Ekran_grnts_2026-11-29_211142.png)

---

![Ekran görüntüsü 2026-11-29 211324.png](images/Ekran_grnts_2026-11-29_211324.png)

---

⬅️ [Önceki Ders: Sonuçların Biçimlendirilmesi (Formatting Output)](09-sonuclarin-bicimlendirilmesi.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Comparison Operators (Karşılaştırma Operatörleri)](11-comparison-operators.md) ➡️
