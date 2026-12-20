unit dsCompiler;
{$I oc3.inc}

{ Script code generator of the game (native code 0x52F200..0x534D2B): TDSCompiler (VMT 0x52F1CC, size $2C), a
  TDSBaseObject that turns parsed script expressions/statements into x64 instruction streams (TX64_Commands,
  linked by TX64_Linker), and its helper classes TDSCompileLoopInfo (VMT 0x52F000, $10), TDSCompileProgInfo
  (0x52F074, $10), TDSCompilerFuncCall (0x52F0D8, $14) and TDSVarsList (0x52F160, $10).
  Written from the disassembly of decomp/game-g/cossacks.exe and this repository's decomp/ recovery (bundle
  carriers). PORT: X64_Command (TX64_Commands) and X64_Linker (TX64_Linker) are not ported; every routine that
  emits instructions is a stub with the native signature until they are (see dsCompiler.needs.json). Parameter
  types of those stubs are partly guessed (TObject / TDSBaseObject) from the register use. }

interface

uses
  Classes, SysUtils, Types, Variants, OSWPersistentClasses, dsCommon, dsBase, DSTypeArray, DSProgram;

type
  { TDSCompileLoopInfo (VMT 0x52F000, size $10): break/continue targets of a loop }
  TDSCompileLoopInfo = class(TObject)
  public
    FContinueLabel: TDSLabel;                    { 04 }
    FBreakLabel: TDSLabel;                       { 08 }
    FName: string;                               { 0C }
  end;

  { TDSCompileProgInfo (VMT 0x52F074, size $10): compile state of one program (TDSTypeCompileBase.F48) }
  TDSCompileProgInfo = class(TObject)
  public
    F4: TDSList;                                 { 04  TDSCompileLoopInfo stack }
    F8: TDSList;                                 { 08  TDSCompilerFuncCall stack }
    FC: Integer;                                 { 0C }
    constructor Create(A: Integer);              { 0x52F2B8 }
    destructor Destroy; override;                { 0x52F30C }
    function Sub_0052F344(const S: string): TDSCompileLoopInfo; { 0x52F344 loop by name }
  end;

  { TDSCompilerFuncCall (VMT 0x52F0D8, size $14): a call being compiled }
  TDSCompilerFuncCall = class(TObject)
  public
    F4: TDSFunction;                             { 04  called routine }
    F8: TDSList;                                 { 08  argument command streams (TX64_Commands) }
    FC: TObject;                                 { 0C  command stream active before the call (TX64_Commands) }
    F10: Integer;                                { 10  current argument index }
    constructor Create(AFunc: TDSFunction; A: TObject); { 0x52F388 }
    destructor Destroy; override;                { 0x52F3DC }
    function Sub_0052F40C: TDSBaseObject;        { 0x52F40C current parameter }
    function Sub_0052F418(Index: Integer): TObject; { 0x52F418 }
    function Sub_0052F42C: TObject;              { 0x52F42C next argument (TX64_Commands) }
  end;

  TDSVarsItem = record                           { 12 bytes }
    A: Integer;
    B: Integer;
    Level: Integer;
  end;

  { TDSVarsList (VMT 0x52F160, size $10) }
  TDSVarsList = class(TObject)
  public
    FItems: array of TDSVarsItem;                { 04 }
    FCount: Integer;                             { 08 }
    FLevel: Integer;                             { 0C }
    procedure Sub_0052F200(A, B: Integer);       { 0x52F200 add }
    procedure Sub_0052F268;                      { 0x52F268 enter level }
    procedure Sub_0052F26C;                      { 0x52F26C leave level }
    function Sub_0052F28C(I: Integer): TDSVarsItem; { 0x52F28C }
    procedure Sub_0052F2AC;                      { 0x52F2AC clear }
  end;

  { TDSCompiler (VMT 0x52F1CC, size $2C) }
  TDSCompiler = class(TDSBaseObject)
  public
    F18: TObject;                                { 18  TX64_Linker }
    F1C: Pointer;                                { 1C  current block link (object with the program at +$10) }
    F20: TObject;                                { 20  TX64_Commands: active command stream }
    F24: TDSList;                                { 24  labels }
    F28: TDSBaseObject;                          { 28  result of the last expression }
    constructor Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); override; { $10 0x52F470 }
    constructor Sub_0051FACC(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject); { 0x52F4D4 }
    destructor Destroy; override;                                                { 0x52F518 }
    function Sub_0051FB98: Byte; override;                                       { $18 0x52F5C4 }
    function Sub_0051FB9C: string; override;                                     { $1C 0x52F5C8 }
    procedure Sub_0051FBA8; override;                                            { $20 0x52F5F4 }
    function Sub_0052F550: TDSTypeCompileBase;                                   { current program object }
    function Sub_0052F560: TDSProgram;
    function Sub_0052F588: TDSCompileProgInfo;
    function Sub_0052F5A8: Boolean;                                              { has program and output }
    function Sub_0052F644(P: TObject; B: Integer; var C: Integer): Integer;
    function Sub_0052F6A4(N: TDSBaseObject; var Ok: Boolean): Boolean;
    function Sub_0052F96C(P: TDSBaseObject): Boolean;
    function Sub_0052FBAC(P1, P2, A1: TObject; A2: Integer; var A3: Integer): Boolean;
    procedure Sub_00530098;
    function Sub_005300B8(P: TDSBaseObject; const S: string): Boolean;
    function Sub_005301BC: Boolean;
    function Sub_005303D8(const AName: string; AResult: TDSTypeBase; AKind: Byte): Boolean;
    function Sub_00530440: Boolean;
    function Sub_005304F8(P2: TDSBaseObject; P3: TDSBaseDataObject): Boolean;
    function Sub_0053066C: Boolean;
    function Sub_005308C8: TDSBaseObject;
    function Sub_005308F0(P: TObject): Boolean;
    function Sub_00530C48(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject;                                     { new local variable }
    function Sub_00530D0C(P: TObject; B: LongBool): Boolean;
    function Sub_00530E14(const Value: Variant; ADataType: TDSTypeBase): TDSBaseObject;
    function Sub_00530E4C: TDSLabel;
    function Sub_00530E8C(L: TDSLabel): Boolean;                                 { place label }
    function Sub_00530EBC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
    function Sub_00530EDC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
    function Sub_00530F90(L: TDSLabel): Boolean;                                 { jump to label }
    function Sub_00530FC8(A, B: TDSBaseObject): Boolean;
    function Sub_0053136C(A, B: TDSBaseObject): Boolean;
    function Sub_00531628(A, B: TDSBaseObject): Boolean;
    function Sub_00531938(A, B: TDSBaseObject): Boolean;
    function Sub_00531CD0(A, B: TDSBaseObject): Boolean;
    function Sub_00531F34(A, B: TDSBaseObject): Boolean;
    function Sub_005321D0(A, B: TDSBaseObject): Boolean;
    function Sub_005323E8(A, B: TDSBaseObject): Boolean;
    function Sub_005325E4(A, B: TDSBaseObject): Boolean;
    function Sub_0053281C(A, B: TDSBaseObject): Boolean;
    function Sub_005329C4(A, B: TDSBaseObject): Boolean;
    function Sub_00532B6C(A: TDSBaseObject): Boolean;
    function Sub_00532D38(L, R, Dest: TDSBaseObject): Boolean;                   { = }
    function Sub_00532F0C(L, R, Dest: TDSBaseObject): Boolean;                   { < }
    function Sub_005330E0(L, R, Dest: TDSBaseObject): Boolean;                   { <= }
    function Sub_005332B4(L, R, Dest: TDSBaseObject): Boolean;                   { > }
    function Sub_00533488(L, R, Dest: TDSBaseObject): Boolean;                   { >= }
    function Sub_0053365C(L, R, Dest: TDSBaseObject): Boolean;                   { <> }
    function Sub_00533830(A: TDSBaseObject): Boolean;
    function Sub_005339C0(A, B: TDSBaseObject): Boolean;
    function Sub_00533D40(A, B: TDSBaseObject; const P: TPoint): Boolean;
    function Sub_00533F48(A, B: TDSBaseObject; const P: TPoint): Boolean;
    function Sub_0053413C(A, B: TDSBaseObject): Boolean;
    function Sub_005341A4(P1, P2, P3: TObject): Boolean;
    function Sub_00534210(A, B: TDSBaseObject): Boolean;
    function Sub_00534328(A: TDSBaseObject; B: TObject): Boolean;
    function Sub_00534398(P: TDSBaseObject): Boolean;
    function Sub_00534450(P: TDSBaseObject): Boolean;
    function Sub_00534510(A: TObject): Boolean;
    function Sub_0053464C(A, B: TDSBaseObject): Boolean;
    function Sub_005346AC(A, B: TDSBaseObject): Boolean;
    function Sub_00534818(A, B: TDSBaseObject): Boolean;
    function Sub_00534988(Skip: Boolean; Line, Column: Integer): Boolean;        { source location }
    function Sub_00534A04: Integer;
    function Sub_00534A98(const S: string; AContinue, ABreak: TDSLabel): Boolean; { push loop }
    function Sub_00534B78(P: TObject): Boolean;
    function Sub_00534BD8(P: TObject): Boolean;
    function Sub_00534C38: Boolean;
    function Sub_00534C80: Boolean;
    function Sub_00534CB4: Boolean;
  end;

implementation

const
  cResultFlags: TDSFlags = [3, 7, 9];            { 0x530E48 / 0x530E88 ($288) }
  cErrInvalidOperator: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid operator'; { 0x530F58 }
  cErrUnknown: PAnsiChar = 'Internal error: Line: %d, Column: %d: Unknown error category'; { 0x5305E0 }
  cErrInvalidSelf: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid self'; { 0x530638 }
  cErrInvalidType: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid type'; { 0x534948 }
  cErrLoopName: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Loop name redefinition'; { 0x534B3C }

{ TDSCompileProgInfo }

constructor TDSCompileProgInfo.Create(A: Integer);
begin
  inherited Create;
  F4 := TDSList.Create;
  F8 := TDSList.Create;
  FC := A;
end;

destructor TDSCompileProgInfo.Destroy;
begin
  F4.Sub_0089E1B4;
  F8.Sub_0089E1B4;
  inherited Destroy;
end;

function TDSCompileProgInfo.Sub_0052F344(const S: string): TDSCompileLoopInfo;
var
  I: Integer;
begin
  if S <> '' then
    for I := F4.Count - 1 downto 0 do
    begin
      Result := TDSCompileLoopInfo(F4.Sub_0089DF30(I));
      if SameText(Result.FName, S) then Exit;
    end;
  Result := nil;
end;

{ TDSCompilerFuncCall }

constructor TDSCompilerFuncCall.Create(AFunc: TDSFunction; A: TObject);
begin
  inherited Create;
  F4 := AFunc;
  FC := A;
  F8 := TDSList.Create;
  F10 := -1;
end;

destructor TDSCompilerFuncCall.Destroy;
begin
  F8.Sub_0089E1B4;
  inherited Destroy;
end;

function TDSCompilerFuncCall.Sub_0052F40C: TDSBaseObject;
begin
  Result := F4.Sub_00520F58(F10);
end;

function TDSCompilerFuncCall.Sub_0052F418(Index: Integer): TObject;
begin
  Result := F8.Sub_0089DF30(Index);
end;

function TDSCompilerFuncCall.Sub_0052F42C: TObject;
begin
  Result := nil;
  if F4.Sub_00520F94 > F10 then
  begin
    if F4.Sub_00520F94 - 1 > F10 then
    begin
      { PORT: Result := TX64_Commands.Create (0x5290E0); X64_Command is not ported }
      F8.Sub_0089DD90(Result);
    end;
    Inc(F10);
  end;
end;

{ TDSVarsList }

procedure TDSVarsList.Sub_0052F200(A, B: Integer);
begin
  if High(FItems) <= FCount then
    SetLength(FItems, FCount + 128);
  FItems[FCount].A := A;
  FItems[FCount].B := B;
  FItems[FCount].Level := FLevel;
  Inc(FCount);
end;

procedure TDSVarsList.Sub_0052F268;
begin
  Inc(FLevel);
end;

procedure TDSVarsList.Sub_0052F26C;
begin
  while FCount > 0 do
  begin
    if FItems[FCount - 1].Level < FLevel then Break;
    Dec(FCount);
  end;
  Dec(FLevel);
end;

function TDSVarsList.Sub_0052F28C(I: Integer): TDSVarsItem;
begin
  Result := FItems[I];
end;

procedure TDSVarsList.Sub_0052F2AC;
begin
  FCount := 0;
  FLevel := 0;
end;

{ TDSCompiler }

constructor TDSCompiler.Create(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Create(AName, AFlags, AOwner);
  F18 := nil;  { PORT: TX64_Linker.Create (0x52E6B8); X64_Linker is not ported }
  F24 := TDSList.Create;
end;

constructor TDSCompiler.Sub_0051FACC(const AName: string; AFlags: TDSFlags; AOwner: TDSBaseObject);
begin
  inherited Sub_0051FACC(AName, AFlags, AOwner);
end;

destructor TDSCompiler.Destroy;
begin
  F18.Free;
  F24.Sub_0089E1B4;
  inherited Destroy;
end;

function TDSCompiler.Sub_0051FB98: Byte;
begin
  Result := 1;
end;

function TDSCompiler.Sub_0051FB9C: string;
begin
  Result := 'x64 Compiler';
end;

procedure TDSCompiler.Sub_0051FBA8;
var
  I: Integer;
begin
  if 2 in FFlags then Exit;                     { test [+10], 4 }
  inherited Sub_0051FBA8;
  for I := 0 to F24.Count - 1 do
    if F24.Sub_0089DF30(I) is TDSBaseObject then
      TDSBaseObject(F24.Sub_0089DF30(I)).Sub_0051FBA8;
end;

function TDSCompiler.Sub_0052F550: TDSTypeCompileBase;
begin
  if F1C = nil then
    Result := nil
  else
    Result := TDSTypeCompileBase(PPointer(PByte(F1C) + $10)^);
end;

function TDSCompiler.Sub_0052F560: TDSProgram;
begin
  if Sub_0052F550 is TDSProgram then
  begin
    Result := TDSProgram(Sub_0052F550);
    Exit;
  end;
  Result := nil;
end;

function TDSCompiler.Sub_0052F588: TDSCompileProgInfo;
begin
  if Sub_0052F550 = nil then
  begin
    Result := nil;
    Exit;
  end;
  Result := TDSCompileProgInfo(Sub_0052F550.F48);
end;

function TDSCompiler.Sub_0052F5A8: Boolean;
begin
  Result := (Sub_0052F560 <> nil) and (F20 <> nil);
end;

{ P is a TX64_Commands: +04 instruction array (records of $39 bytes: +$14 Integer, +$38 kind), +08 count. }
function TDSCompiler.Sub_0052F644(P: TObject; B: Integer; var C: Integer): Integer;
var
  I: Integer;
  K: Byte;
  Items: PByte;
begin
  Result := -1;
  C := -1;
  I := 0;
  while I < PInteger(PByte(P) + 8)^ do
  begin
    Items := PPointer(PByte(P) + 4)^;
    K := (Items + I * $39 + $38)^;
    if K = 4 then
      Inc(Result)
    else if K = 5 then
      Dec(Result)
    else if K = 2 then
      if PInteger(Items + I * $39 + $14)^ = B then
      begin
        C := I;
        Exit;
      end;
    Inc(I);
  end;
  Result := -1;
end;

function TDSCompiler.Sub_0052F6A4(N: TDSBaseObject; var Ok: Boolean): Boolean;
begin
  Result := False;  { PORT: body pending (0x52F6A4, 710 bytes, needs X64_Command) }
end;

function TDSCompiler.Sub_0052F96C(P: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x52F96C, needs X64_Command) }
end;

function TDSCompiler.Sub_0052FBAC(P1, P2, A1: TObject; A2: Integer; var A3: Integer): Boolean;
begin
  Result := False;  { PORT: body pending (0x52FBAC, 1258 bytes, needs X64_Command) }
end;

procedure TDSCompiler.Sub_00530098;
begin
  { PORT: body pending (0x530098, needs X64_Linker) }
end;

function TDSCompiler.Sub_005300B8(P: TDSBaseObject; const S: string): Boolean;
begin
  Result := False;  { PORT: body pending (0x5300B8, needs X64_Command/X64_Linker) }
end;

function TDSCompiler.Sub_005301BC: Boolean;
begin
  Result := False;  { PORT: body pending (0x5301BC, needs X64_Command/X64_Linker) }
end;

function TDSCompiler.Sub_005303D8(const AName: string; AResult: TDSTypeBase; AKind: Byte): Boolean;
var
  Obj: TDSBaseObject;
begin
  Result := False;
  if Sub_0052F550 = nil then Exit;
  if Sub_0052F588.F8.Count > 0 then Exit;
  Obj := Sub_0052F550.Sub_0051F830(AName, AResult, AKind);
  if Obj = nil then Exit;
  Result := Sub_005300B8(Obj, Sub_0052F550.F44);
end;

function TDSCompiler.Sub_00530440: Boolean;
begin
  Result := False;  { PORT: body pending (0x530440, needs X64_Linker) }
end;

{ begin a call of routine P2 (P3: the object the method is called on) }
function TDSCompiler.Sub_005304F8(P2: TDSBaseObject; P3: TDSBaseDataObject): Boolean;
var
  C: TDSCompilerFuncCall;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if P2 = nil then
  begin
    Sub_0051FCE0(cErrUnknown, nil, nil);
    Exit;
  end;
  C := TDSCompilerFuncCall.Create(TDSFunction(P2), F20);
  if C = nil then
  begin
    Sub_0051FCE0(cErrUnknown, nil, nil);
    Exit;
  end;
  Sub_0052F588.F8.Sub_0089DD90(C);
  F20 := C.Sub_0052F42C;
  if (P2.Sub_0051FBBC = nil) and (11 in P2.FFlags) then   { test byte [+11], 8 }
  begin
    if not dsBase.Sub_0051F270(P3) then
      P3 := TDSBaseDataObject(Sub_0052F550.Sub_0051FCC8('self'));
    if P3.FDataType <> P2.FOwner then
    begin
      Sub_0051FCE0(cErrInvalidSelf, nil, nil);
      Exit;
    end;
    if not Sub_005308F0(P3) then Exit;
  end;
  Result := True;
end;

function TDSCompiler.Sub_0053066C: Boolean;
begin
  Result := False;  { PORT: body pending (0x53066C, needs X64_Command) }
end;

function TDSCompiler.Sub_005308C8: TDSBaseObject;
var
  L: TObject;
begin
  Result := nil;
  L := Sub_0052F588.F8.Sub_0089DFCC;
  if L <> nil then
    Result := TDSCompilerFuncCall(L).Sub_0052F40C;
end;

function TDSCompiler.Sub_005308F0(P: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5308F0, needs X64_Command) }
end;

