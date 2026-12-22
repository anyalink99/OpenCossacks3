unit X64_Command;
{$I oc3.inc}

{ Instruction lists of the script x86 code generator (native unit X64_Command, code 0x528F94..0x52D7B0):
  TX64_Commands (VMT 0x528F74, instance size $10) holds a growable array of TX64Instruction records ($39 bytes)
  and the instruction emitters the script compiler (dsCompiler) and linker (X64_Linker) use. Each emitter
  builds instructions from operand records (X64_Argument) and the opcode library (x64_Library: mnemonic name +
  operand kinds) exactly like the game, so the encoder (X64_InstrStream) produces the same machine code.
  Ported from the disassembly of decomp/game-g/cossacks.exe. The records live only in memory while the script
  compiler emits code; they are never written to a file.
  Runtime helpers called by generated code (stdcall, addresses embedded as call immediates): 0x528F94 (zero
  memory), 0x528FA8 (set string character), 0x528FD8 (array index error message), DSProgram 0x51D010/0x51D0C4/
  0x51D174 (debugger hooks). On the 32-bit target the immediates are the 32-bit routine addresses like the game. }

interface

uses
  dsBase, X64_Immediate, X64_Argument;

type
  { one instruction to encode ($39 bytes, packed) }
  TX64Instruction = packed record
    Arg1: TX64Argument;         { 00 }
    Arg2: TX64Argument;         { 19 }
    Reserved32: Word;           { 32 }
    Info: Pointer;              { 34  x64_Library TX64_Mnemonic: +08 FModRM, +09 FPrefixes (Word),
                                      +0B FEscapeByte, +0C FOpcode, +0D/+13 operand kinds }
    Kind: Byte;                 { 38  0 instruction, 1 return marker, 2 symbol label, 3 symbol marker,
                                      4/5 block open/close, 6 jump, 7 conditional jump }
  end;
  PX64Instruction = ^TX64Instruction;
  TX64InstructionArray = array of TX64Instruction;

  { TX64_Commands (VMT 0x528F74, size $10) }
  TX64_Commands = class(TObject)
  public
    F4: TX64InstructionArray;                    { 04 }
    F8: Integer;                                 { 08  count }
    FC: Integer;                                 { 0C }
    constructor Create;                          { 0x5290E0 }
    destructor Destroy; override;                { 0x529124 }
    procedure Sub_0052914C(ACount: Integer);                                   { grow capacity }
    procedure Sub_00529180;                                                    { clear }
    function Sub_00529188(Other: TX64_Commands): Boolean;                      { append }
    function Sub_00529194(Index: Integer; Other: TX64_Commands): Boolean;      { insert list }
    function Sub_00529208(const Instr: TX64Instruction): Boolean;              { add }
    function Sub_00529268(const Instr: TX64Instruction; Index: Integer): Boolean; { set item }
    function Sub_00529294(Obj: TDSBaseObject; var Arg: TX64Argument; Width: Byte): Boolean; { constant operand }
    { FPU load of Obj (Dest = nil) or FPU memory operand of Obj in Dest^ }
    function Sub_005292CC(Block, Obj: TDSBaseObject; Reg: Byte; Dest: PX64Argument): Boolean;
    function Sub_00529718(Obj: TDSBaseObject): Byte;                          { width code of a value }
    { load Obj into register Reg (Width 0: natural width); Dest receives the register operand }
    function Sub_00529754(Block, Obj: TDSBaseObject; var Dest: TX64Argument; Reg, Width: Byte): Boolean;
    { memory operand of variable Obj seen from Block, dereferenced Level times (-1: all); Reg addresses frames }
    function Sub_0052988C(Block, Obj: TDSBaseObject; var Arg: TX64Argument; Reg: Byte; Level: Integer): Boolean;
    function Sub_00529B7C(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst := Src }
    function Sub_00529EA4(Block, Obj: TDSBaseObject): Boolean;               { ecx := pointer value }
    function Sub_00529F3C(Block, Obj: TDSBaseObject): Boolean;               { [Obj] := ecx }
    function Sub_00529FD4(Block, Obj: TDSBaseObject): Boolean;               { ecx := address of array/class value }
    function Sub_0052A074(Block, Obj: TDSBaseObject): Boolean;               { ecx += member offset }
    function Sub_0052A19C(Block, Obj, AType: TDSBaseObject): Boolean;        { ecx += index * element size }
    function Sub_0052A34C(Block, Obj: TDSBaseObject): Boolean;               { [Obj] := ecx }
    function Sub_0052A3E4(Block, Obj, Value: TDSBaseObject): Boolean;        { [Obj] += Value }
    function Sub_0052A4E8(Block: TDSBaseObject; Func: TDSFunction; ResultVar: TDSBaseObject): Boolean; { call }
    function Sub_0052A980(Block, Obj: TDSBaseObject; AType: TDSTypeBase; ByRef: Boolean): Boolean; { push argument }
    function Sub_0052AD2C(Prog: TObject; Skip: Boolean; A, B: Integer): Boolean; { debugger source point (Line, Column) }
    function Sub_0052AEE4(Prog: TObject; Flag: Boolean): Boolean;           { debugger: enter program }
    function Sub_0052B00C(Prog: TObject; Flag: Boolean): Boolean;           { leave program: result + return marker }
    function Sub_0052B254(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst += Src }
    function Sub_0052B4B8(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst -= Src }
    function Sub_0052B71C(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst /= Src }
    function Sub_0052BB38(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst := Dst mod Src }
    function Sub_0052BDFC(Block, Dst, Src: TDSBaseObject): Boolean;          { Dst *= Src }
    function Sub_0052C0D0(Block, Dst, Src: TDSBaseObject): Boolean;          { and }
    function Sub_0052C178(Block, Obj: TDSBaseObject): Boolean;               { not }
    function Sub_0052C1F4(Block, Dst, Src: TDSBaseObject): Boolean;          { or }
    function Sub_0052C29C(Block, Dst, Src: TDSBaseObject): Boolean;          { shl }
    function Sub_0052C4B0(Block, Dst, Src: TDSBaseObject): Boolean;          { shr }
    function Sub_0052C6C4(Block, Dst, Src: TDSBaseObject): Boolean;          { xor }
    function Sub_0052C76C(Sym: TDSBaseObject): Boolean;                     { add symbol label }
    function Sub_0052C7C4(Block, Lbl: TDSBaseObject): Boolean;              { jmp (Block unused) }
    function Sub_0052C838(Block, A, B: TDSBaseObject): Boolean;              { compare }
    function Sub_0052CC28(Block, A, B, Lbl: TDSBaseObject): Boolean;         { je }
    function Sub_0052CCF4(Block, A, B, Lbl: TDSBaseObject): Boolean;         { jl / jb }
    function Sub_0052CE24(Block, A, B, Lbl: TDSBaseObject): Boolean;         { jle / jbe }
    function Sub_0052CF54(Block, A, B, Lbl: TDSBaseObject): Boolean;         { jg / ja }
    function Sub_0052D084(Block, A, B, Lbl: TDSBaseObject): Boolean;         { jge / jae }
    function Sub_0052D1B4(Block, A, B, Lbl: TDSBaseObject): Boolean;         { jne }
    function Sub_0052D280: Boolean;                                           { open block (kind 4) }
    function Sub_0052D2B4: Boolean;                                           { close block (kind 5) }
    function Sub_0052D2F0(Sym: TDSBaseObject): Boolean;                       { symbol marker (kind 3) }
    function Sub_0052D32C(Block, Obj: TDSBaseObject): Boolean;               { zero a variable }
    function Sub_0052D598(Block, S, Index, C: TDSBaseObject): Boolean;       { S[Index] := C }
    function Sub_0052D684(Block, Line, Column, Arr, Index: TDSBaseObject): Boolean; { index error call }
  end;

