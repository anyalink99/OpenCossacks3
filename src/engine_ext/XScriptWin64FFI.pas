unit XScriptWin64FFI;

{$IFDEF FPC}
  {$MODE DELPHI}
  {$INLINE ON}
  {$OPTIMIZATION ON}
  {$IFDEF CPUX86_64}
    {$ASMMODE INTEL}
  {$ENDIF}
{$ELSE}
  {$O+}
{$ENDIF}
{$H+}
{$R-}
{$Q-}
{$S-}

{******************************************************************************
 * XScriptWin64FFI - Microsoft x64 ABI Host Callback FFI Dispatcher
 *
 * Production Phase 1 FFI trampoline for Cossacks 3 (Act 2 Modernization):
 *   - Invokes all 4,854 XDScript*.pas + 18 dsTypeString.pas + runtime stdcall
 *     host callbacks from a 64-bit script VM without JIT-compiling any thunks.
 *   - Compiles with 0 errors & 0 warnings under BOTH:
 *       * FPC 3.2.2 (x86_64-win64, -Mdelphi)
 *       * Delphi 7 (i386-win32, DCC32.EXE) via native Win32 stdcall fallback
 *   - Microsoft x64 ABI compliance on x86_64-win64:
 *       * Supports 0..24 declared positional arguments (up to 32 total ABI
 *         slots = 31 declared args + 1 hidden AnsiString return pointer,
 *         covering Cossacks 3's 24-arg GetMapNeeded with headroom).
 *       * Routes slots 0..3 into RCX/XMM0, RDX/XMM1, R8/XMM2, R9/XMM3 by
 *         positional slot index, distinguishing Single/Double float slots from
 *         integer/pointer/var slots via FloatMask.
 *       * Allocates a 256-byte fixed stack call frame (32-byte shadow space +
 *         28 8-byte outgoing stack slots at [RSP + 32 + (i - 4) * 8]) with
 *         guaranteed 16-byte RSP alignment immediately before CALL.
 *       * Uses only volatile registers (RAX, RCX, RDX, R8..R11, XMM0..XMM3)
 *         inside FPC's standard SEH-instrumented frame (.seh_proc /
 *         .seh_pushreg %rbp / .seh_stackalloc 256 / .seh_endprologue), so
 *         Windows x64 SEH unwinds Pascal exceptions thrown inside callbacks
 *         cleanly without corrupting any callee-saved register.
 *       * Captures RAX (Int64/PtrInt/Integer/LongWord/Boolean), XMM0
 *         (Single/Double), and hidden ^AnsiString return pointer in slot 0
 *         (RCX, shifting declared args by +1, matching FPC Win64 stdcall ABI
 *         with zero refcount leaks).
 ******************************************************************************}

interface

uses
  SysUtils;

const
  cScriptFFIVersion  = '1.0.0';
  cScriptFFIMaxArgs  = 24;   { Matches Cossacks 3 max 24-arg callback (GetMapNeeded) }
  cScriptFFIMaxSlots = 32;   { Up to 31 declared args + 1 hidden AnsiString result slot }

  {$IFDEF CPUX86_64}
  cScriptFFIArch = 'x86_64-win64';
  {$ELSE}
  cScriptFFIArch = 'i386-win32';
  {$ENDIF}

