# PowerShell – WMI ve CIM Teknolojileri

### **🧠 Benzetme**

> Bir IT uzmanının başka bir bilgisayardan sistem bilgisi aldığını düşün. **WMI**, bu bilgilere erişmek için kullanılan Windows yönetim altyapısıdır. **CIM** ise sistem yönetimi verilerinin ortak bir standartta tanımlanmasını sağlar. Aynı bilgilere farklı iletişim yöntemleriyle ulaşılabilir.

## **📌 1. WMI Nedir?**

**WMI (Windows Management Instrumentation)**, Windows işletim sistemindeki donanım, yazılım ve sistem bilgilerini sorgulamamızı ve bazı yönetim işlemlerini gerçekleştirmemizi sağlayan teknolojidir.

WMI ile:

- Bilgisayarın işlemci, RAM ve disk bilgileri öğrenilebilir.
- İşletim sistemi ve BIOS bilgileri sorgulanabilir.
- Windows servisleri ve çalışan işlemler incelenebilir.
- Yerel veya uzak bilgisayarlar yönetilebilir.

**Örnek:**

```powershell
Get-WmiObject -Class Win32_OperatingSystem
```

Windows işletim sisteminin sürüm, ad ve bellek gibi bilgilerini getirir.

## **📌 2. CIM Nedir?**

**CIM (Common Information Model)**, sistemlerin donanım ve yazılım bileşenlerini ortak bir veri modeliyle tanımlayan yönetim standardıdır.

- Farklı sistemlerdeki yönetim bilgilerinin standart biçimde temsil edilmesini sağlar.
- Windows'ta CIM verilerine erişmek için WMI altyapısı kullanılabilir.
- PowerShell'de `Get-CimInstance` komutu bu bilgileri sorgular.

**Örnek:**

```powershell
Get-CimInstance -ClassName Win32_OperatingSystem
```

Bu komut da işletim sistemi bilgilerini getirir.

**Önemli:** CIM, WMI'ın tamamen yerine geçen ayrı bir Windows veritabanı değildir. WMI, CIM standardının Windows üzerindeki uygulamasıdır.

## **⚙️ 3. WMI ve CIM Arasındaki Farklar**

| Özellik | WMI Cmdlet'leri | CIM Cmdlet'leri |
| --- | --- | --- |
| PowerShell komutu | `Get-WmiObject` | `Get-CimInstance` |
| Yaklaşım | Eski | Daha modern |
| Uzak bağlantı | DCOM | Varsayılan WS-Man |
| Yönetim servisi | WMI | WinRM üzerinden WMI |
| CIM Session desteği | Yok | Var |
| PowerShell 7 | `Get-WmiObject` yok | `Get-CimInstance` kullanılabilir |

**Önemli:** CIM komutları gerektiğinde DCOM protokolüyle de çalışabilir. Tablodaki WS-Man farkı, varsayılan uzak bağlantı yöntemini anlatır.

**🔄 4. Hocanın Gösterdiği Mimari Nasıl Çalışıyor?**

![image.png](images/image-28.png)

- **DCOM:** Eski WMI komutlarının uzak Windows sistemleriyle iletişim kurmak için kullandığı teknoloji.
- **WS-Man:** Uzaktan sistem yönetimi için kullanılan iletişim protokolü.
- **WinRM:** Windows üzerinde WS-Man iletişimini sağlayan yönetim hizmeti.
- **WMI Repository:** WMI sınıf tanımları ve bazı yönetim bilgilerinin tutulduğu depo.

**Not:** `Get-CimInstance` yerel bilgisayarda çalıştırıldığında WinRM bağlantısı gerektirmez. Şema özellikle uzak bağlantı mantığını gösterir

## **💡 5. IT Support / Specialist İçin Örnekler**

### **Örnek 1 – Bilgisayarın BIOS bilgilerini öğrenme**

Eski WMI yöntemi:

```powershell
Get-WmiObject -Class Win32_BIOS
```

Modern CIM yöntemi:

```powershell
Get-CimInstance -ClassName Win32_BIOS
```

Her iki komut da BIOS bilgilerini sorgular.

### **Örnek 2 – Uzak File Server'ın işletim sistemini öğrenme**

Senin laboratuvarındaki `FILESERVER01` üzerinden örnek:

```powershell
Get-CimInstance -ClassName Win32_OperatingSystem -ComputerName FILESERVER01 |
Select-Object CSName, Caption, Version
```

Sunucunun bilgisayar adını, işletim sistemini ve sürümünü getirir.

**Gereksinim:** Hedefte WinRM bağlantısı yapılandırılmış olmalı, güvenlik duvarı izin vermeli ve hesabın yeterli yetkisi bulunmalıdır.

### **Örnek 3 – Disklerin boş alanlarını görüntüleme**

```powershell
Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID, Size, FreeSpace
```

Bilgisayardaki yerel sabit disklerin toplam ve boş alan bilgilerini getirir.

## **⚠️ 6. IT Support İçin Önemli Bilgiler**

| Kavram | Bilmen gereken |
| --- | --- |
| WMI | Windows sistem yönetimi altyapısıdır. |
| CIM | Yönetim verilerinin ortak standardıdır. |
| WinRM | Uzaktan yönetim bağlantılarını sağlar. |
| DCOM | Eski WMI uzak bağlantı yöntemidir. |
| TCP 5985 | WinRM HTTP bağlantısının varsayılan portu |
| TCP 5986 | WinRM HTTPS bağlantısının varsayılan portu |

Uzak sistemde WinRM bağlantısını kontrol etmek için:

```powershell
Test-WSMan -ComputerName FILESERVER01
```

Bu komut WinRM servisinin yanıtını test eder; CIM sorgusu yapma yetkisini tek başına doğrulamaz.

---

⬅️ [Önceki Ders: Bilgisayarı Domain'e Dahil Etme (Add-Computer)](20-domain-join-add-computer.md) | 🏠 [Ana Sayfa](../README.md) | [Sonraki Ders: PowerShell Remoting Yapılandırması](22-remoting.md) ➡️