procedure Sub_00528F94(P: Pointer; Size: Integer); stdcall;                    { zero memory }
procedure Sub_00528FA8(var S: AnsiString; Index: Integer; C: AnsiChar); stdcall; { set character }
procedure Sub_00528FD8(Line, Column: Integer; const Arr: AnsiString; Index: Integer); stdcall; { index error }
procedure Sub_005290BC(var Instr: TX64Instruction);                            { clear instruction }

threadvar
  { PORT: the compilation running on this thread writes hooks for the script trace only (DSManager.cPortTraceOnly) }
  PortTraceOnly: Boolean;

implementation

uses
  SysUtils, Variants, OSWCrossPlatform, X64_Types, x64_Library, DSProgram;

const
  cIndexError: AnsiString = 'Out of range: Line: %d, Column: %d, Array: %s, Index: %d';   { 0x529068 }
  cRuntimeError: AnsiString = 'Runtime-error';                                            { 0x5290AC }

{ ---- local helpers (inline forms of the native field stores) ---- }

{ I.Info := library entry of AName for the current operand kinds }
procedure Lib(var I: TX64Instruction; const AName: AnsiString);
begin
  I.Info := Sub_00522100.Sub_0052260C(AName, @I.Arg1, @I.Arg2);
end;

{ register operand: Kind 1, Reg.Kind 1 (general register), Reg.Index }
procedure SetReg(var A: TX64Argument; AWidth, AIndex: Byte);
begin
  Sub_0051B584(A, 1);
  A.Width := AWidth;
  A.Reg.Kind := 1;
  A.Reg.Index := AIndex;
end;

{ memory operand [Base]: Kind 2, Memory.Base = general register ABase }
procedure SetMem(var A: TX64Argument; AWidth, ABase: Byte);
begin
  Sub_0051B584(A, 2);
  A.Width := AWidth;
  A.Memory.Base.Kind := 1;
  A.Memory.Base.Index := ABase;
end;

{ immediate operand: Kind 3 }
procedure SetImm(var A: TX64Argument; AWidth: Byte; Value: LongInt);
begin
  Sub_0051B584(A, 3);
  A.Width := AWidth;
  Sub_0051B4DC(A.Immediate, Value);
end;

{ nesting level (virtual slot $04 returns it as an object-sized value) }
function Lvl(Obj: TDSBaseObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj.Sub_0051FBBC));
end;

function DataType(Obj: TDSBaseObject): TDSTypeBase; inline;
begin
  Result := TDSBaseDataObject(Obj).FDataType;
end;

{ 0x528F94 }
procedure Sub_00528F94(P: Pointer; Size: Integer); stdcall;
begin
  FillChar(P^, Size, 0);
end;

{ 0x528FA8 }
procedure Sub_00528FA8(var S: AnsiString; Index: Integer; C: AnsiChar); stdcall;
begin
  if (Index > 0) and (Index <= Length(S)) then
  begin
    UniqueString(S);
    S[Index] := C;
  end;
end;

{ 0x528FD8 }
procedure Sub_00528FD8(Line, Column: Integer; const Arr: AnsiString; Index: Integer); stdcall;
var
  S: AnsiString;
begin
  S := Format(cIndexError, [Line, Column, Arr, Index]);
  Sub_00891280(S, cRuntimeError);
end;

{ 0x5290BC }
procedure Sub_005290BC(var Instr: TX64Instruction);
begin
  Sub_0051B584(Instr.Arg1, 0);
  Sub_0051B584(Instr.Arg2, 0);
  Instr.Info := nil;
  Instr.Kind := 0;
end;

{ 0x5290E0 }
constructor TX64_Commands.Create;
begin
  F4 := nil;
  F8 := 0;
  FC := 0;
end;

{ 0x529124 }
destructor TX64_Commands.Destroy;
begin
  inherited Destroy;
end;

{ 0x52914C
  PORT: the original grows the list by $200 entries at a time. The longest script makes a list of 800,000 entries:
  FPC's heap copied it whole at each step and gave the old block back to Windows (seconds at the start and at the
  start of a game; the original's memory manager leaves room behind a grown block). A quarter more each time keeps the
  number of steps small. Only the room behind the entries differs: nothing reads it, and nothing keeps the address of
  an entry while the list grows. }
procedure TX64_Commands.Sub_0052914C(ACount: Integer);
begin
  if ACount >= Length(F4) then
    SetLength(F4, ACount + $200 + ACount div 4);
end;

{ 0x529180 }
procedure TX64_Commands.Sub_00529180;
begin
  F8 := 0;
end;

{ 0x529188 }
function TX64_Commands.Sub_00529188(Other: TX64_Commands): Boolean;
begin
  Result := Sub_00529194(F8, Other);
end;

{ 0x529194 }
function TX64_Commands.Sub_00529194(Index: Integer; Other: TX64_Commands): Boolean;
begin
  Result := False;
  if Other = nil then Exit;
  if Index > F8 then Exit;
  Sub_0052914C(F8 + Other.F8);
  if Index < F8 then
    Move(F4[Index], F4[Other.F8 + Index], (F8 - Index) * SizeOf(TX64Instruction));
  if Other.F4 <> nil then
    Move(Other.F4[0], F4[Index], Other.F8 * SizeOf(TX64Instruction));
  Inc(F8, Other.F8);
  Result := True;
end;

{ 0x529208 }
function TX64_Commands.Sub_00529208(const Instr: TX64Instruction): Boolean;
begin
  Result := False;
  if Instr.Info <> nil then
  begin
    if PByte(PAnsiChar(Instr.Info) + $0D)^ <> Instr.Arg1.Kind then Exit;
    if PByte(PAnsiChar(Instr.Info) + $13)^ <> Instr.Arg2.Kind then Exit;
  end
  else if Instr.Kind = 0 then
    Exit;
  if Length(F4) <= F8 then
    Sub_0052914C(F8 + 1);
  Inc(F8);
  if Sub_00529268(Instr, F8 - 1) then
    Result := True;
end;

{ 0x529268 }
function TX64_Commands.Sub_00529268(const Instr: TX64Instruction; Index: Integer): Boolean;
begin
  Result := False;
  if (Index >= 0) and (Index < F8) then
  begin
    F4[Index] := Instr;
    Result := True;
  end;
end;

{ 0x529294 }
function TX64_Commands.Sub_00529294(Obj: TDSBaseObject; var Arg: TX64Argument; Width: Byte): Boolean;
begin
  Result := False;
  if Obj = nil then Exit;
  Sub_0051B584(Arg, 3);
  Arg.Width := Width;
  Sub_0051B4DC(Arg.Immediate, LongInt(TDSConstant(Obj).Sub_00520830));
  Result := True;
end;

