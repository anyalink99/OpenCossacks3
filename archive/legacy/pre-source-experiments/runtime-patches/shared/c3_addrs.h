// c3_addrs.h - canonical native function addresses in cossacks.exe.
//
// Single source of truth for all mod DLLs. Do not edit by hand - update
// from derived/named_functions.json. ASLR is disabled in cossacks.exe
// (DllCharacteristics=0x0000), image base is always 0x00400000, so RVAs
// from Ghidra can be used directly as absolute addresses.
//
// If cossacks.exe is ever updated (patched by GSC), regenerate via Ghidra
// Pass-2 and update the entries here.
//
// Source: derived/named_functions.json in the cossacks-deep RE repo.

#pragma once

// -- Script eval (DWS) -------------------------------------------------
// Accept Delphi AnsiString (8-byte header: refcount + length).
// EvaluateCodeThread dispatches to TDWSScriptEvalThread (thread-safe).
#define C3_FN_EvaluateCode         0x006c4a0c  // procedure(const code: String)
#define C3_FN_EvaluateCodeThread   0x006c4a34  // function (const code: String): Boolean
#define C3_FN_EvaluateFile         0x006c4a20  // function (const filename: String): Boolean
#define C3_FN_EvaluateFileThread   0x006c4a48  // function (const filename: String): Boolean

// -- Game state queries ------------------------------------------------
#define C3_FN_GetDMScriptRoot      0x00705944  // function: DMScriptRoot* (singleton)
#define C3_FN_GetProjectModeInt    0x006aa420  // function: Integer  (2 = in match)
#define C3_FN_GetGameTime          0x006ac7f4  // function: Float
#define C3_FN_GetPlayerHandleByIndex 0x006948a0  // function(index: Int): Int (0 = none)
#define C3_FN_IsLanGame            0x006840a4  // function: Boolean

// -- Parser (config-tree) ----------------------------------------------
#define C3_FN_ParserGetIntValueByKeyByHandle 0x006eabd4

// -- Game / Lan management ---------------------------------------------
#define C3_FN_LanShutdown          0x006841ec
#define C3_FN_LanTerminateGame     0x00685354
