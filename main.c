#include <efi.h>
#include <efilib.h>
#include "log.h"

EFI_STATUS efi_main(EFI_HANDLE ImageHandle, EFI_SYSTEM_TABLE *SystemTable)
{
	set_log_level(LOG_LEVEL_ERROR);
	InitializeLib(ImageHandle, SystemTable);
	log_info(L"aaaa");
	Print(L"Hello, World! This is a UEFI application.\n");
	while (1) {
		asm volatile ("hlt");
	}
	return EFI_SUCCESS;
}
