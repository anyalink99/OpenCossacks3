// c3_debugtext_bridge.h - atomic replace-by-id for DebugTextWrite.
//
// Problem: stock `DebugTextWrite` (0x6ec710) always CREATES a new entry in
// the DAT_008fa4e0 collection, even if an entry with the same id already
// exists. Plugins that want to update text every frame (HP, DPS, resource
// counts) must call `DebugTextClean(id); DebugTextWrite(id, ...)` - this
// pair is NOT atomic, leaving a window where the render thread observes
// the collection WITHOUT the entry -> single-frame flicker.
//
// Solution: 5-byte JMP hook on DebugTextWrite. Our handler first looks up
// an existing entry via DebugTextIndexByID (0x6ecb20), and if found calls
// DebugTextWriteByIndex (0x6ec8d8) for an in-place update. If not found,
// falls through to the original DebugTextWrite via the trampoline (creates
// a new entry).
//
// In-place update is not atomic across individual field setters, but the
// entry never DISAPPEARS from the collection - the render thread always
// sees the entry in some valid state. Worst case is a partial-update frame
// (old position + new text), which is visually imperceptible.
//
// Once this hook is installed, plugins can simply call:
//   DebugTextWrite('myid', font, txt, x, y, z, ...);
// WITHOUT a preceding DebugTextClean. Same-id calls update the existing
// entry with zero flicker.
//
// Prologue of DebugTextWrite @ 0x6ec710: `55 8b ec 53 56` (5 bytes:
// push ebp; mov ebp,esp; push ebx; push esi). Non-relative -> clean copy
// into the trampoline.

#pragma once

#include <windows.h>
#include <stdint.h>
#include "c3_log.h"
#include "c3_hook.h"

namespace c3 {

static const uintptr_t C3_FN_DebugTextWrite        = 0x006ec710;
static const uintptr_t C3_FN_DebugTextWriteByIndex = 0x006ec8d8;
static const uintptr_t C3_FN_DebugTextIndexByID    = 0x006ecb20;

typedef void (__stdcall *DebugTextWriteFn)(
    const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a,
    int align, int layout);

typedef void (__stdcall *DebugTextWriteByIndexFn)(
    int index,
    const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a,
    int align, int layout);

typedef int (__stdcall *DebugTextIndexByIDFn)(const char *id);

inline DebugTextWriteFn &debugtext_trampoline_ptr() {
    static DebugTextWriteFn g_trampoline = nullptr;
    return g_trampoline;
}

// Native DebugTextIndexByID. Called directly (not hooked).
inline int call_DebugTextIndexByID(const char *id) {
    return ((DebugTextIndexByIDFn)C3_FN_DebugTextIndexByID)(id);
}

// Native DebugTextWriteByIndex. Called directly.
inline void call_DebugTextWriteByIndex(
    int index, const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a, int align, int layout)
{
    ((DebugTextWriteByIndexFn)C3_FN_DebugTextWriteByIndex)(
        index, id, font, text, x, y, z, scale, r, g, b, a, align, layout);
}

// Hook handler - looks up existing entry, updates in place or creates new.
inline void __stdcall _hook_DebugTextWrite(
    const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a,
    int align, int layout)
{
    if (id && id[0] != '\0') {
        int idx = call_DebugTextIndexByID(id);
        if (idx >= 0) {
            // Existing entry - update in place without a disappear window.
            call_DebugTextWriteByIndex(idx, id, font, text,
                                        x, y, z, scale,
                                        r, g, b, a, align, layout);
            return;
        }
    }
    // Otherwise fall through to the original via trampoline (create new).
    DebugTextWriteFn t = debugtext_trampoline_ptr();
    if (t) t(id, font, text, x, y, z, scale, r, g, b, a, align, layout);
}

inline bool ensure_debugtext_bridge_installed() {
    static bool tried = false;
    static bool ok_result = false;
    if (tried) return ok_result;
    tried = true;

    void *target = (void*)C3_FN_DebugTextWrite;
    void *tramp = nullptr;
    bool ok = c3::install_jmp_hook(target, (void*)&_hook_DebugTextWrite,
                                     &tramp, 5);
    if (!ok) {
        c3::log_line("[c3_debugtext_bridge] install failed (target already "
                     "hooked by another DLL or prologue invalid)\n");
        ok_result = false;
        return false;
    }
    debugtext_trampoline_ptr() = (DebugTextWriteFn)tramp;
    c3::log_line("[c3_debugtext_bridge] installed: tramp=0x%p, "
                 "DebugTextWrite is now replace-by-id (no flicker)\n", tramp);
    ok_result = true;
    return true;
}

}  // namespace c3
