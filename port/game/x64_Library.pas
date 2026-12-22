unit x64_Library;
{$I oc3.inc}

{ Opcode library of the script compiler: groups of mnemonics by name, each mnemonic an encoding entry
  (ModR/M form, prefixes, escape byte, opcode, two operand descriptors). Written from the game disassembly.
  The library global (0x902FD8) is filled by the unit start-up code (0x5226C8, table extracted from the game
  disassembly) with mnemonic description strings parsed by Sub_00522250 with the GameUnit368 tokenizer. }

interface

uses
  SysUtils, dsCommon, OSWPersistentClasses;

type
  TX64_LibMnemonics = class;

  TX64_ModRM_Type = (x64modrm_TypeNone, x64modrm_Type0, x64modrm_Type1, x64modrm_Type2, x64modrm_Type3,
    x64modrm_Type4, x64modrm_Type5, x64modrm_Type6, x64modrm_Type7, x64modrm_TypeR, x64modrm_TypeAdd);
  TX64_Prefix = (
    x64pref_OperSize, x64pref_AddrSize, x64pref_CS, x64pref_DS, x64pref_ES,
    x64pref_FS, x64pref_GS, x64pref_SS, x64pref_Lock, x64pref_Rep, x64pref_RepEq,
    x64pref_RepNEq, x64Pref_RexW, x64Pref_RexR, x64Pref_RexX, x64Pref_RexB);
  TX64_Prefixes = set of TX64_Prefix;

  TX64_ArgInfo = packed record
    Kind: Byte;
    DataType: Byte;
    Member1185: Byte;
    Sign: Byte;
    Member1127: Byte;
    Registers: Byte;
  end;

{$A-}  { native layout: FPrefixes at +09, InstanceSize $19 (X64_Command/X64_InstrStream read these offsets) }
  TX64_Mnemonic = class(TObject)
  public
    FParent: TX64_LibMnemonics;                  { 04 }
    FModRM: TX64_ModRM_Type;                     { 08 }
    FPrefixes: TX64_Prefixes;                    { 09 }
    FEscapeByte: Byte;                           { 0B }
    FOpcode: Byte;                               { 0C }
    FFirstOperand: TX64_ArgInfo;                 { 0D }
    FSecondOperand: TX64_ArgInfo;                { 13 }
    constructor Create(AParent: TX64_LibMnemonics);                     { 0x5221F0 }
    destructor Destroy; override;                                       { 0x522228 }
    function Sub_00522250(const Text: AnsiString): Boolean;             { parse the description }
  end;
{$A8}  // Delphi 7 {$A+}; in FPC {$A+} would select the default C alignment

  TX64_LibMnemonics = class(TObject)
  public
    FName: AnsiString;                           { 04 }
    FMnemonics: TDSList;                         { 08 }
    constructor Create(const AName: AnsiString);                        { 0x522108 }
    destructor Destroy; override;                                       { 0x522154 }
    function Sub_00522184(const Text: AnsiString): TX64_Mnemonic;       { add a parsed entry (nil if invalid) }
    function Sub_005221D4: Integer;                                     { count }
    function Sub_005221DC(Index: Integer): TX64_Mnemonic;               { entry }
  end;

  TX64_Library = class(TObject)
  public
    FLibMnemonics: TDSList;                      { 04 }
    constructor Create;                                                 { 0x52250C }
    destructor Destroy; override;                                       { 0x522548 }
    function Sub_00522578(Index: Integer): TX64_LibMnemonics;           { group }
    function Sub_0052258C(const AName: AnsiString): TX64_LibMnemonics;  { find group (case-insensitive) }
    function Sub_005225CC: Integer;                                     { group count }
    function Sub_005225D4(const AName: AnsiString): TX64_LibMnemonics;  { find or add group }
    { Arg1/Arg2 point at X64_Argument.TX64Argument records: byte 0 Kind, byte 1 Width }
    function Sub_0052260C(const AName: AnsiString; Arg1, Arg2: Pointer): TX64_Mnemonic;
  end;

function Sub_00522100: TX64_Library;                                    { the library global }
function Sub_005221C8(Group: TX64_LibMnemonics; const Text: AnsiString): TX64_LibMnemonics; { add entry, return group }

var
  G00902FD8: TX64_Library = nil;
  G00902FD4: Integer = 0;                                               { unit start-up counter }

implementation

uses
  GameUnit368, D7StrUtils;

function Sub_00522100: TX64_Library;
begin
  Result := G00902FD8;
end;

function Sub_005221C8(Group: TX64_LibMnemonics; const Text: AnsiString): TX64_LibMnemonics;
begin
  Group.Sub_00522184(Text);
  Result := Group;
end;

{ TX64_Mnemonic }

