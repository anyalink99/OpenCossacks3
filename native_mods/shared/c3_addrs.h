// c3_addrs.h — canonical адреса нативных функций cossacks.exe.
//
// Single source of truth для всех мод-DLL. Не редактировать вручную —
// обновлять из derived/named_functions.json. ASLR в cossacks.exe
// выключен (DllCharacteristics=0x0000), image base всегда 0x00400000,
// поэтому RVA из Ghidra можно использовать как абсолютные адреса.
//
// При обновлении версии cossacks.exe (если GSC внезапно патчнут) —
// перегенерировать через Ghidra Pass-2 + соответствующие записи здесь.
//
// Источник: derived/named_functions.json в cossacks-deep RE-репо
// (приватный, по причине DMCA на декомпилированный C-код; адреса сами
// по себе публикуемы т.к. RE-derived facts, не code).

#pragma once

// ── Script eval (DWS) ─────────────────────────────────────────────────
// Принимают Delphi AnsiString (8-byte header: refcount + length).
// EvaluateCodeThread дispatches на TDWSScriptEvalThread — thread-safe.
#define C3_FN_EvaluateCode         0x006c4a0c  // procedure(const code: String)
#define C3_FN_EvaluateCodeThread   0x006c4a34  // function (const code: String): Boolean
#define C3_FN_EvaluateFile         0x006c4a20  // function (const filename: String): Boolean
#define C3_FN_EvaluateFileThread   0x006c4a48  // function (const filename: String): Boolean

// ── Game state queries ────────────────────────────────────────────────
#define C3_FN_GetDMScriptRoot      0x00705944  // function: DMScriptRoot* (singleton)
#define C3_FN_GetProjectModeInt    0x006aa420  // function: Integer  (2 = в матче)
#define C3_FN_GetGameTime          0x006ac7f4  // function: Float
#define C3_FN_GetPlayerHandleByIndex 0x006948a0  // function(index: Int): Int (0 = нет)
#define C3_FN_IsLanGame            0x006840a4  // function: Boolean

// ── Parser (config-tree) ──────────────────────────────────────────────
#define C3_FN_ParserGetIntValueByKeyByHandle 0x006eabd4

// ── Game / Lan management ────────────────────────────────────────────
#define C3_FN_LanShutdown          0x006841ec
#define C3_FN_LanTerminateGame     0x00685354
