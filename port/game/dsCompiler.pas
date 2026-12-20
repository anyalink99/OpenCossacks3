unit dsCompiler;
{$I oc3.inc}

{ Script code generator of the game (native code 0x52F200..0x534D2B): TDSCompiler (VMT 0x52F1CC, size $2C), a
  TDSBaseObject that turns parsed script expressions/statements into x86 instruction lists (X64_Command
  TX64_Commands, one TX64_LinkerProg per program, linked and encoded by X64_Linker/X64_InstrStream), and its helper
  classes TDSCompileLoopInfo (VMT 0x52F000, $10), TDSCompileProgInfo (0x52F074, $10), TDSCompilerFuncCall
  (0x52F0D8, $14) and TDSVarsList (0x52F160, $10).
  Written from the disassembly of decomp/game-g/cossacks.exe and this repository's decomp/ recovery (bundle
  carriers). Constant folding keeps the game's arithmetic: integer folds through Variant -> Integer, float folds
  round the left operand to Single first (fstp dword) and compute the rest on the x87 like the original. }

interface

uses
  Classes, SysUtils, Types, Variants, OSWPersistentClasses, dsCommon, dsBase, DSTypeArray, DSProgram,
  X64_Command, X64_Linker;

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
    FC: TDSBaseObject;                           { 0C  the program }
    constructor Create(A: TDSBaseObject);        { 0x52F2B8 }
    destructor Destroy; override;                { 0x52F30C }
    function Sub_0052F344(const S: string): TDSCompileLoopInfo; { 0x52F344 loop by name }
  end;

  { TDSCompilerFuncCall (VMT 0x52F0D8, size $14): a call being compiled }
  TDSCompilerFuncCall = class(TObject)
  public
    F4: TDSFunction;                             { 04  called routine }
    F8: TDSList;                                 { 08  argument command lists (TX64_Commands) }
    FC: TX64_Commands;                           { 0C  command list active before the call }
    F10: Integer;                                { 10  current argument index }
    constructor Create(AFunc: TDSFunction; A: TX64_Commands); { 0x52F388 }
    destructor Destroy; override;                { 0x52F3DC }
    function Sub_0052F40C: TDSBaseObject;        { 0x52F40C current parameter }
    function Sub_0052F418(Index: Integer): TX64_Commands; { 0x52F418 }
    function Sub_0052F42C: TX64_Commands;        { 0x52F42C next argument list }
  end;

  TDSVarsItem = record                           { 12 bytes on the 32-bit target }
    A: TDSBaseObject;                            { variable to finalize }
    B: Integer;                                  { instruction index after its initialization }
    Level: Integer;
  end;

  { TDSVarsList (VMT 0x52F160, size $10) }
  TDSVarsList = class(TObject)
  public
    FItems: array of TDSVarsItem;                { 04 }
    FCount: Integer;                             { 08 }
    FLevel: Integer;                             { 0C }
    procedure Sub_0052F200(A: TDSBaseObject; B: Integer); { 0x52F200 add }
    procedure Sub_0052F268;                      { 0x52F268 enter level }
    procedure Sub_0052F26C;                      { 0x52F26C leave level }
    function Sub_0052F28C(I: Integer): TDSVarsItem; { 0x52F28C }
    procedure Sub_0052F2AC;                      { 0x52F2AC clear }
  end;

  { TDSCompiler (VMT 0x52F1CC, size $2C) }
  TDSCompiler = class(TDSBaseObject)
  public
    F18: TX64_Linker;                            { 18 }
    F1C: TX64_LinkerProg;                        { 1C  current program link (program at +$10) }
    F20: TX64_Commands;                          { 20  active command list }
    F24: TDSList;                                { 24  labels and compile infos }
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
    function Sub_0052F644(P: TX64_Commands; B: Pointer; var C: Integer): Integer; { block depth of label B }
    function Sub_0052F6A4(N: TDSBaseObject; var Ok: Boolean): Boolean;           { construct a value }
    function Sub_0052F96C(P: TDSBaseObject): Boolean;                            { destruct a value }
    function Sub_0052FBAC(VL: TDSVarsList; Cmds, Tmp: TX64_Commands; Sym: TObject;
      var Index: Integer): Boolean;                                              { insert init/final code of a block }
    procedure Sub_00530098;                                                      { reset }
    function Sub_005300B8(P: TDSBaseObject; const S: string): Boolean;           { begin program }
    function Sub_005301BC: Boolean;                                              { end program (link at the end) }
    function Sub_005303D8(const AName: string; AResult: TDSTypeBase; AKind: Byte): Boolean;
    function Sub_00530440: Boolean;                                              { end nested routine }
    function Sub_005304F8(P2: TDSBaseObject; P3: TDSBaseDataObject): Boolean;    { begin call }
    function Sub_0053066C: Boolean;                                              { end call }
    function Sub_005308C8: TDSBaseObject;
    function Sub_005308F0(P: TDSBaseObject): Boolean;                            { pass argument }
    function Sub_00530C48(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
      const ACaret: TPoint): TDSBaseObject;                                     { new local variable }
    function Sub_00530D0C(P: TObject; B: LongBool): Boolean;                     { temporary variable }
    function Sub_00530E14(const Value: Variant; ADataType: TDSTypeBase): TDSBaseObject;
    function Sub_00530E4C: TDSLabel;
    function Sub_00530E8C(L: TDSLabel): Boolean;                                 { place label }
    function Sub_00530EBC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
    function Sub_00530EDC(const AName: string; B: TDSBaseDataObject; C: TObject): Boolean;
    function Sub_00530F90(L: TDSLabel): Boolean;                                 { jump to label }
    function Sub_00530FC8(A, B: TDSBaseObject): Boolean;                         { * }
    function Sub_0053136C(A, B: TDSBaseObject): Boolean;                         { / }
    function Sub_00531628(A, B: TDSBaseObject): Boolean;                         { + }
    function Sub_00531938(A, B: TDSBaseObject): Boolean;                         { - }
    function Sub_00531CD0(A, B: TDSBaseObject): Boolean;                         { mod }
    function Sub_00531F34(A, B: TDSBaseObject): Boolean;                         { div }
    function Sub_005321D0(A, B: TDSBaseObject): Boolean;                         { shl }
    function Sub_005323E8(A, B: TDSBaseObject): Boolean;                         { shr }
    function Sub_005325E4(A, B: TDSBaseObject): Boolean;                         { and }
    function Sub_0053281C(A, B: TDSBaseObject): Boolean;                         { or }
    function Sub_005329C4(A, B: TDSBaseObject): Boolean;                         { xor }
    function Sub_00532B6C(A: TDSBaseObject): Boolean;                            { not }
    function Sub_00532D38(L, R, Dest: TDSBaseObject): Boolean;                   { = }
    function Sub_00532F0C(L, R, Dest: TDSBaseObject): Boolean;                   { < }
    function Sub_005330E0(L, R, Dest: TDSBaseObject): Boolean;                   { <= }
    function Sub_005332B4(L, R, Dest: TDSBaseObject): Boolean;                   { > }
    function Sub_00533488(L, R, Dest: TDSBaseObject): Boolean;                   { >= }
    function Sub_0053365C(L, R, Dest: TDSBaseObject): Boolean;                   { <> }
    function Sub_00533830(A: TDSBaseObject): Boolean;                            { unary minus }
    function Sub_005339C0(A, B: TDSBaseObject): Boolean;                         { array assignment }
    function Sub_00533D40(A, B: TDSBaseObject; const P: TPoint): Boolean;        { index range check }
    function Sub_00533F48(A, B: TDSBaseObject; const P: TPoint): Boolean;        { A[B] }
    function Sub_0053413C(A, B: TDSBaseObject): Boolean;
    function Sub_005341A4(S, Index, C: TDSBaseObject): Boolean;                  { S[Index] := C }
    function Sub_00534210(A, B: TDSBaseObject): Boolean;                         { record member }
    function Sub_00534328(A: TDSBaseObject; B: TObject): Boolean;                { pointer dereference as type B }
    function Sub_00534398(P: TDSBaseObject): Boolean;
    function Sub_00534450(P: TDSBaseObject): Boolean;
    function Sub_00534510(L: TDSBaseObject): Boolean;                            { boolean from a jump label }
    function Sub_0053464C(A, B: TDSBaseObject): Boolean;                         { A := B }
    function Sub_005346AC(A, B: TDSBaseObject): Boolean;
    function Sub_00534818(A, B: TDSBaseObject): Boolean;
    function Sub_00534988(Skip: Boolean; Line, Column: Integer): Boolean;        { source location }
    function Sub_00534A04: Boolean;                                              { exit }
    function Sub_00534A98(const S: string; AContinue, ABreak: TDSLabel): Boolean; { push loop }
    function Sub_00534B78(const AName: string): Boolean;                         { break }
    function Sub_00534BD8(const AName: string): Boolean;                         { continue }
    function Sub_00534C38: Boolean;
    function Sub_00534C80: Boolean;                                              { open block }
    function Sub_00534CB4: Boolean;                                              { close block }
  end;

