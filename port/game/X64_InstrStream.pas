unit X64_InstrStream;
{$I oc3.inc}

{ Machine code encoder of the script x86 code generator (native unit X64_InstrStream, code 0x52D984..0x52E5F4):
  TX64_InstrStream (VMT 0x52D908, instance size $50) is a TX64_Commands whose instructions are encoded into a code
  buffer, with symbol and fixup tables resolved after encoding. Ported from the disassembly of
  decomp/game-g/cossacks.exe (the bundle carriers of this unit are not the game routines). The emitted bytes follow
  the original exactly. Everything here lives only in memory; nothing is written to a file. }

interface

uses
  GameUnit181, X64_Immediate, X64_Memory, X64_Argument, X64_Command, dsBase, DSProgram;

type
  { ModRM / SIB fields (3 bytes each, packed into one byte by X64_Instruction 0x521388 / X64_SIB 0x52D7D0) }
  TX64ModRM = packed record
    Mode: Byte;                 { 00 }
    Reg: Byte;                  { 01 }
    RM: Byte;                   { 02 }
  end;
  TX64SIB = packed record
    Scale: Byte;                { 00 }
    Index: Byte;                { 01 }
    Base: Byte;                 { 02 }
  end;

  { encoder state of one instruction (at TX64_InstrStream+$2C, $24 bytes; cleared by X64_Prefixes 0x52D820) }
  TX64EncodeState = packed record
    Prefixes: Word;             { 00  bit 0: $66, bit 1: $67 }
    PrefixByte: Byte;           { 02 }
    Opcode: Byte;               { 03 }
    ModRM: TX64ModRM;           { 04 }
    SIB: TX64SIB;               { 07 }
    Displacement: TScalar32;    { 0A }
    Immediate: TScalar32;       { 0E }
    Flags: Word;                { 12  1 prefixes, 2 prefix byte, 4 opcode, 8 ModRM, $10 SIB, $20/$40/$80 disp 8/16/32,
                                      $100/$200/$400 imm 8/16/32 }
    DispFixup: Byte;            { 14 }
    Reserved15: array[0..2] of Byte;
    DispSymbol: Pointer;        { 18 }
    ImmFixup: Byte;             { 1C }
    Reserved1D: array[0..2] of Byte;
    ImmSymbol: Pointer;         { 20 }
  end;

  { fixup ($10 bytes): Kind 1 relative to Target, 2 relative to symbol address, 3 absolute symbol address }
  TX64Fixup = record
    Offset: Integer;            { 00 }
    Kind: Byte;                 { 04 }
    Width: Byte;                { 05  X64_Types width code }
    Symbol: TDSBaseObject;      { 08 }
    Target: PtrInt;             { 0C }
  end;
  TX64FixupArray = array of TX64Fixup;

  { symbol position ($0C bytes) }
  TX64SymbolRef = record
    Offset: Integer;            { 00 }
    Kind: Byte;                 { 04 }
    Symbol: TDSBaseObject;      { 08 }
  end;
  TX64SymbolRefArray = array of TX64SymbolRef;

  { TX64_InstrStream (VMT 0x52D908, size $50) }
  TX64_InstrStream = class(TX64_Commands)
  public
    F10: Pointer;                                { 10  code buffer }
    F14: Integer;                                { 14  buffer size }
    F18: Integer;                                { 18  write position }
    F1C: TX64FixupArray;                         { 1C }
    F20: Integer;                                { 20  fixup count }
    F24: TX64SymbolRefArray;                     { 24 }
    F28: Integer;                                { 28  symbol count }
    F2C: TX64EncodeState;                        { 2C }
    constructor Create;                          { 0x52D984 }
    destructor Destroy; override;                { 0x52D9B4 }
    function Sub_0052DA48(var Instr: TX64Instruction): Boolean;                { encode one instruction }
    function Sub_0052DE34: Boolean;                                            { resolve symbols and fixups }
    procedure Sub_0052DFE4(Size: Integer);                                     { grow buffer }
    function Sub_0052E02C: Boolean;                                            { emit encoder state }
    function Sub_0052E2C0(Value: Byte): Boolean;                               { emit byte }
    function Sub_0052E2F0(var Code: Pointer; var Size: Integer): Boolean;      { assemble }
    function Sub_0052E378(Kind, Width: Byte; Symbol: Pointer; Target: PtrInt): Boolean; { add fixup }
    function Sub_0052E3E4(Symbol: TDSBaseObject): Boolean;                     { add symbol position }
    function Sub_0052E454: Boolean;                                            { resolve operand constants }
  end;