{ 0x5292CC }
function TX64_Commands.Sub_005292CC(Block, Obj: TDSBaseObject; Reg: Byte; Dest: PX64Argument): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) then Exit;
  Sub_005290BC(I);
  if Dest = nil then
  begin
    if Sub_0051F21C(Obj) then
    begin
      if TDSConstant(Obj).FValue = 1 then
      begin
        Lib(I, 'f.load.1');
        if not Sub_00529208(I) then Exit;
      end
      else if TDSConstant(Obj).FValue = 0 then
      begin
        Lib(I, 'f.load.0');
        if not Sub_00529208(I) then Exit;
      end
      else
      begin
        Sub_0051B584(I.Arg1, 2);
        I.Arg1.Width := 3;
        Sub_0051B4DC(I.Arg1.Memory.Displacement, LongInt(PtrInt(TDSConstant(Obj).Sub_00520808)));
        if Sub_0051F34C(DataType(Obj)) then
          Lib(I, 'f.load.f')
        else
          Lib(I, 'f.load.i');
        if not Sub_00529208(I) then Exit;
      end;
      Result := True;
    end
    else if Sub_0051F254(Obj) then
    begin
      if Sub_00529718(Obj) = 1 then
      begin
        if not Sub_00529754(Block, Obj, I.Arg2, Reg, 3) then Exit;
        SetMem(I.Arg1, 3, 4);                                   { [esp-4] }
        Sub_0051B4DC(I.Arg1.Memory.Displacement, LongInt($FFFFFFFC));
        Lib(I, 'mov.u');
        if not Sub_00529208(I) then Exit;
        Sub_0051B584(I.Arg2, 0);
        Lib(I, 'f.load.i');
        if not Sub_00529208(I) then Exit;
      end
      else
      begin
        if not Sub_0052988C(Block, Obj, I.Arg1, Reg, 0) then Exit;
        if Sub_0051F34C(DataType(Obj)) then
          Lib(I, 'f.load.f')
        else
          Lib(I, 'f.load.i');
        if not Sub_00529208(I) then Exit;
      end;
      Result := True;
    end;
  end
  else
  begin
    if Sub_0051F21C(Obj) then
    begin
      Sub_0051B584(Dest^, 2);
      Dest^.Width := 3;
      Sub_0051B4DC(Dest^.Memory.Displacement, LongInt(PtrInt(TDSConstant(Obj).Sub_00520808)));
      Result := True;
    end
    else if Sub_0051F254(Obj) then
    begin
      if Sub_00529718(Obj) = 1 then
      begin
        if not Sub_00529754(Block, Obj, I.Arg2, Reg, 3) then Exit;
        SetMem(I.Arg1, 3, 4);
        Sub_0051B4DC(I.Arg1.Memory.Displacement, LongInt($FFFFFFFC));
        Lib(I, 'mov.u');
        if not Sub_00529208(I) then Exit;
        Dest^ := I.Arg1;
      end
      else if not Sub_0052988C(Block, Obj, Dest^, Reg, 0) then
        Exit;
      Result := True;
    end;
  end;
end;

{ 0x529718 }
function TX64_Commands.Sub_00529718(Obj: TDSBaseObject): Byte;
begin
  if Sub_0051F270(Obj) then
    Result := Sub_00517E6C(TDSBaseDataObject(Obj).FDataType.Sub_0051FBD0)
  else if Sub_0051F28C(Obj) then
    Result := Sub_00517E6C(Obj.Sub_0051FBD0)
  else
    Result := 0;
end;

{ 0x529754 }
function TX64_Commands.Sub_00529754(Block, Obj: TDSBaseObject; var Dest: TX64Argument; Reg, Width: Byte): Boolean;
var
  I: TX64Instruction;
  W: Byte;
begin
  Result := False;
  W := Width;
  Sub_005290BC(I);
  if Sub_0051F21C(Obj) then
  begin
    if W = 0 then
      W := 3;
    if not Sub_00529294(Obj, I.Arg2, W) then Exit;
  end
  else
  begin
    if Sub_0051F3C8(Obj) then Exit;
    if Sub_0051F3F4(Obj) then Exit;
    if not Sub_0052988C(Block, Obj, I.Arg2, Reg, 0) then Exit;
    if W = 0 then
      W := I.Arg2.Width;
  end;
  Sub_0051B584(I.Arg1, 1);
  I.Arg1.Reg.Kind := 1;
  I.Arg1.Reg.Index := Reg;
  I.Arg1.Width := W;
  if W < I.Arg2.Width then
    I.Arg2.Width := W;
  if Sub_0051F1E8(Obj) then
    Lib(I, 'mov.s')
  else
    Lib(I, 'mov.u');
  if not Sub_00529208(I) then Exit;
  Dest := I.Arg1;
  Result := True;
end;

{ 0x52988C }
function TX64_Commands.Sub_0052988C(Block, Obj: TDSBaseObject; var Arg: TX64Argument; Reg: Byte;
  Level: Integer): Boolean;
var
  I: TX64Instruction;
  W: Byte;
  D, K: Integer;
  RT: TDSTypeBase;
begin
  Result := False;
  if Block = nil then Exit;
  if not Sub_0051F254(Obj) then Exit;
  if Level = -1 then
    Level := Obj.FTag + 1;
  if Level > Obj.FTag + 1 then Exit;
  if Level < 0 then Exit;
  if not (2 in DataType(Obj).FFlags) then
    if not Sub_0051F2A8(DataType(Obj)) then Exit;
  if (Level <> 0) or Sub_0051F3C8(Obj) or Sub_0051F3F4(Obj) then
    W := 3
  else
    W := Sub_00517E6C(DataType(Obj).Sub_0051FBD0);
  if W = 0 then Exit;
  Sub_005290BC(I);
  if 8 in Obj.FFlags then
  begin
    Sub_0051B584(Arg, 2);                                      { global: absolute symbol address }
    Arg.Width := W;
    Arg.Symbol := Obj;
    Arg.Fixup := 4;
  end
  else
  begin
    if not (10 in Obj.FFlags) then Exit;
    if Lvl(Block) <> Lvl(Obj) then
    begin
      if Lvl(Block) < Lvl(Obj) then Exit;
      D := Lvl(Block) - Lvl(Obj) + 1;                          { frame link slot of the outer routine }
      RT := TDSFunction(Block).FResultType;
      if Sub_0051F2A8(RT) or Sub_0051F32C(RT) or Sub_0051F36C(RT) then
        Inc(D);
      Sub_0051B584(I.Arg1, 1);
      I.Arg1.Width := 3;
      I.Arg1.Reg.Kind := 1;
      I.Arg1.Reg.Index := Reg;
      SetMem(I.Arg2, 3, 5);                                    { [ebp + D*4] }
      Sub_0051B4DC(I.Arg2.Memory.Displacement, D shl 2);
      Lib(I, 'mov.u');
      if not Sub_00529208(I) then Exit;
      SetMem(Arg, W, Reg);
      Arg.Symbol := Obj;
      Arg.Fixup := 4;
    end
    else
    begin
      SetMem(Arg, W, 5);                                       { [ebp + offset] }
      Arg.Symbol := Obj;
      Arg.Fixup := 4;
    end;
  end;
  if (Level <> Obj.FTag) and (Obj.FTag > Level) then
  begin
    Sub_0051B584(I.Arg1, 1);
    I.Arg1.Width := 3;
    I.Arg1.Reg.Kind := 1;
    I.Arg1.Reg.Index := Reg;
    I.Arg2 := Arg;
    I.Arg2.Width := 3;
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
    SetMem(I.Arg2, 3, Reg);                                    { reg := [reg] }
    Lib(I, 'mov.u');
    for K := 1 to Obj.FTag - Level - 1 do
      if not Sub_00529208(I) then Exit;
    Sub_0051B584(Arg, 2);
    Arg.Memory.Base.Kind := 1;
    Arg.Memory.Base.Index := Reg;
    Arg.Width := W;
  end;
  Result := True;
end;