implementation

uses
  Math;

const
  cResultFlags: TDSFlags = [3, 7, 9];            { 0x530E48 / 0x530E88 ($288) }
  cTempFlags: TDSFlags = [7, 9, 14];             { 0x5308C4 / 0x531328 / 0x5315E4 / 0x5318F8 ($4280) }
  cErrInvalidOperator: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid operator'; { 0x530F58 }
  cErrUnknown: PAnsiChar = 'Internal error: Line: %d, Column: %d: Unknown error category'; { 0x5305E0 }
  cErrInvalidSelf: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid self'; { 0x530638 }
  cErrInvalidType: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid type'; { 0x534948 }
  cErrLoopName: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Loop name redefinition'; { 0x534B3C }
  cErrInvalidCall: PAnsiChar = 'Internal error: Line: %d, Column: %d: Invalid function call'; { 0x5307FC }
  cErrNotEnoughArgs: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Not enough arguments'; { 0x530840 }
  cErrInvalidArgument: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Invalid argument'; { 0x530AC0 }
  cErrVariableExpected: PAnsiChar =
    'Syntax error: Line: %d, Column: %d: Can''t pass argument, variable expected';  { 0x530B80 }
  cErrReadOnly: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Read only';     { 0x530BD4 }
  cErrCantPass: PAnsiChar = 'Internal error: Line: %d, Column: %d: Can''t pass argument'; { 0x530C0C }
  cErrCantExit: PAnsiChar = 'Internal error: Line: %d, Column: %d: Can''t exit'; { 0x534A64 }
  cErrPostCompile: PAnsiChar = 'Linking error: Post compilation error';           { 0x530388 }
  cErrLinking: PAnsiChar = 'Linking error: Linking error';                        { 0x5303B8 }
  cErrZeroDivision: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Zero devision'; { 0x531F00 }
  cErrIntegerExpected: PAnsiChar = 'Syntax error: Line: %d, Column: %d: Integer expected'; { 0x534104 }
  cErrRecordUsage: PAnsiChar = 'Internal error: Line: %d, Column: %d: Invalid record usage'; { 0x5342EC }

{ ---- helpers ---- }

function DT(Obj: TDSBaseObject): TDSTypeBase; inline;
begin
  Result := TDSBaseDataObject(Obj).FDataType;
end;

function CV(Obj: TDSBaseObject): Variant; inline;
begin
  Result := TDSConstant(Obj).FValue;
end;

{ Variants _VarToReal / _VarToInt / _VarToBool }
function VReal(const V: Variant): Extended;
begin
  Result := V;
end;

function VInt(const V: Variant): Integer;
begin
  Result := V;
end;

function VBool(const V: Variant): Boolean;
begin
  Result := V;
end;

function VFromInt(N: Integer): Variant;          { VarFromInt range -4 (varInteger) }
begin
  Result := LongInt(N);
end;

function VFromReal(X: Extended): Variant;        { VarFromReal (stored as Double) }
begin
  Result := X;
end;

function Size(T: TDSTypeBase): Integer; inline;
begin
  Result := T.Sub_0051FBD0;
end;

{ TDSCompileProgInfo }

constructor TDSCompileProgInfo.Create(A: TDSBaseObject);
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

constructor TDSCompilerFuncCall.Create(AFunc: TDSFunction; A: TX64_Commands);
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

function TDSCompilerFuncCall.Sub_0052F418(Index: Integer): TX64_Commands;
begin
  Result := TX64_Commands(F8.Sub_0089DF30(Index));
end;

function TDSCompilerFuncCall.Sub_0052F42C: TX64_Commands;
begin
  Result := nil;
  if F4.Sub_00520F94 > F10 then
  begin
    if F4.Sub_00520F94 - 1 > F10 then
    begin
      Result := TX64_Commands.Create;
      F8.Sub_0089DD90(Result);
    end;
    Inc(F10);
  end;
end;

{ TDSVarsList }

procedure TDSVarsList.Sub_0052F200(A: TDSBaseObject; B: Integer);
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
  F18 := TX64_Linker.Create;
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
    Result := TDSTypeCompileBase(F1C.F10);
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

{ block depth at label B (instruction kind 2) and its index in C; -1 when absent }
function TDSCompiler.Sub_0052F644(P: TX64_Commands; B: Pointer; var C: Integer): Integer;
var
  I: Integer;
  K: Byte;
begin
  Result := -1;
  C := -1;
  I := 0;
  while I < P.F8 do
  begin
    K := P.F4[I].Kind;
    if K = 4 then
      Inc(Result)
    else if K = 5 then
      Dec(Result)
    else if K = 2 then
      if P.F4[I].Arg1.Symbol = B then
      begin
        C := I;
        Exit;
      end;
    Inc(I);
  end;
  Result := -1;
end;

{ 0x52F6A4: call the constructors of N (and of its members / elements); Ok is set when a destructor exists }
function TDSCompiler.Sub_0052F6A4(N: TDSBaseObject; var Ok: Boolean): Boolean;
var
  T, MT, ET: TDSTypeBase;
  M, V: TDSBaseObject;
  I, K, Cnt: Integer;
