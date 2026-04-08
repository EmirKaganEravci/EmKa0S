ENTRY(_start)

SECTIONS {
    /* İşletim sistemimizin RAM'de başlayacağı adres (Raporundaki adres) */
    . = 0x01000000;

    /* Kodlarımızın (Text) bulunacağı bölüm */
    .text : ALIGN(4K) {
        *(.text)
    }

    /* Değiştiremeyeceğimiz sabit veriler (Ro-data) */
    .rodata : ALIGN(4K) {
        *(.rodata)
    }

    /* Değişkenlerimiz (Data) */
    .data : ALIGN(4K) {
        *(.data)
    }

    /* İçi boş bırakılmış, sonradan dolacak değişkenler (BSS) */
    .bss : ALIGN(4K) {
        *(COMMON)
        *(.bss)
    }
}