procedure Sub_0052D9FC(var Arg: TX64Argument);                                 { normalize memory operand }

implementation

{ PORT: local copies of tiny routines of units not ported yet (same behaviour as the game):
  X64_Types 0x517EC0, X64_Instruction 0x521388, X64_SIB 0x52D7B8/0x52D7D0, X64_Prefixes 0x52D820. }

{ X64_Types 0x517EC0: width code -> byte count }
function WidthBytes(W: Cardinal): Integer;
begin
  case W and $7F of
    1: Result := 1;
    2: Result := 2;
    3: Result := 4;
    4: Result := 8;
    5: Result := 10;
    6: Result := 16;
  else
    Result := 0;
  end;
end;

{ X64_Instruction 0x521388 }
function PackModRM(const M: TX64ModRM): Byte;
begin
  Result := Byte((M.Mode shl 6) or (M.Reg shl 3) or M.RM);
end;

{ X64_SIB 0x52D7D0 }
function PackSIB(const S: TX64SIB): Byte;
begin
  Result := Byte((S.Scale shl 6) or (S.Index shl 3) or S.Base);
end;

{ X64_SIB 0x52D7B8 }
function ScaleCode(A: Integer): Integer;
begin
  if (A < 0) or (A > 3) then
    Result := 0
  else
    Result := A;
end;

{ X64_Prefixes 0x52D820 }
procedure ClearEncodeState(var S: TX64EncodeState);
begin
  S.Flags := 0;
  S.Prefixes := 0;
  S.PrefixByte := 0;
  S.Opcode := 0;
  S.ModRM.Mode := 0; S.ModRM.Reg := 0; S.ModRM.RM := 0;
  S.SIB.Scale := 0; S.SIB.Index := 0; S.SIB.Base := 0;
  Sub_0051B4CC(S.Displacement);
  Sub_0051B4CC(S.Immediate);
  S.Flags := 0;
  S.DispFixup := 0;
  S.DispSymbol := nil;
  S.ImmFixup := 0;
  S.ImmSymbol := nil;
end;

function SymFlags(Obj: TDSBaseObject): Byte; inline;
begin
  Result := PByte(@Obj.FFlags)^;
end;

procedure PutBytes(Dest: PByte; Width: Byte; D: LongInt);
var
  B: PByte;
begin
  B := PByte(@D);
  if Width >= 1 then Dest^ := B^;
  if Width >= 2 then PByte(PAnsiChar(Dest) + 1)^ := PByte(PAnsiChar(B) + 1)^;
  if Width >= 3 then
  begin
    PByte(PAnsiChar(Dest) + 2)^ := PByte(PAnsiChar(B) + 2)^;
    PByte(PAnsiChar(Dest) + 3)^ := PByte(PAnsiChar(B) + 3)^;
  end;
end;

{ 0x52D984 (does not call the inherited constructor) }
constructor TX64_InstrStream.Create;
begin
  F10 := nil;
  F14 := 0;
  F18 := 0;
end;

{ 0x52D9B4 }
destructor TX64_InstrStream.Destroy;
begin
  if F10 <> nil then
    Sub_0051F1C0(F10, 0, F14);
  F18 := 0;
  F14 := 0;
  F10 := nil;
  inherited Destroy;
end;

{ 0x52D9FC }
procedure Sub_0052D9FC(var Arg: TX64Argument);
begin
  if Arg.Kind <> 2 then Exit;
  if (Arg.Memory.Index.Kind <> 0) and (Arg.Memory.Scale = 1) and (Arg.Memory.Base.Kind = 0) then
  begin
    Arg.Memory.Base := Arg.Memory.Index;
    Sub_0051B298(Arg.Memory.Index);
    Arg.Memory.Scale := 0;
  end
  else if (Arg.Memory.Index.Kind <> 0) and (Arg.Memory.Scale = 0) then
  begin
    Sub_0051B298(Arg.Memory.Index);
    Arg.Memory.Scale := 0;
  end;
end;

{ 0x52DA48 }
function TX64_InstrStream.Sub_0052DA48(var Instr: TX64Instruction): Boolean;
var
  Info: PByte;
  Form, W: Byte;
  RegArg, MemArg, DispArg, ImmArg: PX64Argument;