begin
  Result := False;
  T := DT(N);
  if (T.Sub_005202EC <> nil) or dsBase.Sub_0051F3F4(N) then
  begin
    if T.Sub_005202EC <> nil then
    begin
      if not Sub_005304F8(T.Sub_005202EC, TDSBaseDataObject(N)) then Exit;
      if not Sub_0053066C then Exit;
    end;
    if dsBase.Sub_0051F3F4(N) then
      for I := TDSTypeCompileBase(T).Sub_0051F980 - 1 downto 0 do
      begin
        M := TDSTypeCompileBase(T).Sub_0051F958(I);
        MT := DT(M);
        if dsBase.Sub_0051F2A8(MT) or dsBase.Sub_0051F36C(MT) or (MT.Sub_005202EC <> nil) then
        begin
          if not F20.Sub_00529FD4(Sub_0052F560, N) then Exit;
          if not F20.Sub_0052A074(Sub_0052F560, M) then Exit;
          if not Sub_00530D0C(MT, M <> nil) then Exit;
          V := F28;
          if not F20.Sub_0052A34C(Sub_0052F560, V) then Exit;
          if not Sub_0052F6A4(V, Ok) then Exit;
        end;
        Ok := Ok or (MT.Sub_005202F8 <> nil);
      end;
    Ok := Ok or (T.Sub_005202F8 <> nil);
  end
  else if dsBase.Sub_0051F3C8(N) then
  begin
    ET := T;
    while dsBase.Sub_0051F36C(ET) do
      ET := TDSTypeArray(ET).FElemType;
    if (ET.Sub_005202EC <> nil) or dsBase.Sub_0051F2A8(ET) then
    begin
      Cnt := Size(T) div Size(ET);
      if not F20.Sub_00529FD4(Sub_0052F560, N) then Exit;
      if not Sub_00530D0C(ET, N <> nil) then Exit;
      V := F28;
      if not F20.Sub_0052A34C(Sub_0052F560, V) then Exit;
      for K := 0 to Cnt - 1 do
      begin
        if not Sub_0052F6A4(V, Ok) then Exit;
        if Cnt - 1 > K then
          if not F20.Sub_0052A3E4(Sub_0052F560, V, ET) then Exit;
      end;
    end;
    Ok := Ok or (ET.Sub_005202F8 <> nil);
  end
  else
    Ok := Ok or (T.Sub_005202F8 <> nil);
  Result := True;
end;

{ 0x52F96C: call the destructors of P (members first from the last, array elements from the first) }
function TDSCompiler.Sub_0052F96C(P: TDSBaseObject): Boolean;
var
  T, MT, ET: TDSTypeBase;
  M, V: TDSBaseObject;
  I, K, Cnt: Integer;
begin
  Result := False;
  T := DT(P);
  if (T.Sub_005202F8 <> nil) or dsBase.Sub_0051F3F4(P) then
  begin
    if T.Sub_005202F8 <> nil then
    begin
      if not Sub_005304F8(T.Sub_005202F8, TDSBaseDataObject(P)) then Exit;
      if not Sub_0053066C then Exit;
    end;
    if dsBase.Sub_0051F3F4(P) then
      for I := TDSTypeCompileBase(T).Sub_0051F980 - 1 downto 0 do
      begin
        M := TDSTypeCompileBase(T).Sub_0051F958(I);
        MT := DT(M);
        if dsBase.Sub_0051F2A8(MT) or dsBase.Sub_0051F36C(MT) or (MT.Sub_005202F8 <> nil) then
        begin
          if not F20.Sub_00529FD4(Sub_0052F560, P) then Exit;
          if not F20.Sub_0052A074(Sub_0052F560, M) then Exit;
          if not Sub_00530D0C(MT, M <> nil) then Exit;
          V := F28;
          if not F20.Sub_0052A34C(Sub_0052F560, V) then Exit;
          if not Sub_0052F96C(V) then Exit;
        end;
      end;
  end
  else if dsBase.Sub_0051F3C8(P) then
  begin
    ET := T;
    while dsBase.Sub_0051F36C(ET) do
      ET := TDSTypeArray(ET).FElemType;
    if ET.Sub_005202F8 <> nil then
    begin
      Cnt := Size(T) div Size(ET);
      if not F20.Sub_00529FD4(Sub_0052F560, P) then Exit;
      if not Sub_00530D0C(ET, P <> nil) then Exit;
      V := F28;
      if not F20.Sub_0052A34C(Sub_0052F560, V) then Exit;
      for K := 0 to Cnt - 1 do
      begin
        if not Sub_005304F8(ET.Sub_005202F8, TDSBaseDataObject(V)) then Exit;
        if not Sub_0053066C then Exit;
        if Cnt - 1 > K then
          if not F20.Sub_0052A3E4(Sub_0052F560, V, ET) then Exit;
      end;
    end;
  end;
  Result := True;
end;

{ 0x52FBAC: walk one block (kind 4 at Index) of Cmds and insert the construction code of each declared variable
  (kind 3 marker) and the destruction code at block end (5), exit (1) and jumps out of blocks (6, 7) }
function TDSCompiler.Sub_0052FBAC(VL: TDSVarsList; Cmds, Tmp: TX64_Commands; Sym: TObject;
  var Index: Integer): Boolean;

  { destructors of the variables of levels above Lvl (and of level Lvl declared from Pos on) }
  function Finalize(Lvl, Pos: Integer): Boolean;
  var
    J: Integer;
    It: TDSVarsItem;
  begin
    Result := False;
    for J := VL.FCount - 1 downto 0 do
    begin
      It := VL.Sub_0052F28C(J);
      if It.Level < Lvl then Break;
      if (It.Level <> Lvl) or (It.B >= Pos) then
        if not Sub_0052F96C(It.A) then Exit;
    end;
    Result := True;
  end;

var
  I, J, Lvl, Pos: Integer;
  K: Byte;
  V: TDSBaseObject;
  Saved: TX64_Commands;
  Ok: Boolean;
  Ins: TX64Instruction;
  L1, L2: TDSLabel;
  Target: Pointer;