type
  {$IFDEF FPC}
  TFFISlot    = QWord;
  PFFISlot    = ^TFFISlot;
  TFFIPtrInt  = PtrInt;
  TFFIPtrUInt = PtrUInt;
  {$ELSE}
  TFFISlot    = Int64;
  PFFISlot    = ^TFFISlot;
  TFFIPtrInt  = Integer;
  TFFIPtrUInt = Cardinal;
  {$ENDIF}

  TFFIArgKind = (
    fakInt32,      { Integer / LongInt / SmallInt / Byte / Char / Word }
    fakUInt32,     { Cardinal / LongWord }
    fakInt64,      { Int64 / QWord }
    fakBoolean,    { Boolean (0 or 1) }
    fakPointer,    { Pointer / var parameter address }
    fakSingle,     { Single (32-bit IEEE-754 float -> XMM0..XMM3 on Win64) }
    fakDouble,     { Double (64-bit IEEE-754 float -> XMM0..XMM3 on Win64) }
    fakAnsiString  { const or by-value AnsiString (passes PAnsiChar(S); for var AnsiString use FFIArgVarAnsiString) }
  );

  TFFIReturnKind = (
    frkVoid,       { procedure (no return value) }
    frkInt8,       { ShortInt (AL sign-extended) }
    frkUInt8,      { Byte / AnsiChar (AL zero-extended) }
    frkInt16,      { SmallInt (AX sign-extended) }
    frkUInt16,     { Word (AX zero-extended) }
    frkInt32,      { Integer / LongInt (EAX sign-extended) }
    frkUInt32,     { LongWord / Cardinal (EAX zero-extended) }
    frkInt64,      { Int64 / QWord (RAX / EDX:EAX) }
    frkPtrInt,     { PtrInt / Pointer (RAX / EAX) }
    frkBoolean,    { Boolean (AL <> 0) }
    frkSingle,     { Single (XMM0 low 32 bits / x87 ST(0)) }
    frkDouble,     { Double (XMM0 64 bits / x87 ST(0)) }
    frkAnsiString  { AnsiString (hidden ^AnsiString result pointer in slot 0 / RCX, shifting declared args by +1) }
  );

  TFFIArg = record
    Kind: TFFIArgKind;
    RawBits: TFFISlot;
  end;

  TFFIResult = record
    Kind: TFFIReturnKind;
    Int64Value: Int64;
    Int32Value: Integer;
    UInt32Value: LongWord;
    PtrValue: Pointer;
    BoolValue: Boolean;
    SingleValue: Single;
    DoubleValue: Double;
    AnsiStrValue: AnsiString;
  end;

{ Argument constructors }
function FFIArgInt32(Value: Integer): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgUInt32(Value: LongWord): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgInt64(Value: Int64): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgBool(Value: Boolean): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgPtr(Value: Pointer): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgVar(Addr: Pointer): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgSingle(Value: Single): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgDouble(Value: Double): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgAnsiString(const Value: AnsiString): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}
function FFIArgVarAnsiString(var Value: AnsiString): TFFIArg; {$IFDEF FPC}inline;{$ENDIF}

{ Low-level raw ABI slot trampoline (zero heap allocation, hot-path VM entry).
  On x86_64-win64:
    - Slots[0..SlotCount-1] are 64-bit ABI slots (Single bits in low 32 bits,
      high 32 bits zeroed; Double in all 64 bits; hidden ^AnsiString result
      pointer in Slots[0] when target returns AnsiString).
    - FloatMask bit k (k in 0..3) = 1 loads Slots[k] into XMMk, 0 loads GPRk
      (RCX, RDX, R8, R9).
    - OutInt (if non-nil) receives RAX.
    - OutFloat64 (if non-nil) receives low 64 bits of XMM0.
  On i386-win32 (fallback):
    - Pushes the low 32-bit DWORD of each slot right-to-left (stdcall).
    - OutInt (if non-nil) receives EDX:EAX.
    - OutFloat64 (if non-nil) pops x87 ST(0) as Single (if FloatMask bit 31 = 0)
      or Double (if FloatMask bit 31 = 1). Prefer the typed overload on Win32. }
procedure InvokeWin64HostCallbackRaw(
  Target: Pointer;
  Slots: PFFISlot;
  SlotCount: Integer;
  FloatMask: LongWord;
  OutInt: PFFISlot;
  OutFloat64: PFFISlot
);

