# Hangi derleyicileri kullanacağımızı seçiyoruz
CC = i686-elf-gcc
AS = nasm

# Derleyiciye vereceğimiz "işletim sistemi yapıyorum, dışarıdan yardım alma" kuralları
CFLAGS = -std=gnu99 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -T linker.ld -ffreestanding -O2 -nostdlib

# Şu an kodumuz olmadığı için aşçıya "bekle" diyoruz
all:
	@echo "Aletler hazir ama henuz pisecek kod yok! Once kodlari yazacagiz."