{ 0x529B7C }
function TX64_Commands.Sub_00529B7C(Block, Dst, Src: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not ((Sub_0051F44C(Dst) and Sub_0051F44C(Src)) or (Sub_0051F47C(Dst) and Sub_0051F47C(Src)) or
    Sub_0051F500(Dst)) then Exit;
  Sub_005290BC(I);
  if Sub_0051F38C(DataType(Dst)) and not Sub_0051F38C(DataType(Src)) and Sub_0051F254(Src) then
  begin
    if not Sub_0052988C(Block, Src, I.Arg2, 0, 0) then Exit;
    SetReg(I.Arg1, 3, 1);
    Lib(I, 'lea');
    if not Sub_00529208(I) then Exit;
    if not Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
    SetReg(I.Arg2, 3, 1);
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
  end
  else if Sub_0051F34C(DataType(Dst)) <> Sub_0051F34C(DataType(Src)) then
  begin
    if not Sub_0051F34C(DataType(Dst)) then Exit;
    if Sub_0051F21C(Src) then
    begin
      if not Sub_0052988C(Block, Dst, I.Arg1, 1, 0) then Exit;
      Sub_0051B584(I.Arg2, 3);
      I.Arg2.Width := I.Arg1.Width;
      Sub_0051B4DC(I.Arg2.Immediate, TDSConstant(Src).Sub_0052085C);
      Lib(I, 'mov.u');
      if not Sub_00529208(I) then Exit;
    end
    else
    begin
      if not Sub_005292CC(Block, Src, 1, nil) then Exit;
      if not Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
      Lib(I, 'f.store.f.pop');
      if not Sub_00529208(I) then Exit;
    end;
  end
  else
  begin
    if not Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
    if Sub_0051F21C(Src) then
    begin
      if not Sub_00529294(Src, I.Arg2, I.Arg1.Width) then Exit;
    end
    else if not Sub_00529754(Block, Src, I.Arg2, 1, I.Arg1.Width) then
      Exit;
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x529EA4 }
function TX64_Commands.Sub_00529EA4(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F500(Obj) then Exit;
  Sub_005290BC(I);
  if not Sub_00529754(Block, Obj, I.Arg2, 1, 3) then Exit;
  SetReg(I.Arg1, 3, 1);
  Lib(I, 'mov.u');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x529F3C }
function TX64_Commands.Sub_00529F3C(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) then Exit;
  Sub_005290BC(I);
  if not Sub_0052988C(Block, Obj, I.Arg1, 0, -1) then Exit;
  SetReg(I.Arg2, 3, 1);
  Lib(I, 'mov.u');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x529FD4 }
function TX64_Commands.Sub_00529FD4(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if Block = nil then Exit;
  if not (Sub_0051F3C8(Obj) or Sub_0051F3F4(Obj)) then Exit;
  FillChar(I, SizeOf(I), 0);                                   { native: record left uninitialised }
  if not Sub_0052988C(Block, Obj, I.Arg2, 1, 0) then Exit;
  if Obj.FTag = 0 then
  begin
    SetReg(I.Arg1, 3, 1);
    Lib(I, 'lea');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52A074 }
function TX64_Commands.Sub_0052A074(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
  K: Integer;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) then Exit;
  if 8 in Obj.FFlags then Exit;
  if 10 in Obj.FFlags then
    if Lvl(Obj) >= Lvl(Block) then Exit;
  Sub_005290BC(I);
  SetReg(I.Arg1, 3, 1);
  Sub_0051B584(I.Arg2, 3);
  I.Arg2.Width := 3;
  I.Arg2.Symbol := Obj;
  I.Arg2.Fixup := 4;
  Lib(I, 'i.add');
  if not Sub_00529208(I) then Exit;
  if Obj.FTag > 0 then
  begin
    SetMem(I.Arg2, 3, 1);
    Lib(I, 'mov.u');
    for K := 1 to Obj.FTag do
      if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52A19C }
function TX64_Commands.Sub_0052A19C(Block, Obj, AType: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F270(Obj) then Exit;
  if not Sub_0051F28C(AType) then Exit;
  Sub_005290BC(I);
  if Sub_0051F254(Obj) then
  begin
    SetReg(I.Arg1, 3, 0);
    Sub_0051B584(I.Arg2, 3);
    I.Arg2.Width := 3;
    I.Arg2.Symbol := AType;
    I.Arg2.Fixup := 5;                                         { element size }
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
    if not Sub_0052988C(Block, Obj, I.Arg1, 2, 0) then Exit;
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'i.mul.u');
    if not Sub_00529208(I) then Exit;
    SetReg(I.Arg2, 3, 0);
  end
  else
  begin
    if not Sub_0051F2C8(DataType(Obj)) then Exit;
    Sub_0051B584(I.Arg2, 3);
    I.Arg2.Width := 3;
    I.Arg2.Symbol := AType;
    Sub_0051B4DC(I.Arg2.Immediate, TDSConstant(Obj).FIntValue);
    I.Arg2.Fixup := 6;                                         { index * element size }
  end;
  SetReg(I.Arg1, 3, 1);
  Lib(I, 'i.add');
  if not Sub_00529208(I) then Exit;
  Result := True;
end;

{ 0x52A34C }
function TX64_Commands.Sub_0052A34C(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) then Exit;
  Sub_005290BC(I);
  if not Sub_0052988C(Block, Obj, I.Arg1, 0, -1) then Exit;
  SetReg(I.Arg2, 3, 1);
  Lib(I, 'mov.u');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x52A3E4 }
function TX64_Commands.Sub_0052A3E4(Block, Obj, Value: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) or (Value = nil) then Exit;
  Sub_005290BC(I);
  if not Sub_0052988C(Block, Obj, I.Arg1, 0, -1) then Exit;
  if Sub_0051F21C(Value) then
  begin
    if not Sub_00529294(Value, I.Arg2, I.Arg1.Width) then Exit;
  end
  else if Sub_0051F254(Value) then
  begin
    if not Sub_00529754(Block, Value, I.Arg2, 1, I.Arg1.Width) then Exit;
  end
  else if Sub_0051F28C(Value) then
  begin
    Sub_0051B584(I.Arg2, 3);
    I.Arg2.Width := 3;
    I.Arg2.Symbol := Value;
    I.Arg2.Fixup := 5;
  end;
  Lib(I, 'i.add');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x52A4E8 }