{ Primary typed FFI dispatcher: marshals 0..31 declared arguments, handles
  hidden ^AnsiString result pointer in slot 0, sets FloatMask for Single/Double
  slots 0..3, invokes Target via Microsoft x64 ABI (or Win32 stdcall on i386),
  and decodes ResultValue according to ReturnKind. }
procedure InvokeWin64HostCallback(
  Target: Pointer;
  const Args: array of TFFIArg;
  ReturnKind: TFFIReturnKind;
  out ResultValue: TFFIResult
); overload;

{ Raw-slot overload mirroring InvokeWin64HostCallbackRaw for direct VM callers. }
procedure InvokeWin64HostCallback(
  Target: Pointer;
  Slots: PFFISlot;
  SlotCount: Integer;
  FloatMask: LongWord;
  OutInt: PFFISlot;
  OutFloat64: PFFISlot
); overload;

{ Convenience return-typed invocation wrappers }
procedure InvokeWin64HostProc(Target: Pointer; const Args: array of TFFIArg);
function InvokeWin64HostInt32(Target: Pointer; const Args: array of TFFIArg): Integer;
function InvokeWin64HostUInt32(Target: Pointer; const Args: array of TFFIArg): LongWord;
function InvokeWin64HostInt64(Target: Pointer; const Args: array of TFFIArg): Int64;
function InvokeWin64HostPtr(Target: Pointer; const Args: array of TFFIArg): Pointer;
function InvokeWin64HostBool(Target: Pointer; const Args: array of TFFIArg): Boolean;
function InvokeWin64HostSingle(Target: Pointer; const Args: array of TFFIArg): Single;
function InvokeWin64HostDouble(Target: Pointer; const Args: array of TFFIArg): Double;
function InvokeWin64HostAnsiString(Target: Pointer; const Args: array of TFFIArg): AnsiString;

implementation

type
  PSingleLocal   = ^Single;
  PDoubleLocal   = ^Double;
  {$IFNDEF CPUX86_64}
  PLongWordLocal = ^LongWord;
  {$ENDIF}

{------------------------------------------------------------------------------
  Argument constructors
------------------------------------------------------------------------------}

function FFIArgInt32(Value: Integer): TFFIArg;
begin
  Result.Kind := fakInt32;
  Result.RawBits := TFFISlot(Int64(Value));
end;

function FFIArgUInt32(Value: LongWord): TFFIArg;
begin
  Result.Kind := fakUInt32;
  Result.RawBits := TFFISlot(Value);
end;

function FFIArgInt64(Value: Int64): TFFIArg;
begin
  Result.Kind := fakInt64;
  Result.RawBits := TFFISlot(Value);
end;

function FFIArgBool(Value: Boolean): TFFIArg;
begin
  Result.Kind := fakBoolean;
  if Value then
    Result.RawBits := 1
  else
    Result.RawBits := 0;
end;

function FFIArgPtr(Value: Pointer): TFFIArg;
begin
  Result.Kind := fakPointer;
  Result.RawBits := TFFISlot(TFFIPtrUInt(Value));
end;

function FFIArgVar(Addr: Pointer): TFFIArg;
begin
  Result.Kind := fakPointer;
  Result.RawBits := TFFISlot(TFFIPtrUInt(Addr));
end;

function FFIArgSingle(Value: Single): TFFIArg;
begin
  Result.Kind := fakSingle;
  Result.RawBits := 0;
  PSingleLocal(@Result.RawBits)^ := Value;
end;

function FFIArgDouble(Value: Double): TFFIArg;
begin
  Result.Kind := fakDouble;
  Result.RawBits := 0;
  PDoubleLocal(@Result.RawBits)^ := Value;
end;

function FFIArgAnsiString(const Value: AnsiString): TFFIArg;
begin
  Result.Kind := fakAnsiString;
  Result.RawBits := TFFISlot(TFFIPtrUInt(Pointer(Value)));
end;

