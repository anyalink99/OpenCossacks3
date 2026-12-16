#pragma once

#include <cstdint>

namespace MultipleInstancesFix {

constexpr uintptr_t kPatchRva = 0x004F1A9B;
constexpr uint8_t kExpectedBytes[2] = {0x75, 0x3C};
constexpr uint8_t kReplacementBytes[2] = {0xEB, 0x3C};

// Called during DLL_PROCESS_ATTACH so the startup branch is patched before
// the game's entry point can check its named mutex.
void Start();

// Exposed for the signature test. The caller supplies the loaded EXE image.
bool Install(uintptr_t exeBase, uint32_t imageSize);

} // namespace MultipleInstancesFix