function TX64_Commands.Sub_0052A4E8(Block: TDSBaseObject; Func: TDSFunction; ResultVar: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
  Big: Integer;
  K: Integer;
  RT: TDSTypeBase;
begin
  Result := False;
  if (Block = nil) or (Func = nil) then Exit;
  RT := Func.FResultType;
  if (RT <> nil) and (ResultVar <> nil) and (RT <> DataType(ResultVar)) then Exit;
  Sub_005290BC(I);
  Big := 0;                                                    { result passed by reference }
  if RT <> nil then
    if Sub_0051F2A8(RT) or Sub_0051F32C(RT) or Sub_0051F36C(RT) then
      Big := 1;
  if Func.FFlags * [8, 11] = [] then
  begin
    { nested routine: push the frame links }
    if Lvl(Func) = 0 then Exit;
    Sub_005290BC(I);
    SetMem(I.Arg1, 3, 5);
    Lib(I, 'push');
    if Lvl(Block) >= Lvl(Func) then
    begin
      for K := Lvl(Func) - 1 downto 0 do
      begin
        Sub_0051B4DC(I.Arg1.Memory.Displacement, (K + Big + 2) shl 2);
        if not Sub_00529208(I) then Exit;
      end;
    end
    else
    begin
      if Lvl(Block) + 1 <> Lvl(Func) then Exit;
      for K := Lvl(Block) - 1 downto 0 do
      begin
        Sub_0051B4DC(I.Arg1.Memory.Displacement, (K + Big + 2) shl 2);
        if not Sub_00529208(I) then Exit;
      end;
      if Big = 0 then
      begin
        Sub_005290BC(I);
        SetReg(I.Arg1, 3, 5);                                  { push ebp }
      end
      else
      begin
        Sub_005290BC(I);
        SetReg(I.Arg1, 3, 0);
        SetMem(I.Arg2, 3, 5);
        Sub_0051B4DC(I.Arg1.Memory.Displacement, Big shl 2);   { native stores the offset in Arg1 (quirk) }
        Lib(I, 'lea');
        if not Sub_00529208(I) then Exit;
        Sub_005290BC(I);
        SetReg(I.Arg1, 3, 0);
      end;
      Lib(I, 'push');
      if not Sub_00529208(I) then Exit;
    end;
  end;
  if Big <> 0 then
  begin
    if ResultVar = nil then Exit;
    if not Sub_0052A980(Block, ResultVar, RT, True) then Exit;
  end;
  Sub_0051B584(I.Arg1, 3);
  I.Arg1.Width := 3;
  I.Arg1.Symbol := Func;
  I.Arg1.Fixup := 2;
  Lib(I, 'call');
  if not Sub_00529208(I) then Exit;
  if (RT <> nil) and (Big = 0) then
  begin
    Sub_005290BC(I);
    if ResultVar <> nil then
    begin
      if not Sub_0052988C(Block, ResultVar, I.Arg1, 1, 0) then Exit;
      if Sub_0051F34C(RT) then
      begin
        Sub_0051B584(I.Arg2, 0);
        Lib(I, 'f.store.f.pop');
        if not Sub_00529208(I) then Exit;
      end
      else
      begin
        Sub_0051B584(I.Arg2, 1);
        I.Arg2.Width := Sub_00529718(RT);
        I.Arg2.Reg.Kind := 1;
        I.Arg2.Reg.Index := 0;
        if Sub_0051F1E8(RT) then
          Lib(I, 'mov.s')
        else
          Lib(I, 'mov.u');
        if not Sub_00529208(I) then Exit;
      end;
    end
    else if Sub_0051F34C(RT) then
    begin
      Sub_0051B584(I.Arg1, 1);
      I.Arg1.Reg.Kind := 4;                                    { st(0) }
      I.Arg1.Reg.Index := 0;
      Lib(I, 'f.free');
      if not Sub_00529208(I) then Exit;
    end;
  end;
  Result := True;
end;

{ 0x52A980 }
function TX64_Commands.Sub_0052A980(Block, Obj: TDSBaseObject; AType: TDSTypeBase; ByRef: Boolean): Boolean;
var
  I: TX64Instruction;
  W: Byte;
  K: Integer;
begin
  Result := False;
  if Block = nil then Exit;
  if not Sub_0051F270(Obj) then Exit;
  if not AType.Sub_00520010(DataType(Obj)) then Exit;
  if ByRef then
  begin
    if not Sub_0051F254(Obj) then Exit;
    if AType <> DataType(Obj) then Exit;
  end;
  Sub_005290BC(I);
  if Sub_0051F34C(AType) and Sub_0051F4A8(Obj) then
  begin
    { integer argument for a float parameter: convert on the stack }
    if ByRef then Exit;
    if not Sub_00529754(Block, Obj, I.Arg1, 0, 3) then Exit;
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    Sub_0051B584(I.Arg1, 2);
    I.Arg1.Memory.Base.Kind := 1;
    I.Arg1.Memory.Base.Index := 4;
    I.Arg1.Width := 3;
    Lib(I, 'f.load.i');
    if not Sub_00529208(I) then Exit;
    Lib(I, 'f.store.f.pop');
    if not Sub_00529208(I) then Exit;
    Result := True;
    Exit;
  end;
  if Sub_0051F21C(Obj) then
  begin
    if not Sub_00529294(Obj, I.Arg1, 3) then Exit;
  end
  else if ByRef then
  begin
    if not Sub_0052988C(Block, Obj, I.Arg2, 0, 0) then Exit;
    Sub_0051B584(I.Arg1, 1);
    I.Arg1.Width := 3;
    I.Arg1.Reg.Kind := 1;
    I.Arg1.Reg.Index := 0;
    if Obj.FTag = 0 then
    begin
      I.Arg2.Width := 3;
      Lib(I, 'lea');
      if not Sub_00529208(I) then Exit;
    end;
    Sub_0051B584(I.Arg2, 0);
  end
  else
  begin
    W := Sub_00529718(AType);
    if Byte(W - 1) < 3 then
    begin
      if Sub_00529718(Obj) = 3 then
      begin
        if not Sub_0052988C(Block, Obj, I.Arg1, 0, 0) then Exit;
      end
      else if not Sub_00529754(Block, Obj, I.Arg1, 0, 3) then
        Exit;
    end
    else
    begin
      if not Sub_0052988C(Block, Obj, I.Arg1, 0, 0) then Exit;
      if Sub_0051F36C(AType) then
      begin
        if not Sub_0052988C(Block, Obj, I.Arg1, 0, 0) then Exit;
      end
      else
      begin
        { value larger than 4 bytes: push its dwords from the last one }
        Lib(I, 'push');
        if AType.Sub_0051FBD0 > 4 then
        begin
          Sub_0051B4DC(I.Arg1.Memory.Displacement,
            LongInt((AType.Sub_0051FBD0 div 4 - 1) shl 2 + LongInt(Sub_0051B4EC(@I.Arg1.Memory.Displacement))));
          for K := 1 to AType.Sub_0051FBD0 div 4 - 1 do
          begin
            if not Sub_00529208(I) then Exit;
            Sub_0051B4DC(I.Arg1.Memory.Displacement, LongInt(Sub_0051B4EC(@I.Arg1.Memory.Displacement)) - 4);
          end;
        end;
      end;
    end;
  end;
  Lib(I, 'push');
  if not Sub_00529208(I) then Exit;
  Result := True;
end;

{ PORT: the hook the running compilation writes into the script }
function HookAddress(Debugger, Trace: Pointer): LongInt;
begin
  if PortTraceOnly then
    Result := LongInt(PtrInt(Trace))
  else
    Result := LongInt(PtrInt(Debugger));
end;

{ 0x52AD2C: push Column, Line, ebp, block; call the debugger source-point hook }
function TX64_Commands.Sub_0052AD2C(Prog: TObject; Skip: Boolean; A, B: Integer): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if Prog = nil then Exit;
  if not Skip then
  begin
    Sub_005290BC(I);
    SetImm(I.Arg1, 3, B);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, A);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetReg(I.Arg1, 3, 5);
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, LongInt(PtrInt(TDSProgram(Prog).F68)));
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, HookAddress(@Sub_0051D010, @PortTracePoint));
    I.Arg1.Fixup := 1;
    Lib(I, 'call');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52AEE4 }
function TX64_Commands.Sub_0052AEE4(Prog: TObject; Flag: Boolean): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if Flag then
  begin
    Sub_005290BC(I);
    SetReg(I.Arg1, 3, 5);
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, LongInt(PtrInt(TDSProgram(Prog).F68)));
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, HookAddress(@Sub_0051D0C4, @PortTraceEnter));
    I.Arg1.Fixup := 1;
    Lib(I, 'call');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52B00C }
function TX64_Commands.Sub_0052B00C(Prog: TObject; Flag: Boolean): Boolean;
var
  I: TX64Instruction;
  P: TDSProgram;
  T: TDSTypeBase;
