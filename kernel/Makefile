CC = $(CROSS_COMPILE)gcc
LD = $(CROSS_COMPILE)ld

CFLAGS = -ffreestanding -fno-builtin -nostdlib -mcmodel=large
CFLAGS += -mno-red-zone -fno-pic -fno-pie -O0 -g
LDFLAGS = -error-limit=0 --entry kernelEntry -z stack-size=16777216 -znow -m elf_x86_64 -static 

TARGET=kernel.elf
SRCS=main.c
OBJS=$(SRCS:.c=.o)

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS) linker.ld
	$(LD) $(LDFLAGS) $(OBJS) -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)