function TDSCompiler.Sub_00530C48(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
  const ACaret: TPoint): TDSBaseObject;
begin
  Result := nil;  { PORT: body pending (0x530C48, needs X64_Command) }
end;

{ temporary variable of type P }
function TDSCompiler.Sub_00530D0C(P: TObject; B: LongBool): Boolean;
var
  Flags: TDSFlags;
  Caret: TPoint;
begin
  F28 := nil;
  if (P <> nil) and (Sub_0052F560 <> nil) then
  begin
    Flags := [7, 9];                             { 0x530E00 = $280 }
    if B then
      Flags := Flags + [4];
    Caret := Point(-1, -1);
    { the name carries the block address as in the original (32-bit) }
    F28 := Sub_0052F550.Sub_00520F9C('@tmp' + IntToStr(Integer(PtrInt(Sub_0052F560.F68))) +
      IntToStr(Sub_0052F560.F68.Sub_0051F980), Flags, TDSTypeBase(P), 0, Caret);
  end;
  Result := F28 <> nil;
end;

function TDSCompiler.Sub_00530E14(const Value: Variant; ADataType: TDSTypeBase): TDSBaseObject;
begin
  if Sub_0052F550 <> nil then
    Result := Sub_0052F550.Sub_0051F83C('', cResultFlags, ADataType, Value)
  else
    Result := nil;