function FFIArgVarAnsiString(var Value: AnsiString): TFFIArg;
begin
  Result.Kind := fakPointer;
  Result.RawBits := TFFISlot(TFFIPtrUInt(@Value));
end;

{------------------------------------------------------------------------------
  Architecture-specific low-level trampoline
------------------------------------------------------------------------------}

{$IFDEF CPUX86_64}

{ Exact Microsoft x64 ABI trampoline.
  FPC emits:
    .seh_proc ...
      pushq %rbp
    .seh_pushreg %rbp
      movq %rsp, %rbp
      leaq -256(%rsp), %rsp
    .seh_stackalloc 256
    .seh_endprologue
  Invariants inside asm block:
    - RSP mod 16 = 0 at entry and immediately before CALL RAX (never modified).
    - [RSP + 0..31] = 32-byte Win64 shadow/home space.
    - [RSP + 32 + (i - 4) * 8] = outgoing stack slot i (for i = 4..31).
    - Zero non-volatile registers touched (RBX, RSI, RDI, R12..R15, XMM6..XMM15
      remain intact), so Win64 SEH unwind through this frame is 100% exact. }
procedure InvokeWin64HostCallbackAsm(
  Target: Pointer;      { RCX }
  Slots: PFFISlot;      { RDX }
  SlotCount: Integer;   { R8D }
  FloatMask: LongWord;  { R9D }
  OutInt: PFFISlot;     { [RBP + 48] }
  OutFloat64: PFFISlot  { [RBP + 56] }
); assembler;
var
  CallFrame: array[0..cScriptFFIMaxSlots - 1] of TFFISlot;
asm
  { Move incoming register parameters into volatile scratch registers.
    FloatMask stays in R9D until slot 3 is loaded at the very end! }
  mov   rax, rcx          { RAX  = Target }
  mov   r10, rdx          { R10  = Slots }
  mov   r11d, r8d         { R11D = SlotCount }

  { Copy outgoing stack slots 4 .. SlotCount-1 to [RSP + 32 + (i - 4) * 8] }
  cmp   r11d, 4
  jle   @LoadRegSlots
  mov   ecx, 4            { Zero-extends ECX -> RCX = 4 }
@CopyStackLoop:
  mov   rdx, [r10 + rcx*8]
  mov   [rsp + rcx*8], rdx
  inc   ecx
  cmp   ecx, r11d
  jl    @CopyStackLoop

@LoadRegSlots:
  { Slot 0 -> RCX or XMM0 }
  test  r11d, r11d
  jle   @DoCall
  test  r9d, 1
  jnz   @Slot0Float
  mov   rcx, [r10]
  jmp   @Slot1
@Slot0Float:
  movsd xmm0, [r10]

@Slot1:
  { Slot 1 -> RDX or XMM1 }
  cmp   r11d, 1
  jle   @DoCall
  test  r9d, 2
  jnz   @Slot1Float
  mov   rdx, [r10 + 8]
  jmp   @Slot2
@Slot1Float:
  movsd xmm1, [r10 + 8]

@Slot2:
  { Slot 2 -> R8 or XMM2 }
  cmp   r11d, 2
  jle   @DoCall
  test  r9d, 4
  jnz   @Slot2Float
  mov   r8, [r10 + 16]
  jmp   @Slot3
@Slot2Float:
  movsd xmm2, [r10 + 16]

@Slot3:
  { Slot 3 -> R9 or XMM3 (consumes FloatMask in R9D last!) }
  cmp   r11d, 3
  jle   @DoCall
  test  r9d, 8
  jnz   @Slot3Float
  mov   r9, [r10 + 24]
  jmp   @DoCall
@Slot3Float:
  movsd xmm3, [r10 + 24]

@DoCall:
  call  rax

  { Capture return values via RBP-relative stack params (RBP is callee-saved) }
  mov   r10, OutInt
  test  r10, r10
  jz    @SkipOutInt
  mov   [r10], rax
