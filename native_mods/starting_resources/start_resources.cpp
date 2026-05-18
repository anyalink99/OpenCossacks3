// start_resources.cpp — Phase 2 mod: 10× стартовые ресурсы (PARTIAL).
//
// ⚠ Этот мод НЕ работает для random maps. Объяснение ниже.
//
// Хукаем `ParserGetIntValueByKeyByHandle(parser, key)` по абсолютному
// адресу 0x006eabd4 (ASLR off, см. findings/meta/engine_overview.md §1).
//
// Замысел был: скрипт `common.inc/dogenerate.inc` зовёт эту нативу с
// ключами 'food'/'wood'/'stone'/'gold'/'iron'/'coal' для чтения
// `addresources` блока стартовых настроек. Если перехватить и умножить
// результат на 10, игроку выдадут 10× стартовых ресурсов.
//
// Реальность:
// - Хук успешно ставится, байты верифицируются (jmp в hook_fn, trampoline
//   с копированным прологом 7 байт + jmp_back).
// - DLL грузится в УЖЕ работающий cossacks.exe через native_mods/
//   hello_inject/attach.py (CreateProcess не подходит — Steam-mutex
//   убивает stub-процесс, фокус возвращается к старому окну, и DLL
//   попадает в умирающий stub а не в живую игру).
// - Hook НЕ срабатывает в random maps, потому что random maps идут
//   через `common.inc/initmapgen.inc`, который раздаёт ресурсы
//   литералом 5000 в bytecode:
//
//       case gMap.settings.gen.resourcestart of
//          2: begin
//             _res_SetResToPlayerByIndex(i, j, 5000);
//             ...
//
//   `_res_SetResToPlayerByIndex` — Pascal-скрипт-процедура (не native),
//   а 5000 — bytecode-литерал. Native-функция `ParserGetIntValueByKeyByHandle`
//   на этом пути НЕ зовётся. То есть весь native-уровневый хук
//   принципиально не на правильном пути для random maps.
//
// Чтобы реально модифицировать стартовые ресурсы random map нужно
// либо (а) патчить bytecode-литерал 5000 в DWS constants pool в
// памяти после компиляции, либо (б) использовать DWS Eval API чтобы
// запустить кастомный скрипт после game-start, либо (в) хукнуть
// другую нативу, которая зовётся при настройке random map и через
// которую можно влиять на ресурсы. Все три — отдельная сессия RE.
//
// Для scenarios с addresources блоком (которые проходят через
// dogenerate.inc) хук ДОЛЖЕН срабатывать — это не валидировано
// эмпирически.

#include <windows.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <process.h>

// ── Константы ───────────────────────────────────────────────────────
static const uintptr_t TARGET_ADDR = 0x006eabd4;
static const size_t    PROLOGUE_SIZE = 7;
static const int       RESOURCE_MULT = 10;
static const char*     LOG_PATH = "C:\\Temp\\cossacks_inject.log";

typedef int (__stdcall *ParserGetIntFn)(int aparser, const char *akey);

static ParserGetIntFn   g_orig_trampoline = nullptr;
static volatile LONG    g_call_count = 0;

// ── Логирование ─────────────────────────────────────────────────────
static void log_line(const char *fmt, ...) {
    FILE *fp = nullptr;
    if (fopen_s(&fp, LOG_PATH, "a") != 0 || !fp) return;
    va_list ap;
    va_start(ap, fmt);
    vfprintf(fp, fmt, ap);
    va_end(ap);
    fclose(fp);
}

// ── Хук ────────────────────────────────────────────────────────────
static bool is_resource_key(const char *key) {
    if (!key) return false;
    return strcmp(key, "food")  == 0
        || strcmp(key, "wood")  == 0
        || strcmp(key, "stone") == 0
        || strcmp(key, "gold")  == 0
        || strcmp(key, "iron")  == 0
        || strcmp(key, "coal")  == 0;
}

