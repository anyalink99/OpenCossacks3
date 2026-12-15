# Cossacks 3 Script VM & x64 JIT Deep Audit

**Target:** `x86_64-win64` (FPC 3.2.2 `-Px86_64 -Twin64 -Mdelphi`, per `tools/build_win64.py`)  
**Audited Scope:** `src/framework/x64_*.pas`, `src/framework/ds*.pas`, `src/game/XDMScript.pas`, `src/game/XDScript*.pas`, and host-to-script call sites (`XStateMachine.pas`, `XAIRegion.pas`, `XFOWRender.pas`, `XPlayer.pas`, `XProperty.pas`).

---

## Executive Summary

1. **The `x64_*.pas` backend is NOT x86-64.** Despite the `x64_` unit prefix and stubbed REX/64-bit register enums, it is a **100% IA-32 (x86-32) + legacy x87 FPU** assembler emitting 32-bit `stdcall` code. Running its output in 64-bit Windows long mode crashes on the **second instruction of every compiled function** (`mov ebp, esp` without REX.W zero-extends `ESP` into `RBP`, destroying bits 32..63 of the stack pointer).
2. **ABI mismatch in both directions:**
   - **Host -> Script:** `InvokeScriptStdCallWin64` (`src/game/XDMScript.pas:494-526`) invokes script entry points using the Win64 ABI (`RCX, RDX, R8, R9` + 32-byte shadow space, caller-cleanup), while `x64_Linker.pas:283-336` still compiles scripts with IA-32 `stdcall` (all arguments on stack at `[EBP+8]`, callee-cleanup `ret N`).
   - **Script -> Host:** All **4,854** registered `XDScript*.pas` callbacks + 18 `dsTypeString.pas` helpers + 6 runtime/debugger hooks are compiled by FPC Win64 as `stdcall` (= **Microsoft x64 fastcall**), expecting `RCX/XMM0..R9/XMM3`, hidden `^AnsiString` result in `RCX` (slot 0), `Single` return in `XMM0`, 32-byte shadow space, 16-byte aligned `RSP`, and caller-cleanup `RET`. Meanwhile `x64_Command.pas` pushes 32-bit stack args, calls via 32-bit relative `call rel32` (breaks > ±2 GB), and reads floats from x87 `ST(0)`.
3. **Executable memory is dangerously allocated on the RTL heap:** `dsBase.pas` never calls `VirtualAlloc`. It allocates JIT buffers via `ReallocMem` (`dsBase.pas:458`) and flips entire shared RTL heap pages to `PAGE_EXECUTE_READWRITE` via `VirtualProtect` (`dsBase.pas:393`), with `FlushInstructionCache` called in the **wrong order** (before `VirtualProtect`) and **zero** Win64 SEH unwind registration (`RtlAddFunctionTable`).
4. **Two distinct 64-bit pointer crises exist:**
   - **Internal VM pointer mismatch:** `BuiltInOrignTypePointer` is hardcoded to **4 bytes** (`dsBase.pas:2161`) while `TDSTypeString` is already **8 bytes** on `CPUX86_64` (`dsTypeString.pas:176,302`), breaking `AddRule_Push`, `AddRule_Clear`, `SetupMemory`, and `ADD_POINTEROF`.
   - **The 32-bit Object Handle Crisis:** Every `.script` file and all 4,854 `XDScript*.pas` callbacks pass engine `TObject` / `TStream` / `TOSWBaseGuiControl` pointers as 32-bit `Integer` handles (e.g., `Result := PtrInt(Obj)` into `Integer` return, then `TXGameObject(Handle)` in `XDMScript.pas:907-1258`). On 64-bit Windows with ASLR, heap objects live above 4 GB, so raw pointer truncation causes instant Access Violations even with a perfect Win64 JIT.
5. **Recommended path:**
   - **Phase 0:** Introduce a 32-bit `TScriptHandleTable` for `Integer` object handles + fix `BuiltInOrignTypePointer = SizeOf(Pointer)` and `TDSConstant` 64-bit pointer storage.
   - **Phase 1 (Immediate playable Win64):** Implement a **Portable Bytecode VM** behind `TDSCompiler`'s clean IR boundary (`dsCompiler.pas`) + a **~30-line static Win64 FFI trampoline** (`InvokeWin64HostCallback`) that invokes all 4,854 `XDScript*` callbacks natively with zero JIT codegen, zero DEP/CFG/W^X risk, and full Win64 SEH safety.
   - **Phase 2 (Performance):** Upgrade `x64_*.pas` + `dsBase.pas` to a true **Win64 x86-64 + SSE2 JIT** using `VirtualAlloc` (`RW -> RX`), `RtlAddFunctionTable`, `mov rax, imm64; call rax`, and Win64 ABI marshaling.

---

## Architecture Overview

```
.script source
  │
  ▼
TDSPasTokenizer (dsPasTokenizer.pas)
  │
  ▼
TDSManager.CompileCode / PARSE_* (dsManager.pas)
  │   calls ~35 high-level semantic methods (ADD_MOVE, ADD_ADD, BeginCall/PassCallArg/EndCall, ...)
  ▼
TDSCompiler (dsCompiler.pas)
  │   emits AddRule_* commands into TX64_LinkerProg (TX64_Commands)
  │   runs PrecessVariables() to inject zero-init, ctors, and scope/exit/jump dtors
  ▼
TX64_Linker.DoLink (x64_Linker.pas)
  │   1. DoPrepare()      -> EditClose()
  │   2. DoGenerate()     -> wraps each TDSProgram with prologue/epilogue into TX64_InstrStream
  │   3. DoStackInit()    -> assigns EBP-relative offsets to locals & args
  │   4. ReleaseStream()  -> ProcessVariables() -> ProcessCommand() -> Pack() (32-bit relocs)
  ▼
TDSTypeCompileBase.SetCodePointer (dsBase.pas:914)
  │   VirtualProtect(Buffer, Size, PAGE_EXECUTE_READWRITE) on ReallocMem buffer
  ▼
Execution:
  • Host -> Script: TDSProgram.Evaluate, CallScriptMethod, CallScriptProc, CallScriptProcArg, TXSerialProcInfo.CallProc
  • Script -> Host: 4,854 XDScript*.pas stdcall callbacks + 18 dsTypeString helpers + 6 runtime/debug helpers
```

---

## 1. ISA Audit: What `x64_*.pas` Actually Emits Today

**Verdict:** `x64_*.pas` is **100% pure IA-32 (x86-32) + legacy x87 FPU**. The original author created 64-bit enum placeholders (`x64Pref_RexW..B`, `x64size_64`, `RAX..R15`, `XMM8..XMM15`) in the header units, then never wired a single one into the instruction library, encoder, or code generator.

### 1.1 Exact Evidence by File