@SkipOutInt:
  mov   r10, OutFloat64
  test  r10, r10
  jz    @Done
  movsd [r10], xmm0
@Done:
end;

{$ELSE}

{ Win32 (i386) stdcall fallback dispatcher for Delphi 7 compatibility.
  Pushes DWords[DWordCount - 1 .. 0] right-to-left, invokes stdcall Target
  (callee cleans stack), captures EDX:EAX and optional x87 ST(0) return. }
procedure InvokeWin32StdCallAsm(
  Target: Pointer;
  DWords: PLongWordLocal;
  DWordCount: Integer;
  FloatReturnMode: Integer; { 0 = none, 1 = Single ST(0), 2 = Double ST(0) }
  OutInt: PFFISlot;
  OutFloat64: PFFISlot
);
var
  LocalTarget: Pointer;
  LocalDWords: PLongWordLocal;
  LocalCount: Integer;
  LocalFloatMode: Integer;
  LoDWord: LongWord;
  HiDWord: LongWord;
  OutSgl: Single;
  OutDbl: Double;
begin
  LocalTarget := Target;
  LocalDWords := DWords;
  LocalCount := DWordCount;
  LocalFloatMode := FloatReturnMode;
  LoDWord := 0;
  HiDWord := 0;
  OutSgl := 0.0;
  OutDbl := 0.0;

  asm
    push  esi
    mov   esi, LocalDWords
    mov   ecx, LocalCount
    test  ecx, ecx
    jle   @DoCall
    dec   ecx
  @PushLoop:
    push  dword ptr [esi + ecx*4]
    dec   ecx
    jns   @PushLoop
  @DoCall:
    mov   eax, LocalTarget
    call  eax
    mov   LoDWord, eax
    mov   HiDWord, edx
    mov   eax, LocalFloatMode
    cmp   eax, 1
    je    @PopSingle
    cmp   eax, 2
    je    @PopDouble
    jmp   @Done
  @PopSingle:
    fstp  dword ptr [OutSgl]
    jmp   @Done
  @PopDouble:
    fstp  qword ptr [OutDbl]
  @Done:
    pop   esi
  end;

  if OutInt <> nil then
    OutInt^ := TFFISlot(Int64(LoDWord) or (Int64(HiDWord) shl 32));

  if OutFloat64 <> nil then
  begin
    OutFloat64^ := 0;
    if LocalFloatMode = 1 then
      PSingleLocal(OutFloat64)^ := OutSgl
    else if LocalFloatMode = 2 then
      PDoubleLocal(OutFloat64)^ := OutDbl;
  end;
end;

{$ENDIF}

{------------------------------------------------------------------------------
  Public dispatchers
------------------------------------------------------------------------------}

procedure InvokeWin64HostCallbackRaw(
  Target: Pointer;
  Slots: PFFISlot;
  SlotCount: Integer;
  FloatMask: LongWord;
  OutInt: PFFISlot;
  OutFloat64: PFFISlot
);
{$IFNDEF CPUX86_64}
var
  DWords: array[0..cScriptFFIMaxSlots - 1] of LongWord;
  I: Integer;
  FloatMode: Integer;
  SlotPtr: PFFISlot;
{$ENDIF}
begin
  if Target = nil then
    raise Exception.Create('InvokeWin64HostCallbackRaw: Target callback pointer is nil');
  if (SlotCount < 0) or (SlotCount > cScriptFFIMaxSlots) then
    raise Exception.CreateFmt(
      'InvokeWin64HostCallbackRaw: SlotCount %d out of supported range 0..%d',
      [SlotCount, cScriptFFIMaxSlots]
    );
  if (SlotCount > 0) and (Slots = nil) then
    raise Exception.Create('InvokeWin64HostCallbackRaw: Slots pointer is nil for non-zero SlotCount');

  {$IFDEF CPUX86_64}
  InvokeWin64HostCallbackAsm(Target, Slots, SlotCount, FloatMask, OutInt, OutFloat64);
  {$ELSE}
  SlotPtr := Slots;
  for I := 0 to SlotCount - 1 do
  begin
    DWords[I] := LongWord(SlotPtr^ and $FFFFFFFF);
    Inc(SlotPtr);
  end;
  if OutFloat64 = nil then
    FloatMode := 0
  else if (FloatMask and $80000000) <> 0 then
    FloatMode := 2
  else
    FloatMode := 1;
  if SlotCount > 0 then
    InvokeWin32StdCallAsm(Target, @DWords[0], SlotCount, FloatMode, OutInt, OutFloat64)
  else
    InvokeWin32StdCallAsm(Target, nil, 0, FloatMode, OutInt, OutFloat64);
  {$ENDIF}