begin
  Result := False;
  ClearEncodeState(F2C);
  Sub_0052D9FC(Instr.Arg1);
  Sub_0052D9FC(Instr.Arg2);
  if Instr.Kind = 4 then begin Result := True; Exit; end;
  if Instr.Kind = 5 then begin Result := True; Exit; end;
  if Instr.Info = nil then
  begin
    if (Instr.Kind = 2) and (Sub_0051F238(TDSBaseObject(Instr.Arg1.Symbol)) or
      Sub_0051F3AC(TDSBaseObject(Instr.Arg1.Symbol))) then
      Result := Sub_0052E3E4(TDSBaseObject(Instr.Arg1.Symbol))
    else
      Result := True;
    Exit;
  end;
  Info := PByte(Instr.Info);
  RegArg := nil;
  MemArg := nil;
  DispArg := nil;
  ImmArg := nil;
  Form := PByte(PAnsiChar(Info) + 8)^;
  if (Form >= 1) and (Form <= 8) then
  begin
    if (Instr.Arg1.Kind = 2) and not (Instr.Arg2.Kind in [1, 2]) then
    begin
      MemArg := @Instr.Arg1;
      DispArg := @Instr.Arg1;
    end
    else if (Instr.Arg1.Kind = 1) and not (Instr.Arg2.Kind in [1, 2]) then
      MemArg := @Instr.Arg1;
    if Instr.Arg2.Kind = 3 then
      ImmArg := @Instr.Arg2;
  end
  else if Form = 9 then
  begin
    if (Instr.Arg1.Kind = 2) and (Instr.Arg2.Kind = 1) then
    begin
      RegArg := @Instr.Arg2;
      MemArg := @Instr.Arg1;
      DispArg := @Instr.Arg1;
    end
    else if (Instr.Arg1.Kind = 1) and (Instr.Arg2.Kind in [1, 2]) then
    begin
      RegArg := @Instr.Arg1;
      MemArg := @Instr.Arg2;
      if Instr.Arg2.Kind = 2 then
        DispArg := @Instr.Arg2;
    end;
  end
  else if Form = $0A then
  begin
    if (Instr.Arg1.Kind = 1) and not (Instr.Arg2.Kind in [1, 2]) then
    begin
      RegArg := @Instr.Arg1;
      MemArg := nil;
    end;
    if Instr.Arg2.Kind = 3 then
      ImmArg := @Instr.Arg2;
  end
  else
  begin
    if (Instr.Arg1.Kind = 2) and (Instr.Arg2.Kind <> 2) then
      DispArg := @Instr.Arg1
    else if (Instr.Arg2.Kind = 2) and (Instr.Arg1.Kind <> 2) then
      DispArg := @Instr.Arg2;
    if (Instr.Arg1.Kind = 3) and (Instr.Arg2.Kind <> 3) then
      ImmArg := @Instr.Arg1
    else if (Instr.Arg2.Kind = 3) and (Instr.Arg1.Kind <> 3) then
      ImmArg := @Instr.Arg2;
  end;

  F2C.Prefixes := PWord(PAnsiChar(Info) + 9)^;
  if F2C.Prefixes <> 0 then
    F2C.Flags := F2C.Flags or 1;
  if PByte(PAnsiChar(Info) + $0B)^ <> 0 then
  begin
    F2C.PrefixByte := PByte(PAnsiChar(Info) + $0B)^;
    F2C.Flags := F2C.Flags or 2;
  end;
  F2C.Opcode := PByte(PAnsiChar(Info) + $0C)^;
  F2C.Flags := F2C.Flags or 4;
  if ImmArg <> nil then
  begin
    W := ImmArg^.Width;
    if W <= 1 then
      F2C.Flags := F2C.Flags or $100
    else if W <= 2 then
      F2C.Flags := F2C.Flags or $200
    else
      F2C.Flags := F2C.Flags or $400;
  end;

  Form := PByte(PAnsiChar(Info) + 8)^;
  if (Form >= 1) and (Form <= 9) then
  begin
    if Form = 9 then
    begin
      if RegArg = nil then Exit;
      if MemArg = nil then Exit;
      F2C.ModRM.Reg := RegArg^.Reg.Index;
    end
    else
    begin
      if RegArg <> nil then Exit;
      if MemArg = nil then Exit;
      F2C.ModRM.Reg := Byte(Sub_0051B28C(Integer(Form) - 1));
    end;
    F2C.Flags := F2C.Flags or 8;
    if DispArg = nil then
    begin
      F2C.ModRM.RM := MemArg^.Reg.Index;
      F2C.ModRM.Mode := 3;
    end
    else
    begin
      if (MemArg^.Memory.Index.Kind <> 0) or
        ((MemArg^.Memory.Base.Kind <> 0) and (MemArg^.Memory.Base.Index = 4)) then
        F2C.Flags := F2C.Flags or $10;
      if MemArg^.Memory.Base.Kind = 0 then
      begin
        F2C.ModRM.RM := 5;
        F2C.ModRM.Mode := 0;
        F2C.Flags := F2C.Flags or $80;
      end
      else if MemArg^.Memory.Base.Index = 5 then
      begin
        F2C.ModRM.RM := 5;
        if Sub_0051B46C(MemArg^.Memory.Displacement, True) <= 1 then
        begin
          F2C.ModRM.Mode := 1;
          F2C.Flags := F2C.Flags or $20;
        end
        else
        begin
          F2C.ModRM.Mode := 2;
          F2C.Flags := F2C.Flags or $80;
        end;
      end
      else
      begin
        F2C.ModRM.RM := MemArg^.Memory.Base.Index;
        case Sub_0051B46C(MemArg^.Memory.Displacement, True) of
          0: F2C.ModRM.Mode := 0;
          1:
            begin
              F2C.ModRM.Mode := 1;
              F2C.Flags := F2C.Flags or $20;
            end;
          2, 3:
            begin
              F2C.ModRM.Mode := 2;
              F2C.Flags := F2C.Flags or $80;
            end;
        else
          Exit;
        end;
      end;
    end;
  end
  else if Form = $0A then
  begin
    if RegArg = nil then Exit;
    if MemArg <> nil then Exit;
    F2C.Opcode := Byte(F2C.Opcode + Byte(Sub_0051B288(RegArg^.Reg.Index)));
  end;

  if (F2C.Flags and $10) <> 0 then
  begin
    F2C.SIB.Base := DispArg^.Memory.Base.Index;
    if (DispArg^.Memory.Index.Kind = 0) or (DispArg^.Memory.Scale = 0) then
      F2C.SIB.Index := 4
    else
    begin
      F2C.SIB.Index := DispArg^.Memory.Index.Index;
      F2C.SIB.Scale := Byte(ScaleCode(Integer(Sub_0051B528(DispArg^.Memory.Scale))));
    end;
  end;
  if (F2C.Flags and $00E0) <> 0 then
  begin
    F2C.Displacement := DispArg^.Memory.Displacement;
    if DispArg^.Fixup <> 0 then
    begin
      F2C.DispSymbol := DispArg^.Symbol;
      F2C.DispFixup := DispArg^.Fixup;
    end;
  end;
  if (F2C.Flags and $0700) <> 0 then
  begin
    F2C.Immediate := ImmArg^.Immediate;
    if ImmArg^.Fixup <> 0 then
    begin
      F2C.ImmSymbol := ImmArg^.Symbol;
      F2C.ImmFixup := ImmArg^.Fixup;
    end;
  end;
  Result := Sub_0052E02C;