begin
  if Index >= Cmds.F8 then
  begin
    Result := True;
    Exit;
  end;
  Result := False;
  if Cmds.F4[Index].Kind <> 4 then Exit;
  I := Index + 1;
  while I < Cmds.F8 do
  begin
    K := Cmds.F4[I].Kind;
    if K = 4 then
    begin
      VL.Sub_0052F268;
      if not Sub_0052FBAC(VL, Cmds, Tmp, TObject(Cmds.F4[I].Arg1.Symbol), I) then Exit;
    end
    else if K = 3 then
    begin
      V := TDSBaseObject(Cmds.F4[I].Arg1.Symbol);
      Tmp.Sub_00529180;
      Saved := F20;
      F20 := Tmp;
      Ok := False;
      if not F20.Sub_0052D32C(Sub_0052F560, V) then Exit;
      if not Sub_0052F6A4(V, Ok) then Exit;
      F20 := Saved;
      if not Cmds.Sub_00529194(I, Tmp) then Exit;
      Inc(I, Tmp.F8);
      if Ok then
        VL.Sub_0052F200(V, I);
    end
    else if Cmds.F4[I].Kind = 5 then
    begin
      Tmp.Sub_00529180;
      Saved := F20;
      F20 := Tmp;
      for J := VL.FCount - 1 downto 0 do
      begin
        if VL.Sub_0052F28C(J).Level <> VL.FLevel then Break;
        if not Sub_0052F96C(VL.Sub_0052F28C(J).A) then Exit;
      end;
      F20 := Saved;
      if not Cmds.Sub_00529194(I, Tmp) then Exit;
      Index := Tmp.F8 + I;
      VL.Sub_0052F26C;
      Result := True;
      Exit;
    end
    else if Cmds.F4[I].Kind = 1 then
    begin
      Tmp.Sub_00529180;
      Saved := F20;
      F20 := Tmp;
      for J := VL.FCount - 1 downto 0 do
        if not Sub_0052F96C(VL.Sub_0052F28C(J).A) then Exit;
      F20 := Saved;
      if not Cmds.Sub_00529194(I, Tmp) then Exit;
      Inc(I, Tmp.F8);
    end
    else if Cmds.F4[I].Kind = 6 then
    begin
      Lvl := Sub_0052F644(Cmds, Cmds.F4[I].Arg1.Symbol, Pos);
      if Lvl < 0 then Exit;
      Tmp.Sub_00529180;
      Saved := F20;
      F20 := Tmp;
      if not Finalize(Lvl, Pos) then Exit;
      F20 := Saved;
      if not Cmds.Sub_00529194(I, Tmp) then Exit;
      Inc(I, Tmp.F8);
    end
    else if Cmds.F4[I].Kind = 7 then
    begin
      { conditional jump out of blocks: redirect it to a new label that runs the destructors first }
      Lvl := Sub_0052F644(Cmds, Cmds.F4[I].Arg1.Symbol, Pos);
      if Lvl < 0 then Exit;
      Tmp.Sub_00529180;
      L1 := Sub_00530E4C;
      Ins := Cmds.F4[I];
      Target := Ins.Arg1.Symbol;
      Ins.Arg1.Symbol := L1;
      if not Cmds.Sub_00529268(Ins, I) then Exit;
      Saved := F20;
      F20 := Tmp;
      L2 := Sub_00530E4C;
      if not Sub_00530F90(L2) then Exit;
      if not Sub_00530E8C(L1) then Exit;
      if not Finalize(Lvl, Pos) then Exit;
      if not Sub_00530F90(TDSLabel(Target)) then Exit;
      if not Sub_00530E8C(L2) then Exit;
      F20 := Saved;
      if not Cmds.Sub_00529194(I + 1, Tmp) then Exit;
      Inc(I, Tmp.F8);
    end;
    Inc(I);
  end;
  Result := VL.FLevel = 0;
end;

{ 0x530098 }
procedure TDSCompiler.Sub_00530098;
begin
  F1C := nil;
  F20 := nil;
  F18.Sub_0052E738;
  F24.Clean;
end;

{ 0x5300B8 }
function TDSCompiler.Sub_005300B8(P: TDSBaseObject; const S: string): Boolean;
var
  Info: TDSCompileProgInfo;
begin
  Result := False;
  if P = nil then Exit;
  Info := TDSCompileProgInfo.Create(P);
  F24.Sub_0089DD90(Info);
  if not TDSTypeCompileBase(P).Sub_0051F804(Info, S) then Exit;
  F1C := F18.Sub_0052E74C(P);
  F20 := F1C;
  if Sub_0052F560 <> nil then
  begin
    if not Sub_00534C80 then
    begin
      Sub_0051FCE0(cErrUnknown, nil, nil);
      Exit;
    end;
    if not F20.Sub_0052AEE4(Sub_0052F560, 6 in FFlags) then
    begin
      Sub_0051FCE0(cErrUnknown, nil, nil);
      Exit;
    end;
  end;
  Result := True;
end;

{ 0x5301BC }
function TDSCompiler.Sub_005301BC: Boolean;
var
  Tmp: TX64_Commands;
  VL: TDSVarsList;
  Ok: Boolean;
  J, Idx: Integer;
begin
  Result := False;
  if Sub_0052F550 = nil then Exit;
  if Sub_0052F588.F8.Count > 0 then
  begin
    Sub_0051FCE0(cErrUnknown, nil, nil);
    Exit;
  end;
  if Sub_0052F560 <> nil then
  begin
    if not Sub_00534A04 then Exit;
    if not Sub_00534CB4 then
    begin
      Sub_0051FCE0(cErrUnknown, nil, nil);
      Exit;
    end;
  end;
  F1C := F18.Sub_0052E79C(Sub_0052F550);
  F20 := F1C;
  if F1C <> nil then
  begin
    Result := True;
    Exit;
  end;
  { outermost program done: insert construction/destruction code, then link }
  Sub_0051FBA8;
  Tmp := TX64_Commands.Create;
  VL := TDSVarsList.Create;
  Ok := True;
  for J := 0 to F18.Sub_0052E9EC - 1 do
  begin
    F1C := F18.Sub_0052E9D8(J);
    Idx := 0;
    VL.Sub_0052F2AC;
    Ok := Sub_0052FBAC(VL, F1C, Tmp, nil, Idx);
    TDSTypeCompileBase(F1C.F10).Sub_0051F828;
    if not Ok then Break;
  end;
  F1C := nil;
  VL.Free;
  Tmp.Free;
  if not Ok then
  begin
    Sub_0051FCE0(cErrPostCompile, nil, nil);
    Exit;
  end;
  if not F18.Sub_0052E7BC then
  begin
    Sub_0051FCE0(cErrLinking, nil, nil);
    Exit;
  end;
  Result := True;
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

{ 0x530440 }
function TDSCompiler.Sub_00530440: Boolean;
var
  L: TX64_LinkerProg;
begin
  Result := False;
  if Sub_0052F560 = nil then Exit;
  if Sub_0052F588.F8.Count > 0 then
  begin
    Sub_0051FCE0(cErrUnknown, nil, nil);
    Exit;
  end;
  if not Sub_00534A04 then Exit;
  if not Sub_00534CB4 then Exit;
  L := F18.Sub_0052E79C(Sub_0052F560);
  F1C := L;
  if L = nil then Exit;
  F20 := L;
  Result := True;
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

{ 0x53066C: end the call begun by 0x5304F8: join the argument lists (last first), emit the call }
function TDSCompiler.Sub_0053066C: Boolean;
var
  C: TDSCompilerFuncCall;
  J: Integer;
  RV: TDSBaseObject;
  RT: TDSTypeBase;
begin
  Result := False;
  if Sub_0052F560 = nil then Exit;
  Result := True;
  C := TDSCompilerFuncCall(Sub_0052F588.F8.Sub_0089E560);
  if C = nil then
  begin
    Result := False;
    Sub_0051FCE0(cErrInvalidCall, nil, nil);
  end
  else if C.Sub_0052F40C <> nil then
  begin
    Result := False;
    Sub_0051FCE0(cErrNotEnoughArgs, nil, nil);
  end
  else
  begin
    for J := C.F4.Sub_00520F94 - 1 downto 0 do
      if not C.FC.Sub_00529188(C.Sub_0052F418(J)) then
      begin
        Result := False;
        Sub_0051FCE0(cErrUnknown, nil, nil);
        Break;
      end;
    F20 := C.FC;
    F28 := nil;
    RV := nil;
    if C.F4.FResultType <> nil then
    begin
      RT := C.F4.FResultType;
      if (RT.Sub_005202EC <> nil) or (RT.Sub_005202F8 <> nil) then
        Sub_00530C48('', cTempFlags, RT, 0, Point(-1, -1))
      else
        Sub_00530D0C(RT, False);
      if not dsBase.Sub_0051F254(F28) then
      begin
        Result := False;
        Sub_0051FCE0(cErrUnknown, nil, nil);
        C.Free;
        Exit;
      end;
      RV := F28;
    end;
    if not F20.Sub_0052A4E8(Sub_0052F560, C.F4, RV) then
    begin
      Result := False;
      Sub_0051FCE0(cErrUnknown, nil, nil);
    end;
  end;
  C.Free;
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

