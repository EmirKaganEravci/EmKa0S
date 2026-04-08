# EmKaOS 
**Monolitik Çekirdekli Öğrenci İşletim Sistemi (v0.1.0 bare-metal)**

Bu proje, x86_32 mimarisi üzerinde sıfırdan geliştirilmiş bir işletim sistemi çekirdeğidir. Kastamonu Üniversitesi İşletim Sistemleri Tasarımı dersi kapsamında geliştirilmeye başlanmıştır. Hiçbir hazır işletim sistemi (Windows/Linux) bağımlılığı olmadan doğrudan donanım (bare-metal) üzerinde çalışır.

## 🚀 Özellikler (v0.1.0)
* **Özel Bootloader:** BIOS üzerinden doğrudan RAM'e yükleme (512-byte limitli stage1).
* **32-bit Korumalı Mod:** C çekirdeğine güvenli geçiş.
* **VGA Ekran Sürücüsü:** Ekran belleğine (0xB8000) doğrudan müdahale ve renklendirme.
* **Klavye Sürücüsü:** Donanım portlarından (0x60, 0x64) kesinti okuma ve komut yorumlama.
* **IDT (Interrupt Descriptor Table):** İşlemci hata yönetimi ve "Sıfıra Bölme" gibi kritik istisnaları yakalama.
* **İnteraktif Shell:** Kullanıcıdan komut alan temel komut satırı arayüzü.

## 🛠️ Nasıl Derlenir ve Çalıştırılır?
Gerekli araçlar: `nasm`, `i686-elf-gcc`, `qemu-system-i386` ve `make`.

Projeyi derlemek ve QEMU üzerinde başlatmak için terminalde:
1. `make all` (Gelecek güncellemelerde eklenecek)
2. `qemu-system-i386 -kernel EmKaOS.bin`