end;

function TDSCompiler.Sub_00530E4C: TDSLabel;
begin
  Result := nil;
  if Sub_0052F560 <> nil then
  begin
    Result := TDSLabel.Sub_00520B24('', cResultFlags, Self);
    if Result <> nil then
      F24.Sub_0089DD90(Result);
  end;
end;

function TDSCompiler.Sub_00530E8C(L: TDSLabel): Boolean;
begin
  Result := False;  { PORT: body pending (0x530E8C, needs X64_Command) }
end;

function TDSCompiler.Sub_00530EBC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
begin
  Result := B.FDataType.Sub_0051FC50(AName) <> nil;
end;

function TDSCompiler.Sub_00530EDC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
var
  F: TDSBaseObject;
begin
  Result := False;
  F := B.FDataType.Sub_0051FC50(AName);
  if F = nil then
    Sub_0051FCE0(cErrInvalidOperator, nil, nil)
  else if Sub_005304F8(F, B) then
    if (C = nil) or Sub_005308F0(C) then
      if Sub_0053066C then
        Result := True;
end;

function TDSCompiler.Sub_00530F90(L: TDSLabel): Boolean;
begin
  Result := False;  { PORT: body pending (0x530F90, needs X64_Command) }
end;

function TDSCompiler.Sub_00530FC8(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x530FC8, needs X64_Command) }
end;