| File & Lines | What Exists Today | 64-bit / REX Status |
|---|---|---|
| `src/framework/x64_Prefixes.pas:6-10` | Defines `x64Pref_RexW, x64Pref_RexR, x64Pref_RexX, x64Pref_RexB` in `TX64_Prefix`. | **Dead enum values** — never set by `x64_Library`, never emitted by `x64_InstrStream`. |
| `src/framework/x64_Registers.pas:8-67` | Defines `TX64_RegisterCode` (`Code0..Code7`, 3 bits only) and string tables for `RAX..RDI`, `R8..R15`, `XMM8..XMM15`. | `TX64_Register` has **no extended-register bit** (cannot represent `R8..R15` or `XMM8..XMM15`!). |
| `src/framework/x64_Immediate.pas:8-16,104-107` | `TX64_Immediate = packed object Bytes: array[0..3] of Byte;`. `SetSignedValue(Value: PtrInt)` executes `PInteger(@Bytes[0])^ := Integer(Value);`. | **Strictly 32-bit.** Silently truncates 64-bit addresses/immediates to low 32 bits. |
| `src/framework/x64_Instruction.pas:8-27` | `TX64_InstrContent` stops at `x64ic_Displacement32` and `x64ic_Immediate32`. | **No `x64ic_Immediate64` or REX byte field.** |
| `src/framework/x64_Tokenizer.pas:171-336` | Recognizes `eax..edi`, `ax..di`, `al..bh`, `gr_8/16/32/64`, `m_8/16/32/64`, `c_8/16/32/64`, `st0..st7`, `xmm0..xmm7`. | No `rax..rdi`, no `r8..r15`, no `xmm8..xmm15`. Also line 80 has a typo (`Index + 2` instead of `Index + 3` for `xmmN`), and line 403 has a broken `_128` parser (`Text[Index+1]='1' and Text[Index+1]='2' and Text[Index+1]='8'`). |
| `src/framework/x64_Library.pas:190-201` | `TX64_Mnemonic.Setup` parses `prefix:` ONLY for `'prAddress'` (`$67`) and `'prOperand'` (`$66`). | **Cannot parse any REX prefix** or SSE mandatory prefix (`$F2`, `$F3`, `$66` before `$0F`). |
| `src/framework/x64_Library.pas:310-747` | Registers all instruction encodings: `mov.s`, `mov.u`, `nop`, `push`, `pop`, `lea`, `i.add`, `i.sub`, `i.mul.u/s`, `i.div.u/s`, `i.extend.s`, `int3`, `ret`, `call`, `jmp`, `cmp`, `sahf`, `je..ja`, `not`, `and`, `or`, `xor`, `shl.*`, `shr.*`, and 26 x87 `f.*` mnemonics. | **Zero valid 64-bit integer encodings** (only `not` lines 529–530 declare `gr_64`/`m_64` with opcode `$F7 /2` and **no REX.W**, which decodes as 32-bit `not`!). **Zero SSE/XMM instructions.** All FP is legacy x87 (`$D8..$DF`). |
| `src/framework/x64_InstrStream.pas:375-390` | `AddInstruction` emits ONLY `$66` (`x64pref_OperSize`) and `$67` (`x64pref_AddrSize`). Lines 388–389 literally do nothing for remaining prefixes (`if Prefixes <> [] then ;`). | **REX prefix byte `$40..$4F` is NEVER emitted.** |
| `src/framework/x64_InstrStream.pas:308-347` | `Pack` computes `Value: Integer` and patches at most 4 bytes (`SizeCode >= x64size_32`). | **32-bit relocations only** (`x64astate_AddressRelative`, `x64astate_AddressAbsolute`, `x64astate_ImmToRelative`). |

### 1.2 Fatal x86-64 Long-Mode Encoding Traps in Current Emitter

If the currently emitted machine code is executed by an x86-64 CPU in 64-bit mode, it fails immediately for **seven independent architectural reasons**:

1. **Prologue/Epilogue Destroys Upper 32 Bits of `RBP` and `RSP` (`x64_Linker.pas:283-336`):**
   - `push ebp` (`$55`) -> in x64 long mode pushes **8-byte `RBP`**.
   - `mov ebp, esp` (`$8B $EC`, **no `$48` REX.W**) -> **zero-extends `ESP` into `RBP`**, clearing bits 32..63! Any stack above 4 GB (standard on Win10/11 x64) becomes an invalid pointer immediately.
   - `sub esp, VarsSize` (`$81 $EC imm32`, **no `$48` REX.W**) -> **zero-extends `ESP` into `RSP`**, destroying the thread stack pointer!
   - `mov esp, ebp` (`$8B $E5`) -> destroys `RSP` again.
   - `ret ArgsSize` (`$C2 imm16`) -> **callee-cleanup** violates Win64 ABI (caller-cleanup `RET` `$C3`).
2. **Base-less Memory `[disp32]` Decodes as `[RIP + disp32]` in x86-64 (`x64_InstrStream.pas:212-217`):**
   - When `Memory.Base.RegisterType = x64reg_None` (used for **all global variables** in `SetupMemory` `x64_Command.pas:433-439` and **all float constants** in `SetupFloatArgument` `x64_Command.pas:273-284,327-330`), the encoder emits `Mod = 00, RM = 101` (`$05`) + `disp32`.
   - In IA-32, `Mod=0, RM=5` means absolute `[disp32]`. **In x86-64 long mode, `Mod=0, RM=5` is RIP-relative (`[RIP + sign_extend(disp32)]`)!** Every global variable and float constant read/write accesses a completely bogus address (`RIP + truncated_addr`).
3. **32-bit Relative `CALL rel32` Overflows ±2 GB (`x64_Command.pas:902-907, 1095-1101, 1131-1137, 1175-1181, 2138-2144, 2163-2169, 2185-2191`):**
   - Every function call emits `$E8 rel32`. On Windows x64, heap/JIT code allocated via `ReallocMem` or `VirtualAlloc(nil, ...)` is frequently > 2 GB away from `cossacks.exe`'s `.text` section, overflowing signed 32-bit `rel32` and jumping into unmapped memory.
4. **64-bit `PUSH`/`POP` Stride Mismatch (`x64_Command.pas:969-984, 1033-1051`, `x64_Linker.pas:391-403`):**
   - In x86-64 long mode, opcodes `$50+r`, `$68 imm32`, and `$FF /6` push **8 bytes**, not 4! `AddRule_Push` (`x64_Command.pas:1034-1046`) pushes struct dwords in 4-byte increments and `AddRule_Push` (`x64_Command.pas:969-984`) converts `Int -> Float` via `push eax; fild [esp]; fstp [esp]`, misaligning the stack by 4 bytes per push and breaking all `[EBP + 8 + offset]` calculations.
5. **Illegal Red-Zone Stack Scratch `[ESP - 4]` (`x64_Command.pas:296-306, 338-346`):**
   - `SetupFloatArgument` writes byte-sized integers to `[ESP - 4]` before `fild dword ptr [ESP - 4]`. **Windows x64 has NO red zone** (unlike System V AMD64); any interrupt, APC, or page-fault exception handler can overwrite `[RSP - 4]` asynchronously.
6. **x87 `SAHF` & FPU ABI Mismatch (`x64_Command.pas:1770-1776`, `917-923`, `1186-1194`):**
   - Float comparisons use `fcomp` + `fnstsw ax` + `sahf` (`$9E`, unsupported on very early stepping x64 CPUs, and slow). Worse, float return values are placed in/read from `ST(0)` instead of Win64's **`XMM0`**.
7. **Pre-existing IA-32 Bugs Worth Fixing in Any Rewrite:**
   - `x64_Library.pas:525-641`: 16-bit encodings for `not`, `and`, `or`, `xor`, `shl.*`, `shr.*` specify `prAddress` (`$67`) instead of `prOperand` (`$66`).
   - `x64_Library.pas:747`: `f.free` has typo `morRm:"/+"` instead of `modRM:"/+"` (so `f.free` fails `ModRM` parsing).
   - `x64_Command.pas:1374, 1444`: unsigned `MathDiv` / `MathMod` write `Item.Second := Item.Second` instead of `Item.Second := Item.First` (failing `FindInstruction('xor', edx, none)`!).

---

## 2. Calling Conventions, Stack Layout & Executable Memory Audit

### 2.1 Empirically Verified FPC 3.2.2 `x86_64-win64 -Mdelphi` `stdcall` ABI

Compiled and disassembled with the repository's exact compiler (`.local/fpc64/fpc/3.2.2/bin/x86_64-win64/ppcx64.exe -Px86_64 -Twin64 -Mdelphi -O1 -al`):