{ 0x5308F0: pass P as the current argument of the call being compiled }
function TDSCompiler.Sub_005308F0(P: TDSBaseObject): Boolean;
var
  C: TDSCompilerFuncCall;
  Par: TDSBaseObject;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F270(P) then
  begin
    Sub_0051FCE0(cErrInvalidArgument, nil, nil);
    Exit;
  end;
  C := TDSCompilerFuncCall(Sub_0052F588.F8.Sub_0089DFCC);
  if C = nil then
  begin
    Sub_0051FCE0(cErrInvalidCall, nil, nil);
    Exit;
  end;
  Par := C.Sub_0052F40C;
  if Par = nil then
  begin
    Sub_0051FCE0(cErrInvalidArgument, nil, nil);
    Exit;
  end;
  if not DT(Par).Sub_00520010(DT(P)) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if not dsBase.Sub_0051F34C(DT(Par)) and dsBase.Sub_0051F34C(DT(P)) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if 4 in Par.FFlags then
  begin
    { var parameter }
    if not ((dsBase.Sub_0051F254(P) and (not (9 in P.FFlags) or (4 in P.FFlags))) or
      ((11 in C.F4.FFlags) and (C.F10 = 0))) then
    begin
      Sub_0051FCE0(cErrVariableExpected, nil, nil);
      Exit;
    end;
    if (3 in P.FFlags) and not (3 in Par.FFlags) then
    begin
      Sub_0051FCE0(cErrReadOnly, nil, nil);
      Exit;
    end;
    if DT(Par) <> DT(P) then
    begin
      Sub_0051FCE0(cErrInvalidType, nil, nil);
      Exit;
    end;
  end;
  if not F20.Sub_0052A980(Sub_0052F560, P, DT(Par), 4 in Par.FFlags) then
  begin
    Sub_0051FCE0(cErrCantPass, nil, nil);
    Exit;
  end;
  F20 := C.Sub_0052F42C;
  Result := True;
end;

{ 0x530C48 }
function TDSCompiler.Sub_00530C48(const AName: string; AFlags: TDSFlags; ADataType: TDSTypeBase; ALevel: Integer;
  const ACaret: TPoint): TDSBaseObject;
begin
  F28 := nil;
  if not Sub_0052F5A8 then
    Result := nil
  else
    Result := Sub_0052F550.Sub_00520F9C(AName, AFlags - [5], ADataType, ALevel, ACaret);   { and not $20 }
  if Result <> nil then
    if not F20.Sub_0052D2F0(Result) then
    begin
      Sub_0051FCE0(cErrCantPass, nil, nil);
      Result := nil;
    end
    else
      F28 := Result;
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

{ 0x530E8C }
function TDSCompiler.Sub_00530E8C(L: TDSLabel): Boolean;
begin
  Result := False;
  if Sub_0052F5A8 and (L <> nil) then
  begin
    F28 := nil;
    Result := F20.Sub_0052C76C(L);
  end;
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
    if (C = nil) or Sub_005308F0(TDSBaseObject(C)) then
      if Sub_0053066C then
        Result := True;
end;

{ 0x530F90 }
function TDSCompiler.Sub_00530F90(L: TDSLabel): Boolean;
begin
  Result := False;
  if Sub_0052F5A8 and (L <> nil) then
  begin
    F28 := L;
    Result := F20.Sub_0052C7C4(Sub_0052F560, L);
  end;
end;

{ result type of a binary integer operation: Size(A)+Size(B) (Sum) or the larger size }
function IntResult(A, B: TDSBaseObject; Sum: Boolean): TDSTypeBase;
var
  S: Byte;
begin
  if Sum then
    S := Byte(Size(DT(A)) + Size(DT(B)))
  else
    S := Byte(Max(Size(DT(A)), Size(DT(B))));
  Result := Sub_0051F668(S, dsBase.Sub_0051F1E8(A) or dsBase.Sub_0051F1E8(B), 2);
end;

