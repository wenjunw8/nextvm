ARCH = x64
GCC_ARCH=x86_64

CROSS_COMPILE =

CC = $(CROSS_COMPILE)gcc
LD = $(CROSS_COMPILE)ld
OBJCOPY = $(CROSS_COMPILE)objcopy

EFI_INC = /usr/include/efi
EFI_LIB = /usr/lib
EFI_CRT0 = $(EFI_LIB)/crt0-efi-$(GCC_ARCH).o
EFI_LDS = $(EFI_LIB)/elf_$(GCC_ARCH)_efi.lds

CFLAGS = -I$(EFI_INC) -I$(EFI_INC)/$(GCC_ARCH) -fpic -ffreestanding -fno-stack-protector \
	 -fno-stack-check -fshort-wchar -mno-red-zone -maccumulate-outgoing-args
LDFLAGS = -nostdlib -shared -Bsymbolic -L$(EFI_LIB) -T $(EFI_LDS) $(EFI_CRT0)
LIBS = -lgnuefi -lefi

SRCS = main.c
OBJS = $(SRCS:.c=.o)

.PHONY: all clean qemu

all: kernelbuild main.efi

kernelbuild:
	make -C kernel CROSS_COMPILE=$(CROSS_COMPILE)

%.efi: %.o
	$(LD) $(LDFLAGS) $< -o $*.elf $(LIBS)
	$(OBJCOPY) -j .text -j .sdata -j .data -j .dynamic -j .dynsym -j .rel -j .rela -j .rel.* -j .rela.* -j .reloc --target efi-app-x86_64 --subsystem=10 $*.elf $@
	@rm -f $*.elf

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

qemu: all image/efi/boot/boot$(ARCH).efi
	qemu-system-$(GCC_ARCH) -bios /usr/share/ovmf/OVMF.fd -drive file=fat:rw:image,format=raw

image/efi/boot/boot$(ARCH).efi: main.efi
	mkdir -p image/efi/boot
	cp -f $< $@

clean:
	rm -f $(OBJS) main.efi
	rm -rf image
	rm -f kernel/kernel.elf kernel/*.o