| Construct | Verified Win64 FPC 3.2.2 `stdcall` Convention |
|---|---|
| **General Rule** | `stdcall` on Win64 is identical to the **Microsoft x64 ABI**: first 4 argument slots in `(RCX/XMM0, RDX/XMM1, R8/XMM2, R9/XMM3)` by **positional slot index** (e.g., `(Int, Single, Int, Single, Single)` -> `ECX, XMM1, R8D, XMM3, [RSP+32]`). |
| **Stack Slots (5th+ args)** | Passed at `[RSP + 32 + (slot - 4) * 8]` (callee sees `[RBP + 48 + (slot - 4) * 8]`). **Every slot is 8 bytes** regardless of scalar size (`Boolean`, `Byte`, `Integer`, `Single`). |
| **Shadow Space & Alignment** | Caller MUST reserve **32 bytes** of home/shadow space (`[RSP+0..31]`) even for 0-arg calls, and ensure **`RSP mod 16 = 0` immediately before `CALL`** (so callee entry has `RSP mod 16 = 8`; after `push rbp`, `RSP mod 16 = 0`). |
| **Cleanup** | **Caller-cleanup** (callee always executes plain `RET` `$C3`, NEVER `RET imm16`). |
| **Non-volatile (Callee-Saved)** | `RBX, RBP, RDI, RSI, RSP, R12..R15, XMM6..XMM15`. (Volatile: `RAX, RCX, RDX, R8..R11, XMM0..XMM5`.) |
| **`Single` (`float`) Return** | Returned in low 32 bits of **`XMM0`** (`movss`), NOT x87 `ST(0)`. |
| **Integer / Boolean / Pointer Return** | Returned in **`RAX`** (`AL` / `AX` / `EAX` / `RAX`). |
| **`AnsiString` Return** | **Hidden `var Result: AnsiString` pointer (`^AnsiString`) passed as SLOT 0 in `RCX`**, shifting all declared parameters by +1! Verified: `function RetStr2(a: Integer; const s: AnsiString): AnsiString; stdcall;` receives `RCX = @Result`, `EDX = a`, `R8 = PAnsiChar(s)`. Caller MUST zero-initialize the `AnsiString` result slot (`0`) before calling. |
| **`AnsiString` Parameters** | `s: AnsiString` (by-value): `PAnsiChar(s)` in GPR (callee calls `fpc_ansistr_incr_ref`/`decr_ref`). `const s: AnsiString`: `PAnsiChar(s)` in GPR (no refcount bump). `var s: AnsiString`: `^AnsiString` (pointer to 8-byte slot) in GPR. |
| **Object Methods (`stdcall`)** | `TDSProgramBlock.OnBreakpoint(Frame, Line, Col)`: `RCX = Self`, `RDX = Frame`, `R8D = Line`, `R9D = Col`. |

### 2.2 Inventory of Host `XDScript*.pas` Callbacks (Script -> Host)

Host functions are **not** stored in a `TRegisteredFunction` record; they are registered as `TDSFunction` symbols via `TDSUnit.CreateFunction` (`src/framework/dsUnit.pas:706-765`, overridden in `TXDMScript.CreateFunction` at `src/game/XDMScript.pas:3053-3060`) with `Flags = [dsoOptimization, dsoGlobal]` and `Address = @Callback`.

Static scan of all 21 `XDScript*.pas` + `XDMScript.pas` units yields:

| Metric | Count | Implications for Win64 VM / JIT |
|---|---:|---|
| Total `CreateFunction` host callbacks | **4,854** | All declared `stdcall` in Pascal. |
| Maximum argument count | **24** | `XDScriptProject.pas:765` (`GetMapNeeded`, 24 `var` params) -> max 25 Win64 slots (with hidden result). |
| Struct (`dstcClass`) or Array (`dstcArray`) host params | **0** | **100% of host callbacks take ONLY primitives + `var` pointers!** |
| Distinct parameter types across all 4,854 callbacks | **9** | `integer` (3,366), `string` (1,437: 1,414 `const`, 73 `var`, 129 by-val), `float` (1,347), `boolean` (607), `pointer` (105), `byte` (9), `char` (7), `word` (3), `smallint` (1). |
| Callbacks returning `string` (`AnsiString`) | **333** | Require hidden `^AnsiString` pointer in `RCX` (slot 0). |
| Callbacks returning `float` (`Single`) | **320** | Return value is in `XMM0`. |
| Callbacks with `var` parameters | **306** | Pass 64-bit address of target variable slot. |
| Built-in `dsTypeString.pas` helpers | **18** | `_StringDestroy`, `_StringAdd`, `_StringSet`, `_StringCmp*`, `_StringTo*`, `_StringFrom*`, `_StringArray`, `_StringLength`, `_StringPos` (`dsTypeString.pas:16-33`), all `stdcall`. |
| Built-in runtime & debugger helpers | **6** | `_ZeroMemory`, `_MoveChrToStr`, `_RuntimeErrorOutOfRange` (`x64_Command.pas:84-87`), `TDSProgramBlock.OnBreakpoint/OnEnterFunction/OnExitFunction` (`dsProgram.pas:43-45`). |

**How `dsCompiler.pas` currently emits calls (`dsCompiler.pas:824-996`, `x64_Command.pas:810-1054`):**
- `BeginCall` creates a `TDSCompilerFuncCall`; each argument is compiled into its own `TX64_Commands` list ending with `Commands.AddRule_Push(...)`.
- `EndCall` (`dsCompiler.pas:887-893`) attaches argument buffers **in reverse order (`Count - 1 downto 0`)**, then calls `Commands.AddRule_Call`.
- `AddRule_Call` (`x64_Command.pas:829-908`) pushes nested display frame pointers (for non-global script functions), pushes the hidden result pointer (for `Class`/`String`/`Array` return types), emits `call rel32`, then stores `EAX` or pops x87 `ST(0)` into `Destination`.
- **Why this breaks on Win64:** Argument evaluation of arg `i` can contain nested function calls that clobber `RCX/RDX/R8/R9/XMM0..3`. On Win64, arguments must either be materialized into temp slots first and marshaled into registers + stack slots right before `call`, or passed via the Phase 1 bytecode `OP_CALL_HOST` / `OP_CALL_SCRIPT` instruction.

### 2.3 Host Calling Into Compiled `.script` Functions (Host -> Script)

There are **five** host-to-script entry paths in the engine:

| Entry Helper | File & Lines | Callers | Target `GetLevel` | Static Link (`nil` Slot 0)? |
|---|---|---|---|---|
| `TDSProgram.Evaluate` | `dsProgram.pas:454-472` | `XDMScript.pas:377,2219,2976,2988`, `XStateMachine.pas:1386` | `0` (top-level script) | No (0 args) |
| `CallScriptMethod` | `XDMScript.pas:530-552` | `XStateMachine.pas:1395` (`TXDWSState.Evaluate`), `XDMScript.pas:4163,4202` (`ConstructorData`/`DestructorData`) | `0` (`TXDWSState` `args` or class ctor/dtor) | **No** (all args are `Pointer` to `TXStateMachineArgs` buffers or `Self`) |
| `CallScriptProcArg` | `XDMScript.pas:555-569` | `XProperty.pas:2490,2503` (collision enter/exit) | `1` (framework proc) | **Yes** (`[nil, GameObject]`) |
| `CallScriptProc` | `XDMScript.pas:572-602` | `XDMScript.pas:3913..3985` (serial hooks), `XAIRegion.pas:820,848`, `XFOWRender.pas:175`, `XPlayer.pas:1886`, `XDScriptSteamAPP.pas:2524..5389` (146 Steam callbacks) | `1` (framework proc) | **Yes** (`[nil, Arg0..ArgN]`) |
| `TXSerialProcInfo.CallProc` | `XDMScript.pas:4461-4515` | `XDMScript.pas:4537,4545,4558,4569,4588` (custom type serializers) | `1` (framework proc) | **Yes** (`[nil, Arg0..ArgK]`, `K <= 7`) |

**Why `CallScriptProc` / `CallScriptProcArg` / `TXSerialProcInfo.CallProc` prepend `nil`:**  
Framework functions are nested inside `FFramework: TDSProgram` (`Depth = 1`, `GetLevel = 1`). In `x64_Linker.pas:391-395`, `DoStackInit` reserves `GetLevel * SizeOf(Pointer)` bytes before the declared arguments for the enclosing frame display pointer. Top-level state scripts and class ctors/dtors have `GetLevel = 0`, so `CallScriptMethod` does not prepend `nil`.

