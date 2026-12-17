# PowerShell – Sıralama ve Seçme İşlemleri (Select & Sort)

### **🧠 Benzetme**

> Bir Excel tablosunda yalnızca istediğin sütunları göstermek **Select**, verileri A'dan Z'ye veya küçükten büyüğe sıralamak ise **Sort** işlemidir.

### **📌 Ne?**

PowerShell'de komut çıktılarındaki verileri düzenlemek için iki önemli cmdlet kullanılır:

- **Select-Object (Seçme):** Nesnelerin istediğimiz özelliklerini veya belirli sayıdaki öğelerini seçer.
- **Sort-Object (Sıralama):** Nesneleri belirli bir özelliğe göre artan veya azalan şekilde sıralar.

### **⚙️ 1. Select-Object (Seçme)**

Komut çıktısında yalnızca ihtiyacımız olan bilgileri görüntülemek için kullanılır.

```powershell
Get-Service | Select-Object Name, Status
```

Servislerin yalnızca **Name** ve **Status** bilgilerini gösterir.

```powershell
Get-Service | Select-Object -First 5
```

İlk 5 servisi getirir.

```powershell
Get-Service | Select-Object -Last 5
```

Son 5 servisi getirir.

### **⚙️ 2. Sort-Object (Sıralama)**

Verileri belirli bir özelliğe göre sıralamak için kullanılır.

```powershell
Get-Service | Sort-Object Name
```

Servisleri isimlerine göre A'dan Z'ye sıralar.

```powershell
Get-Service | Sort-Object Name -Descending
```

Servisleri Z'den A'ya sıralar.

```powershell
Get-Process | Sort-Object CPU -Descending
```

İşlemleri kullandıkları toplam işlemci süresine göre büyükten küçüğe sıralar.

### **💡 Select ve Sort Birlikte Kullanımı**

```powershell
Get-Service | Sort-Object Name | Select-Object -First 5 Name, Status
```

Bu komut sırasıyla:

1. `Get-Service` → Servisleri getirir.
2. `Sort-Object Name` → İsimlerine göre sıralar.
3. `Select-Object -First 5 Name, Status` → İlk 5 servisin adını ve durumunu gösterir.

### **⚠️ Kritik Bilgiler**

- `Select` → `Select-Object` komutunun kısa adıdır.
- `Sort` → `Sort-Object` komutunun kısa adıdır.
- `Sort-Object` varsayılan olarak artan sıralama yapar.
- `Select-Object` yalnızca istenilen özellikleri gösterebilir; nesnenin orijinal verilerini değiştirmez.

---

---

#### **SANAL ORTAMDA ÖRNEK ÇALIŞMALAR**

![image.png](images/image-9.png)

---

![image.png](images/image-10.png)

---

![image.png](images/image-11.png)

---

![image.png](images/image-12.png)

---

![image.png](images/image-13.png)

---

⬅️ [Önceki Ders: Get-Member](07-get-member.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Sonuçların Biçimlendirilmesi (Formatting Output)](09-sonuclarin-bicimlendirilmesi.md) ➡️