begin
  Result := False;
  if Prog = nil then Exit;
  P := TDSProgram(Prog);
  if ((F8 > 0) and (F4[F8 - 1].Kind = 1)) or ((F8 > 1) and (F4[F8 - 2].Kind = 1)) then
  begin
    Result := True;
    Exit;
  end;
  if Flag then
  begin
    Sub_005290BC(I);
    SetReg(I.Arg1, 3, 5);
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, LongInt(PtrInt(P.F68)));
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, HookAddress(@Sub_0051D174, @PortTraceLeave));
    I.Arg1.Fixup := 1;
    Lib(I, 'call');
    if not Sub_00529208(I) then Exit;
  end;
  if P.F74 <> nil then
  begin
    Sub_005290BC(I);
    T := DataType(P.F74);
    if Sub_0051F34C(T) then
    begin
      if not Sub_0052988C(P, P.F74, I.Arg1, 0, 0) then Exit;
      Sub_0051B584(I.Arg2, 0);
      Lib(I, 'f.load.f');
      if not Sub_00529208(I) then Exit;
    end
    else if not (Sub_0051F2A8(T) or Sub_0051F36C(T) or Sub_0051F32C(T)) then
      if not Sub_00529754(P, P.F74, I.Arg1, 0, 0) then Exit;
  end;
  Sub_005290BC(I);
  I.Arg1.Symbol := P;
  I.Kind := 1;
  if Sub_00529208(I) then
    Result := True;
end;

{ shared shape of 0x52B254 (add) and 0x52B4B8 (sub) }
function ArithAddSub(Cmd: TX64_Commands; Block, Dst, Src: TDSBaseObject;
  const FOpF, FOpI, IOp: AnsiString): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not (Sub_0051F44C(Dst) or Sub_0051F500(Dst)) then Exit;
  if not (Sub_0051F44C(Src) or Sub_0051F500(Src)) then Exit;
  Sub_005290BC(I);
  if (DataType(Dst).FKind = 3) or (DataType(Src).FKind = 3) then
  begin
    if not Cmd.Sub_005292CC(Block, Dst, 0, nil) then Exit;
    if not Cmd.Sub_005292CC(Block, Src, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Src)) then
      Lib(I, FOpF)
    else
      Lib(I, FOpI);
    if not Cmd.Sub_00529208(I) then Exit;
    if not Cmd.Sub_005292CC(Block, Dst, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Dst)) then
      Lib(I, 'f.store.f.pop')
    else
      Lib(I, 'f.store.i.pop');
    if not Cmd.Sub_00529208(I) then Exit;
  end
  else
  begin
    if not Cmd.Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
    if Sub_0051F21C(Src) then
    begin
      if not Cmd.Sub_00529294(Src, I.Arg2, I.Arg1.Width) then Exit;
    end
    else if not Cmd.Sub_00529754(Block, Src, I.Arg2, 1, I.Arg1.Width) then
      Exit;
    Lib(I, IOp);
    if not Cmd.Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52B254 }
function TX64_Commands.Sub_0052B254(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := ArithAddSub(Self, Block, Dst, Src, 'f.add.f', 'f.add.i', 'i.add');
end;

{ 0x52B4B8 }
function TX64_Commands.Sub_0052B4B8(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := ArithAddSub(Self, Block, Dst, Src, 'f.sub.f', 'f.sub.i', 'i.sub');
end;

{ integer division part of 0x52B71C / 0x52BB38: eax := Dst, extend, div Src, Dst := eax (OutReg 0) or edx (2) }
function IntDivide(Cmd: TX64_Commands; Block, Dst, Src: TDSBaseObject; OutReg: Byte): Boolean;
var
  I: TX64Instruction;
  Tmp: TX64Argument;
begin
  Result := False;
  Sub_005290BC(I);
  if Cmd.Sub_00529718(Dst) = 1 then
  begin
    if not Cmd.Sub_00529754(Block, Dst, Tmp, 0, 2) then Exit;
  end
  else if not Cmd.Sub_00529754(Block, Dst, Tmp, 0, 0) then
    Exit;
  if Sub_0051F1E8(Dst) and (Tmp.Width > 1) then
  begin
    Sub_0051B584(I.Arg1, 1);
    I.Arg1.Width := Tmp.Width;
    I.Arg1.Reg.Kind := 1;
    I.Arg1.Reg.Index := 0;
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'i.extend.s');
    if not Cmd.Sub_00529208(I) then Exit;
  end
  else
  begin
    SetReg(I.Arg1, 3, 2);
    { native copies I.Arg2 onto itself here (Arg2 stays cleared) }
    Lib(I, 'xor');
    if not Cmd.Sub_00529208(I) then Exit;
  end;
  if Sub_0051F21C(Src) then
  begin
    if not Cmd.Sub_00529754(Block, Src, I.Arg1, 1, 0) then Exit;
  end
  else if not Cmd.Sub_0052988C(Block, Src, I.Arg1, 1, 0) then
    Exit;
  Sub_0051B584(I.Arg2, 0);
  if Sub_0051F1E8(Dst) then
    Lib(I, 'i.div.s')
  else
    Lib(I, 'i.div.u');
  if not Cmd.Sub_00529208(I) then Exit;
  if not Cmd.Sub_0052988C(Block, Dst, I.Arg1, 1, 0) then Exit;
  Sub_0051B584(I.Arg2, 1);
  I.Arg2.Width := I.Arg1.Width;
  I.Arg2.Reg.Kind := 1;
  I.Arg2.Reg.Index := OutReg;
  Lib(I, 'mov.u');
  if not Cmd.Sub_00529208(I) then Exit;
  Result := True;
end;

{ 0x52B71C }
function TX64_Commands.Sub_0052B71C(Block, Dst, Src: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not (Sub_0051F44C(Dst) or Sub_0051F500(Dst)) then Exit;
  if not (Sub_0051F44C(Src) or Sub_0051F500(Src)) then Exit;
  Sub_005290BC(I);
  if (DataType(Dst).FKind = 3) or (DataType(Src).FKind = 3) then
  begin
    if not Sub_005292CC(Block, Dst, 0, nil) then Exit;
    if not Sub_005292CC(Block, Src, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Src)) then
      Lib(I, 'f.div.f')
    else
      Lib(I, 'f.div.i');
    if not Sub_00529208(I) then Exit;
    if not Sub_005292CC(Block, Dst, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Dst)) then
      Lib(I, 'f.store.f.pop')
    else
      Lib(I, 'f.store.i.pop');
    if not Sub_00529208(I) then Exit;
    Result := True;
  end
  else
    Result := IntDivide(Self, Block, Dst, Src, 0);
end;

{ 0x52BB38 }
function TX64_Commands.Sub_0052BB38(Block, Dst, Src: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not Sub_0051F44C(Dst) then Exit;
  if not Sub_0051F44C(Src) then Exit;
  Sub_005290BC(I);
  if DataType(Dst).FKind = 3 then Exit;
  if DataType(Src).FKind = 3 then Exit;
  Result := IntDivide(Self, Block, Dst, Src, 2);
end;

{ 0x52BDFC }
function TX64_Commands.Sub_0052BDFC(Block, Dst, Src: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
  Tmp: TX64Argument;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not (Sub_0051F44C(Dst) or Sub_0051F500(Dst)) then Exit;
  if not (Sub_0051F44C(Src) or Sub_0051F500(Src)) then Exit;
  Sub_005290BC(I);
  if (DataType(Dst).FKind = 3) or (DataType(Src).FKind = 3) then
  begin
    if not Sub_005292CC(Block, Dst, 0, nil) then Exit;
    if not Sub_005292CC(Block, Src, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Src)) then
      Lib(I, 'f.mul.f')
    else
      Lib(I, 'f.mul.i');
    if not Sub_00529208(I) then Exit;
    if not Sub_005292CC(Block, Dst, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(Dst)) then
      Lib(I, 'f.store.f.pop')
    else
      Lib(I, 'f.store.i.pop');
    if not Sub_00529208(I) then Exit;
  end
  else
  begin
    if not Sub_0052988C(Block, Dst, I.Arg1, 1, 0) then Exit;
    if not Sub_00529754(Block, Src, Tmp, 0, I.Arg1.Width) then Exit;
    if Sub_0051F1E8(Dst) then
      Lib(I, 'i.mul.s')
    else
      Lib(I, 'i.mul.u');
    if not Sub_00529208(I) then Exit;
    Sub_0051B584(I.Arg2, 1);
    I.Arg2.Width := I.Arg1.Width;
    I.Arg2.Reg.Kind := 1;
    I.Arg2.Reg.Index := 0;
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ shared shape of 0x52C0D0 (and), 0x52C1F4 (or), 0x52C6C4 (xor) }
function BitOp(Cmd: TX64_Commands; Block, Dst, Src: TDSBaseObject; const Op: AnsiString): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  Sub_005290BC(I);
  if not Cmd.Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
  if not Cmd.Sub_00529754(Block, Src, I.Arg2, 1, I.Arg1.Width) then Exit;
  Lib(I, Op);
  if Cmd.Sub_00529208(I) then
    Result := True;