function TDSCompiler.Sub_0053136C(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x53136C, needs X64_Command) }
end;

function TDSCompiler.Sub_00531628(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x531628, needs X64_Command) }
end;

function TDSCompiler.Sub_00531938(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x531938, needs X64_Command) }
end;

function TDSCompiler.Sub_00531CD0(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x531CD0, needs X64_Command) }
end;

function TDSCompiler.Sub_00531F34(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x531F34, needs X64_Command) }
end;

function TDSCompiler.Sub_005321D0(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5321D0, needs X64_Command) }
end;

function TDSCompiler.Sub_005323E8(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5323E8, needs X64_Command) }
end;

function TDSCompiler.Sub_005325E4(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5325E4, needs X64_Command) }
end;

function TDSCompiler.Sub_0053281C(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x53281C, needs X64_Command) }
end;

function TDSCompiler.Sub_005329C4(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5329C4, needs X64_Command) }
end;

function TDSCompiler.Sub_00532B6C(A: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x532B6C, needs X64_Command) }
end;

function TDSCompiler.Sub_00532D38(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x532D38, needs X64_Command) }
end;

function TDSCompiler.Sub_00532F0C(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x532F0C, needs X64_Command) }
end;

function TDSCompiler.Sub_005330E0(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5330E0, needs X64_Command) }
end;