**Critical Bugs in `InvokeScriptStdCallWin64` (`XDMScript.pas:494-526`):**
1. Calls compiled code using Win64 register ABI (`TScriptCall0..24`), which disagrees with `x64_Linker.pas`'s IA-32 stack-only ABI.
2. Passes raw `TObject`/`TStream` 64-bit pointers (e.g., `Arguments[0] := Stream` at `XDMScript.pas:3912`, `Arguments[0] := Self; Arguments[1] := GameObject` at `XAIRegion.pas:818-819`, `Arguments[1] := Obj` at `XFOWRender.pas:174`, `GameObject` at `XProperty.pas:2490`) into script parameters declared as 32-bit `Integer` (`XDMScript.pas:4367` explicitly enforces `TypeKind = dstcInteger`!).
3. Casts raw `PtrInt` entry addresses directly to function pointers without accepting a `TDSFunction`/`TDSProgram` descriptor (needed for Phase 1 bytecode dispatch, or resolved via an entry-point registry/trampoline!).

### 2.4 Executable Memory Allocation Audit (`dsBase.pas`)

Inspecting `src/framework/dsBase.pas:369-461` and `914-932`:

- **`ReallocCode` (`dsBase.pas:431-460`)** calls `FlushInstructionCache(GetCurrentProcess, Buffer, OldSize); ReallocMem(Buffer, NewSize);` — allocating JIT code on the **ordinary RTL heap** (NO `VirtualAlloc` anywhere in the codebase!).
- **`SetCodePermission` (`dsBase.pas:380-402`)** calls `FlushInstructionCache` **before** `VirtualProtect(Buffer, Size, PAGE_EXECUTE_READWRITE, Result)`!
- **`TDSTypeCompileBase.SetCodePointer` (`dsBase.pas:914-932`)** calls `SetCodePermission` on that RTL heap slice and increments `gVirtualProtectFails` on failure (also exposed to scripts via `GetVirtualProtectFails` at `XDScriptMisc.pas:2889`).
- **`FreeCode` (`dsBase.pas:406-414`)** calls `FreeMem(Buffer)` without restoring `PAGE_READWRITE` protection.

**Four severe Win64 problems with this:**
1. **Shared RTL Heap Page Corruption / W^X Violation:** `VirtualProtect` operates at 4 KB page granularity, making neighboring non-code RTL heap objects permanently `RWX`, and risking AVs if two threads allocate/protect adjacent buffers.
2. **Wrong `FlushInstructionCache` Timing:** Flushing before `VirtualProtect` / before `ReallocMem` is ineffective; `FlushInstructionCache` must be called **after** all machine code and relocations are written, immediately before making pages `PAGE_EXECUTE_READ`.
3. **No ±2 GB Proximity Guarantee:** `ReallocMem` returns arbitrary 48-bit addresses, breaking `call rel32`.
4. **Missing Win64 SEH Unwind Tables (`RtlAddFunctionTable`):** On Windows x64, stack unwinding is table-driven (`.pdata` / `RUNTIME_FUNCTION` + `UNWIND_INFO`). If a host callback invoked by a JIT-compiled script raises a Delphi/FPC exception (or triggers a handled AV in `try..except` inside `XDMScript.Get*ByHandle`!), Windows cannot unwind through an unregistered JIT frame and **immediately kills the process**.

---

## 3. Data-Size, Pointer & Type-System Assumptions Audit

### 3.1 Built-in Types & Actual Sizes (`dsBase.pas:2161-2180`, `dsTypeString.pas:176,302`)

| Script Type | `TDSTypeCategory` | Current Size (`Win64`) | Required Size (`Win64`) | Status |
|---|---|---:|---:|---|
| `pointer` | `dstcPointer` | **4 bytes** (`dsBase.pas:2161`) | **8 bytes** (`SizeOf(Pointer)`) | **BROKEN** |
| `string` (`AnsiString`) | `dstcString` | **8 bytes** (`dsTypeString.pas:176,302`) | **8 bytes** (`SizeOf(Pointer)`) | Size OK, but **breaks `AddRule_Push` & `AddRule_Clear`**! |
| `integer` / `longword` | `dstcInteger` | 4 bytes | 4 bytes | OK (must stay 4B for binary saves & 4,854 host callbacks) |
| `smallint` / `word` | `dstcInteger` | 2 bytes | 2 bytes | OK |
| `char` / `byte` | `dstcInteger` | 1 byte | 1 byte | OK |
| `boolean` | `dstcBoolean` | 1 byte | 1 byte | OK |
| `float` (`Single`) | `dstcFloat` | 4 bytes | 4 bytes | OK |
| `array [L..U] of T` | `dstcArray` | `(U-L+1) * SizeOf(T)` | Fixed value array (no dynamic arrays in script) | Offset math in `x64_Command.pas:698-747` is 32-bit only |
| `record` / `class` | `dstcClass` | Sum of fields, aligned by `Alignment` (`dstPackedSize4`) | Value struct (NOT heap `TObject`!) | Note: `TDSTypeClass.EditClose` (`dsTypeClass.pas:72-89`) packs fields sequentially with no per-field alignment, then rounds total size to `Alignment` (`4`). Structs containing `string` or `pointer` grow by +4 bytes per field on Win64. |
| `var` parameter | `dsoReference` (`Indirection+1`) | `BuiltInOrignTypePointer.GetSize` = **4 bytes**! | **8 bytes** | **BROKEN** because `PointerType.StorageSize = 4`! |

### 3.2 Complete Catalog of Hardcoded 32-Bit Assumptions

