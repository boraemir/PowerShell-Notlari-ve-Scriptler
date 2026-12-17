# PowerShell – Cmdlets (Komutlar)

### **📌 Ne?**

- **Cmdlet (Command-let):** PowerShell'de belirli bir işlemi gerçekleştirmek için kullanılan komuttur.
- Genellikle **Fiil-İsim (Verb-Noun)** yapısında yazılır.
- Örneğin `Get-Service` komutunda `Get` işlemi, `Service` ise işlem yapılacak kaynağı belirtir.

### **⚙️ Neden?**

- Windows sistemlerini komutlarla yönetmek ve işlemleri otomatikleştirmek için kullanılır.
- Standart isimlendirme sayesinde komutların görevini anlamak kolaylaşır.

### **💡 Örnekler**

| Cmdlet | Görevi |
| --- | --- |
| `Get-Service` | Windows servislerini listeler. |
| `Set-ADUser` | Active Directory kullanıcı özelliklerini değiştirir. |
| `Get-Mailbox` | Exchange ortamındaki posta kutularını listeler. |
| `Get-Process` | Çalışan işlemleri listeler. |
| `Restart-Service` | Belirtilen servisi yeniden başlatır. |

### **🔑 Terimler**

- **Cmdlet (PowerShell Komutu)**
- **Verb (Fiil):** Yapılacak işlemi belirtir: `Get`, `Set`, `New`, `Remove`.
- **Noun (İsim):** İşlemin uygulanacağı kaynağı belirtir: `Service`, `ADUser`, `Process`.

### **✅ Akılda Tut**

**PowerShell Cmdlet = Fiil + İsim**

Örneğin:

- `Get-Service` → Servisleri getir.
- `New-ADUser` → Active Directory kullanıcısı oluştur.
- `Remove-ADUser` → Active Directory kullanıcısını sil.

**Önemli:** Her cmdlet her bilgisayarda bulunmaz. Örneğin `Set-ADUser` için Active Directory PowerShell modülü, `Get-Mailbox` için uygun Exchange yönetim ortamı gerekir.

---

---

#### **START-TRANSCRIPT KOMUTU**

### **📌 Ne?**

- `Start-Transcript` komutu, PowerShell oturumundaki komutları ve konsol çıktılarını bir metin dosyasına kaydetmeye başlar.

```powershell
Start-Transcript C:\notes.txt
```

- **Start-Transcript:** Oturum kaydını başlatır.
- **C:\notes.txt:** Kayıtların tutulacağı dosyanın konumudur.

### **⚙️ Neden Kullanılır?**

- Çalıştırılan komutları ve çıktılarını kayıt altına almak.
- Hata analizi yapmak ve IT işlemlerini belgelemek.

### **💡 Örnek**

```powershell
Start-Transcript C:\notes.txt
Get-Service
Stop-Transcript
```

- `Get-Service` komutunun çıktısı dosyaya kaydedilir.
- `Stop-Transcript` kayıt işlemini sonlandırır.

**✅ Akılda Tut:** `Start-Transcript` kaydı başlatır, `Stop-Transcript` kaydı bitirir.

![Ekran görüntüsü 2026-11-26 223328.png](images/Ekran_grnts_2026-11-26_223328.png)

![image.png](images/image-1.png)

---

![Ekran görüntüsü 2026-11-26 224036.png](images/Ekran_grnts_2026-11-26_224036.png)

`Get-Service > C:\notes2.txt` komutu, Windows üzerindeki servislerin listesini ve mevcut durumlarını **notes2.txt** adlı dosyaya kaydeder. `>` operatörü, komut çıktısını ekrana yazdırmak yerine belirtilen dosyaya yönlendirir.

![image.png](images/image-2.png)

---

⬅️ [Önceki Ders: PowerShell Console vs PowerShell ISE](01-console-vs-ise.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: Update-Help ve Yardım Sistemi](03-update-help.md) ➡️
