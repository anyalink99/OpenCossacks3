#define WIN32_LEAN_AND_MEAN
#include <Windows.h>

#include <cstdint>
#include <cstring>

#include "../d3d9/fixes/multiple_instances_fix.h"

static_assert(MultipleInstancesFix::kPatchRva == 0x004F1A9B);
static_assert(0x00400000 + MultipleInstancesFix::kPatchRva == 0x008F1A9B);
static_assert(0x008F1A9B + 2 + 0x3C == 0x008F1AD9);

int main()
{
    using namespace MultipleInstancesFix;
    if (sizeof(kExpectedBytes) != 2 || kExpectedBytes[0] != 0x75 ||
        kExpectedBytes[1] != 0x3C || sizeof(kReplacementBytes) != 2 ||
        kReplacementBytes[0] != 0xEB || kReplacementBytes[1] != 0x3C)
        return 1;

    constexpr uint32_t imageSize = static_cast<uint32_t>(kPatchRva + 4);
    auto* const image = static_cast<uint8_t*>(VirtualAlloc(
        nullptr, imageSize, MEM_RESERVE | MEM_COMMIT, PAGE_EXECUTE_READWRITE));
    if (!image)
        return 2;
    auto* const site = image + kPatchRva;
    site[-1] = 0xA5;
    site[0] = 0x74; // wrong opcode: installation must fail without writing
    site[1] = 0x3C;
    site[2] = 0x5A;

    int result = 0;
    if (Install(reinterpret_cast<uintptr_t>(image), imageSize - 3) ||
        Install(reinterpret_cast<uintptr_t>(image), imageSize) ||
        site[-1] != 0xA5 || site[0] != 0x74 || site[1] != 0x3C ||
        site[2] != 0x5A) {
        result = 3;
    } else {
        memcpy(site, kExpectedBytes, sizeof(kExpectedBytes));
        if (!Install(reinterpret_cast<uintptr_t>(image), imageSize) ||
            memcmp(site, kReplacementBytes, sizeof(kReplacementBytes)) != 0 ||
            site[-1] != 0xA5 || site[2] != 0x5A)
            result = 4;
    }
    VirtualFree(image, 0, MEM_RELEASE);
    return result;
}
