// c3_debugtext_bridge.h — атомарный replace-by-id для DebugTextWrite.
//
// Проблема: стоковый `DebugTextWrite` (0x6ec710) всегда СОЗДАЁТ новую
// entry в DAT_008fa4e0 collection, даже если entry с таким id уже есть.
// Плагины, желающие per-frame обновлять text (HP, DPS, resource counts),
// вынуждены делать `DebugTextClean(id); DebugTextWrite(id, ...)` —
// pair НЕ атомарный, между call'ами есть окно когда render-thread
// видит коллекцию БЕЗ нужного entry → одиночный flicker-frame.
//
// Решение: 5-байтный JMP-хук на DebugTextWrite. Наш handler сначала
// ищет existing entry через DebugTextIndexByID (0x6ecb20), и если
// найден — вызывает DebugTextWriteByIndex (0x6ec8d8) для in-place update.
// Если не найден — fallthrough к оригинальной DebugTextWrite через
// trampoline (создаёт новую entry).
//
// In-place update не атомарен на уровне отдельных field-setters, но
// entry никогда не ИСЧЕЗАЕТ из коллекции — render-thread всегда видит
// entry в каком-то состоянии. Худший случай — partial-update frame
// (старая позиция + новый текст), визуально незаметно.
//
// После установки этого хука плагины могут писать:
//   DebugTextWrite('myid', font, txt, x, y, z, ...);
// БЕЗ предварительного DebugTextClean. Same-id calls обновляют
// existing entry. Никакого flicker'а.
//
// Прологна DebugTextWrite @ 0x6ec710: `55 8b ec 53 56` (5 байт,
// push ebp; mov ebp,esp; push ebx; push esi). Non-relative → clean
// copy в trampoline.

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

// Нативный DebugTextIndexByID. Используем напрямую — не хукнут.
inline int call_DebugTextIndexByID(const char *id) {
    return ((DebugTextIndexByIDFn)C3_FN_DebugTextIndexByID)(id);
}

// Нативный DebugTextWriteByIndex. Используем напрямую.
inline void call_DebugTextWriteByIndex(
    int index, const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a, int align, int layout)
{
    ((DebugTextWriteByIndexFn)C3_FN_DebugTextWriteByIndex)(
        index, id, font, text, x, y, z, scale, r, g, b, a, align, layout);
}

// Hook handler — ищет existing entry, обновляет или создаёт.
inline void __stdcall _hook_DebugTextWrite(
    const char *id, const char *font, const char *text,
    float x, float y, float z, float scale,
    float r, float g, float b, float a,
    int align, int layout)
{
    if (id && id[0] != '\0') {
        int idx = call_DebugTextIndexByID(id);
        if (idx >= 0) {
            // Existing entry — update in-place, без window-of-disappear.
            call_DebugTextWriteByIndex(idx, id, font, text,
                                        x, y, z, scale,
                                        r, g, b, a, align, layout);
            return;
        }
    }
    // Иначе fallthrough к оригиналу через trampoline (создать новую).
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
        c3::log_line("[c3_debugtext_bridge] install failed (target уже "
                     "захукан другой DLL или prologue невалиден)\n");
        ok_result = false;
        return false;
    }
    debugtext_trampoline_ptr() = (DebugTextWriteFn)tramp;
    c3::log_line("[c3_debugtext_bridge] installed: tramp=0x%p, "
                 "DebugTextWrite теперь replace-by-id (no flicker)\n", tramp);
    ok_result = true;
    return true;
}

}  // namespace c3
