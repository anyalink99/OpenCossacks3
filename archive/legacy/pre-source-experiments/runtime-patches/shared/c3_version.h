// c3_version.h - runtime check verifying we are injecting into the expected cossacks.exe build.
//
// Addresses in c3_addrs.h are tied to a SPECIFIC game build. If GSC updates
// cossacks.exe, addresses shift and a JMP hook would land mid-instruction ->
// crash or silent corruption. This check reads a few bytes from known
// locations and compares them against recorded signatures; on mismatch, the
// mod refuses to initialize and logs the reason.
//
// Currently supported: the Steam build of Cossacks 3 current at development
// time (see CHANGELOG.md). If a new build appears, add its signatures and
// multi-version dispatch.

#pragma once

#include <stdint.h>
#include <string.h>
#include "c3_addrs.h"
#include "c3_log.h"

namespace c3 {

// Prologue signatures of known functions (up to 8 bytes each). If ALL match
// the runtime bytes, we are running inside the expected build.
struct VersionSignature {
    uintptr_t   addr;
    size_t      bytes_len;
    uint8_t     bytes[8];
};

// Currently supported version (Steam build as of 2026-05-18).
inline const VersionSignature* current_signatures(size_t *out_count) {
    static const VersionSignature sigs[] = {
        // ParserGetIntValueByKeyByHandle (verified live)
        { C3_FN_ParserGetIntValueByKeyByHandle, 7, {0x55,0x8b,0xec,0x53,0x8b,0x5d,0x08} },
        // GetProjectModeInt (will fill on next session if needed)
        // EvaluateCodeThread (will fill on next session if needed)
    };
    *out_count = sizeof(sigs) / sizeof(sigs[0]);
    return sigs;
}

// Returns true if runtime bytes match the known build.
inline bool verify_game_version() {
    size_t n;
    const VersionSignature *sigs = current_signatures(&n);
    for (size_t i = 0; i < n; i++) {
        const uint8_t *actual = (const uint8_t*)sigs[i].addr;
        if (memcmp(actual, sigs[i].bytes, sigs[i].bytes_len) != 0) {
            log_line("[c3_version] mismatch at 0x%p - game build differs from supported.\n"
                     "             Expected: %02x %02x %02x %02x ...\n"
                     "             Got:      %02x %02x %02x %02x ...\n",
                     (void*)sigs[i].addr,
                     sigs[i].bytes[0], sigs[i].bytes[1], sigs[i].bytes[2], sigs[i].bytes[3],
                     actual[0], actual[1], actual[2], actual[3]);
            return false;
        }
    }
    return true;
}

}  // namespace c3
