// c3_version.h — runtime-проверка что мы инжектимся в правильный билд cossacks.exe.
//
// Адреса в c3_addrs.h привязаны к КОНКРЕТНОМУ билду игры. Если GSC
// обновит cossacks.exe, адреса сдвинутся и наш JMP-хук попадёт в
// середину чужой инструкции → crash или silent corruption. Эта проверка
// читает несколько байт из ожидаемых locations и сравнивает с
// заранее известными сигнатурами; если расходится — мод отказывается
// инициализироваться и пишет в лог.
//
// Текущая поддержка — Steam-build cossacks 3 актуальный на момент
// разработки (см. CHANGELOG.md). При появлении нового билда — добавить
// новые сигнатуры и multi-version dispatch.

#pragma once

#include <stdint.h>
#include <string.h>
#include "c3_addrs.h"
#include "c3_log.h"

namespace c3 {

// Прологна-сигнатуры известных функций (по 8 байт). Если ВСЕ совпали
// с runtime-байтами — мы в правильной версии.
struct VersionSignature {
    uintptr_t   addr;
    size_t      bytes_len;
    uint8_t     bytes[8];
};

// Текущая supported-версия (Steam build по состоянию на 2026-05-18).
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

// Возвращает true если runtime-байты совпадают с известной версией.
inline bool verify_game_version() {
    size_t n;
    const VersionSignature *sigs = current_signatures(&n);
    for (size_t i = 0; i < n; i++) {
        const uint8_t *actual = (const uint8_t*)sigs[i].addr;
        if (memcmp(actual, sigs[i].bytes, sigs[i].bytes_len) != 0) {
            log_line("[c3_version] mismatch at 0x%p — game build differs from supported.\n"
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
