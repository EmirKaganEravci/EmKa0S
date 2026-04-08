extern void ekran_temizle();
extern void ekrana_yaz(const char *mesaj, int satir);
extern void klavye_dinle();
extern void idt_kur();

void kernel_main() {
    ekran_temizle();
    
    idt_kur(); // Sigortaları aktif et
    
    ekrana_yaz("EmKaOS Cekirdegine Hos Geldiniz!", 0);
    ekrana_yaz("Ekran surucusu (VGA) basariyla yuklendi.", 2);
    ekrana_yaz("Klavye aktif. Bir seyler yazabilirsin!", 4);
    
    ekrana_yaz("EmKaOS> ", 6);

    klavye_dinle();
}