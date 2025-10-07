#include <efi.h>
#include <efilib.h>

// 日志级别枚举
typedef enum {
    LOG_LEVEL_DEBUG = 0,
    LOG_LEVEL_INFO  = 1,
    LOG_LEVEL_WARN  = 2,
    LOG_LEVEL_ERROR = 3,
    LOG_LEVEL_FATAL = 4
} LogLevel;

// 全局日志级别配置
extern UINTN g_log_level;

#define LOG(level, prefix, format, ...) \
    do { \
        if (level >= g_log_level) { \
            Print(L"[" prefix L"] " format L"\r\n", ##__VA_ARGS__); \
        } \
    } while(0)

// 具体日志级别宏
#define log_debug(format, ...)   LOG(LOG_LEVEL_DEBUG, L"DEBUG", format, ##__VA_ARGS__)
#define log_info(format, ...)    LOG(LOG_LEVEL_INFO,  L"INFO",  format, ##__VA_ARGS__)
#define log_warn(format, ...)    LOG(LOG_LEVEL_WARN,  L"WARN",  format, ##__VA_ARGS__)
#define log_error(format, ...)   LOG(LOG_LEVEL_ERROR, L"ERROR", format, ##__VA_ARGS__)
#define log_fatal(format, ...)   LOG(LOG_LEVEL_FATAL, L"FATAL", format, ##__VA_ARGS__)

// 设置日志级别
#define set_log_level(level) (g_log_level = level)