function TDSCompiler.Sub_005332B4(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5332B4, needs X64_Command) }
end;

function TDSCompiler.Sub_00533488(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x533488, needs X64_Command) }
end;

function TDSCompiler.Sub_0053365C(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x53365C, needs X64_Command) }
end;

function TDSCompiler.Sub_00533830(A: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x533830, needs X64_Command) }
end;

{ assignment of array values: element by element in a generated loop }
function TDSCompiler.Sub_005339C0(A, B: TDSBaseObject): Boolean;
var
  TA, TB: TDSTypeArray;
  L1, L2, L3, L4: TDSLabel;
  C, D, E, R1, R2, R3: TDSBaseObject;
  V1, V2, V3: Variant;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F254(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if not dsBase.Sub_0051F3C8(A) then Exit;
  if not dsBase.Sub_0051F3C8(B) then Exit;
  TA := TDSTypeArray(TDSBaseDataObject(A).FDataType);
  TB := TDSTypeArray(TDSBaseDataObject(B).FDataType);
  if TA.FLow <> TB.FLow then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if TA.FHigh <> TB.FHigh then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if TA.FElemType <> TB.FElemType then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  L1 := Sub_00530E4C;
  L2 := Sub_00530E4C;
  L3 := Sub_00530E4C;
  L4 := Sub_00530E4C;
  if not Sub_00534C80 then Exit;
  if Sub_00530C48('', [7, 9, 14], dsBase.Sub_0051F560, 0, Point(-1, -1)) = nil then Exit; { 0x533D3C = $4280 }
  C := F28;
  V1 := TA.FLow;
  R1 := Sub_00530E14(V1, dsBase.Sub_0051F560);
  V2 := TA.FHigh;
  R2 := Sub_00530E14(V2, dsBase.Sub_0051F560);
  V3 := Byte(1);                                 { VarFromInt range 1 }
  R3 := Sub_00530E14(V3, dsBase.Sub_0051F560);
  if not Sub_0053464C(C, R1) then Exit;
  if not Sub_00530F90(L1) then Exit;
  if not Sub_00530E8C(L2) then Exit;
  if not Sub_00531628(C, R3) then Exit;
  if not Sub_0053464C(C, F28) then Exit;
  if not Sub_00530E8C(L1) then Exit;
  if not Sub_005332B4(C, R2, L4) then Exit;
  if not Sub_00530E8C(L3) then Exit;
  if not Sub_00534A98('', L2, L4) then Exit;
  if not Sub_00533F48(A, C, Point(-1, -1)) then Exit;
  D := F28;
  if not Sub_00533F48(B, C, Point(-1, -1)) then Exit;
  E := F28;
  if not Sub_0053464C(D, E) then Exit;
  if not Sub_00534C38 then Exit;
  if not Sub_00530F90(L2) then Exit;
  if not Sub_00530E8C(L4) then Exit;
  if not Sub_00534CB4 then Exit;
  Result := True;
end;

function TDSCompiler.Sub_00533D40(A, B: TDSBaseObject; const P: TPoint): Boolean;
begin
  Result := False;  { PORT: body pending (0x533D40, needs X64_Command) }
end;

function TDSCompiler.Sub_00533F48(A, B: TDSBaseObject; const P: TPoint): Boolean;
begin
  Result := False;  { PORT: body pending (0x533F48, needs X64_Command) }
end;

function TDSCompiler.Sub_0053413C(A, B: TDSBaseObject): Boolean;
begin
  Result := False;
  if Sub_0052F5A8 and dsBase.Sub_0051F254(A) and dsBase.Sub_0051F270(B) and
    Sub_00530EBC('[]', TDSBaseDataObject(A), B) and Sub_00530EDC('[]', TDSBaseDataObject(A), B) then
    Result := True;
end;

function TDSCompiler.Sub_005341A4(P1, P2, P3: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5341A4, needs X64_Command) }
end;