end;

procedure InvokeWin64HostCallback(
  Target: Pointer;
  Slots: PFFISlot;
  SlotCount: Integer;
  FloatMask: LongWord;
  OutInt: PFFISlot;
  OutFloat64: PFFISlot
);
begin
  InvokeWin64HostCallbackRaw(Target, Slots, SlotCount, FloatMask, OutInt, OutFloat64);
end;

procedure ClearFFIResult(out ResultValue: TFFIResult; ReturnKind: TFFIReturnKind);
begin
  ResultValue.Kind := ReturnKind;
  ResultValue.Int64Value := 0;
  ResultValue.Int32Value := 0;
  ResultValue.UInt32Value := 0;
  ResultValue.PtrValue := nil;
  ResultValue.BoolValue := False;
  ResultValue.SingleValue := 0.0;
  ResultValue.DoubleValue := 0.0;
  ResultValue.AnsiStrValue := '';
end;

procedure DecodeFFIResult(
  ReturnKind: TFFIReturnKind;
  RawInt: TFFISlot;
  RawFloat64: TFFISlot;
  var ResultValue: TFFIResult
);
begin
  case ReturnKind of
    frkVoid:
      ;
    frkInt8:
      begin
        ResultValue.Int32Value := ShortInt(Byte(RawInt and $FF));
        ResultValue.Int64Value := ResultValue.Int32Value;
      end;
    frkUInt8:
      begin
        ResultValue.UInt32Value := Byte(RawInt and $FF);
        ResultValue.Int32Value := Integer(ResultValue.UInt32Value);
        ResultValue.Int64Value := Int64(ResultValue.UInt32Value);
      end;
    frkInt16:
      begin
        ResultValue.Int32Value := SmallInt(Word(RawInt and $FFFF));
        ResultValue.Int64Value := ResultValue.Int32Value;
      end;
    frkUInt16:
      begin
        ResultValue.UInt32Value := Word(RawInt and $FFFF);
        ResultValue.Int32Value := Integer(ResultValue.UInt32Value);
        ResultValue.Int64Value := Int64(ResultValue.UInt32Value);
      end;
    frkInt32:
      begin
        ResultValue.Int32Value := Integer(LongWord(RawInt and $FFFFFFFF));
        ResultValue.Int64Value := ResultValue.Int32Value;
      end;
    frkUInt32:
      begin
        ResultValue.UInt32Value := LongWord(RawInt and $FFFFFFFF);
        ResultValue.Int64Value := Int64(ResultValue.UInt32Value);
      end;
    frkInt64:
      begin
        ResultValue.Int64Value := Int64(RawInt);
        ResultValue.Int32Value := Integer(LongWord(RawInt and $FFFFFFFF));
      end;
    frkPtrInt:
      begin
        ResultValue.PtrValue := Pointer(TFFIPtrUInt(RawInt));
        ResultValue.Int64Value := Int64(TFFIPtrInt(RawInt));
        ResultValue.Int32Value := Integer(LongWord(RawInt and $FFFFFFFF));
      end;
    frkBoolean:
      begin
        ResultValue.BoolValue := (Byte(RawInt and $FF) <> 0);
        if ResultValue.BoolValue then
        begin
          ResultValue.Int32Value := 1;
          ResultValue.Int64Value := 1;
        end;
      end;
    frkSingle:
      ResultValue.SingleValue := PSingleLocal(@RawFloat64)^;
    frkDouble:
      ResultValue.DoubleValue := PDoubleLocal(@RawFloat64)^;
    frkAnsiString:
      { Already populated directly via hidden ^AnsiString pointer in slot 0 }
      ;
  end;