| File & Lines | Bug / 32-Bit Assumption | Impact on Win64 |
|---|---|---|
| `src/framework/dsBase.pas:2161` | `PointerType` created with `ASize = 4` | Every `pointer` variable, `var` param (`Indirection > 0`), and array/class temp path slot is only 4 bytes instead of 8! |
| `src/framework/dsBase.pas:158-164, 1819-1830` | `TDSConstant.IntegerValue: Integer` (32-bit); `GetAsImmidiate` returns `TDSAddress(Pointer(TextValue))` (64-bit) for strings | String constant `PAnsiChar` addresses are 64-bit, but truncated to 32-bit in `TX64_Immediate.SetSignedValue`. |
| `src/framework/dsCompiler.pas:2095-2111` | `ADD_POINTEROF` creates `CreateTmpConstant(TDSAddress(Address), BuiltInOrignTypeInteger)` | Truncates 64-bit pointer into 32-bit `Integer` (`TDSConstant.IntegerValue`). Must use `BuiltInOrignTypePointer` + 64-bit `PtrValue: PtrInt` field on `TDSConstant`. |
| `src/framework/x64_Linker.pas:366,385,395,399,401` | Hardcodes 4-byte stack alignment (`+3 and not 3`), `Size * 4` for display/result slots, `Size + 8` for saved EBP+RET | On Win64: saved RBP + RIP = **16 bytes**, display/result pointers = **8 bytes**, stack slots = **8 bytes**, frame total must be 16-byte aligned. |
| `src/framework/x64_Command.pas:426-505` | `SetupMemory` uses `x64size_32` for all pointer derefs, `FrameOffset * 4` for outer frames, and base-less `[disp32]` for `dsoGlobal` | Truncates all 64-bit pointers, outer frame chains, and global variable addresses. |
| `src/framework/x64_Command.pas:521-770, 774-807` | `AddRule_Move` (ptr), `BeginPtrAddr`, `EndPtrAddr`, `BeginPath`, `ContinuePath`, `ArrayOffset`, `EndPath`, `Offset` all use 32-bit `ECX`/`EAX` | Corrupts upper 32 bits of every pointer/array/record base address. |
| `src/framework/x64_Command.pas:1011-1047` | `AddRule_Push` assumes `SizeCode <= x64size_32` for scalars; `String` (8 bytes on x64!) falls into multi-dword struct loop | Corrupts stack on every `string` parameter push! |
| `src/framework/x64_Command.pas:1090,1126,1170` | `AddRule_Breakpoint/Enter/Exit` push `TDSAddress(ProgramSymbol.CurrentBlock)` as `x64size_32` | Truncates 64-bit `Self` (`TDSProgramBlock`) pointer. |
| `src/framework/x64_Command.pas:2099` | `AddRule_Clear` checks `GetSize <= 4`; 8-byte `AnsiString`/`Pointer` falls into `_ZeroMemory` 32-bit push+call | Crashes when initializing any local `string` or `pointer`. |
| `src/framework/x64_InstrStream.pas:318-346, 575-583` | `Pack` and `ProcessVariables` cast `TDSAddress` to 32-bit `Integer` | Truncates all global addresses and absolute targets > 4 GB. |
| `src/game/XDMScript.pas:2642-2651, 2717-2723, 2824-2825, 2871-2872` | Parser & Stack save/load read/write `dstcPointer` using `PInteger(Data)^` (4 bytes) | Truncates 8-byte `pointer` globals during parser/stack serialization. |
| `src/game/XDMScript.pas:3262` | `GetStreamSizeTypeBase` for `dstcString` uses `typ.GetSize + Length(...)` (`8 + Len` on x64 vs `4 + Len` in `SaveStrStream` which writes a 4-byte `Integer` length prefix!) | **Silent savegame binary size mismatch (`DataSize` off by 4 bytes per string)!** Must use `SizeOf(Integer) + Length(...)` to match `SaveStrStream`. |
| `src/game/XAIRegion.pas:814,842` | `FIncludeFunction := Integer(DMScript.GetFunction(FOnInclude))` | Truncates `TDSFunction` object pointer to 32-bit `Integer`! Must be `PtrInt` or `TDSFunction`. |
| `src/game/XDMScript.pas:907-1285` & `src/game/XDScript*.pas` | All `Get*ByHandle(Handle: PtrInt)` cast 32-bit `Integer` handles directly to `TObject` pointers, and hundreds of `DScript*` functions return `Result := PtrInt(Obj)` into `Integer` | **Fatal 64-bit truncation across the entire script API!** |

### 3.3 The 32-Bit Object Handle Crisis (Must Solve in Phase 0)

In Cossacks 3's `.script` codebase (`data/scripts/**/*.script` and all mods), **every engine object reference is stored in a 32-bit `Integer`**:
- `TXGameObject`, `TXPlayer`, `TOSWBaseGuiControl`, `TXStateMachine`, `TXBaseState`, `TXAIRegion`, `TXDecal`, `TXTrackNode`, `TXLODActor`, `TOSWParserStruct`, `TOSWLibMaterial`, `TXQueryMachine` / `TXQueries` / `TXQuery` / `TXResults` / `TXResult`, `TXBehaviour`, `TXEffect`, `TStream`, and DLL `HMODULE` (`DScriptAddProcAddress`).
- Changing script `Integer` to 64-bit is **not viable**: it would break all 4,854 Pascal `XDScript*.pas` signatures (`Integer` = 32-bit in FPC Win64 `-Mdelphi`), binary savegame layouts (`SaveStreamTypeBase`), and `sizeof(integer)` assumptions.

**Clean Solution — `TScriptHandleTable` (`src/game/XScriptHandles.pas`):**
- Maintain a thread-safe bijective registry mapping `Pointer` <-> 32-bit handle in range **`1 .. $7FFFFFFF`** (bit 31 always 0):
  - `0` remains `nil` / invalid.
  - `-1, -2, -3, -4` remain GUI layer sentinels (`GetElementByHandle`, `XDMScript.pas:1090-1097`).
  - `$80008000` bitmask (`TGroupHandle`, packed `[Word(playerIdx or $8000), Word(groupIdx or $8000)]`, `XDMScript.pas:1045-1056`) is always negative (`Int32 < 0`), so **zero collision** with `1..$7FFFFFFF`!
- Structure: `Slots: array of record Ptr: Pointer; Gen: Word; Alive: Boolean; end` + open-addressed `Ptr -> Handle` hash table (`O(1)` both ways), with handle format `(Gen shl 20) or SlotIdx` (up to 1,048,575 live handles × 2,047 generations = fits in 31 positive bits!).
- Hook `TObject` destruction (or invalidate stale handles in `TXGameObject.Destroy`, `TXPlayer.Destroy`, `TOSWBaseGuiControl.Destroy`, `TXStateMachine.Destroy`, etc.) so `Get*ByHandle` does a safe `O(1)` lookup + `is ExpectedClass` check — **completely eliminating `FastMM4.DetectClassInstance` (`XDMScript.pas:1134,1279`) and raw-pointer AVs!**
- Route **all** host->script object args (`CallScriptProc`, `CallScriptProcArg`, `TXSerialProcInfo`, `XAIRegion`, `XFOWRender`, `XProperty`) and **all** `DScript*` `Result := PtrInt(Obj)` returns through `ScriptHandleFromObj(Obj)` / `ScriptObjFromHandle(Handle)`.
- Also handle `DScriptPointerToAddr` / `DScriptAddrToPointer` / `DScriptGetAddr*` (`XDScriptStateMachine.pas:115-136`) through the same handle table so legacy scripts that round-trip raw pointers via `Integer` continue to work on Win64.

---

## 4. Concrete Two-Phase Implementation Plan

### Phase 0: Shared 64-Bit Data & Handle Foundations (Required for BOTH Phase 1 and Phase 2)

1. **`src/framework/dsBase.pas`**:
   - Line `2161`: Change `PointerType` size from `4` to `SizeOf(Pointer)` (`8` on `CPUX86_64`).
   - Lines `155-177, 1753-1902`: Add `PtrValue: PtrInt` to `TDSConstant` so `dstcPointer` constants hold full 64-bit addresses without truncating through `IntegerValue: Integer`.
   - Line `1819-1830`: Update `TDSConstant.GetAsImmidiate` to return `PtrValue` for `dstcPointer`.
2. **`src/framework/dsCompiler.pas`**:
   - Line `2108` (`ADD_POINTEROF`): Change `BuiltInOrignTypeInteger` to `BuiltInOrignTypePointer` so `pointerof(sym)` preserves all 64 bits.
3. **`src/game/XAIRegion.pas`**:
   - Lines `814, 842` (and field declarations): Change `FIncludeFunction`, `FDecludeFunction` from `Integer` to `TDSFunction` (or `PtrInt`).
4. **`src/game/XDMScript.pas`**:
   - Line `3262` (`GetStreamSizeTypeBase`): Change `typ.GetSize + Length(PAnsiString(addr)^)` to `SizeOf(Integer) + Length(PAnsiString(addr)^)` to match `SaveStrStream`'s 4-byte length prefix.
   - Lines `2642-2651, 2717-2723, 2824-2825, 2871-2872`: Handle `ValueType.GetSize = 8` (`PPtrInt(Data)^`) for `dstcPointer`.
   - Lines `907-1285`: Replace raw `TX*(Handle)` pointer casts and `FastMM4.DetectClassInstance` with `TScriptHandleTable.Resolve(Handle, ExpectedClass)`.
5. **`src/game/XScriptHandles.pas` (new) + `src/game/XDScript*.pas`**:
   - Implement `TScriptHandleTable` (`RegisterObj` -> `Int32`, `UnregisterObj`, `ResolveObj`, `RegisterRawPtr`/`ResolveRawPtr`).
   - Replace `Result := PtrInt(Obj)` (returning into `Integer`) across `XDScript*.pas` with `Result := ScriptObjToHandle(Obj)` (mechanical regex/AST sweep across ~180 sites; `TGroupHandle` stays untouched).
   - In `XAIRegion.pas:818-819`, `XFOWRender.pas:174`, `XPlayer.pas:1884`, `XProperty.pas:2490,2503`, `XDMScript.pas:3912-3985, 4537-4588`: pass `Pointer(PtrInt(ScriptObjToHandle(Obj)))` when the target `.script` parameter has `TypeKind = dstcInteger` (note: `@Result` / `@FInterval` / `@DataSize` / `@ExactSerializedType` are `var` params (`dsoReference`), so they remain real 64-bit `Pointer`s!).