end;

{ 0x52C0D0 }
function TX64_Commands.Sub_0052C0D0(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := BitOp(Self, Block, Dst, Src, 'and');
end;

{ 0x52C178 }
function TX64_Commands.Sub_0052C178(Block, Obj: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Obj) then Exit;
  Sub_005290BC(I);
  if not Sub_0052988C(Block, Obj, I.Arg1, 0, 0) then Exit;
  Lib(I, 'not');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x52C1F4 }
function TX64_Commands.Sub_0052C1F4(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := BitOp(Self, Block, Dst, Src, 'or');
end;

{ shared shape of 0x52C29C (shl) and 0x52C4B0 (shr) }
function ShiftOp(Cmd: TX64_Commands; Block, Dst, Src: TDSBaseObject; const Op1, OpC8, OpCL: AnsiString): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if not Sub_0051F254(Dst) then Exit;
  if not Sub_0051F270(Src) then Exit;
  if not Sub_0051F2C8(DataType(Src)) then Exit;
  if Sub_0051F21C(Src) then
    if TDSConstant(Src).FValue = 0 then
    begin
      Result := True;
      Exit;
    end;
  Sub_005290BC(I);
  if not Cmd.Sub_0052988C(Block, Dst, I.Arg1, 0, 0) then Exit;
  if Sub_0051F21C(Src) then
  begin
    if not Sub_0051F4A8(Src) then Exit;
    if TDSConstant(Src).FValue = 1 then
    begin
      Sub_0051B584(I.Arg2, 0);
      Lib(I, Op1);
    end
    else
    begin
      if (TDSConstant(Src).FIntValue < 0) or (TDSConstant(Src).FIntValue > $FF) then Exit;
      Sub_0051B584(I.Arg2, 3);
      I.Arg2.Width := 1;
      Sub_0051B4DC(I.Arg2.Immediate, TDSConstant(Src).FIntValue);
      Lib(I, OpC8);
    end;
  end
  else
  begin
    if not Cmd.Sub_00529754(Block, Src, I.Arg2, 1, 0) then Exit;
    Sub_0051B584(I.Arg2, 0);
    Lib(I, OpCL);
  end;
  if Cmd.Sub_00529208(I) then
    Result := True;
end;

{ 0x52C29C }
function TX64_Commands.Sub_0052C29C(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := ShiftOp(Self, Block, Dst, Src, 'shl.1', 'shl.c8', 'shl.cl');
end;

{ 0x52C4B0 }
function TX64_Commands.Sub_0052C4B0(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := ShiftOp(Self, Block, Dst, Src, 'shr.1', 'shr.c8', 'shr.cl');
end;

{ 0x52C6C4 }
function TX64_Commands.Sub_0052C6C4(Block, Dst, Src: TDSBaseObject): Boolean;
begin
  Result := BitOp(Self, Block, Dst, Src, 'xor');
end;

{ 0x52C76C }
function TX64_Commands.Sub_0052C76C(Sym: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Sub_0051F238(Sym) or Sub_0051F3AC(Sym)) and TDSLabel(Sym).Sub_00520B9C then
  begin
    Sub_005290BC(I);
    I.Kind := 2;
    I.Arg1.Symbol := Sym;
    if Sub_00529208(I) then
      Result := True;
  end;
end;

{ 0x52C7C4 }
function TX64_Commands.Sub_0052C7C4(Block, Lbl: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if Lbl = nil then Exit;
  Sub_005290BC(I);
  Sub_0051B584(I.Arg1, 3);
  I.Arg1.Width := 3;
  I.Arg1.Symbol := Lbl;
  I.Arg1.Fixup := 2;
  I.Kind := 6;
  Lib(I, 'jmp');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x52C838 }
function TX64_Commands.Sub_0052C838(Block, A, B: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
  S: TScalar32;
  W: Byte;
begin
  Result := False;
  if not ((Sub_0051F44C(A) and Sub_0051F44C(B)) or (Sub_0051F47C(A) and Sub_0051F47C(B)) or
    ((Sub_0051F500(A) or Sub_0051F4A8(A)) and (Sub_0051F500(B) or Sub_0051F4A8(B)))) then Exit;
  Sub_005290BC(I);
  if (DataType(A).FKind = 3) or (DataType(B).FKind = 3) then
  begin
    if not Sub_005292CC(Block, A, 0, nil) then Exit;
    if not Sub_005292CC(Block, B, 0, @I.Arg1) then Exit;
    if Sub_0051F34C(DataType(B)) then
      Lib(I, 'f.cmp.f.pop')
    else
      Lib(I, 'f.cmp.i.pop');
    if not Sub_00529208(I) then Exit;
    Sub_005290BC(I);
    Lib(I, 'f.store.sw');
    if not Sub_00529208(I) then Exit;
    Lib(I, 'sahf');
    if not Sub_00529208(I) then Exit;
  end
  else
  begin
    { common width of the two operands }
    if Sub_0051F21C(A) and Sub_0051F21C(B) then
    begin
      Sub_0051B4DC(S, TDSConstant(A).FIntValue);
      W := Sub_0051B46C(S, DataType(A).FField2D);
      Sub_0051B4DC(S, TDSConstant(B).FIntValue);
      if Sub_0051B46C(S, DataType(B).FField2D) > W then
        W := Sub_0051B46C(S, DataType(B).FField2D);
    end
    else if Sub_0051F21C(A) then
    begin
      Sub_0051B4DC(S, TDSConstant(A).FIntValue);
      W := Sub_0051B46C(S, DataType(A).FField2D);
      if Sub_00529718(B) > W then
        W := Sub_00529718(B);
    end
    else if Sub_0051F21C(B) then
    begin
      Sub_0051B4DC(S, TDSConstant(B).FIntValue);
      W := Sub_0051B46C(S, DataType(B).FField2D);
      if Sub_00529718(A) > W then
        W := Sub_00529718(A);
    end
    else if DataType(A).Sub_0051FBD0 > DataType(B).Sub_0051FBD0 then
      W := Sub_00529718(A)
    else
      W := Sub_00529718(B);
    if Sub_0051F21C(A) or (Sub_00529718(A) <> W) then
    begin
      if not Sub_00529754(Block, A, I.Arg1, 0, W) then Exit;
    end
    else if not Sub_0052988C(Block, A, I.Arg1, 0, 0) then
      Exit;
    if Sub_0051F21C(B) then
    begin
      if not Sub_00529294(B, I.Arg2, W) then Exit;
    end
    else if (I.Arg1.Kind <> 2) and (Sub_00529718(B) = W) then
    begin
      if not Sub_0052988C(Block, B, I.Arg2, 1, 0) then Exit;
    end
    else if not Sub_00529754(Block, B, I.Arg2, 1, W) then
      Exit;
    Lib(I, 'cmp');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ conditional jump to Lbl (kind 7) }
function CondJump(Cmd: TX64_Commands; Lbl: TDSBaseObject; const Op: AnsiString): Boolean;
var
  I: TX64Instruction;
begin
  Sub_005290BC(I);
  Sub_0051B584(I.Arg1, 3);
  I.Arg1.Width := 3;
  I.Arg1.Symbol := Lbl;
  I.Arg1.Fixup := 2;
  Sub_0051B584(I.Arg2, 0);
  I.Kind := 7;
  Lib(I, Op);
  Result := Cmd.Sub_00529208(I);
end;

{ shared shape of 0x52CC28 (je) and 0x52D1B4 (jne) }
function EqJump(Cmd: TX64_Commands; Block, A, B, Lbl: TDSBaseObject; const Op: AnsiString): Boolean;
begin
  Result := False;
  if Lbl = nil then Exit;
  if Sub_0051F21C(A) and not Sub_0051F21C(B) then
  begin
    if not Cmd.Sub_0052C838(Block, B, A) then Exit;
  end
  else if not Cmd.Sub_0052C838(Block, A, B) then
    Exit;
  Result := CondJump(Cmd, Lbl, Op);
end;

{ ordered jumps 0x52CCF4/0x52CE24/0x52CF54/0x52D084: a constant left operand swaps the operands and uses the
  routine the game calls for that case (Swapped) }
type
  TX64CmpJump = function(Block, A, B, Lbl: TDSBaseObject): Boolean of object;

function OrdJump(Cmd: TX64_Commands; Block, A, B, Lbl: TDSBaseObject; Swapped: TX64CmpJump;
  const OpS, OpU: AnsiString): Boolean;
begin
  Result := False;
  if Lbl = nil then Exit;
  if Sub_0051F21C(A) and not Sub_0051F21C(B) then
  begin
    if Swapped(Block, B, A, Lbl) then
      Result := True;
    Exit;
  end;
  if not Cmd.Sub_0052C838(Block, A, B) then Exit;
  if (Sub_0051F1E8(A) or Sub_0051F1E8(B)) and not Sub_0051F4D4(A) and not Sub_0051F4D4(B) then
    Result := CondJump(Cmd, Lbl, OpS)
  else
    Result := CondJump(Cmd, Lbl, OpU);
end;

{ 0x52CC28 }
function TX64_Commands.Sub_0052CC28(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := EqJump(Self, Block, A, B, Lbl, 'je');
end;

{ 0x52CCF4 }
function TX64_Commands.Sub_0052CCF4(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := OrdJump(Self, Block, A, B, Lbl, Sub_0052D084, 'jl', 'jb');
end;

{ 0x52CE24 }
function TX64_Commands.Sub_0052CE24(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := OrdJump(Self, Block, A, B, Lbl, Sub_0052CF54, 'jle', 'jbe');
end;

{ 0x52CF54 }
function TX64_Commands.Sub_0052CF54(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := OrdJump(Self, Block, A, B, Lbl, Sub_0052CE24, 'jg', 'ja');
end;

{ 0x52D084 }
function TX64_Commands.Sub_0052D084(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := OrdJump(Self, Block, A, B, Lbl, Sub_0052CCF4, 'jge', 'jae');
end;

{ 0x52D1B4 }
function TX64_Commands.Sub_0052D1B4(Block, A, B, Lbl: TDSBaseObject): Boolean;
begin
  Result := EqJump(Self, Block, A, B, Lbl, 'jne');
end;

{ 0x52D280 }
function TX64_Commands.Sub_0052D280: Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  Sub_005290BC(I);
  I.Kind := 4;
  if Sub_00529208(I) then
  begin
    Inc(FC);
    Result := True;
  end;
end;

{ 0x52D2B4 }
function TX64_Commands.Sub_0052D2B4: Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if FC > 0 then
  begin
    Sub_005290BC(I);
    I.Kind := 5;
    if Sub_00529208(I) then
    begin
      Dec(FC);
      Result := True;
    end;
  end;
end;

{ 0x52D2F0 }
function TX64_Commands.Sub_0052D2F0(Sym: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if Sym <> nil then
  begin
    Sub_005290BC(I);
    I.Kind := 3;
    I.Arg1.Symbol := Sym;
    if Sub_00529208(I) then
      Result := True;
  end;
end;

{ 0x52D32C }
function TX64_Commands.Sub_0052D32C(Block, Obj: TDSBaseObject): Boolean;
var
  I, I2: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Obj = nil) then Exit;
  if not (2 in DataType(Obj).FFlags) then Exit;
  Sub_005290BC(I);
  if DataType(Obj).Sub_0051FBD0 <= 4 then
  begin
    if not Sub_0052988C(Block, Obj, I.Arg1, 0, 0) then Exit;
    Sub_005290BC(I2);
    Sub_0051B584(I2.Arg1, 1);
    I2.Arg1.Reg.Kind := 1;
    I2.Arg1.Reg.Index := 1;
    I2.Arg1.Width := I.Arg1.Width;
    I2.Arg2 := I2.Arg1;
    Lib(I2, 'xor');
    if not Sub_00529208(I2) then Exit;
    I.Arg2 := I2.Arg1;
    Lib(I, 'mov.u');
    if not Sub_00529208(I) then Exit;
  end
  else
  begin
    SetImm(I.Arg1, 3, DataType(Obj).Sub_0051FBD0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    if not Sub_0052988C(Block, Obj, I.Arg2, 0, 0) then Exit;
    SetReg(I.Arg1, 3, 0);
    Lib(I, 'lea');
    if not Sub_00529208(I) then Exit;
    Sub_0051B584(I.Arg2, 0);
    Lib(I, 'push');
    if not Sub_00529208(I) then Exit;
    SetImm(I.Arg1, 3, LongInt(PtrInt(@Sub_00528F94)));
    I.Arg1.Fixup := 1;
    Lib(I, 'call');
    if not Sub_00529208(I) then Exit;
  end;
  Result := True;
end;

{ 0x52D598 }
function TX64_Commands.Sub_0052D598(Block, S, Index, C: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (S = nil) or (Index = nil) or (C = nil) then Exit;
  if not (2 in DataType(S).FFlags) then Exit;
  Sub_0052A980(Block, C, DataType(C), False);                   { results not checked (as native) }
  Sub_0052A980(Block, Index, DataType(Index), False);
  Sub_0052A980(Block, S, DataType(S), True);
  Sub_005290BC(I);
  SetImm(I.Arg1, 3, LongInt(PtrInt(@Sub_00528FA8)));
  I.Arg1.Fixup := 1;
  Lib(I, 'call');
  if Sub_00529208(I) then
    Result := True;
end;

{ 0x52D684 }
function TX64_Commands.Sub_0052D684(Block, Line, Column, Arr, Index: TDSBaseObject): Boolean;
var
  I: TX64Instruction;
begin
  Result := False;
  if (Block = nil) or (Line = nil) or (Column = nil) or (Arr = nil) or (Index = nil) then Exit;
  Sub_0052A980(Block, Index, DataType(Index), False);           { results not checked (as native) }
  Sub_0052A980(Block, Arr, DataType(Arr), False);
  Sub_0052A980(Block, Column, DataType(Column), False);
  Sub_0052A980(Block, Line, DataType(Line), False);
  Sub_005290BC(I);
  SetImm(I.Arg1, 3, LongInt(PtrInt(@Sub_00528FD8)));
  I.Arg1.Fixup := 1;
  Lib(I, 'call');
  if Sub_00529208(I) then
    Result := True;
end;

end.