constructor TX64_Mnemonic.Create(AParent: TX64_LibMnemonics);
begin
  FParent := AParent;
  inherited Create;
end;

destructor TX64_Mnemonic.Destroy;
begin
  inherited Destroy;
end;

{ 0x522250: parses one description ("args: a[, b]  code: n  prefix: ...  modRM:"...") with the opcode tokenizer
  (GameUnit368, class reference 0x521470). The accepted token is the tokenizer's previous token (+24). }
function TX64_Mnemonic.Sub_00522250(const Text: AnsiString): Boolean;
var
  P: TX64_Tokenizer;
  Info: PByte;
  V: Integer;
  X: TX64_Token;
begin
  Result := False;
  P := TX64_Tokenizer.Create;
  P.Sub_00517400(Text);
  P.Sub_00517C98;
  if not P.Sub_00517DB4(1) then
  begin
    if P.Sub_00517DCC('args') then
    begin
      if not P.Sub_00517DB4($12) then
      begin
        P.Free;
        Exit;
      end;
      if P.Sub_00517DB4(6) then
      begin
        Info := PByte(P.FPrevX64.Sub_00521F30);
        FFirstOperand.Kind := Info[0];
        Info := PByte(P.FPrevX64.Sub_00521F30);
        FFirstOperand.Member1185 := Info[2];
        if FFirstOperand.Kind = 1 then
        begin
          Info := PByte(P.FPrevX64.Sub_00521F30);
          FFirstOperand.Member1127 := Info[4];
          Info := PByte(P.FPrevX64.Sub_00521F30);
          FFirstOperand.Registers := Info[5];
          if (FFirstOperand.Member1127 = 0) or (FFirstOperand.Registers = 0) then
          begin
            P.Free;
            Exit;
          end;
        end;
        if P.Sub_00517DB4($16) then
        begin
          if not P.Sub_00517DB4(6) then
          begin
            P.Free;
            Exit;
          end;
          Info := PByte(P.FPrevX64.Sub_00521F30);
          FSecondOperand.Kind := Info[0];
          Info := PByte(P.FPrevX64.Sub_00521F30);
          FSecondOperand.Member1185 := Info[2];
          if FSecondOperand.Kind = 1 then
          begin
            Info := PByte(P.FPrevX64.Sub_00521F30);
            FSecondOperand.Member1127 := Info[4];
            Info := PByte(P.FPrevX64.Sub_00521F30);
            FSecondOperand.Registers := Info[5];
            if (FSecondOperand.Member1127 = 0) or (FSecondOperand.Registers = 0) then
            begin
              P.Free;
              Exit;
            end;
          end;
        end;
      end;
    end;
    if P.Sub_00517DCC('code') and P.Sub_00517DB4($12) and P.Sub_00517DB4(3) then
    begin
      V := P.FPrevX64.FIntValue;
      if (V >= 0) and (V <= $FFFF) then
      begin
        FOpcode := Byte(V);
        if V > $FF then
          FEscapeByte := Byte(V shr 8);
        if P.Sub_00517DCC('prefix') then
        begin
          if not P.Sub_00517DB4($12) then
          begin
            P.Free;
            Exit;
          end;
          while True do
            if P.Sub_00517DCC('prAddress') then
              Include(FPrefixes, x64pref_AddrSize)
            else if P.Sub_00517DCC('prOperand') then
              Include(FPrefixes, x64pref_OperSize)
            else
              Break;
        end;
        if P.Sub_00517DCC('modrm') then
        begin
          if not P.Sub_00517DB4($12) then
          begin
            P.Free;
            Exit;
          end;
          if P.Sub_00517DB4(2) then
          begin
            X := P.FPrevX64;
            if X.FText <> '' then
            begin
              FModRM := TX64_ModRM_Type(X.Sub_00521DC8);
              if Ord(FModRM) = 0 then
              begin
                P.Free;
                Exit;
              end;
            end;
          end;
        end;
        Result := True;
      end;
    end;
  end;
  P.Free;
end;

{ TX64_LibMnemonics }

constructor TX64_LibMnemonics.Create(const AName: AnsiString);
begin
  FName := AName;
  FMnemonics := TDSList.Create;
end;

destructor TX64_LibMnemonics.Destroy;
begin
  FMnemonics.Sub_0089E1B4;
  inherited Destroy;
end;

function TX64_LibMnemonics.Sub_00522184(const Text: AnsiString): TX64_Mnemonic;
var
  O: TX64_Mnemonic;
begin
  O := TX64_Mnemonic.Create(Self);
  if not O.Sub_00522250(Text) then
    FreeAndNil(O)
  else
    FMnemonics.Sub_0089DD90(O);
  Result := O;
end;

function TX64_LibMnemonics.Sub_005221D4: Integer;
begin
  Result := FMnemonics.Count;
end;

function TX64_LibMnemonics.Sub_005221DC(Index: Integer): TX64_Mnemonic;
begin
  Result := TX64_Mnemonic(FMnemonics.Sub_0089DF30(Index));
end;

{ TX64_Library }

constructor TX64_Library.Create;
begin
  FLibMnemonics := TDSList.Create;
end;

destructor TX64_Library.Destroy;
begin
  FLibMnemonics.Sub_0089E1B4;
  inherited Destroy;
end;

function TX64_Library.Sub_00522578(Index: Integer): TX64_LibMnemonics;
begin
  Result := TX64_LibMnemonics(FLibMnemonics.Sub_0089DF30(Index));
end;

function TX64_Library.Sub_0052258C(const AName: AnsiString): TX64_LibMnemonics;
var
  I: Integer;
begin
  for I := Sub_005225CC - 1 downto 0 do
  begin
    Result := Sub_00522578(I);
    if D7SameText(Result.FName, AName) then Exit;
  end;
  Result := nil;
end;

function TX64_Library.Sub_005225CC: Integer;
begin
  Result := FLibMnemonics.Count;
end;

function TX64_Library.Sub_005225D4(const AName: AnsiString): TX64_LibMnemonics;
begin
  Result := Sub_0052258C(AName);
  if Result = nil then
  begin
    Result := TX64_LibMnemonics.Create(AName);
    FLibMnemonics.Sub_0089DD90(Result);
  end;
end;

function TX64_Library.Sub_0052260C(const AName: AnsiString; Arg1, Arg2: Pointer): TX64_Mnemonic;
var
  L: TX64_LibMnemonics;
  I, N: Integer;
  A1, A2: PByte;
  B: Byte;
begin
  Result := nil;
  A1 := Arg1;
  A2 := Arg2;
  L := Sub_005225D4(AName);
  if L = nil then Exit;
  N := L.Sub_005221D4;
  for I := 0 to N - 1 do
  begin
    Result := L.Sub_005221DC(I);
    B := Result.FFirstOperand.Kind;
    if B = A1[0] then
      if (B = 0) or (Result.FFirstOperand.Member1185 = A1[1]) then
      begin
        B := Result.FSecondOperand.Kind;
        if B = A2[0] then
          if (B = 0) or (Result.FSecondOperand.Member1185 = A2[1]) then
            Exit;
      end;
  end;
  Result := nil;
end;

procedure Sub_005226C8;   { unit initialization 0x5226C8: the mnemonic table }
var
  G: TX64_LibMnemonics;
begin
  G00902FD8 := TX64_Library.Create;
  G := G00902FD8.Sub_005225D4('mov.s');
  Sub_005221C8(G, 'args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"');
  Sub_005221C8(G, 'args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"');
  Sub_005221C8(G, 'args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"');
  Sub_005221C8(G, 'args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"');
  Sub_005221C8(G, 'args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"');
  Sub_005221C8(G, 'args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"');
  Sub_005221C8(G, 'args: gr_16, gr_8   code: $0FBE prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_8   code: $0FBE prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_8   code: $0FBE prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_8   code: $0FBE prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_16  code: $0FBF prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_16  code: $0FBF prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('mov.u');
  Sub_005221C8(G, 'args: gr_8,  gr_8   code: $8A   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   m_8   code: $8A   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   c_8   code: $B0   prefix:      modRM:"/+"');
  Sub_005221C8(G, 'args:  m_8,  gr_8   code: $88   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_8,   c_8   code: $C6   prefix:      modRM:"/0"');
  Sub_005221C8(G, 'args: gr_16, gr_16  code: $8B   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $8B   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  c_16  code: $B8   prefix: prOperand  modRM:"/+"');
  Sub_005221C8(G, 'args:  m_16, gr_16  code: $89   prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args:  m_16,  c_16  code: $C7   prefix: prOperand  modRM:"/0"');
  Sub_005221C8(G, 'args: gr_32, gr_32  code: $8B   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $8B   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  c_32  code: $B8   prefix:      modRM:"/+"');
  Sub_005221C8(G, 'args:  m_32, gr_32  code: $89   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32,  c_32  code: $C7   prefix:      modRM:"/0"');
  Sub_005221C8(G, 'args: gr_16, gr_8   code: $0FB6 prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_8   code: $0FB6 prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_8   code: $0FB6 prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_8   code: $0FB6 prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_16  code: $0FB7 prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_16  code: $0FB7 prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('nop');
  Sub_005221C8(G, 'code: $90');
  G := G00902FD8.Sub_005225D4('push');
  Sub_005221C8(G, 'args:  c_8   code: $6A prefix:      modRM:');
  Sub_005221C8(G, 'args:  m_16  code: $FF prefix: prOperand  modRM:"/6"');
  Sub_005221C8(G, 'args: gr_16  code: $50 prefix: prOperand  modRM:"/+"');
  Sub_005221C8(G, 'args:  c_16  code: $68 prefix: prOperand  modRM:');
  Sub_005221C8(G, 'args:  m_32  code: $FF prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args: gr_32  code: $50 prefix:      modRM:"/+"');
  Sub_005221C8(G, 'args:  c_32  code: $68 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('pop');
  Sub_005221C8(G, 'args:  m_16  code: $8F prefix: prOperand  modRM:"/0"');
  Sub_005221C8(G, 'args: gr_16  code: $58 prefix: prOperand  modRM:"/+"');
  Sub_005221C8(G, 'args:  m_32  code: $8F prefix:      modRM:"/0"');
  Sub_005221C8(G, 'args: gr_32  code: $58 prefix:      modRM:"/+"');
  G := G00902FD8.Sub_005225D4('lea');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $8D prefix: prOperand  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $8D prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('i.add');
  Sub_005221C8(G, 'args: gr_8,  gr_8   code: $02 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   m_8   code: $02 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   c_8   code: $80 prefix:     modRM:"/0"');
  Sub_005221C8(G, 'args:  m_8,   c_8   code: $80 prefix:     modRM:"/0"');
  Sub_005221C8(G, 'args:  m_8,  gr_8   code: $00 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16  code: $03 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $03 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/0"');
  Sub_005221C8(G, 'args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/0"');
  Sub_005221C8(G, 'args:  m_16, gr_16  code: $01 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32  code: $03 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $03 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  c_32  code: $81 prefix:     modRM:"/0"');
  Sub_005221C8(G, 'args:  m_32,  c_32  code: $81 prefix:     modRM:"/0"');
  Sub_005221C8(G, 'args:  m_32, gr_32  code: $01 prefix:     modRM:"/r"');
  G := G00902FD8.Sub_005225D4('i.sub');
  Sub_005221C8(G, 'args: gr_8,  gr_8   code: $2A prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   m_8   code: $2A prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   c_8   code: $80 prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_8,   c_8   code: $80 prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_8,  gr_8   code: $28 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16  code: $2B prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $2B prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/5"');
  Sub_005221C8(G, 'args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/5"');
  Sub_005221C8(G, 'args:  m_16, gr_16  code: $29 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32  code: $2B prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $2B prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  c_32  code: $81 prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_32,  c_32  code: $81 prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_32, gr_32  code: $29 prefix:     modRM:"/r"');
  G := G00902FD8.Sub_005225D4('i.mul.u');
  Sub_005221C8(G, 'args: gr_8   code: $F6 prefix:     modRM:"/4"');
  Sub_005221C8(G, 'args:  m_8   code: $F6 prefix:     modRM:"/4"');
  Sub_005221C8(G, 'args: gr_16  code: $F7 prefix: prOperand modRM:"/4"');
  Sub_005221C8(G, 'args:  m_16  code: $F7 prefix: prOperand modRM:"/4"');
  Sub_005221C8(G, 'args: gr_32  code: $F7 prefix:     modRM:"/4"');
  Sub_005221C8(G, 'args:  m_32  code: $F7 prefix:     modRM:"/4"');
  G := G00902FD8.Sub_005225D4('i.mul.s');
  Sub_005221C8(G, 'args: gr_8           code: $F6   prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_8           code: $F6   prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args: gr_16          code: $F7   prefix: prOperand modRM:"/5"');
  Sub_005221C8(G, 'args:  m_16          code: $F7   prefix: prOperand modRM:"/5"');
  Sub_005221C8(G, 'args: gr_16,  gr_16  code: $0FAF prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,   m_16  code: $0FAF prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,   c_16  code: $69   prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32          code: $F7   prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args:  m_32          code: $F7   prefix:     modRM:"/5"');
  Sub_005221C8(G, 'args: gr_32,  gr_32  code: $0FAF prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,   m_32  code: $0FAF prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,   c_32  code: $69   prefix:     modRM:"/r"');
  G := G00902FD8.Sub_005225D4('i.div.u');
  Sub_005221C8(G, 'args: gr_8   code: $F6 prefix:     modRM:"/6"');
  Sub_005221C8(G, 'args:  m_8   code: $F6 prefix:     modRM:"/6"');
  Sub_005221C8(G, 'args: gr_16  code: $F7 prefix: prOperand modRM:"/6"');
  Sub_005221C8(G, 'args:  m_16  code: $F7 prefix: prOperand modRM:"/6"');
  Sub_005221C8(G, 'args: gr_32  code: $F7 prefix:     modRM:"/6"');
  Sub_005221C8(G, 'args:  m_32  code: $F7 prefix:     modRM:"/6"');
  G := G00902FD8.Sub_005225D4('i.div.s');
  Sub_005221C8(G, 'args: gr_8   code: $F6 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args:  m_8   code: $F6 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args: gr_16  code: $F7 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args:  m_16  code: $F7 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args: gr_32  code: $F7 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args:  m_32  code: $F7 prefix:     modRM:"/7"');
  G := G00902FD8.Sub_005225D4('i.extend.s');
  Sub_005221C8(G, 'args:  ax  code: $98');
  Sub_005221C8(G, 'args: eax  code: $99');
  G := G00902FD8.Sub_005225D4('int3');
  Sub_005221C8(G, 'code: $CC prefix: modRM:');
  G := G00902FD8.Sub_005225D4('ret');
  Sub_005221C8(G, 'args:  c_16   code: $C2 prefix: modRM:');
  Sub_005221C8(G, 'args:         code: $C3 prefix: modRM:');
  G := G00902FD8.Sub_005225D4('call');
  Sub_005221C8(G, 'args:  c_16   code: $E8 prefix: prOperand  modRM:');
  Sub_005221C8(G, 'args:  c_32   code: $E8 prefix:      modRM:');
  Sub_005221C8(G, 'args: gr_32   code: $FF prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args:  m_32   code: $FF prefix:      modRM:"/2"');
  G := G00902FD8.Sub_005225D4('jmp');
  Sub_005221C8(G, 'args:  c_8   code: $EB prefix:      modRM:');
  Sub_005221C8(G, 'args:  m_16  code: $FF prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args: gr_16  code: $FF prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  c_16  code: $E9 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  m_32  code: $FF prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args: gr_32  code: $FF prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  c_32  code: $E9 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('cmp');
  Sub_005221C8(G, 'args:  m_8,  gr_8   code: $38 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args:  m_8,   c_8   code: $80 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args: gr_8,  gr_8   code: $38 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   m_8   code: $3A prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_8,   c_8   code: $80 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args:  m_16,  c_8   code: $83 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args:  m_16,  c_16  code: $81 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args:  m_16, gr_16  code: $39 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  c_8   code: $83 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args: gr_16,  c_16  code: $81 prefix: prOperand modRM:"/7"');
  Sub_005221C8(G, 'args: gr_16,  m_16  code: $3B prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16  code: $39 prefix: prOperand modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32, gr_32  code: $39 prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32,  c_8   code: $83 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args:  m_32,  c_32  code: $81 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args: gr_32,  c_8   code: $83 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args: gr_32,  c_32  code: $81 prefix:     modRM:"/7"');
  Sub_005221C8(G, 'args: gr_32,  m_32  code: $3B prefix:     modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32  code: $39 prefix:     modRM:"/r"');
  G := G00902FD8.Sub_005225D4('sahf');
  Sub_005221C8(G, 'code: $9E');
  G := G00902FD8.Sub_005225D4('je');
  Sub_005221C8(G, 'args:  c_8   code: $74   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F84 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F84 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jne');
  Sub_005221C8(G, 'args:  c_8   code: $75   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F85 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F85 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jle');
  Sub_005221C8(G, 'args:  c_8   code: $7E   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F8E prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F8E prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jbe');
  Sub_005221C8(G, 'args:  c_8   code: $76   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F86 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F86 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jl');
  Sub_005221C8(G, 'args:  c_8   code: $7C   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F8C prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F8C prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jb');
  Sub_005221C8(G, 'args:  c_8   code: $72   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F82 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F82 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jge');
  Sub_005221C8(G, 'args:  c_8   code: $7D   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F8D prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F8D prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jae');
  Sub_005221C8(G, 'args:  c_8   code: $73   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F83 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F83 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('jg');
  Sub_005221C8(G, 'args:  c_8   code: $7F   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F8F prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F8F prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('ja');
  Sub_005221C8(G, 'args:  c_8   code: $77   prefix:      modRM:');
  Sub_005221C8(G, 'args:  c_16  code: $0F87 prefix: prAddress  modRM:');
  Sub_005221C8(G, 'args:  c_32  code: $0F87 prefix:      modRM:');
  G := G00902FD8.Sub_005225D4('not');
  Sub_005221C8(G, 'args:  gr_8   code: $F6   prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args:   m_8   code: $F6   prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args: gr_16   code: $F7   prefix: prAddress  modRM:"/2"');
  Sub_005221C8(G, 'args:  m_16   code: $F7   prefix: prAddress  modRM:"/2"');
  Sub_005221C8(G, 'args: gr_32   code: $F7   prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args:  m_32   code: $F7   prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args: gr_64   code: $F7   prefix:      modRM:"/2"');
  Sub_005221C8(G, 'args:  m_64   code: $F7   prefix:      modRM:"/2"');
  G := G00902FD8.Sub_005225D4('and');
  Sub_005221C8(G, 'args:   al,    c_8   code: $24   prefix:      modRM:""');
  Sub_005221C8(G, 'args:   ax,   c_16   code: $25   prefix: prAddress  modRM:""');
  Sub_005221C8(G, 'args:  eax,   c_32   code: $25   prefix:      modRM:""');
  Sub_005221C8(G, 'args:  gr_8,   c_8   code: $80   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args: gr_32,  c_32   code: $81   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:   m_8,   c_8   code: $80   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  m_32,  c_32   code: $81   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args: gr_32,   c_8   code: $83   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  m_32,   c_8   code: $83   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_8,  gr_8   code: $20   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32   code: $21   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:   m_8,  gr_8   code: $20   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_16, gr_16   code: $21   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32, gr_32   code: $21   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  gr_8,   m_8   code: $22   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16   code: $23   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32   code: $23   prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('or');
  Sub_005221C8(G, 'args:   al,    c_8   code: $0C   prefix:      modRM:""');
  Sub_005221C8(G, 'args:   ax,   c_16   code: $0D   prefix: prAddress  modRM:""');
  Sub_005221C8(G, 'args:  eax,   c_32   code: $0D   prefix:      modRM:""');
  Sub_005221C8(G, 'args:  gr_8,   c_8   code: $80   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"');
  Sub_005221C8(G, 'args: gr_32,  c_32   code: $81   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args:   m_8,   c_8   code: $80   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/1"');
  Sub_005221C8(G, 'args:  m_32,  c_32   code: $81   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"');
  Sub_005221C8(G, 'args: gr_32,   c_8   code: $83   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/1"');
  Sub_005221C8(G, 'args:  m_32,   c_8   code: $83   prefix:      modRM:"/1"');
  Sub_005221C8(G, 'args:  gr_8,  gr_8   code: $08   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32   code: $09   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:   m_8,  gr_8   code: $08   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_16, gr_16   code: $09   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32, gr_32   code: $09   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  gr_8,   m_8   code: $0A   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16   code: $0B   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32   code: $0B   prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('xor');
  Sub_005221C8(G, 'args:   al,    c_8   code: $34   prefix:      modRM:""');
  Sub_005221C8(G, 'args:   ax,   c_16   code: $35   prefix: prAddress  modRM:""');
  Sub_005221C8(G, 'args:  eax,   c_32   code: $35   prefix:      modRM:""');
  Sub_005221C8(G, 'args:  gr_8,   c_8   code: $80   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args: gr_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"');
  Sub_005221C8(G, 'args: gr_32,  c_32   code: $81   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args:   m_8,   c_8   code: $80   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args:  m_16,  c_16   code: $81   prefix: prAddress  modRM:"/6"');
  Sub_005221C8(G, 'args:  m_32,  c_32   code: $81   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args: gr_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"');
  Sub_005221C8(G, 'args: gr_32,   c_8   code: $83   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args:  m_16,   c_8   code: $83   prefix: prAddress  modRM:"/6"');
  Sub_005221C8(G, 'args:  m_32,   c_8   code: $83   prefix:      modRM:"/6"');
  Sub_005221C8(G, 'args:  gr_8,  gr_8   code: $30   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32, gr_32   code: $31   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:   m_8,  gr_8   code: $30   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  m_16, gr_16   code: $31   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args:  m_32, gr_32   code: $31   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args:  gr_8,   m_8   code: $32   prefix:      modRM:"/r"');
  Sub_005221C8(G, 'args: gr_16,  m_16   code: $33   prefix: prAddress  modRM:"/r"');
  Sub_005221C8(G, 'args: gr_32,  m_32   code: $33   prefix:      modRM:"/r"');
  G := G00902FD8.Sub_005225D4('shl.1');
  Sub_005221C8(G, 'args:   gr_8   code: $D0   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:    m_8   code: $D0   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_16   code: $D1   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:   m_16   code: $D1   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_32   code: $D1   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:   m_32   code: $D1   prefix:      modRM:"/4"');
  G := G00902FD8.Sub_005225D4('shl.c8');
  Sub_005221C8(G, 'args:   gr_8, c_8   code: $C0   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:    m_8, c_8    code: $C0   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_32, c_8    code: $C1   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:   m_32, c_8    code: $C1   prefix:      modRM:"/4"');
  G := G00902FD8.Sub_005225D4('shl.cl');
  Sub_005221C8(G, 'args:   gr_8   code: $D2   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:    m_8   code: $D2   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_16   code: $D3   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:   m_16   code: $D3   prefix: prAddress  modRM:"/4"');
  Sub_005221C8(G, 'args:  gr_32   code: $D3   prefix:      modRM:"/4"');
  Sub_005221C8(G, 'args:   m_32   code: $D3   prefix:      modRM:"/4"');
  G := G00902FD8.Sub_005225D4('shr.1');
  Sub_005221C8(G, 'args:   gr_8   code: $D0   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:    m_8   code: $D0   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_16   code: $D1   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:   m_16   code: $D1   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_32   code: $D1   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:   m_32   code: $D1   prefix:      modRM:"/5"');
  G := G00902FD8.Sub_005225D4('shr.c8');
  Sub_005221C8(G, 'args:   gr_8, c_8    code: $C0   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:    m_8, c_8    code: $C0   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:   m_16, c_8    code: $C1   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_32, c_8    code: $C1   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:   m_32, c_8    code: $C1   prefix:      modRM:"/5"');
  G := G00902FD8.Sub_005225D4('shr.cl');
  Sub_005221C8(G, 'args:   gr_8   code: $D2   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:    m_8   code: $D2   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_16   code: $D3   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:   m_16   code: $D3   prefix: prAddress  modRM:"/5"');
  Sub_005221C8(G, 'args:  gr_32   code: $D3   prefix:      modRM:"/5"');
  Sub_005221C8(G, 'args:   m_32   code: $D3   prefix:      modRM:"/5"');
  G := G00902FD8.Sub_005225D4('f.load.f');
  Sub_005221C8(G, 'args:   m_32   code: $D9     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_64   code: $DD     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_80   code: $DB     modRM:"/5"');
  Sub_005221C8(G, 'args:   st     code: $D9C0   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.load.i');
  Sub_005221C8(G, 'args:   m_16   code: $DF     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_32   code: $DB     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_64   code: $DF     modRM:"/5"');
  G := G00902FD8.Sub_005225D4('f.load.1');
  Sub_005221C8(G, 'code: $D9E8');
  G := G00902FD8.Sub_005225D4('f.load.0');
  Sub_005221C8(G, 'code: $D9EE');
  G := G00902FD8.Sub_005225D4('f.load.pi');
  Sub_005221C8(G, 'code: $D9EB');
  G := G00902FD8.Sub_005225D4('f.load.log2e');
  Sub_005221C8(G, 'code: $D9EA');
  G := G00902FD8.Sub_005225D4('f.load.loge2');
  Sub_005221C8(G, 'code: $D9ED');
  G := G00902FD8.Sub_005225D4('f.load.log210');
  Sub_005221C8(G, 'code: $D9E9');
  G := G00902FD8.Sub_005225D4('f.load.log102');
  Sub_005221C8(G, 'code: $D9EC');
  G := G00902FD8.Sub_005225D4('f.store.f');
  Sub_005221C8(G, 'args:   m_32   code: $D9      modRM:"/2"');
  Sub_005221C8(G, 'args:   m_64   code: $DD      modRM:"/2"');
  Sub_005221C8(G, 'args:   st     code: $DDD0    modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.store.f.pop');
  Sub_005221C8(G, 'args:   m_32   code: $D9      modRM:"/3"');
  Sub_005221C8(G, 'args:   m_64   code: $DD      modRM:"/3"');
  Sub_005221C8(G, 'args:   m_80   code: $DB      modRM:"/7"');
  Sub_005221C8(G, 'args:   st     code: $DDD8    modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.store.i');
  Sub_005221C8(G, 'args:   m_16   code: $DF      modRM:"/2"');
  Sub_005221C8(G, 'args:   m_32   code: $DB      modRM:"/2"');
  G := G00902FD8.Sub_005225D4('f.store.i.pop');
  Sub_005221C8(G, 'args:   m_16   code: $DF      modRM:"/3"');
  Sub_005221C8(G, 'args:   m_32   code: $DB      modRM:"/3"');
  Sub_005221C8(G, 'args:   m_64   code: $DF      modRM:"/7"');
  G := G00902FD8.Sub_005225D4('f.store.sw');
  Sub_005221C8(G, 'args:        code: $DFE0      modRM:""');
  Sub_005221C8(G, 'args: m_16   code: $DD        modRM:"/7"');
  G := G00902FD8.Sub_005225D4('f.mul.f');
  Sub_005221C8(G, 'args:   m_32     code: $D8     modRM:"/1"');
  Sub_005221C8(G, 'args:   m_64     code: $DC     modRM:"/1"');
  Sub_005221C8(G, 'args:   st0, st  code: $D8C8   modRM:"/+"');
  Sub_005221C8(G, 'args:   st , st0 code: $DCC8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.mul.f.pop');
  Sub_005221C8(G, 'args:   st , st0 code: $DEC8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.mul.i');
  Sub_005221C8(G, 'args:   m_16     code: $DE     modRM:"/1"');
  Sub_005221C8(G, 'args:   m_32     code: $DA     modRM:"/1"');
  G := G00902FD8.Sub_005225D4('f.div.f');
  Sub_005221C8(G, 'args:   m_32     code: $D8     modRM:"/6"');
  Sub_005221C8(G, 'args:   m_64     code: $DC     modRM:"/6"');
  Sub_005221C8(G, 'args:   st0, st  code: $D8F0   modRM:"/+"');
  Sub_005221C8(G, 'args:   st , st0 code: $DCF8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.div.f.pop');
  Sub_005221C8(G, 'args:   st , st0 code: $DEF8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.div.i');
  Sub_005221C8(G, 'args:   m_16     code: $DE     modRM:"/6"');
  Sub_005221C8(G, 'args:   m_32     code: $DA     modRM:"/6"');
  G := G00902FD8.Sub_005225D4('f.add.f');
  Sub_005221C8(G, 'args:   m_32     code: $D8     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_64     code: $DC     modRM:"/0"');
  Sub_005221C8(G, 'args:   st0, st  code: $D8C0   modRM:"/+"');
  Sub_005221C8(G, 'args:   st , st0 code: $DCC0   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.add.f.pop');
  Sub_005221C8(G, 'args:   st , st0 code: $DEC0   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.add.i');
  Sub_005221C8(G, 'args:   m_16     code: $DE     modRM:"/0"');
  Sub_005221C8(G, 'args:   m_32     code: $DA     modRM:"/0"');
  G := G00902FD8.Sub_005225D4('f.sub.f');
  Sub_005221C8(G, 'args:   m_32     code: $D8     modRM:"/4"');
  Sub_005221C8(G, 'args:   m_64     code: $DC     modRM:"/4"');
  Sub_005221C8(G, 'args:   st0, st  code: $D8E0   modRM:"/+"');
  Sub_005221C8(G, 'args:   st , st0 code: $DCE8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.sub.f.pop');
  Sub_005221C8(G, 'args:   st , st0 code: $DEE8   modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.sub.i');
  Sub_005221C8(G, 'args:   m_16     code: $DE     modRM:"/4"');
  Sub_005221C8(G, 'args:   m_32     code: $DA     modRM:"/4"');
  G := G00902FD8.Sub_005225D4('f.xch');
  Sub_005221C8(G, 'args: st  code: $D9C8  modRM:""');
  G := G00902FD8.Sub_005225D4('f.cmp.f');
  Sub_005221C8(G, 'args: m_32     code: $D8    modRM:"/2"');
  Sub_005221C8(G, 'args: m_64     code: $DC    modRM:"/2"');
  Sub_005221C8(G, 'args: st       code: $D8D0  modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.cmp.f.pop');
  Sub_005221C8(G, 'args: m_32     code: $D8    modRM:"/3"');
  Sub_005221C8(G, 'args: m_64     code: $DC    modRM:"/3"');
  Sub_005221C8(G, 'args: st       code: $D8D8  modRM:"/+"');
  G := G00902FD8.Sub_005225D4('f.cmp.i');
  Sub_005221C8(G, 'args: m_16     code: $DE    modRM:"/2"');
  Sub_005221C8(G, 'args: m_32     code: $DA    modRM:"/2"');
  G := G00902FD8.Sub_005225D4('f.cmp.i.pop');
  Sub_005221C8(G, 'args: m_16     code: $DE    modRM:"/3"');
  Sub_005221C8(G, 'args: m_32     code: $DA    modRM:"/3"');
  G := G00902FD8.Sub_005225D4('f.cmp.f.pop.pop');
  Sub_005221C8(G, 'args:          code: $DED9  modRM:""');
  G := G00902FD8.Sub_005225D4('f.wait');
  Sub_005221C8(G, 'code: $9B');
  G := G00902FD8.Sub_005225D4('f.init');
  Sub_005221C8(G, 'code: $DBE3');
  G := G00902FD8.Sub_005225D4('f.free');
  Sub_005221C8(G, 'args: st  code: $DDC0  morRm:"/+"');
end;

initialization
  Dec(G00902FD4);
  if G00902FD4 = -1 then
    Sub_005226C8;

finalization
  Inc(G00902FD4);
  if G00902FD4 = 0 then
    G00902FD8.Free;

end.