---

### Phase 1: Safe Portable Bytecode VM + Win64 FFI Trampoline (Fastest Path to Playable Win64)

**Why Phase 1 first?**
- Zero dynamic machine code generation -> **100% immune** to DEP, W^X, CFG, ±2 GB relocation overflows, and missing Win64 SEH unwind tables.
- `TDSCompiler` (`src/framework/dsCompiler.pas`) ALREADY funnels 100% of script code generation through **38 semantic `AddRule_*` methods** on `TX64_Commands` (`src/framework/x64_Command.pas:34-81`) — **`dsManager.pas` (the 2,430-line parser) requires ZERO changes!**
- Every host callback in `XDScript*.pas` (all 4,854 of them!) uses only primitives/pointers, so ONE ~30-line static Win64 assembly trampoline handles all of them cleanly.

#### Step 1.1 — Abstract the Backend IR (`src/framework/dsVMTypes.pas` + `src/framework/x64_Command.pas` / `x64_Linker.pas`)
Under `{$IFDEF DS_USE_BYTECODE_VM}` (enabled by default on `CPUX86_64` until Phase 2 is validated):
- Add a lightweight `TDSBytecodeChunk` (`Code: array of TDSVMInstr`, `FrameSize: Integer`, `ParamLayout: array of TDSVMParamDesc`, `Prog: TDSProgram`) attached to `TDSTypeCompileBase` (`dsBase.pas:230`).
- **Key trick for existing callers (`XDMScript.pas`, `XStateMachine.pas`, `XDScriptSteamAPP.pas`):**
  Every caller passes `PtrInt(Fn.Address)` into `CallScriptMethod` / `CallScriptProc` / `CallScriptProcArg` / `TDSProgram.Evaluate`.
  - When `TDSProgram` is compiled to bytecode, store `TDSBytecodeChunk` pointer in `Symbol.Address` AND register it in a fast hash set / tag table (e.g., `IsBytecodeEntry(Ptr): Boolean`, or store a magic 8-byte header `$43534256_4D363400` at offset 0 of `TDSBytecodeChunk` and register in a `TBytecodeRegistry` list/set).
  - Then `TDSProgram.Evaluate` (`dsProgram.pas:454`), `CallScriptMethod` (`XDMScript.pas:530`), `CallScriptProcArg` (`XDMScript.pas:555`), `CallScriptProc` (`XDMScript.pas:572`), and `TXSerialProcInfo.CallProc` (`XDMScript.pas:4461`) automatically dispatch to `DSVM_Invoke(Chunk, Args)` **without changing any of the 160+ external `CallScriptProc` call sites** (including all 146 Steam callbacks in `XDScriptSteamAPP.pas`)!

#### Step 1.2 — Compact Bytecode ISA (~32 Opcodes)
Instead of lowering `AddRule_*` into x86 registers, record high-level typed VM instructions directly from `TX64_Commands.AddRule_*` (keeping `TDSCompiler.PrecessVariables` 100% intact because `x64cstate_BlockBegin`, `x64cstate_BlockEnd`, `x64cstate_NewVariable`, `x64cstate_Label`, `x64cstate_Jump`, `x64cstate_CondJump`, `x64cstate_Exit` continue to work identically!):

- **Memory model:** Each VM call allocates a contiguous byte array (or thread-local virtual stack arena `VMStack: PByte`, e.g., 1 MB per thread) with 8-byte aligned locals (`[FP - LocalOff]`) and arguments (`[FP + ArgOff]`), plus a display pointer array `Displays[0..Depth]` for nested procedures (`GetLevel > 0`).
- **Value addressing descriptor (`TDSVMOperand`):**
  - `Kind`: `vmGlobal (AbsPtr)`, `vmLocal (DepthDiff, FrameOff)`, `vmConstInt64`, `vmConstFloat`, `vmConstStr (PAnsiChar)`, `vmPathReg` (the single `ECX`-equivalent address register used by `BeginPath`/`ContinuePath`/`ArrayOffset`/`EndPath`/`BeginPtrAddr`/`EndPtrAddr`!).
  - `Size`: `1, 2, 4, 8`, `Signed: Boolean`, `IsFloat: Boolean`, `Indirection: Byte`.
- **Opcodes:**
  1. **Data movement & clearing:** `OP_MOV` (handles int/bool/ptr/float + int->float conversion + `lea` for ptr<-var), `OP_CLEAR` (zeroes `N` bytes via `FillChar`).
  2. **Path / Pointer calculation:** `OP_BEGIN_PATH`, `OP_CONTINUE_PATH`, `OP_ARRAY_OFFSET`, `OP_END_PATH`, `OP_BEGIN_PTRADDR`, `OP_END_PTRADDR`, `OP_OFFSET`.
  3. **Arithmetic & Bitwise:** `OP_ADD`, `OP_SUB`, `OP_MUL`, `OP_DIV`, `OP_MOD`, `OP_AND`, `OP_OR`, `OP_XOR`, `OP_NOT`, `OP_SHL`, `OP_SHR` (with `Integer` and `Single` variants matching `AddRule_Math*` and `AddRule_Bit*`).
  4. **Comparisons & Jumps:** `OP_JMP`, `OP_JE`, `OP_JNE`, `OP_JL`, `OP_JLE`, `OP_JG`, `OP_JGE` (directly fusing `AddRule_Cmp*` + target label index; eliminates x87 `fnstsw`/`sahf`!).
  5. **Calls & Lifecycle:**
     - `OP_PUSH_ARG` (appends evaluated arg value or `var` address into a per-call arg staging buffer — handles nested calls via a call-arg stack!).
     - `OP_CALL_SCRIPT` (calls another `TDSBytecodeChunk`, pushing display chain + hidden result pointer if `Class`/`String`/`Array`).
     - `OP_CALL_HOST` (calls any `TDSFunction` with native `Address` via the Win64 FFI trampoline!).
     - `OP_CHR_TO_STR` (calls `_MoveChrToStr` directly in Pascal).
     - `OP_RANGE_ERROR` (calls `_RuntimeErrorOutOfRange` directly in Pascal).
     - `OP_ENTER_DBG`, `OP_BREAKPOINT`, `OP_EXIT_DBG` (calls `TDSProgramBlock.OnEnterFunction/OnBreakpoint/OnExitFunction` directly in Pascal!).
     - `OP_RET` (returns scalar/float result to caller, unwinds VM frame).

#### Step 1.3 — The Static Win64 FFI Trampoline (`src/framework/dsWin64FFI.pas`)
Invokes **all 4,854** `XDScript*.pas` + 18 `dsTypeString.pas` host `stdcall` callbacks with 100% Win64 ABI compliance:

```pascal
// Slots[0..SlotCount-1]: 64-bit raw values (pointers, sign/zero-extended ints, or Single bits in low 32 bits)
// If Target returns AnsiString, caller puts ^AnsiString (pre-zeroed!) in Slots[0] and shifts args to Slots[1..N].
// Because Win64 ABI allows populating BOTH GPR and XMM for slots 0..3 unconditionally,
// no FloatMask branching is even required!
procedure InvokeWin64HostCallback(
  Target: Pointer;      // RCX
  Slots: PQWord;        // RDX
  SlotCount: Integer;   // R8D
  OutInt: PQWord;       // R9
  OutFloat: PSingle     // [RBP + 48]
); assembler; nostackframe;
```
**Exact Win64 Assembly Blueprint (`{$ASMMODE INTEL}`):**
1. Save callee-saved regs: `push rbp; mov rbp, rsp; push rbx; push rsi; push rdi; push r12;` (4 pushes + `rbp` + return addr = 48 bytes -> `RSP mod 16 = 0`!).
2. Save args: `mov rbx, rcx` (`Target`), `mov rsi, rdx` (`Slots`), `mov edi, r8d` (`SlotCount`), `mov r12, r9` (`OutInt`).
3. Compute stack space: `eax := max(4, SlotCount) * 8`, round UP to multiple of 16 (`(eax + 15) and not 15`); `sub rsp, rax` -> **`RSP mod 16 = 0`** and **`>= 32` bytes shadow space guaranteed!**
4. If `SlotCount > 4`: copy `Slots[4 .. SlotCount-1]` into `[rsp + 32 + (i-4)*8]` using `r10`/`r11`.
5. Unconditionally load slots `0..3` (guarded by `SlotCount > k` or zero-padded `Slots` buffer of length `>= 4`):
   - `mov rcx, [rsi + 0];  movq xmm0, rcx`
   - `mov rdx, [rsi + 8];  movq xmm1, rdx`
   - `mov r8,  [rsi + 16]; movq xmm2, r8`
   - `mov r9,  [rsi + 24]; movq xmm3, r9`
6. `call rbx`
7. Store returns: `mov [r12], rax`; load `r10 := [rbp + 48]` (`OutFloat`); `movss dword ptr [r10], xmm0`.
8. Epilogue: `lea rsp, [rbp - 32]; pop r12; pop rdi; pop rsi; pop rbx; pop rbp; ret`.