function TDSCompiler.Sub_00534210(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x534210, needs X64_Command) }
end;

function TDSCompiler.Sub_00534328(A: TDSBaseObject; B: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x534328, needs X64_Command) }
end;

{ SizeOf: integer constant with the data size of a variable/constant or type }
function TDSCompiler.Sub_00534398(P: TDSBaseObject): Boolean;
var
  N: Integer;
  V: Variant;
begin
  Result := False;
  if Sub_0052F5A8 and (dsBase.Sub_0051F28C(P) or dsBase.Sub_0051F270(P)) then
  begin
    if dsBase.Sub_0051F270(P) then
      N := TDSBaseDataObject(P).FDataType.Sub_0051FBD0
    else
      N := P.Sub_0051FBD0;
    V := N;
    F28 := Sub_00530E14(V, dsBase.Sub_0051F560);
    Result := F28 <> nil;
  end;
end;

{ TypeOf: integer constant holding the type object of a variable/constant, type or routine }
function TDSCompiler.Sub_00534450(P: TDSBaseObject): Boolean;
var
  T: TObject;
  V: Variant;
begin
  Result := False;
  if Sub_0052F5A8 and (dsBase.Sub_0051F28C(P) or dsBase.Sub_0051F270(P) or dsBase.Sub_0051F3AC(P)) then
  begin
    if dsBase.Sub_0051F270(P) then
      T := TDSBaseDataObject(P).FDataType
    else if dsBase.Sub_0051F28C(P) then
      T := P
    else
      T := TObject(P.FAddress);                  { +14 }
    V := Integer(PtrInt(T));                     { PORT: the original stores the 32-bit address }
    F28 := Sub_00530E14(V, dsBase.Sub_0051F560);
    Result := F28 <> nil;
  end;