end;

{ 0x52DE34 }
function TX64_InstrStream.Sub_0052DE34: Boolean;
var
  I: Integer;
  O: TDSBaseObject;
  D: LongInt;
begin
  Result := False;
  Sub_0052DFE4(F18);
  for I := F28 - 1 downto 0 do
    with F24[I] do
      if not Symbol.Sub_0051FB6C(Pointer(PtrInt(Offset) + PtrInt(Self.F10))) then Exit;
  for I := F20 - 1 downto 0 do
    with F1C[I] do
    begin
      if Kind in [2, 3] then
      begin
        if WidthBytes(Width) + Offset > Self.F18 then Exit;
        O := Symbol;
        if O = nil then Exit;
        if (SymFlags(O) and 2) = 0 then Exit;
        if Kind = 2 then
          D := LongInt(PtrInt(O.FAddress) - (PtrInt(Self.F10) + Offset) - WidthBytes(Width))
        else
          D := LongInt(PtrInt(O.FAddress));
        PutBytes(PByte(PAnsiChar(Self.F10) + Offset), Width, D);
      end
      else if Kind = 1 then
      begin
        if WidthBytes(Width) + Offset > Self.F18 then Exit;
        D := LongInt(Target - (PtrInt(Self.F10) + Offset) - WidthBytes(Width));
        PutBytes(PByte(PAnsiChar(Self.F10) + Offset), Width, D);
      end;
    end;
  Result := True;
