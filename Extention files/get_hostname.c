#include <windows.h>

__declspec(dllexport) const char* get_hostname() {
    static char hostname[256];
    DWORD size = sizeof(hostname);
    if (GetComputerNameA(hostname, &size)) {
        return hostname;
    } else {
        return "";
    }
}