{ 0x530FC8: A * B }
function TDSCompiler.Sub_00530FC8(A, B: TDSBaseObject): Boolean;
var
  T: TDSBaseObject;
  RT: TDSTypeBase;
  S: Single;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F270(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if Sub_00530EBC('*', TDSBaseDataObject(A), B) then
  begin
    if Sub_00530C48('', cTempFlags, DT(A), 0, Point(-1, -1)) = nil then Exit;
    T := F28;
    if not Sub_0053464C(T, A) then Exit;
    if not Sub_00530EDC('*', TDSBaseDataObject(T), B) then Exit;
    Result := True;
    F28 := T;
    Exit;
  end;
  if not ((dsBase.Sub_0051F44C(A) or dsBase.Sub_0051F500(A)) and
    (dsBase.Sub_0051F44C(B) or dsBase.Sub_0051F500(B)) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F500(A) or dsBase.Sub_0051F500(B) then
    RT := Sub_0051F558
  else if dsBase.Sub_0051F4D4(A) or dsBase.Sub_0051F4D4(B) then
    RT := Sub_0051F668(Byte(Size(DT(A)) + Size(DT(B))), True, 3)
  else
    RT := IntResult(A, B, True);
  if dsBase.Sub_0051F21C(A) and (VReal(CV(A)) = Single(0)) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VReal(CV(B)) = Single(0)) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    if RT.FKind = 2 then
      F28 := Sub_00530E14(VFromInt(VInt(CV(A)) * VInt(CV(B))), RT)
    else
    begin
      S := VReal(CV(A));
      F28 := Sub_00530E14(VFromReal(VReal(CV(B)) * S), RT);
    end;
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052BDFC(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x53136C: A / B (float result) }
function TDSCompiler.Sub_0053136C(A, B: TDSBaseObject): Boolean;
var
  T: TDSBaseObject;
  RT: TDSTypeBase;
  S: Single;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F270(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if Sub_00530EBC('/', TDSBaseDataObject(A), B) then
  begin
    if Sub_00530C48('', cTempFlags, DT(A), 0, Point(-1, -1)) = nil then Exit;
    T := F28;
    if not Sub_0053464C(T, A) then Exit;
    if not Sub_00530EDC('/', TDSBaseDataObject(T), B) then Exit;
    Result := True;
    F28 := T;
    Exit;
  end;
  if not (dsBase.Sub_0051F44C(A) and dsBase.Sub_0051F44C(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := Sub_0051F668(Byte(Max(Size(DT(A)), Size(DT(B)))), True, 3);
  if dsBase.Sub_0051F21C(A) and (VReal(CV(A)) = Single(0)) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VReal(CV(B)) = Single(0)) then Exit;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    S := VReal(CV(A));
    F28 := Sub_00530E14(VFromReal(S / VReal(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052B71C(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x531628: A + B }
function TDSCompiler.Sub_00531628(A, B: TDSBaseObject): Boolean;
var
  T: TDSBaseObject;
  RT: TDSTypeBase;
  S: Single;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F270(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if Sub_00530EBC('+', TDSBaseDataObject(A), B) then
  begin
    if Sub_00530C48('', cTempFlags, DT(A), 0, Point(-1, -1)) = nil then Exit;
    T := F28;
    if not Sub_0053464C(T, A) then Exit;
    if not Sub_00530EDC('+', TDSBaseDataObject(T), B) then Exit;
    Result := True;
    F28 := T;
    Exit;
  end;
  if not ((dsBase.Sub_0051F44C(A) or dsBase.Sub_0051F500(A)) and
    (dsBase.Sub_0051F44C(B) or dsBase.Sub_0051F500(B)) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F500(A) or dsBase.Sub_0051F500(B) then
    RT := Sub_0051F558
  else if dsBase.Sub_0051F4D4(A) or dsBase.Sub_0051F4D4(B) then
    RT := Sub_0051F668(Byte(Size(DT(A)) + Size(DT(B))), True, 3)
  else
    RT := IntResult(A, B, True);
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    if RT.FKind = 2 then
      F28 := Sub_00530E14(VFromInt(VInt(CV(A)) + VInt(CV(B))), RT)
    else
    begin
      S := VReal(CV(A));
      F28 := Sub_00530E14(VFromReal(VReal(CV(B)) + S), RT);
    end;
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052B254(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x531938: A - B }
function TDSCompiler.Sub_00531938(A, B: TDSBaseObject): Boolean;
var
  T: TDSBaseObject;
  RT: TDSTypeBase;
  S: Single;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F270(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if Sub_00530EBC('-', TDSBaseDataObject(A), B) then
  begin
    if Sub_00530C48('', cTempFlags, DT(A), 0, Point(-1, -1)) = nil then Exit;
    T := F28;
    if not Sub_0053464C(T, A) then Exit;
    if not Sub_00530EDC('-', TDSBaseDataObject(T), B) then Exit;
    Result := True;
    F28 := T;
    Exit;
  end;
  if not ((dsBase.Sub_0051F44C(A) or dsBase.Sub_0051F500(A)) and
    (dsBase.Sub_0051F44C(B) or dsBase.Sub_0051F500(B)) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F500(A) or dsBase.Sub_0051F500(B) then
    RT := Sub_0051F558
  else if dsBase.Sub_0051F4D4(A) or dsBase.Sub_0051F4D4(B) then
    RT := Sub_0051F668(Byte(Max(Size(DT(A)), Size(DT(B)))), True, 3)
  else
    RT := Sub_0051F668(Byte(Max(Size(DT(A)), Size(DT(B)))), True, 2);
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    if RT.FKind = 2 then
      F28 := Sub_00530E14(VFromInt(VInt(CV(A)) - VInt(CV(B))), RT)
    else
    begin
      S := VReal(CV(A));
      F28 := Sub_00530E14(VFromReal(S - VReal(CV(B))), RT);
    end;
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and (VReal(CV(A)) = Single(0)) then
  begin
    { as native: 0 - B gives a copy of B }
    Result := Sub_00530D0C(DT(B), False) and Sub_0053464C(F28, B);
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VReal(CV(B)) = Single(0)) then
  begin
    Result := Sub_00530D0C(DT(A), False) and Sub_0053464C(F28, A);
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052B4B8(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x531CD0: A mod B }
function TDSCompiler.Sub_00531CD0(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and (VInt(CV(A)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), DT(A));
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VInt(CV(B)) = 0) then
  begin
    Sub_0051FCE0(cErrZeroDivision, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(VInt(CV(A)) mod VInt(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052BB38(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x531F34: A div B }
function TDSCompiler.Sub_00531F34(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not ((dsBase.Sub_0051F4A8(A) or dsBase.Sub_0051F500(A)) and
    (dsBase.Sub_0051F4A8(B) or dsBase.Sub_0051F500(B)) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F500(A) or dsBase.Sub_0051F500(B) then
    RT := Sub_0051F558
  else
    RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and (VInt(CV(A)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VInt(CV(B)) = 0) then
  begin
    Sub_0051FCE0(cErrZeroDivision, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(VInt(CV(A)) div VInt(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052B71C(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x5321D0: A shl B }
function TDSCompiler.Sub_005321D0(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if dsBase.Sub_0051F500(A) or dsBase.Sub_0051F500(B) then
    RT := Sub_0051F558
  else
    RT := IntResult(A, B, True);
  if dsBase.Sub_0051F21C(A) and (VInt(CV(A)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(Integer(Cardinal(VInt(CV(A))) shl (VInt(CV(B)) and 31))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052C29C(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x5323E8: A shr B }
function TDSCompiler.Sub_005323E8(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and (VInt(CV(A)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(Integer(Cardinal(VInt(CV(A))) shr (VInt(CV(B)) and 31))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052C4B0(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x5325E4: A and B }
function TDSCompiler.Sub_005325E4(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and (VInt(CV(A)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(B) and (VInt(CV(B)) = 0) then
  begin
    F28 := Sub_00530E14(Byte(0), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(VInt(CV(A)) and VInt(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052C0D0(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x53281C: A or B }
function TDSCompiler.Sub_0053281C(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(VInt(CV(A)) or VInt(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052C1F4(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x5329C4: A xor B }
function TDSCompiler.Sub_005329C4(A, B: TDSBaseObject): Boolean;
var
  RT: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not (dsBase.Sub_0051F4A8(A) and dsBase.Sub_0051F4A8(B) and DT(A).Sub_00520010(DT(B))) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  RT := IntResult(A, B, False);
  if dsBase.Sub_0051F21C(A) and dsBase.Sub_0051F21C(B) then
  begin
    F28 := Sub_00530E14(VFromInt(VInt(CV(A)) xor VInt(CV(B))), RT);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(RT, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
  if not F20.Sub_0052C6C4(Sub_0052F560, F28, B) then Exit;
  Result := True;
end;

{ 0x532B6C: not A }
function TDSCompiler.Sub_00532B6C(A: TDSBaseObject): Boolean;
var
  L: TDSLabel;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if dsBase.Sub_0051F47C(A) then
  begin
    if dsBase.Sub_0051F21C(A) then
    begin
      F28 := Sub_00530E14(not VBool(CV(A)), DT(A));
      Result := F28 <> nil;
      Exit;
    end;
    L := Sub_00530E4C;
    if dsBase.Sub_0051F254(A) then
    begin
      if not Sub_0053365C(A, Sub_00530E14(False, Sub_0051F578), L) then Exit;
    end
    else
    begin
      if not dsBase.Sub_0051F238(A) then Exit;
      if not Sub_00530F90(L) then Exit;
      if not Sub_00530E8C(TDSLabel(A)) then Exit;
      F28 := L;
    end;
    Result := True;
  end
  else if dsBase.Sub_0051F4A8(A) then
  begin
    if dsBase.Sub_0051F21C(A) then
    begin
      F28 := Sub_00530E14(VFromInt(not VInt(CV(A))), DT(A));
      Result := F28 <> nil;
      Exit;
    end;
    if not Sub_00530D0C(DT(A), False) then Exit;
    if not F20.Sub_00529B7C(Sub_0052F560, F28, A) then Exit;
    if not F20.Sub_0052C178(Sub_0052F560, F28) then Exit;
    Result := True;
  end;
end;

type
  TCmpJump = function(Block, A, B, Lbl: TDSBaseObject): Boolean of object;

{ shared shape of the comparisons 0x532D38..0x53365C: jump to Dest when "L op R" holds }
function Compare(C: TDSCompiler; L, R, Dest: TDSBaseObject; const Op: string; Jump: TCmpJump): Boolean;
var
  Res, F: TDSBaseObject;
  KA, KB: Byte;
begin
  Result := False;
  if not C.Sub_0052F5A8 then Exit;
  if Dest = nil then Exit;
  if not dsBase.Sub_0051F270(L) then Exit;
  if not dsBase.Sub_0051F270(R) then Exit;
  if not DT(L).Sub_00520010(DT(R)) then
  begin
    C.Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if C.Sub_00530EBC(Op, TDSBaseDataObject(L), R) then
  begin
    { operator of the class: its boolean result <> False jumps }
    if not C.Sub_00530EDC(Op, TDSBaseDataObject(L), R) then Exit;
    if not dsBase.Sub_0051F47C(C.F28) then Exit;
    Res := C.F28;
    F := C.Sub_00530E14(False, Sub_0051F578);
    if not C.F20.Sub_0052D1B4(C.Sub_0052F560, Res, F, Dest) then Exit;
    C.F28 := Dest;
    Result := True;
    Exit;
  end;
  KA := DT(L).FKind;
  KB := DT(R).FKind;
  case KA of
    1: if not (KB in [1, 2]) then Exit;          { pointer with pointer or integer }
    2, 3: if not (KB in [2, 3]) then Exit;       { numbers }
    5: if KB <> 5 then Exit;                     { booleans }
  else
    Exit;
  end;
  if not Jump(C.Sub_0052F560, L, R, Dest) then Exit;
  C.F28 := Dest;
  Result := True;
end;

function TDSCompiler.Sub_00532D38(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '=', F20.Sub_0052CC28);
end;

function TDSCompiler.Sub_00532F0C(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '<', F20.Sub_0052CCF4);
end;

function TDSCompiler.Sub_005330E0(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '<=', F20.Sub_0052CE24);
end;

function TDSCompiler.Sub_005332B4(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '>', F20.Sub_0052CF54);
end;

function TDSCompiler.Sub_00533488(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '>=', F20.Sub_0052D084);
end;

function TDSCompiler.Sub_0053365C(L, R, Dest: TDSBaseObject): Boolean;
begin
  Result := Compare(Self, L, R, Dest, '<>', F20.Sub_0052D1B4);
end;

{ 0x533830: -A }
function TDSCompiler.Sub_00533830(A: TDSBaseObject): Boolean;
var
  T: TDSTypeBase;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F44C(A) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  T := DT(A);
  if dsBase.Sub_0051F21C(A) then
  begin
    if T.FKind = 2 then
      F28 := Sub_00530E14(VFromInt(-VInt(CV(A))), T)
    else
      F28 := Sub_00530E14(VFromReal(-VReal(CV(A))), T);
    Result := F28 <> nil;
    Exit;
  end;
  if not Sub_00530D0C(T, False) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, F28, Sub_00530E14(Byte(0), Sub_0051F560)) then Exit;
  if not F20.Sub_0052B4B8(Sub_0052F560, F28, A) then Exit;
  Result := True;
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

{ 0x533D40: runtime range check of index B of array A (P: caret, X = column, Y = line) }
function TDSCompiler.Sub_00533D40(A, B: TDSBaseObject; const P: TPoint): Boolean;
var
  LOk, LErr: TDSLabel;
  CCol, CName, CLine: TDSBaseObject;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F254(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  LOk := Sub_00530E4C;
  LErr := Sub_00530E4C;
  if not Sub_00534C80 then Exit;
  if not Sub_00532F0C(B, Sub_00530E14(VFromInt(TDSTypeArray(DT(A)).FLow), Sub_0051F560), LErr) then
  begin
    Sub_00534CB4;
    Exit;
  end;
  if not Sub_005332B4(B, Sub_00530E14(VFromInt(TDSTypeArray(DT(A)).FHigh), Sub_0051F560), LErr) then
  begin
    Sub_00534CB4;
    Exit;
  end;
  if not Sub_00534CB4 then Exit;
  if not Sub_00530F90(LOk) then Exit;
  if not Sub_00530E8C(LErr) then Exit;
  CCol := Sub_00530E14(VFromInt(P.X), Sub_0051F560);
  CName := Sub_00530E14(AnsiString(A.FName), Sub_0051F570);
  CLine := Sub_00530E14(VFromInt(P.Y), Sub_0051F560);
  if not F20.Sub_0052D684(Sub_0052F560, CLine, CCol, CName, B) then Exit;
  if not Sub_00530F90(LOk) then Exit;
  if not Sub_00530E8C(LOk) then Exit;
  Result := True;
end;

{ 0x533F48: element B of array A (or the class operator '[]') }
function TDSCompiler.Sub_00533F48(A, B: TDSBaseObject; const P: TPoint): Boolean;
var
  AT: TDSTypeArray;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F254(A) then Exit;
  if not dsBase.Sub_0051F270(B) then Exit;
  if Sub_00530EBC('[]', TDSBaseDataObject(A), B) then
  begin
    if Sub_00530EDC('[]', TDSBaseDataObject(A), B) then
      Result := True;
    Exit;
  end;
  if not dsBase.Sub_0051F3C8(A) then Exit;
  if not dsBase.Sub_0051F4A8(B) then
  begin
    Sub_0051FCE0(cErrIntegerExpected, nil, nil);
    Exit;
  end;
  if 16 in FFlags then                           { range checks (byte +$12 bit 0) }
    Sub_00533D40(A, B, P);
  if not F20.Sub_00529FD4(Sub_0052F560, A) then Exit;
  AT := TDSTypeArray(DT(A));
  if AT.FLow <> 0 then
    if not F20.Sub_0052A19C(Sub_0052F560, Sub_00530E14(VFromInt(-AT.FLow), Sub_0051F560), AT.FElemType) then Exit;
  if not F20.Sub_0052A19C(Sub_0052F560, B, AT.FElemType) then Exit;
  if not Sub_00530D0C(AT.FElemType, A <> nil) then Exit;
  if not F20.Sub_0052A34C(Sub_0052F560, F28) then Exit;
  Result := True;
end;

function TDSCompiler.Sub_0053413C(A, B: TDSBaseObject): Boolean;
begin
  Result := False;
  if Sub_0052F5A8 and dsBase.Sub_0051F254(A) and dsBase.Sub_0051F270(B) and
    Sub_00530EBC('[]', TDSBaseDataObject(A), B) and Sub_00530EDC('[]', TDSBaseDataObject(A), B) then
    Result := True;
end;

{ 0x5341A4 }
function TDSCompiler.Sub_005341A4(S, Index, C: TDSBaseObject): Boolean;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if not dsBase.Sub_0051F420(S) then Exit;
  if not dsBase.Sub_0051F4A8(Index) then Exit;
  if not dsBase.Sub_0051F4A8(C) then Exit;
  if F20.Sub_0052D598(Sub_0052F560, S, Index, C) then
    Result := True;
end;

{ 0x534210: member B of record value A }
function TDSCompiler.Sub_00534210(A, B: TDSBaseObject): Boolean;
begin
  Result := False;
  if not (Sub_0052F5A8 and dsBase.Sub_0051F254(A) and dsBase.Sub_0051F270(B) and dsBase.Sub_0051F3F4(A)) then Exit;
  if DT(A) <> B.FOwner then
  begin
    Sub_0051FCE0(cErrRecordUsage, nil, nil);
    Exit;
  end;
  if not dsBase.Sub_0051F254(B) then
  begin
    F28 := B;
    Result := True;
    Exit;
  end;
  if not F20.Sub_00529FD4(Sub_0052F560, A) then Exit;
  if not F20.Sub_0052A074(Sub_0052F560, B) then Exit;
  if not Sub_00530D0C(DT(B), B <> nil) then Exit;
  if not F20.Sub_0052A34C(Sub_0052F560, F28) then Exit;
  Result := True;
end;

{ 0x534328 }
function TDSCompiler.Sub_00534328(A: TDSBaseObject; B: TObject): Boolean;
begin
  Result := False;
  if not (Sub_0052F5A8 and dsBase.Sub_0051F254(A) and (B <> nil)) then Exit;
  if not F20.Sub_00529EA4(Sub_0052F560, A) then Exit;
  if not Sub_00530D0C(B, A <> nil) then Exit;
  if not F20.Sub_00529F3C(Sub_0052F560, F28) then Exit;
  Result := True;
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

{ 0x534510: boolean temporary that is True when control reaches label L, else False }
function TDSCompiler.Sub_00534510(L: TDSBaseObject): Boolean;
var
  T: TDSBaseObject;
  L2: TDSLabel;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if L = nil then Exit;
  if not Sub_00530D0C(Sub_0051F578, False) then Exit;
  T := F28;
  L2 := Sub_00530E4C;
  if not F20.Sub_00529B7C(Sub_0052F560, T, Sub_00530E14(True, Sub_0051F578)) then Exit;
  if not F20.Sub_0052C7C4(Sub_0052F560, L2) then Exit;
  if not Sub_00530E8C(TDSLabel(L)) then Exit;
  if not F20.Sub_00529B7C(Sub_0052F560, T, Sub_00530E14(False, Sub_0051F578)) then Exit;
  if not Sub_00530E8C(L2) then Exit;
  F28 := T;
  Result := True;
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

{ 0x5346AC: simple assignment A := B (or the class operator ':=') }
function TDSCompiler.Sub_005346AC(A, B: TDSBaseObject): Boolean;
begin
  Result := False;
  if not (Sub_0052F5A8 and dsBase.Sub_0051F254(A) and dsBase.Sub_0051F270(B)) then Exit;
  if 3 in A.FFlags then
  begin
    Sub_0051FCE0(cErrReadOnly, nil, nil);
    Exit;
  end;
  if Sub_00530EBC(':=', TDSBaseDataObject(A), B) then
  begin
    if not Sub_00530EDC(':=', TDSBaseDataObject(A), B) then Exit;
    F28 := A;
    Result := True;
    Exit;
  end;
  if not DT(A).Sub_00520010(DT(B)) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if not dsBase.Sub_0051F4D4(A) and dsBase.Sub_0051F4D4(B) then
  begin
    Sub_0051FCE0(cErrInvalidType, nil, nil);
    Exit;
  end;
  if not F20.Sub_00529B7C(Sub_0052F560, A, B) then Exit;
  F28 := A;
  Result := True;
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

{ 0x534988: debugger source point. PORT: the native code pushes only Column before calling 0x52AD2C, which takes
  Line and Column (ret 8); that unbalances the stack, so in the game this path is only safe when it is not taken.
  The port passes (Line, Column) as the callee expects. }
function TDSCompiler.Sub_00534988(Skip: Boolean; Line, Column: Integer): Boolean;
begin
  Result := False;
  if 6 in FFlags then                            { test byte [+10], $40 }
  begin
    if Sub_0052F5A8 then
      Result := F20.Sub_0052AD2C(Sub_0052F560, Skip, Line, Column);
  end
  else if Sub_0052F5A8 then
  begin
    if Skip then
      Result := F20.Sub_0052AD2C(Sub_0052F560, Skip, Line, Column)
    else
      Result := True;
  end;
end;

{ 0x534A04: exit of the current program }
function TDSCompiler.Sub_00534A04: Boolean;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if Sub_0052F588.F8.Count > 0 then
  begin
    Sub_0051FCE0(cErrCantExit, nil, nil);
    Exit;
  end;
  F28 := nil;
  Result := F20.Sub_0052B00C(Sub_0052F560, 6 in FFlags);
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

{ 0x534B78: break (innermost loop, or the loop named AName) }
function TDSCompiler.Sub_00534B78(const AName: string): Boolean;
var
  L: TDSCompileLoopInfo;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if AName = '' then
    L := TDSCompileLoopInfo(Sub_0052F588.F4.Sub_0089DFCC)
  else
    L := Sub_0052F588.Sub_0052F344(AName);
  if L = nil then Exit;
  if F20.Sub_0052C7C4(Sub_0052F560, L.FBreakLabel) then
    Result := True;
end;

{ 0x534BD8: continue }
function TDSCompiler.Sub_00534BD8(const AName: string): Boolean;
var
  L: TDSCompileLoopInfo;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if AName = '' then
    L := TDSCompileLoopInfo(Sub_0052F588.F4.Sub_0089DFCC)
  else
    L := Sub_0052F588.Sub_0052F344(AName);
  if L = nil then Exit;
  if F20.Sub_0052C7C4(Sub_0052F560, L.FContinueLabel) then
    Result := True;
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

{ 0x534C80: DSProgram 0x51D4F0 returns the opened block in EAX (nil when none); DSProgram declares it as a
  procedure, so its two statements are evaluated here }
function TDSCompiler.Sub_00534C80: Boolean;
var
  B: TDSProgramBlock;
begin
  Result := False;
  if Sub_0052F560 = nil then Exit;
  B := Sub_0052F560.F68.Sub_0051CD14;
  if B <> nil then
    Sub_0052F560.F68 := B;
  if B = nil then Exit;
  if F20.Sub_0052D280 then
    Result := True;
end;

{ 0x534CB4 }
function TDSCompiler.Sub_00534CB4: Boolean;
begin
  Result := False;
  if not Sub_0052F5A8 then Exit;
  if Sub_0052F560 = nil then Exit;
  if not F20.Sub_0052D2B4 then Exit;
  if Sub_0052F560.Sub_0051D504 <> nil then
    Result := True;
end;

end.