end;

{ 0x52DFE4: compares with the write position, as in the game }
procedure TX64_InstrStream.Sub_0052DFE4(Size: Integer);
begin
  if Size > F18 then
  try
    Sub_0051F1C0(F10, Size, F14);
    F14 := Size;
  except
  end;
end;

{ 0x52E02C }
function TX64_InstrStream.Sub_0052E02C: Boolean;
var
  Pref: Word;
begin
  Result := False;
  if (F2C.Flags and 1) <> 0 then
  begin
    Pref := F2C.Prefixes;
    if (Pref and 1) <> 0 then
    begin
      Sub_0052E2C0($66);
      Pref := Pref and $FFFE;
    end;
    if (Pref and 2) <> 0 then
    begin
      Sub_0052E2C0($67);
      Pref := Pref and $FFFD;
    end;
  end;
  if ((F2C.Flags and 2) <> 0) and not Sub_0052E2C0(F2C.PrefixByte) then Exit;
  if ((F2C.Flags and 4) <> 0) and not Sub_0052E2C0(F2C.Opcode) then Exit;
  if ((F2C.Flags and 8) <> 0) and not Sub_0052E2C0(PackModRM(F2C.ModRM)) then Exit;
  if ((F2C.Flags and $10) <> 0) and not Sub_0052E2C0(PackSIB(F2C.SIB)) then Exit;
  if (F2C.Flags and $80) <> 0 then
  begin
    if F2C.DispFixup <> 0 then
      Sub_0052E378(F2C.DispFixup, 3, F2C.DispSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Displacement))));
    if not Sub_0052E2C0(F2C.Displacement.Bytes[0]) then Exit;
    if not Sub_0052E2C0(F2C.Displacement.Bytes[1]) then Exit;
    if not Sub_0052E2C0(F2C.Displacement.Bytes[2]) then Exit;
    if not Sub_0052E2C0(F2C.Displacement.Bytes[3]) then Exit;
  end
  else if (F2C.Flags and $40) <> 0 then
  begin
    if F2C.DispFixup <> 0 then
      Sub_0052E378(F2C.DispFixup, 2, F2C.DispSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Displacement))));
    if not Sub_0052E2C0(F2C.Displacement.Bytes[0]) then Exit;
    if not Sub_0052E2C0(F2C.Displacement.Bytes[1]) then Exit;
  end
  else if (F2C.Flags and $20) <> 0 then
  begin
    if F2C.DispFixup <> 0 then
      Sub_0052E378(F2C.DispFixup, 1, F2C.DispSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Displacement))));
    if not Sub_0052E2C0(F2C.Displacement.Bytes[0]) then Exit;
  end;
  if (F2C.Flags and $400) <> 0 then
  begin
    if F2C.ImmFixup <> 0 then
      Sub_0052E378(F2C.ImmFixup, 3, F2C.ImmSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Immediate))));
    if not Sub_0052E2C0(F2C.Immediate.Bytes[0]) then Exit;
    if not Sub_0052E2C0(F2C.Immediate.Bytes[1]) then Exit;
    if not Sub_0052E2C0(F2C.Immediate.Bytes[2]) then Exit;
    if not Sub_0052E2C0(F2C.Immediate.Bytes[3]) then Exit;
  end
  else if (F2C.Flags and $200) <> 0 then
  begin
    if F2C.ImmFixup <> 0 then
      Sub_0052E378(F2C.ImmFixup, 2, F2C.ImmSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Immediate))));
    if not Sub_0052E2C0(F2C.Immediate.Bytes[0]) then Exit;
    if not Sub_0052E2C0(F2C.Immediate.Bytes[1]) then Exit;
  end
  else if (F2C.Flags and $100) <> 0 then
  begin
    if F2C.ImmFixup <> 0 then
      Sub_0052E378(F2C.ImmFixup, 1, F2C.ImmSymbol, PtrInt(LongInt(Sub_0051B4EC(@F2C.Immediate))));
    if not Sub_0052E2C0(F2C.Immediate.Bytes[0]) then Exit;
  end;
  Result := True;
