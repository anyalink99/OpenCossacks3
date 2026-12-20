unit X64_Command;
{$I oc3.inc}

{ Instruction lists of the script x86 code generator (native unit X64_Command, code 0x528F94..0x52D7B0):
  TX64_Commands (VMT 0x528F74, instance size $10) holds a growable array of TX64Instruction records ($39 bytes).
  Ported from the disassembly of decomp/game-g/cossacks.exe. The records live only in memory while the script
  compiler emits code; they are never written to a file.
  PORT: only the list management routines (0x528F94..0x529294) are ported; the instruction emitters
  0x5292CC..0x52D684 are not (see .local/port/handoff/r21.md). }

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
    Kind: Byte;                 { 38  0 none, 1 call marker, 2 symbol label, 4/5 no code }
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
    function Sub_00529718(Obj: TDSBaseObject): Byte;                          { width code of a value }
    function Sub_0052D280: Boolean;                                           { open block (kind 4) }
    function Sub_0052D2B4: Boolean;                                           { close block (kind 5) }
    function Sub_0052D2F0(Sym: TDSBaseObject): Boolean;                       { symbol marker (kind 3) }
    { PORT: emitters used by X64_Linker 0x52EA54; bodies not ported, signatures from the call sites }
    function Sub_0052AD2C(Prog: TObject; Skip: Boolean; A, B: Integer): Boolean;
    function Sub_0052B00C(Prog: TObject; Flag: Boolean): Boolean;
    function Sub_0052C76C(Sym: TDSBaseObject): Boolean;                     { add symbol label }
  end;

procedure Sub_00528F94(P: Pointer; Size: Integer); stdcall;                    { zero memory }
procedure Sub_00528FA8(var S: AnsiString; Index: Integer; C: AnsiChar); stdcall; { set character }
procedure Sub_005290BC(var Instr: TX64Instruction);                            { clear instruction }

implementation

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

{ 0x528FD8: Format of a 4-argument message (format at 0x529068) passed to OSWCrossPlatform 0x891280.
  PORT: body missing (diagnostic only, not called by the ported routines). }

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

{ 0x52914C }
procedure TX64_Commands.Sub_0052914C(ACount: Integer);
begin
  if ACount >= Length(F4) then
    SetLength(F4, ACount + $200);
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

{ X64_Types 0x517E6C (local copy until X64_Types is ported): byte count -> width code }
function SizeCode(Size: Cardinal): Byte;
begin
  case Size of
    1: Result := 1;
    2: Result := 2;
    4: Result := 3;
    8: Result := 4;
    10: Result := 5;
    16: Result := 6;
  else
    Result := 0;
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

{ 0x529718 }
function TX64_Commands.Sub_00529718(Obj: TDSBaseObject): Byte;
begin
  if Sub_0051F270(Obj) then
    Result := SizeCode(TDSBaseDataObject(Obj).FDataType.Sub_0051FBD0)
  else if Sub_0051F28C(Obj) then
    Result := SizeCode(Obj.Sub_0051FBD0)
  else
    Result := 0;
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

{ 0x52AD2C }
function TX64_Commands.Sub_0052AD2C(Prog: TObject; Skip: Boolean; A, B: Integer): Boolean;
begin
  Result := False;  { PORT: body missing (0x52AD2C, 405 bytes) }
end;

{ 0x52B00C }
function TX64_Commands.Sub_0052B00C(Prog: TObject; Flag: Boolean): Boolean;
begin
  Result := False;  { PORT: body missing (0x52B00C, 530 bytes) }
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

end.