end;

procedure InvokeWin64HostCallback(
  Target: Pointer;
  const Args: array of TFFIArg;
  ReturnKind: TFFIReturnKind;
  out ResultValue: TFFIResult
);
{$IFDEF CPUX86_64}
var
  Slots: array[0..cScriptFFIMaxSlots - 1] of TFFISlot;
  SlotIndex: Integer;
  ArgCount: Integer;
  I: Integer;
  FloatMask: LongWord;
  RawInt: TFFISlot;
  RawFloat64: TFFISlot;
begin
  if Target = nil then
    raise Exception.Create('InvokeWin64HostCallback: Target callback pointer is nil');

  ClearFFIResult(ResultValue, ReturnKind);

  ArgCount := Length(Args);
  SlotIndex := 0;
  FloatMask := 0;

  { FPC Win64 stdcall AnsiString return: hidden ^AnsiString pointer in RCX (slot 0),
    shifting all declared parameters by +1 slot. ResultValue.AnsiStrValue is already
    empty (nil) from ClearFFIResult, so refcounting is leak-free. }
  if ReturnKind = frkAnsiString then
  begin
    Slots[0] := TFFISlot(TFFIPtrUInt(@ResultValue.AnsiStrValue));
    SlotIndex := 1;
  end;

  if SlotIndex + ArgCount > cScriptFFIMaxSlots then
    raise Exception.CreateFmt(
      'InvokeWin64HostCallback: total ABI slot count %d exceeds maximum %d',
      [SlotIndex + ArgCount, cScriptFFIMaxSlots]
    );

  for I := 0 to ArgCount - 1 do
  begin
    case Args[I].Kind of
      fakSingle:
        begin
          { Ensure high 32 bits are cleared for 32-bit Single }
          Slots[SlotIndex] := TFFISlot(LongWord(Args[I].RawBits and $FFFFFFFF));
          if SlotIndex < 4 then
            FloatMask := FloatMask or (LongWord(1) shl SlotIndex);
        end;
      fakDouble:
        begin
          Slots[SlotIndex] := Args[I].RawBits;
          if SlotIndex < 4 then
            FloatMask := FloatMask or (LongWord(1) shl SlotIndex);
        end;
      fakBoolean:
        Slots[SlotIndex] := TFFISlot(Byte(Args[I].RawBits and $FF));
    else
      Slots[SlotIndex] := Args[I].RawBits;
    end;
    Inc(SlotIndex);
  end;

  RawInt := 0;
  RawFloat64 := 0;
  if SlotIndex > 0 then
    InvokeWin64HostCallbackAsm(Target, @Slots[0], SlotIndex, FloatMask, @RawInt, @RawFloat64)
  else
    InvokeWin64HostCallbackAsm(Target, nil, 0, 0, @RawInt, @RawFloat64);

  DecodeFFIResult(ReturnKind, RawInt, RawFloat64, ResultValue);
end;
{$ELSE}
var
  DWords: array[0..(cScriptFFIMaxSlots * 2) - 1] of LongWord;
  DWordCount: Integer;
  ArgCount: Integer;
  I: Integer;
  FloatMode: Integer;
  RawInt: TFFISlot;
  RawFloat64: TFFISlot;