end;

function TDSCompiler.Sub_00534510(A: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x534510, needs X64_Command) }
end;

function TDSCompiler.Sub_0053464C(A, B: TDSBaseObject): Boolean;
begin
  if dsBase.Sub_0051F3F4(A) and dsBase.Sub_0051F3F4(B) then
    Result := Sub_00534818(A, B)
  else if dsBase.Sub_0051F3C8(A) and dsBase.Sub_0051F3C8(B) then
    Result := Sub_005339C0(A, B)
  else
    Result := Sub_005346AC(A, B);
end;

function TDSCompiler.Sub_005346AC(A, B: TDSBaseObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x5346AC, needs X64_Command) }
end;

{ assignment of class values: operator ':=' of the class, else member by member }
function TDSCompiler.Sub_00534818(A, B: TDSBaseObject): Boolean;
var
  I, N: Integer;
  M: TDSBaseObject;
  T: TDSBaseObject;
begin
  Result := False;
  if not (Sub_0052F5A8 and dsBase.Sub_0051F254(A) and dsBase.Sub_0051F270(B) and
    dsBase.Sub_0051F3F4(A) and dsBase.Sub_0051F3F4(B)) then Exit;
  if TDSBaseDataObject(B).FDataType <> TDSBaseDataObject(A).FDataType then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if Sub_00530EBC(':=', TDSBaseDataObject(A), B) then
  begin
    if not Sub_00530EDC(':=', TDSBaseDataObject(A), B) then Exit;
  end
  else
  begin
    N := TDSTypeCompileBase(TDSBaseDataObject(A).FDataType).Sub_0051F980;
    for I := 0 to N - 1 do
    begin
      M := TDSTypeCompileBase(TDSBaseDataObject(A).FDataType).Sub_0051F958(I);
      if dsBase.Sub_0051F254(M) then
      begin
        if not Sub_00534210(A, M) then Exit;
        T := F28;
        if not Sub_00534210(B, M) then Exit;
        if not Sub_0053464C(T, F28) then Exit;
      end;
    end;
  end;
  Result := True;
