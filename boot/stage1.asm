[BITS 16]       ; Bilgisayar ilk açıldığında 16-bit modundadır, bunu belirtiyoruz
[ORG 0x7C00]    ; BIOS bu kodu RAM'de tam olarak 0x7C00 adresine koyar, adresimiz bu

start:
    ; Önce ortamı bir temizleyelim (Segmentleri sıfırlıyoruz)
    cli             ; Dışarıdan gelen sinyalleri (kesmeleri) kısa süreliğine sağır et
    mov ax, 0
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00  ; Geçici hafızayı (stack) kendi kodumuzun hemen altına koy
    sti             ; Sinyalleri (kesmeleri) tekrar aç

    ; Ekrana yazı yazdırma kısmı
    mov si, boot_msg  ; Yazdıracağımız mesajın başlangıç adresini al

print_loop:
    lodsb           ; Mesajdan tek bir harf al
    or al, al       ; Harf bitti mi (0 mı geldi) diye kontrol et
    jz hang         ; Eğer harf kalmadıysa 'hang' (dur) kısmına atla

    mov ah, 0x0E    ; BIOS'a "Ekrana bir harf yazdıracağım" şifresini veriyoruz
    mov bh, 0       ; Sayfa 0
    int 0x10        ; BIOS'u çağırıp harfi ekrana bas
    jmp print_loop  ; Sonraki harf için döngünün başına dön

hang:
    cli             ; Sistemi durdur
    hlt             ; İşlemciyi uyut (boşa elektrik harcamasın)
    jmp hang        ; Ne olur ne olmaz sonsuz döngüde bekle

; Ekranda yazacak mesajımız (13 ve 10 alt satıra geçmek içindir, 0 cümlenin sonudur)
boot_msg db 'EmKa0S Uyaniyor...', 13, 10, 0  

; --- BOOTLOADER BÜYÜSÜ ---
; Raporunda da bahsettiğin gibi bu dosya TAM 512 bayt olmalı.
; Kalan boşlukları 0 ile dolduruyoruz.
times 510-($-$$) db 0
; Ve en sonuna BIOS'un "Evet, bu bir işletim sistemi" demesi için şu imzayı atıyoruz:
dw 0xAA55