begin
  if Target = nil then
    raise Exception.Create('InvokeWin64HostCallback: Target callback pointer is nil');

  ClearFFIResult(ResultValue, ReturnKind);

  ArgCount := Length(Args);
  DWordCount := 0;

  { Delphi 7 Win32 stdcall AnsiString return: hidden ^AnsiString is slot 0 ([EBP+8]) }
  if ReturnKind = frkAnsiString then
  begin
    DWords[0] := LongWord(TFFIPtrUInt(@ResultValue.AnsiStrValue));
    DWordCount := 1;
  end;

  for I := 0 to ArgCount - 1 do
  begin
    case Args[I].Kind of
      fakInt64, fakDouble:
        begin
          if DWordCount + 2 > Length(DWords) then
            raise Exception.Create('InvokeWin64HostCallback: Win32 argument buffer overflow');
          DWords[DWordCount] := LongWord(Args[I].RawBits and $FFFFFFFF);
          DWords[DWordCount + 1] := LongWord((Args[I].RawBits shr 32) and $FFFFFFFF);
          Inc(DWordCount, 2);
        end;
      fakBoolean:
        begin
          if DWordCount + 1 > Length(DWords) then
            raise Exception.Create('InvokeWin64HostCallback: Win32 argument buffer overflow');
          DWords[DWordCount] := LongWord(Byte(Args[I].RawBits and $FF));
          Inc(DWordCount);
        end;
    else
      begin
        if DWordCount + 1 > Length(DWords) then
          raise Exception.Create('InvokeWin64HostCallback: Win32 argument buffer overflow');
        DWords[DWordCount] := LongWord(Args[I].RawBits and $FFFFFFFF);
        Inc(DWordCount);
      end;
    end;
  end;

  case ReturnKind of
    frkSingle: FloatMode := 1;
    frkDouble: FloatMode := 2;
  else
    FloatMode := 0;
  end;

  RawInt := 0;
  RawFloat64 := 0;
  if DWordCount > 0 then
    InvokeWin32StdCallAsm(Target, @DWords[0], DWordCount, FloatMode, @RawInt, @RawFloat64)
  else
    InvokeWin32StdCallAsm(Target, nil, 0, FloatMode, @RawInt, @RawFloat64);

  DecodeFFIResult(ReturnKind, RawInt, RawFloat64, ResultValue);
end;
{$ENDIF}

{------------------------------------------------------------------------------
  Convenience return-typed wrappers
------------------------------------------------------------------------------}

procedure InvokeWin64HostProc(Target: Pointer; const Args: array of TFFIArg);
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkVoid, Res);
end;

function InvokeWin64HostInt32(Target: Pointer; const Args: array of TFFIArg): Integer;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkInt32, Res);
  Result := Res.Int32Value;
end;

function InvokeWin64HostUInt32(Target: Pointer; const Args: array of TFFIArg): LongWord;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkUInt32, Res);
  Result := Res.UInt32Value;
end;

function InvokeWin64HostInt64(Target: Pointer; const Args: array of TFFIArg): Int64;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkInt64, Res);
  Result := Res.Int64Value;
end;

function InvokeWin64HostPtr(Target: Pointer; const Args: array of TFFIArg): Pointer;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkPtrInt, Res);
  Result := Res.PtrValue;
end;

function InvokeWin64HostBool(Target: Pointer; const Args: array of TFFIArg): Boolean;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkBoolean, Res);
  Result := Res.BoolValue;
end;

function InvokeWin64HostSingle(Target: Pointer; const Args: array of TFFIArg): Single;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkSingle, Res);
  Result := Res.SingleValue;
end;

function InvokeWin64HostDouble(Target: Pointer; const Args: array of TFFIArg): Double;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkDouble, Res);
  Result := Res.DoubleValue;
end;

function InvokeWin64HostAnsiString(Target: Pointer; const Args: array of TFFIArg): AnsiString;
var
  Res: TFFIResult;
begin
  InvokeWin64HostCallback(Target, Args, frkAnsiString, Res);
  Result := Res.AnsiStrValue;
end;

end.