end;

function TDSCompiler.Sub_00534988(Skip: Boolean; Line, Column: Integer): Boolean;
begin
  { native: if 6 in FFlags (or Skip) and Sub_0052F5A8 then
    Result := TX64_Commands(F20).Sub_0052AD2C(Sub_0052F560, Skip, Column) (Line is not passed);
    without the flag and Skip = False: Result := Sub_0052F5A8. }
  Result := False;
  if Sub_0052F5A8 then
    if not (6 in FFlags) and not Skip then
      Result := True
    else
      Result := False;  { PORT: TX64_Commands.Sub_0052AD2C pending (X64_Command not ported) }
end;

function TDSCompiler.Sub_00534A04: Integer;
begin
  Result := 0;  { PORT: body pending (0x534A04, needs X64_Command) }
end;

function TDSCompiler.Sub_00534A98(const S: string; AContinue, ABreak: TDSLabel): Boolean;
var
  L: TDSCompileLoopInfo;
begin
  Result := False;
  if Sub_0052F5A8 and (AContinue <> nil) and (ABreak <> nil) then
    if Sub_0052F588.Sub_0052F344(S) <> nil then
      Sub_0051FCE0(cErrLoopName, nil, nil)
    else
    begin
      L := TDSCompileLoopInfo.Create;
      L.FContinueLabel := AContinue;
      L.FBreakLabel := ABreak;
      L.FName := S;
      Sub_0052F588.F4.Sub_0089DD90(L);
      Result := Sub_00534C80;
    end;
end;

function TDSCompiler.Sub_00534B78(P: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x534B78, needs X64_Command) }
end;

function TDSCompiler.Sub_00534BD8(P: TObject): Boolean;
begin
  Result := False;  { PORT: body pending (0x534BD8, needs X64_Command) }
end;

function TDSCompiler.Sub_00534C38: Boolean;
begin
  Result := False;
  if Sub_0052F5A8 and Sub_00534CB4 and (Sub_0052F588.F4.Count > 0) then
  begin
    Sub_0052F588.F4.Sub_0089E560.Free;
    Result := True;
  end;
end;

function TDSCompiler.Sub_00534C80: Boolean;
begin
  Result := False;  { PORT: body pending (0x534C80, needs X64_Command) }
end;

function TDSCompiler.Sub_00534CB4: Boolean;
begin
  Result := False;  { PORT: body pending (0x534CB4, needs X64_Command) }
end;

end.