static int __stdcall hook_ParserGetInt(int aparser, const char *akey) {
    InterlockedIncrement(&g_call_count);
    int orig = g_orig_trampoline(aparser, akey);
    if (is_resource_key(akey)) {
        int modified = orig * RESOURCE_MULT;
        log_line("[hook] RESOURCE key='%s' orig=%d -> %d\n",
                 akey, orig, modified);
        return modified;
    }
    return orig;
}

// ── Установка хука ──────────────────────────────────────────────────
//
// 1. Trampoline: 7 байт скопированного пролога + 5-байтный jmp обратно
//    на (target+7). Аллоцируется в RWX-памяти.
// 2. Target patch: 5-байтный relative jmp в hook_ParserGetInt + 2 nop'а
//    чтобы полностью перекрыть инструкцию `mov ebx, [ebp+8]`.
// 3. FlushInstructionCache на обоих регионах — обязательно после
//    самомодификации кода (i-cache vs d-cache coherency).

static bool install_hook() {
    uint8_t *target = (uint8_t*)TARGET_ADDR;

    static const uint8_t expected[PROLOGUE_SIZE] =
        { 0x55, 0x8b, 0xec, 0x53, 0x8b, 0x5d, 0x08 };
    if (memcmp(target, expected, PROLOGUE_SIZE) != 0) {
        log_line("[hook] PROLOGUE MISMATCH at 0x%p\n", (void*)target);
        return false;
    }

    const size_t TRAMP_SIZE = PROLOGUE_SIZE + 5;
    uint8_t *tramp = (uint8_t*)VirtualAlloc(
        nullptr, TRAMP_SIZE,
        MEM_COMMIT | MEM_RESERVE,
        PAGE_EXECUTE_READWRITE
    );
    if (!tramp) {
        log_line("[hook] VirtualAlloc failed: %lu\n", GetLastError());
        return false;
    }

    memcpy(tramp, target, PROLOGUE_SIZE);
    int32_t jmp_back =
        (int32_t)((uintptr_t)(target + PROLOGUE_SIZE)
                - (uintptr_t)(tramp  + PROLOGUE_SIZE + 5));
    tramp[PROLOGUE_SIZE] = 0xe9;
    *(int32_t*)(tramp + PROLOGUE_SIZE + 1) = jmp_back;
    g_orig_trampoline = (ParserGetIntFn)tramp;

    DWORD old_prot;
    if (!VirtualProtect(target, PROLOGUE_SIZE, PAGE_EXECUTE_READWRITE, &old_prot)) {
        log_line("[hook] VirtualProtect failed: %lu\n", GetLastError());
        return false;
    }
    int32_t jmp_to_hook =
        (int32_t)((uintptr_t)&hook_ParserGetInt - (uintptr_t)target - 5);
    target[0] = 0xe9;
    *(int32_t*)(target + 1) = jmp_to_hook;
    target[5] = 0x90;
    target[6] = 0x90;
    VirtualProtect(target, PROLOGUE_SIZE, old_prot, &old_prot);

    FlushInstructionCache(GetCurrentProcess(), target, PROLOGUE_SIZE);
    FlushInstructionCache(GetCurrentProcess(), tramp,  TRAMP_SIZE);

    log_line("[hook] Installed target=0x%p tramp=0x%p mult=%dx hook_fn=0x%p\n",
             (void*)target, (void*)tramp, RESOURCE_MULT,
             (void*)&hook_ParserGetInt);
    return true;
}

// ── DllMain ────────────────────────────────────────────────────────
BOOL APIENTRY DllMain(HMODULE hModule, DWORD reason, LPVOID /*reserved*/) {
    if (reason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);

        time_t now = time(nullptr);
        struct tm tm_now;
        localtime_s(&tm_now, &now);
        char timebuf[64];
        strftime(timebuf, sizeof(timebuf), "%Y-%m-%d %H:%M:%S", &tm_now);

        log_line("\n[%s] starting_resources.dll PROCESS_ATTACH pid=%lu\n",
                 timebuf, GetCurrentProcessId());
        install_hook();
    }
    return TRUE;
}
