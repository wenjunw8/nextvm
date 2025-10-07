void kernelEntry(void) {
    while (1) {
        __asm__ volatile("hlt");
    }
}