**Note on `AnsiString` safety in `OP_CALL_HOST`:**
- For `var s: AnsiString` (`dsoReference`): pass address of the 8-byte `AnsiString` slot (`PAnsiString` pointer) in `Slots[k]`.
- For `const s: AnsiString` or by-value `s: AnsiString`: pass the 8-byte `PAnsiChar` value (`PQWord(SlotAddr)^`) in `Slots[k]`. (If by-value, FPC's callee calls `fpc_ansistr_incr_ref` on entry and `decr_ref` on exit automatically, as verified in our `ppcx64` probe!)
- For `AnsiString` return (`ReturnType.TypeKind = dstcString`): pass address of the zero-initialized 8-byte destination `AnsiString` slot in `Slots[0]`.

#### Step 1.4 — Special Edge Cases in Phase 1
- **Dynamic DLL callbacks (`DScriptAddProcAddress` / `DScriptCreateFunction` at `XDScriptMisc.pas:3122-3159`):** Automatically work because they register a `TDSFunction` with a native Win64 `stdcall` `Address`, which `OP_CALL_HOST` dispatches through `InvokeWin64HostCallback`!
- **`TDSWatcher` Debugger (`dsDebugger.pas:230-275`):** In bytecode mode, `OnBreakpoint` passes the VM frame descriptor pointer as `Frame`; `TDSWatcher.GetObjectAddress` reads from the VM's virtual frame + display array.
- **Thread safety (`TScriptThread` at `XDMScript.pas:326-397`):** Use a `threadvar` VM stack buffer per thread so `EvaluateCodeThread` / `EvaluateFileThread` run safely in parallel.

---

### Phase 2: Native Win64 x86-64 + SSE2 JIT Emitter

Once Phase 1 makes the entire 64-bit game playable and provides a **golden oracle** for differential testing (compare Phase 1 bytecode output vs Phase 2 JIT output on every script!), upgrade the native JIT in 7 surgical steps:

#### Step 2.1 — Upgrade Executable Code Arena + Win64 SEH (`src/framework/dsBase.pas`)
- Replace `ReallocCode` / `FreeCode` / `SetCodePermission` (`dsBase.pas:369-461`) on `CPUX86_64` with a page-aligned **`TX64CodeArena`** backed by `VirtualAlloc(nil, PageAlignedSize, MEM_COMMIT or MEM_RESERVE, PAGE_READWRITE)`:
  1. Emit and patch all bytes while pages are **`PAGE_READWRITE`** (strict W^X).
  2. Call `VirtualProtect(Base, Size, PAGE_EXECUTE_READ, OldProt)` (never leaving pages writable+executable).
  3. Call **`FlushInstructionCache(GetCurrentProcess, Base, Size)` AFTER** patching and protection change.
  4. Register a `RUNTIME_FUNCTION` + `UNWIND_INFO` (`UWOP_PUSH_NONVOL RBP`, `UWOP_SET_FPREG`) via **`RtlAddFunctionTable`** for every JIT code block, and unregister via **`RtlDeleteFunctionTable`** + `VirtualFree(..., 0, MEM_RELEASE)` in `FreeCode`.
- Fix `TDSTypeCompileBase.SetCodePointer` (`dsBase.pas:914-932`) to track arena ownership cleanly.

#### Step 2.2 — Upgrade Operands & Immediate Widths (`x64_Immediate.pas`, `x64_Registers.pas`, `x64_Instruction.pas`, `x64_Argument.pas`)
- `x64_Immediate.pas:8-16`: Expand `TX64_Immediate.Bytes` from `array[0..3]` to `array[0..7]` (`Int64`/`QWord`), add `SetInt64` / `GetInt64` / `MinSize` returning `x64size_64` when outside signed 32-bit range.
- `x64_Registers.pas:15-19`: Add `Extended: Boolean` to `TX64_Register` (to encode `R8..R15` and `XMM8..XMM15` cleanly).
- `x64_Instruction.pas:8-12`: Add `x64ic_Immediate64` to `TX64_InstrContent` and `RexByte: Byte` (or emit REX from `Prefixes`).
- `x64_Argument.pas:27-36`: Keep `TX64_Argument` clean; update `Value` relocations to support 64-bit absolute targets (`x64astate_AddressAbsolute64`).

#### Step 2.3 — Implement True REX + SSE2 + 64-bit Encoding (`x64_InstrStream.pas`, `x64_Library.pas`, `x64_Tokenizer.pas`)
- **`x64_InstrStream.pas:370-448` (`AddInstruction`)**:
  - Emit mandatory SSE prefix (`$66`/`$F2`/`$F3`) **before** REX!
  - Compute and emit the REX byte `$40 or (W shl 3) or (R shl 2) or (X shl 1) or B` from `x64Pref_RexW/R/X/B` and operand `Extended` bits right before `EscapeByte`/`Opcode`.
  - Support `x64ic_Immediate64` (8-byte write + 64-bit link entry in `AddInstrLink` / `Pack`).
  - **Fix `Mod=0, RM=5` trap (`x64_InstrStream.pas:212-217`):** Forbid base-less `[disp32]` on x64! Any global address or float constant load must materialize the 64-bit address into a scratch register (`mov r10, imm64` -> `$49 $BA imm64`) and address `[r10]` (`Mod=0, RM=2`, REX.B=1)!
  - **Fix `Pack` (`x64_InstrStream.pas:293-349`):** Support 64-bit relocation patching (`Int64`) for `x64size_64` (`mov rax/r10, imm64`), and verify signed 32-bit range on `x64astate_AddressRelative` (used only for intra-chunk jumps/calls!).
- **`x64_Library.pas:190-201, 310-747`**:
  - Parse `prRexW`, `prF2`, `prF3` in `TX64_Mnemonic.Setup`.
  - Add 64-bit GPR encodings (`gr_64`, `m_64`, `c_64`) for `mov.u/s` (`$48 $8B`, `$48 $89`, `$48 $B8+r imm64`, `movsxd` `$48 $63`), `lea` (`$48 $8D`), `push`/`pop` (`gr_64`), `i.add`/`i.sub` (`$48 $01/$03/$29/$2B/$81`), `cmp` (`$48 $39/$3B`), `and`/`or`/`xor`/`not`/`shl`/`shr`, `call gr_64` (`$FF /2`), `i.mul`/`i.div`, `cqo` (`$48 $99`).
  - Add SSE2 scalar float encodings replacing all x87 `f.*`: `movss` (`$F3 $0F $10`/`$11`), `addss` (`$F3 $0F $58`), `subss` (`$F3 $0F $5C`), `mulss` (`$F3 $0F $59`), `divss` (`$F3 $0F $5E`), `ucomiss` (`$0F $2E`), `cvtsi2ss` (`$F3 $0F $2A`), `cvttss2si` (`$F3 $0F $2C`), `movd` (`$66 $0F $6E`/`$7E`).
  - Fix legacy typos (`prOperand` vs `prAddress` on lines 525-641, `modRM` on line 747).

#### Step 2.4 — Win64 Prologue, Epilogue & Stack Frame Layout (`x64_Linker.pas:264-406`)
- **`DoStackInit` (`x64_Linker.pas:351-405`)**:
  - Align every local variable to 8 bytes (`(GetSize + 7) and not 7`) at negative `RBP` offsets (`-LocalSize`).
  - Reserve `MaxOutCallArea` = `((max(4, MaxCallSlots) * 8) + 15) and not 15` at the bottom of the frame (between `[RSP]` and locals), so the frame NEVER adjusts `RSP` during calls!
  - Round total frame allocation `FrameBytes := ((VarsSize + MaxOutCallArea) + 15) and not 15` so **`RSP mod 16 = 0` throughout the entire function body**!
  - Home incoming Win64 register parameters (`RCX/XMM0..R9/XMM3`) into the caller's 32-byte shadow space at `[RBP + 16]`, `[RBP + 24]`, `[RBP + 32]`, `[RBP + 40]`, and access arguments 5+ at `[RBP + 48 + (slot-4)*8]`!
    - **Why homing into shadow space is brilliant:** ALL arguments `0..N` then sit contiguously at **`[RBP + 16 + slot * 8]`**! Every existing `[EBP + disp]` variable offset pattern in `SetupMemory` continues to work with a single formula (`16 + slot * 8`), and `TDSWatcher` debugger inspection works seamlessly!
- **`DoGenerate` (`x64_Linker.pas:264-341`)**:
  - Prologue: `push rbp` (`$55`), `mov rbp, rsp` (`$48 $89 $E5`), home `RCX/XMM0..R9/XMM3` to `[rbp+16..40]` according to each parameter's `TypeKind`, `sub rsp, FrameBytes` (`$48 $81 $EC imm32`).
  - Epilogue: `mov rsp, rbp` (`$48 $89 $EC`), `pop rbp` (`$5D`), **`ret` (`$C3`, NO imm16!)**.

#### Step 2.5 — Win64 Call Marshaling & Register Allocation (`dsCompiler.pas:824-996`, `x64_Command.pas`)
- Eliminate right-to-left `push` in `AddRule_Push` (`x64_Command.pas:953-1054`).
- In `TDSCompiler.BeginCall` / `PassCallArg` / `EndCall` (`dsCompiler.pas:824-996`):
  - Evaluate each argument expression in order into a temporary slot (or capture its `TDSBaseDataObject` + `ByReference` flag).
  - After all argument expressions finish evaluating (so NO nested call can clobber argument registers!), emit a single marshaling block in `AddRule_Call`:
    1. Build the Win64 slot list: `[HiddenResultPtr (if Class/String/Array return)] + [DisplayFramePtrs (if script nested proc)] + [DeclaredArgs 0..N-1]`.
    2. For slots `>= 4`: store value/address directly into `[rsp + 32 + (slot-4)*8]` (zero `push` instructions; `RSP` stays 16-byte aligned!).
    3. For slots `0..3`: load into `RCX/RDX/R8/R9` (or `XMM0..XMM3` for `dstcFloat` value args).
    4. For host calls (`dsoGlobal` / external address): emit **`mov rax, imm64` (`$48 $B8 imm64`); `call rax` (`$FF $D0`)** — reaches the entire 64-bit address space! (Intra-program script calls can still use `call rel32`.)
    5. Capture return: `mov [dest], rax/eax/ax/al` for integer/bool/pointer, or **`movss [dest], xmm0`** for `dstcFloat`!
- Update `SetupMemory` (`x64_Command.pas:410-507`), `AddRule_Move`, `BeginPath/ContinuePath/ArrayOffset/EndPath`, `AddRule_Clear`, `AddRule_ChrToStrMove`, `AddRule_RuntimeErrorOutOfRange`, `AddRule_Breakpoint/Enter/Exit` to use 64-bit pointers (`RAX`/`RCX`/`R10`), SSE2 float math (removing all x87 and the illegal `[ESP-4]` red-zone scratch), and Win64 register calls.

#### Step 2.6 — Host -> Script Entry Compatibility (`XDMScript.pas:494-603`)
- With Step 2.4 homing Win64 `RCX/RDX/R8/R9` + `[RSP+32+...]` into `[RBP+16+slot*8]`, `InvokeScriptStdCallWin64` (`XDMScript.pas:494-526`) **becomes ABI-compatible with JIT-compiled `.script` functions** for all pointer/integer callbacks (and extend `InvokeScriptStdCallWin64` with `TDSFunction` type awareness if any future callback passes `Single` by value into a script).

---

## 5. Verification & Test Matrix

Before flipping Win64 scripting on in `engine.dpr`, run a standalone FPC Win64 unit test harness (e.g., `tools/test_script_vm_win64.dpr` compiled via `tools/build_win64.py`) covering:

1. **Scalar & Control Flow:** `integer`, `longword`, `smallint`, `word`, `byte`, `char`, `boolean` arithmetic, signed/unsigned `div`/`mod` (verifying the `Item.Second` bug fix), shifts, bitwise ops, `if`/`case`/`for`/`while`/`repeat`, `break`/`continue`/`exit`.
2. **Floating Point (`Single`):** `float` literals, `int -> float` promotion, `+ - * /`, comparisons (`< <= > >= = <>`), negative floats, host callbacks taking `Single` in slots `0, 1, 2, 3, 4+` and returning `Single` via `XMM0`.
3. **Strings (`AnsiString`):** literals, concatenation (`+`), assignment (`:=`), comparisons (`= <> < <= > >=`), indexing (`s[i]` read + write via `_MoveChrToStr`), `ToInt`/`FromInt`/`ToFloat`/`FromFloat`/`Length`/`Pos`, scope-exit `_StringDestroy` (zero memory leaks), host callbacks taking `const`/`var`/by-value `AnsiString` and returning `AnsiString` (hidden `RCX` slot 0).
4. **Records (`class`/`record`) & Fixed Arrays (`array[L..U]`):** nested structs containing `string` + `pointer` + `float`, array indexing with non-zero lower bounds, range checking (`_RuntimeErrorOutOfRange`), value copy (`ADD_CLASSMOVE`/`ADD_ARRAYMOVE`), constructors/destructors on block exit and `goto`/`break`/`exit`.
5. **Nested Subprograms & Recursion:** `GetLevel = 1` and `GetLevel = 2` nested functions accessing outer locals via display chains + recursive calls.
6. **Extreme Host FFI & High-Address Stress:**
   - Call a 24-argument `var` host callback (`GetMapNeeded` signature) and verify all 24 mutated outputs.
   - Allocate host objects above 4 GB (via `VirtualAlloc(Pointer($200000000), ...)`) and verify `TScriptHandleTable` round-trips cleanly through `Integer` script handles while preserving `0`, `-1..-4`, and `$8000xxxx` `TGroupHandle`.
   - Trigger a Pascal exception inside a host callback called from a script, catch it in the host `try..except` around `TDSProgram.Evaluate`, and confirm clean Win64 SEH unwinding without process termination.
7. **Full Framework Smoke Test:** Load Cossacks 3's real `data/scripts/` global definitions + `CompileFramework` + `FFramework.Evaluate`, confirming `HasErrors = False` and `gVirtualProtectFails = 0`.