end;

{ 0x52E2C0 }
function TX64_InstrStream.Sub_0052E2C0(Value: Byte): Boolean;
begin
  if F18 >= F14 then
    Sub_0052DFE4(F18 + $400);
  PByte(PAnsiChar(F10) + F18)^ := Value;
  Inc(F18);
  Result := True;
end;

{ 0x52E2F0: Size returns the buffer size, not the write position, as in the game }
function TX64_InstrStream.Sub_0052E2F0(var Code: Pointer; var Size: Integer): Boolean;
var
  I: Integer;
begin
  Result := False;
  if not Sub_0052E454 then Exit;
  for I := 0 to F8 - 1 do
    if not Sub_0052DA48(F4[I]) then Exit;
  if not Sub_0052DE34 then Exit;
  ClearEncodeState(F2C);
  Code := F10;
  Size := F14;
  F10 := nil;
  F28 := 0;
  F20 := 0;
  F14 := 0;
  F18 := 0;
  Result := True;
end;

{ 0x52E378 }
function TX64_InstrStream.Sub_0052E378(Kind, Width: Byte; Symbol: Pointer; Target: PtrInt): Boolean;
begin
  if Length(F1C) <= F20 then
    SetLength(F1C, F20 + $400);
  F1C[F20].Offset := F18;
  F1C[F20].Kind := Kind;
  F1C[F20].Width := Width;
  F1C[F20].Symbol := TDSBaseObject(Symbol);
  F1C[F20].Target := Target;
  Inc(F20);
  Result := True;
end;

{ 0x52E3E4 }
function TX64_InstrStream.Sub_0052E3E4(Symbol: TDSBaseObject): Boolean;
begin
  Result := False;
  if not (Sub_0051F238(Symbol) or Sub_0051F3AC(Symbol)) then Exit;
  if Length(F24) <= F28 then
    SetLength(F24, F28 + $400);
  F24[F28].Offset := F18;
  F24[F28].Kind := 3;
  F24[F28].Symbol := Symbol;
  Inc(F28);
  Result := True;
end;

{ 0x52E454 }
function TX64_InstrStream.Sub_0052E454: Boolean;
var
  I, K: Integer;
  P: PX64Instruction;
  Q: PX64Argument;
  B: Byte;
  X: LongInt;
  Sym: TDSBaseObject;
begin
  Result := False;
  for I := F8 - 1 downto 0 do
  begin
    P := @F4[I];
    Q := @P^.Arg1;
    for K := 1 to 2 do
    begin
      B := Q^.Fixup;
      Sym := TDSBaseObject(Q^.Symbol);
      if B in [5..7] then
      begin
        if (SymFlags(Sym) and 4) = 0 then Exit;
        if B = 6 then
          X := Sym.Sub_0051FBD0 * LongInt(Sub_0051B4EC(@Q^.Immediate))
        else if B = 7 then
          X := Sym.Sub_0051FBD0 + LongInt(Sub_0051B4EC(@Q^.Immediate))
        else
          X := Sym.Sub_0051FBD0;
        Sub_0051B4DC(Q^.Immediate, X);
        Q^.Fixup := 0;
      end
      else if B in [8..9] then
      begin
        if not (Sym is TDSProgram) then Exit;
        if (SymFlags(Sym) and 4) = 0 then Exit;
        if B = 8 then
          X := LongInt(PtrInt(TDSProgram(Sym).F78))
        else
          X := LongInt(PtrInt(TDSProgram(Sym).F7C));
        Sub_0051B4DC(Q^.Immediate, X);
        Q^.Fixup := 0;
      end
      else if B = 4 then
      begin
        if not Sub_0051F254(Sym) then Exit;
        if (SymFlags(Sym) and 2) = 0 then Exit;
        if Q^.Kind = 2 then
          X := LongInt(Sub_0051B4EC(@Q^.Memory.Displacement)) + LongInt(PtrInt(Sym.FAddress))
        else
          X := LongInt(Sub_0051B4EC(@Q^.Immediate)) + LongInt(PtrInt(Sym.FAddress));
        if Q^.Kind = 2 then
          Sub_0051B4DC(Q^.Memory.Displacement, X)
        else
          Sub_0051B4DC(Q^.Immediate, X);
        Q^.Fixup := 0;
      end;
      Q := @P^.Arg2;
    end;
  end;
  Result := True;
end;

end.
