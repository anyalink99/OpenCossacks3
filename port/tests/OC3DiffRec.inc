{ ---- XRecordManager and the script functions of the packages (part of OC3Diff.lpr) ---- }

type
  TScriptFn = record
    Name: ShortString;
    Orig: LongWord;
    Port: Pointer;
  end;

  TSB0 = function: Boolean; stdcall;
  TSI0 = function: Integer; stdcall;
  TSF0 = function: Single; stdcall;
  TSFFF = function(A, B: Single): Single; stdcall;
  TSB1 = function(V: Integer): Boolean; stdcall;
  TSBF = function(V: Single): Boolean; stdcall;
  TSBFFF = function(V, A, B: Single): Boolean; stdcall;
  TSBP = function(P: Pointer): Boolean; stdcall;
  TSBPI = function(P: Pointer; N: Integer): Boolean; stdcall;
  TSBIP = function(N: Integer; P: Pointer): Boolean; stdcall;
  TSP0 = procedure; stdcall;
  TSS0 = procedure(var R: Pointer); stdcall;
  TSSPort = function: AnsiString; stdcall;

const
  sfBegin = 0; sfBeginTag = 1; sfBeginSM = 2; sfBeginGUI = 3; sfBeginMap = 4; sfEnd = 5;
  sfWBeginBits = 6; sfWBit = 7; sfWEndBits = 8; sfWString = 9; sfWShort = 10; sfWInt = 11; sfWInt24 = 12;
  sfWSmall = 13; sfWWord = 14; sfWByte = 15; sfWBool = 16; sfWFloat = 17; sfWPacked = 18; sfWBuffer = 19;
  sfRBeginBits = 20; sfRBit = 21; sfREndBits = 22; sfRString = 23; sfRShort = 24; sfRInt = 25; sfRInt24 = 26;
  sfRSmall = 27; sfRWord = 28; sfRByte = 29; sfRBool = 30; sfRFloat = 31; sfRPacked = 32; sfRBuffer = 33;
  sfRSize = 34; sfWSize = 35;

var
  ScriptFns: array[0..35] of TScriptFn = (
    (Name: 'RecordCustomBegin'; Orig: $685C38), (Name: 'RecordCustomBeginTagObject'; Orig: $685C6C),
    (Name: 'RecordCustomBeginStateMachine'; Orig: $685D34), (Name: 'RecordCustomBeginGUI'; Orig: $685D74),
    (Name: 'RecordCustomBeginMap'; Orig: $685DC0), (Name: 'RecordCustomEnd'; Orig: $685E00),
    (Name: 'RecordCustomWriteBeginBitFields'; Orig: $685E14), (Name: 'RecordCustomWriteBit'; Orig: $685E44),
    (Name: 'RecordCustomWriteEndBitFields'; Orig: $685E7C), (Name: 'RecordCustomWriteString'; Orig: $685EAC),
    (Name: 'RecordCustomWriteShortString'; Orig: $685EE4), (Name: 'RecordCustomWriteInteger'; Orig: $685F1C),
    (Name: 'RecordCustomWriteInt24'; Orig: $685F54), (Name: 'RecordCustomWriteSmallInt'; Orig: $685F8C),
    (Name: 'RecordCustomWriteWord'; Orig: $685FC8), (Name: 'RecordCustomWriteByte'; Orig: $686004),
    (Name: 'RecordCustomWriteBoolean'; Orig: $68603C), (Name: 'RecordCustomWriteFloat'; Orig: $686074),
    (Name: 'RecordCustomWritePackedFloat'; Orig: $6860AC), (Name: 'RecordCustomWriteBuffer'; Orig: $6860EC),
    (Name: 'RecordCustomBeginReadBitFields'; Orig: $686128), (Name: 'RecordCustomReadBit'; Orig: $686158),
    (Name: 'RecordCustomEndReadBitFields'; Orig: $686188), (Name: 'RecordCustomReadString'; Orig: $6861B8),
    (Name: 'RecordCustomReadShortString'; Orig: $6861FC), (Name: 'RecordCustomReadInteger'; Orig: $686240),
    (Name: 'RecordCustomReadInt24'; Orig: $686270), (Name: 'RecordCustomReadSmallInt'; Orig: $6862A0),
    (Name: 'RecordCustomReadWord'; Orig: $6862D0), (Name: 'RecordCustomReadByte'; Orig: $686300),
    (Name: 'RecordCustomReadBoolean'; Orig: $686330), (Name: 'RecordCustomReadFloat'; Orig: $686360),
    (Name: 'RecordCustomReadPackedFloat'; Orig: $68639C), (Name: 'RecordCustomReadBuffer'; Orig: $6863E4),
    (Name: 'RecordCustomGetReadPackageSize'; Orig: $686420), (Name: 'RecordCustomGetWritePackageSize'; Orig: $686450));

type
  { stands for the script unit while the port registers its functions: keeps their addresses }
  TFnCatcher = class(TDSUnit)
    function Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction; override;
    function Sub_0051A620(const Text: string): TDSConstant; override;
    function Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable; override;
  end;

function TFnCatcher.Sub_0051A620(const Text: string): TDSConstant;
begin
  Result := nil;
end;

function TFnCatcher.Sub_0051A444(const AName: string; DataType: TDSTypeBase; Address: Pointer): TDSVariable;
begin
  Result := nil;
end;

function TFnCatcher.Sub_0051A78C(const Declaration: string; Proc: Pointer): TDSFunction;
var
  S: string;
  K: Integer;
begin
  Result := nil;
  S := Trim(Declaration);
  Delete(S, 1, Pos(' ', S));
  for K := 1 to Length(S) do
    if S[K] in ['(', ':'] then
    begin
      SetLength(S, K - 1);
      Break;
    end;
  for K := 0 to High(ScriptFns) do
    if S = string(ScriptFns[K].Name) then
      ScriptFns[K].Port := Proc;
end;

function SF(N: Integer): Pointer;
begin
  if NetSide = 0 then
    Result := OA(ScriptFns[N].Orig)
  else
    Result := ScriptFns[N].Port;
end;

{ ---- hooks: the calls that would start the simulation are logged ---- }

procedure HkGroupRun(G: Pointer);
begin
  LogS('run ');
end;

procedure HkGroupRunV(G, V: Pointer);
begin
  LogS('runv ');
  LogFields(V, 'f0 f4 f8');
end;

procedure HkIndex(Self: Pointer; Index: Integer);
begin
  LogS('index ');
  LogI(Index);
end;

procedure HkMoved(Self, Sender: Pointer);
begin
  LogS('moved ');
end;

procedure HkRebuild(Self: Pointer; Kind: Byte; Width: Integer);
begin
  LogS('rebuild ');
  LogI(Kind);
  LogI(Width);
end;

{ 0x7359F0 leaves the state machine undefined when the package names an unknown object: the original goes on with
  the frame pointer of its caller. Such a machine has no states here. }
function HkStates(M: Pointer): Integer;
var
  K: Integer;
  Known: Boolean;
begin
  Known := (M = W^.GuiSM) or (M = W^.MapSM) or (M = W^.GoSM);
  for K := 0 to cPlayers * cGroups - 1 do
    if (M = W^.GrSM[K div cGroups, K mod cGroups]) or (M = W^.PlSM[K div cGroups]) then
      Known := True;
  if Known then
    Result := cStates
  else
    Result := 0;
end;

function HkHeight(Self: Pointer; X, Z: Single): Single;
begin
  Result := X * 0.125 - Z * 0.0625;
end;

{ the tick: what is sent, and to whom }
procedure LogSent(const S: AnsiString; P: Pointer);
begin
  LogS(S);
  LogPkgData(P);
end;

procedure HkToHost(Self, P: Pointer);
begin
  LogSent('tohost ', P);
end;

procedure HkToHostThread(Self, P: Pointer);
begin
  LogSent('tohost thread ', P);
end;

procedure HkToAll(Self, P, ATo: Pointer; Loopback: Boolean);
begin
  LogI(Ord(ATo <> nil) * 2 + Ord(Loopback));
  LogSent('toall ', P);
end;

procedure HkToAllThread(Self, P, ATo: Pointer; Loopback: Boolean);
begin
  LogI(Ord(ATo <> nil) * 2 + Ord(Loopback));
  LogSent('toall thread ', P);
end;

{ 0x7CA2D8: a new sync category for an object; the random numbers it draws belong to the object }
procedure HkCategory(G: Pointer);
begin
  LogS('category ');
  LogI(PLongInt(GoF(G, $174))^);
  if NetSide = 0 then
    LogI(PInteger(OA($9052B4))^)
  else
    LogI(XAnimation.Sub_0086E054);
end;

{ the walls of an order to build a wall: found by the name of the block, the cell by its place }
function HkBlockByName(Self, Name: Pointer): Pointer;
var
  K: Integer;
  S: AnsiString;
begin
  S := StrOf(Name);
  Result := nil;
  for K := 0 to 1 do
    if S = 'wall' + AnsiChar(48 + K) then
      Result := W^.Blocks[K];
end;

function HkWallOfBlock(Self, Block: Pointer): Pointer;
var
  K: Integer;
begin
  Result := nil;
  for K := 0 to 1 do
    if (Block <> nil) and (Block = W^.Blocks[K]) then
      Result := W^.Walls[K];
end;

function HkCell(Wall: Pointer; X, Y: Integer): Pointer;
var
  K: Integer;
begin
  LogS('cell ');
  LogI(X);
  LogI(Y);
  Result := nil;
  for K := 0 to 3 do
    if (GetP(W^.Cells[K], $1C) = Wall) and (Integer(GetL(W^.Cells[K], 8)) = X) and (Integer(GetL(W^.Cells[K], $C)) = Y) then
      Result := W^.Cells[K];
end;

procedure HkChecksum(Self: Pointer);
begin
  LogS('checksum ');
end;

var
  Unknowns: Integer;

procedure HkUnknown(Self, Sender: Pointer; Id: Integer);
begin
  Inc(Unknowns);
  if Unknowns > 50 then
    Exit;
  LogS('unknown ');
  LogI(Id);
end;

{ 0x5B3E84 as in the original, but a failed read leaves 0 instead of what was on the stack of the caller.
  (The routine itself is compared in 'XRecordPackage: write and read'.) }
function HkRead(Self, Data: Pointer; Count: Integer): Boolean;
var
  R: Integer;
begin
  R := GetL(Self, $10);
  Result := (R >= 0) and (R + Count <= PInteger(GetP(Self, 8))^);
  if Result then
  begin
    Move((PByte(GetP(Self, 8)) + 14 + R)^, Data^, Count);
    PutL(Self, $10, R + Count);
  end
  else if Count > 0 then
    FillChar(Data^, Count, 0);
end;

{ the value getters: the same }
function ZRead(Self: Pointer; N: Integer): LongWord;
begin
  Result := 0;
  HkRead(Self, @Result, N);
end;

function Z1(Self: Pointer): Byte;
begin
  Result := ZRead(Self, 1);
end;

function Z2(Self: Pointer): Integer;
begin
  Result := Integer(ZRead(Self, 2));
end;

function Z3(Self: Pointer): Integer;
begin
  Result := Integer(ZRead(Self, 3));
end;

function Z4(Self: Pointer): Integer;
begin
  Result := Integer(ZRead(Self, 4));
end;

function ZF(Self: Pointer): Single;
var
  L: LongWord;
begin
  L := ZRead(Self, 4);
  Result := PSingle(@L)^;
end;

function ZFP(Self: Pointer; A, B: Single): Single;
begin
  Result := 0;
  TN_BPFF(NM($5B3F08, @TXPackage.Sub_005B3F08))(Self, @Result, A, B);
end;

procedure ZV(Self, R: Pointer);
begin
  FillChar(R^, 12, 0);
  TN_BP(NM($5B3F4C, @TXPackage.Sub_005B3F4C))(Self, R);
end;

procedure ZVP(Self, R: Pointer; A, B: Single);
begin
  FillChar(R^, 12, 0);
  TN_BPFF(NM($5B3F58, @TXPackage.Sub_005B3F58))(Self, R, A, B);
end;

function ZBit(Self: Pointer): Boolean;
begin
  Result := False;
  TN_BP(NM($5B3ED8, @TXPackage.Sub_005B3ED8))(Self, @Result);
end;

{ the string getters: '' when the length is missing (both programs keep what the temporary string of the call held
  before, and they use different ones) }
procedure ZText(Self: Pointer; var R: Pointer);
begin
  if NetSide = 0 then
    FreeOrigStr(R)
  else
    PAnsiString(@R)^ := '';
  TN_BP(NM($5B3FC8, @TXPackage.Sub_005B3FC8))(Self, @R);
end;

procedure ZShortText(Self: Pointer; var R: Pointer);
begin
  if NetSide = 0 then
    FreeOrigStr(R)
  else
    PAnsiString(@R)^ := '';
  TN_BP(NM($5B4014, @TXPackage.Sub_005B4014))(Self, @R);
end;

procedure Both(Group, Orig: LongWord; Port, Hook: Pointer);
begin
  Detour(Group, OA(Orig), Hook);
  Detour(Group, Port, Hook);
end;

procedure RecHooks;
var
  C: TFnCatcher;
  K: Integer;
begin
  Both(dgRecord, $7B65FC, @TXGroup.Sub_007B65FC, @HkGroupRun);
  Both(dgRecord, $7B7264, @TXGroup.Sub_007B7264, @HkGroupRun);
  Both(dgRecord, $7B7D4C, @TXGroup.Sub_007B7D4C, @HkGroupRunV);
  Both(dgRecord, $7B521C, @TXGroup.Sub_007B521C, @HkGroupRun);
  Both(dgRecord, $7B5274, @TXGroup.Sub_007B5274, @HkGroupRun);
  Both(dgRecord, $7B529C, @TXGroup.Sub_007B529C, @HkIndex);
  Both(dgRecord, $7B50B8, @TXGroup.Sub_007B50B8, @HkGroupRun);
  Both(dgRecord, $7B2004, @TXGroup.Sub_007B2004, @HkIndex);
  Both(dgRecord, $7CA4F8, @TXGameObject.Sub_007CA4F8, @HkIndex);
  Both(dgRecord, $78F670, @TXPlayer.Sub_0078F670, @HkIndex);
  Both(dgRecord, $76C98C, @TXBaseControl.Sub_0076C98C, @HkIndex);
  Both(dgRecord, $76D5A8, @TXBaseControl.Sub_0076D5A8, @HkUnknown);
  Both(dgRecord, $7D1D34, @TXTrackPoint.Sub_007D1D34, @HkIndex);
  Both(dgRecord, $7C7FE8, @TXGameObject.Sub_007C7FE8, @HkMoved);
  Both(dgRecord, $7C0850, @TXGameObjectsGrid.Sub_007C0850, @HkRebuild);
  Both(dgRecord, $863B54, @TXStateMachine.Sub_00863B54, @HkStates);
  Both(dgTick, $5BADD0, @TXLan.Sub_005BADD0, @HkToHost);
  Both(dgTick, $5BADFC, @TXLan.Sub_005BADFC, @HkToHostThread);
  Both(dgTick, $5BA5C8, @TXLan.Sub_005BA5C8, @HkToAll);
  Both(dgTick, $5BA5E4, @TXLan.Sub_005BA5E4, @HkToAllThread);
  Both(dgTick, $7CA2D8, @TXGameObject.Sub_007CA2D8, @HkCategory);
  Both(dgTick, $7367D8, @TXRecordManager.Sub_005B6320, @HkChecksum);
  Both(dgRecord, $747558, @TXWallConstructor.Sub_00747558, @HkBlockByName);
  Both(dgRecord, $7481E0, @TXWallConstructor.Sub_007481E0, @HkWallOfBlock);
  Both(dgRecord, $74B088, @TXCastleWall.Sub_0074B088, @HkCell);
  Both(dgRecord, $80FFE0, @TXTerrain.Sub_0080FFE0, @HkHeight);
  Both(dgGetters, $5B3E84, @TXPackage.Sub_005B3E84, @HkRead);
  Both(dgGetters, $5B40A8, @TXPackage.Sub_005B40A8, @Z1);
  Both(dgGetters, $5B40BC, @TXPackage.Sub_005B40BC, @Z1);
  Both(dgGetters, $5B40D0, @TXPackage.Sub_005B40D0, @Z1);
  Both(dgGetters, $5B40E4, @TXPackage.Sub_005B40E4, @ZBit);
  Both(dgGetters, $5B40F4, @TXPackage.Sub_005B40F4, @ZFP);
  Both(dgGetters, $5B4110, @TXPackage.Sub_005B4110, @ZFP);
  Both(dgGetters, $5B412C, @TXPackage.Sub_005B412C, @ZV);
  Both(dgGetters, $5B4134, @TXPackage.Sub_005B4134, @ZVP);
  Both(dgGetters, $5B4148, @TXPackage.Sub_005B4148, @ZF);
  Both(dgGetters, $5B415C, @TXPackage.Sub_005B415C, @Z4);
  Both(dgGetters, $5B4170, @TXPackage.Sub_005B4170, @Z3);
  Both(dgGetters, $5B4180, @TXPackage.Sub_005B4180, @Z2);
  Both(dgGetters, $5B4194, @TXPackage.Sub_005B4194, @ZText);
  Both(dgGetters, $5B419C, @TXPackage.Sub_005B419C, @ZShortText);
  Both(dgGetters, $5B41A4, @TXPackage.Sub_005B41A4, @Z2);
  C := TFnCatcher(TFnCatcher.NewInstance);
  XDScriptLan.Sub_0067E420(C);
  for K := 0 to High(ScriptFns) do
    if ScriptFns[K].Port = nil then
      WriteLn('OC3Diff: the port does not register ', ScriptFns[K].Name);
end;

{ ---- the script registers IntRegister0..7, FloatRegister0..7, StringRegister0..7 of the port ---- }

function PortFloatReg(K: Integer): Pointer;
begin
  case K of
    0: Result := @XDScriptMisc.G0090448C;
    1: Result := @XDScriptMisc.G00904490;
    2: Result := @XDScriptMisc.G00904494;
    3: Result := @XDScriptMisc.G00904498;
    4: Result := @XDScriptMisc.G0090449C;
    5: Result := @XDScriptMisc.G009044A0;
    6: Result := @XDScriptMisc.G009044A4;
  else
    Result := @XDScriptMisc.G009044A8;
  end;
end;

function PortIntReg(K: Integer): Pointer;
begin
  case K of
    0: Result := @XDScriptMisc.G00904464;
    1: Result := @XDScriptMisc.G00904468;
    2: Result := @XDScriptMisc.G0090446C;
    3: Result := @XDScriptMisc.G00904470;
    4: Result := @XDScriptMisc.G00904474;
    5: Result := @XDScriptMisc.G00904478;
    6: Result := @XDScriptMisc.G0090447C;
  else
    Result := @XDScriptMisc.G00904480;
  end;
end;

function PortTextReg(K: Integer): PAnsiString;
begin
  case K of
    0: Result := @XDScriptMisc.G009044AC;
    1: Result := @XDScriptMisc.G009044B0;
    2: Result := @XDScriptMisc.G009044B4;
    3: Result := @XDScriptMisc.G009044B8;
    4: Result := @XDScriptMisc.G009044BC;
    5: Result := @XDScriptMisc.G009044C0;
    6: Result := @XDScriptMisc.G009044C4;
  else
    Result := @XDScriptMisc.G009044C8;
  end;
end;

{ ---- fields drawn anew for every input ---- }

function RndObj: Pointer;
begin
  Result := W^.GO[Rnd mod cObjects];
end;

function RndGroup: Pointer;
begin
  Result := W^.Gr[Rnd mod cPlayers, Rnd mod cGroups];
end;

const
  cGroupBools: array[0..15] of Integer = ($61, $98, $A3, $A4, $B8, $B9, $BA, $BB, $BC, $BD, $60, $144, $145, $15C,
    $16C, $194);
  cGroupFloats: array[0..27] of Integer = ($48, $4C, $50, $54, $58, $5C, $64, $68, $6C, $70, $74, $78, $88, $8C, $90,
    $94, $9C, $D4, $E8, $EC, $F0, $F4, $170, $174, $178, $C0, $40, $44);

procedure ResetWorld;
var
  K, M, N: Integer;
  G, Grid: Pointer;

  procedure RndCoords(C: Pointer);
  var
    A: Integer;
  begin
    for A := 0 to 2 do
      PSingle(PByte(CoordsF(C)) + A * 4)^ := RndPos;
  end;

  procedure Vars(M: Pointer);
  type
    TStk = procedure(Stack: Pointer; Index: Integer; V: Pointer);
  var
    A: Integer;
  begin
    for A := 0 to 3 do
      if NetSide = 0 then
        TStk(OA($865418))(GetP(M, $18), A, OLit('0'))
      else
        TXStateMachine(M).FStack.Sub_00865418(A, '0');
    for A := 0 to cStates - 1 do      { the flags decide what a client, a host and a replay run and record }
      if Rnd and 1 = 0 then
        PutByte(ListItem(GetP(M, $14), A), $12, Rnd and 15)
      else
        PutByte(ListItem(GetP(M, $14), A), $12, 2);
  end;

begin
  Vars(W^.GuiSM);
  Vars(W^.MapSM);
  Vars(W^.GoSM);
  for K := 0 to cPlayers - 1 do
  begin
    Vars(W^.PlSM[K]);
    for M := 0 to cGroups - 1 do
      Vars(W^.GrSM[K, M]);
  end;
  { the record manager }
  PutByte(W^.Rec, $1C, 2 + Rnd and 1);        { host }
  if Rnd mod 4 = 0 then
    PutByte(W^.Rec, $1C, 1);
  PutByte(W^.Rec, $E8, 3);
  if Rnd mod 16 = 0 then
    PutByte(W^.Rec, $E8, Rnd mod 4);
  PutByte(W^.Rec, $F0, Ord(Rnd mod 4 = 0));
  PutByte(W^.Rec, $F1, 3);
  if Rnd mod 5 = 0 then
    PutByte(W^.Rec, $F1, Rnd mod 4);
  PutByte(W^.Rec, $130, Ord(Rnd mod 16 <> 0));
  PutByte(W^.Rec, $131, Ord(Rnd mod 16 <> 0));
  PutL(W^.Rec, $12C, Rnd);
  PutL(W^.Rec, $13C, 1);
  if Rnd mod 3 = 0 then
    PutL(W^.Rec, $13C, Rnd mod 3);
  PutF(W^.Rec, $140, -512);
  PutF(W^.Rec, $144, 512);
  PutP(W^.Rec, $118, nil);
  PutP(W^.Rec, $128, nil);
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(GetP(W^.Rec, $F4), 1200);
  PByte(FA(W^.Prj, $74, kPRJ))^ := 2;
  { groups }
  for K := 0 to cPlayers - 1 do
  begin
    PutL(W^.Pl[K], $4C, Rnd);
    for M := 0 to cGroups - 1 do
    begin
      G := W^.Gr[K, M];
      for N := 0 to High(cGroupBools) do
        PByte(GrF(G, cGroupBools[N]))^ := Rnd and 1;
      for N := 0 to High(cGroupFloats) do
        PSingle(GrF(G, cGroupFloats[N]))^ := RndPos;
      PLongWord(GrF(G, $E4))^ := Rnd mod 100;
      PLongWord(GrF(G, $104))^ := Rnd and 1;
      PByte(GrF(G, $1A0))^ := Ord(Rnd mod 4 = 0);
      case Rnd mod 3 of
        0: PPointer(GrF(G, $34))^ := nil;
        1: PPointer(GrF(G, $34))^ := RndObj;
        2: PPointer(GrF(G, $34))^ := RndGroup;
      end;
      RndCoords(PPointer(GrF(G, $38))^);
      Grid := PPointer(GrF(G, $14))^;
      PLongInt(FA(Grid, $10, kGrid))^ := Rnd mod 40;
      PByte(FA(Grid, $1C, kGrid))^ := Rnd mod 4;
      PLongInt(FA(Grid, $30, kGrid))^ := Rnd mod 40;
      PLongInt(FA(Grid, $34, kGrid))^ := Rnd mod 40;
      PByte(FA(Grid, 8, kGrid))^ := 0;
      PByte(FA(Grid, 9, kGrid))^ := Rnd and 1;
      PByte(FA(Grid, $38, kGrid))^ := Rnd and 1;
      PByte(FA(Grid, $39, kGrid))^ := Rnd and 1;
      PByte(FA(Grid, $3A, kGrid))^ := Rnd mod 4;
    end;
  end;
  { objects }
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      PPointer(GoF(G, $B0))^ := RndObj;
      PSingle(GoF(G, $B8))^ := RndPos;
      PSingle(GoF(G, $BC))^ := RndPos;
      PSingle(GoF(G, $C0))^ := RndPos;
      PSingle(GoF(G, $C4))^ := RndPos;
      PLongInt(GoF(G, $188))^ := RndInt;
      PLongInt(GoF(G, $18C))^ := RndInt;
      PByte(GoF(G, $190))^ := Rnd and $1F;
      if Rnd and 1 = 0 then
        PByte(GoF(G, $190))^ := 0;
      RndCoords(PPointer(FA(G, $44, kSC))^);
      RndCoords(PPointer(FA(G, $48, kSC))^);
      RndCoords(PPointer(FA(G, $4C, kSC))^);
      PutL(PPointer(GoF(G, $CC))^, $44, Rnd mod 300);
      PutP(PPointer(GoF(G, $CC))^, $164, nil);
      if Rnd and 1 = 0 then
        PutP(PPointer(GoF(G, $CC))^, $164, W^.Cells[Rnd and 3]);
    end;
  for K := 0 to 7 do
    if NetSide = 0 then
    begin
      OrigPokeLong($90448C + K * 4, LongWord(Rnd));
      OrigPokeLong($904464 + K * 4, LongWord(Rnd));
      OrigPokeLong($9044AC + K * 4, 0);
    end
    else
    begin
      PLongWord(PortFloatReg(K))^ := Rnd;
      PLongWord(PortIntReg(K))^ := Rnd;
      PortTextReg(K)^ := '';
    end;
end;

{ which object of the world a pointer is }
procedure LogRef(P: Pointer);
var
  K, M: Integer;
begin
  if P = nil then
  begin
    LogS('nil ');
    Exit;
  end;
  for K := 0 to cObjects - 1 do
    if W^.GO[K] = P then
    begin
      LogS('go');
      LogI(K);
      Exit;
    end;
  for K := 0 to cPlayers - 1 do
    for M := 0 to cGroups - 1 do
      if W^.Gr[K, M] = P then
      begin
        LogS('gr');
        LogI(K * 10 + M);
        Exit;
      end;
  LogS('other ');
end;

procedure LogMachine(M: Pointer);
type
  TVal = procedure(Stack: Pointer; Index: Integer; var R: Pointer);
var
  K: Integer;
  R: Pointer;
  S: AnsiString;
begin
  LogFields(M, 'iC');
  for K := 0 to 3 do
    if NetSide = 0 then
    begin
      R := nil;
      TVal(OA($8653AC))(GetP(M, $18), K, R);
      LogStr(R);
      FreeOrigStr(R);
    end
    else
    begin
      S := TXStateMachine(M).FStack.Sub_008653AC(K);
      LogStr(Pointer(S));
    end;
end;

procedure LogWorld;
var
  K, M, N: Integer;
  G: Pointer;
begin
  LogS(#10'world ');
  LogFields(W^.Rec, 'bF0 bF1 i12C b130');
  LogPkg(GetP(W^.Rec, $F4));
  for K := 0 to cPlayers - 1 do
  begin
    LogI(GetL(W^.Pl[K], $4C));
    LogMachine(W^.PlSM[K]);
    for M := 0 to cGroups - 1 do
    begin
      G := W^.Gr[K, M];
      LogRef(PPointer(GrF(G, $34))^);
      for N := 0 to High(cGroupBools) do
        LogI(PByte(GrF(G, cGroupBools[N]))^);
      LogF(G, kGR, 'f48 f4C f50 f54 f58 f5C f64 f68 f6C f70 f74 f78 f88 f8C f90 f94 f9C fD4 iE4 fE8 fEC fF0 fF4 b104 ' +
        'i110 i114 f170 f174 f178 b1A0');
      LogFields(CoordsF(PPointer(GrF(G, $38))^), 'f0 f4 f8 fC');
      LogF(PPointer(GrF(G, $14))^, kGrid, 'b8 b9 i10 b1C i30 i34 b38 b39 b3A');
      LogMachine(W^.GrSM[K, M]);
    end;
  end;
  LogMachine(W^.GuiSM);
  LogMachine(W^.GoSM);
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      G := W^.GO[K];
      LogRef(PPointer(GoF(G, $B0))^);
      N := 0;
      for M := 0 to 3 do
        if GetP(PPointer(GoF(G, $CC))^, $164) = W^.Cells[M] then
          N := M + 1;
      LogI(N);
      LogF(G, kGO, 'fB8 fBC fC0 fC4 i188 i18C b190 b10C b15C');
      LogFields(CoordsF(PPointer(FA(G, $44, kSC))^), 'f0 f4 f8 fC');
      LogFields(CoordsF(PPointer(FA(G, $4C, kSC))^), 'f0 f4 f8 fC');
    end;
  for K := 0 to 7 do
    if NetSide = 0 then
    begin
      LogFields(OA($90448C + K * 4), 'f0');
      LogFields(OA($904464 + K * 4), 'i0');
      LogStr(PPointer(OA($9044AC + K * 4))^);
    end
    else
    begin
      LogFields(PortFloatReg(K), 'f0');
      LogFields(PortIntReg(K), 'i0');
      LogStr(PPointer(PortTextReg(K))^);
    end;
end;

procedure RecBegin(Side: Integer; Groups: LongWord);
begin
  { an exception of the FPU inside the try block of 0x734DF0 cannot be passed to the handler of the original here;
    the game runs with these exceptions masked ($127F) }
  CalmPos := (CallCW <> $127F) and (Groups and dgGetters <> 0);
  NetSide := Side;
  LogReset;
  Unknowns := 0;
  Handled := False;
  DetourSelect(Groups);
  NeedWorld;
  WorldExec := nil;
  ResetWorld;
end;

var
  BitsBegun: Boolean;

{ one field written by the script function N (sfWBeginBits..sfWBuffer, sfWSize) }
procedure ScriptWrite(N: Integer);
var
  S: AnsiString;
  Q: Pointer;
  R: Boolean;
  A, B: Single;
  Data: array[0..63] of Byte;
begin
  R := False;
  { a package from the pool keeps its half filled bit field (0x5B3D08 does not clear it): the scripts always begin }
  if (N in [sfWBit, sfWEndBits]) and not BitsBegun then
    N := sfWBeginBits;
  if N = sfWBeginBits then
    BitsBegun := True;
  LogS('f');
  LogI(N);
  case N of
    sfWBeginBits, sfWEndBits: R := TSB0(SF(N))();
    sfWBit, sfWBool: R := TSB1(SF(N))(Rnd and 1);
    sfWString, sfWShort:
      begin
        S := RndStr(20);
        if Rnd mod 50 = 0 then
          S := RndStr(400);
        if NetSide = 0 then
          Q := OLit(S)
        else
          Q := Pointer(S);
        R := TSBP(SF(N))(Q);
      end;
    sfWInt, sfWInt24, sfWSmall, sfWWord, sfWByte: R := TSB1(SF(N))(RndInt);
    sfWFloat: R := TSBF(SF(N))(RndPos);
    sfWPacked:
      begin
        RndRange(A, B);
        R := TSBFFF(SF(N))(RndPos, A, B);
      end;
    sfWBuffer:
      begin
        FillChar(Data, SizeOf(Data), Byte(Rnd));
        R := TSBPI(SF(N))(@Data, Rnd mod 64);
      end;
    sfWSize: LogI(TSI0(SF(N))());
  end;
  LogI(Ord(R));
end;

procedure LogState(State: Pointer);
begin
  LogS('state ');
  LogFields(State, 'i1C b12');
end;

{ 0x7324DC..0x733230, 0x7333AC, 0x733590, 0x733828 and what they call: every action written by the game }
procedure R_RecWrite(Side: Integer; var I: TInp; var O: TOut);
type
  TGV = function(Rec, G, V: Pointer): Boolean;
  TG = function(Rec, G: Pointer): Boolean;
  TGI = function(Rec, G: Pointer; N: Integer): Boolean;
  TP = procedure(Rec: Pointer);
  TPIB = procedure(Rec: Pointer; Index: Integer; Check: Boolean);
  TStk = procedure(M: Pointer; Index: Integer; V: Pointer);
var
  K, N, A: Integer;
  V: TAffineVector;
  R: Boolean;
  M, Q: Pointer;
  S: AnsiString;

  function SomeMachine: Pointer;
  var
    GO: Pointer;
  begin
    case Rnd mod 7 of
      6:
        begin
          Result := W^.GoSM;
          PutP(Result, $10, W^.Cad);     { an owner of another kind }
        end;
      0: Result := W^.PlSM[Rnd mod cPlayers];
      1: Result := W^.GrSM[Rnd mod cPlayers, Rnd mod cGroups];
      2: Result := W^.GuiSM;
      3: Result := W^.MapSM;
    else
      begin
        GO := RndObj;
        Result := W^.GoSM;
        PutP(Result, $10, GO);      { the machine is shared: its owner is the object of the call }
      end;
    end;
  end;

begin
  RecBegin(Side, dgLog or dgRecord);
  WorldExec := LogState;
  for K := 0 to Rnd mod 5 do
  begin
    N := Rnd mod 17;
    LogI(N);
    R := False;
    case N of
      0:
        begin
          V[0] := RndPos; V[1] := RndPos; V[2] := RndPos;
          R := TGV(NM($7324DC, @TXRecordManager.Sub_007324DC))(W^.Rec, RndGroup, @V);
        end;
      1: R := TG(NM($732850, @TXRecordManager.Sub_00732850))(W^.Rec, RndGroup);
      2: R := TG(NM($7328E4, @TXRecordManager.Sub_007328E4))(W^.Rec, RndGroup);
      3: R := TGI(NM($732978, @TXRecordManager.Sub_00732978))(W^.Rec, RndGroup, RndInt);
      4: R := TG(NM($732A2C, @TXRecordManager.Sub_00732A2C))(W^.Rec, RndGroup);
      5: R := TG(NM($732BDC, @TXRecordManager.Sub_00732BDC))(W^.Rec, RndGroup);
      6: R := TG(NM($732D8C, @TXRecordManager.Sub_00732D8C))(W^.Rec, RndGroup);
      7: R := TG(NM($732EF8, @TXRecordManager.Sub_00732EF8))(W^.Rec, RndGroup);
      8: R := TG(NM($733124, @TXRecordManager.Sub_00733124))(W^.Rec, RndGroup);
      9:
        begin
          Q := RndObj;
          if Q <> nil then
            R := TG(NM($733230, @TXRecordManager.Sub_00733230))(W^.Rec, Q);
        end;
      10: TP(NM($7333AC, @TXRecordManager.Sub_007333AC))(W^.Rec);
      11, 12, 13:
        begin    { a package of the scripts }
          M := SomeMachine;
          PutP(W^.Dms, $50, M);
          if NetSide = 1 then
            TXDMScript(W^.Dms).F50 := TXStateMachine(M);
          A := Rnd mod (cStates + 2);
          S := 'State' + AnsiString(AnsiChar(48 + A));
          if NetSide = 0 then
            Q := OLit(S)
          else
            Q := Pointer(S);
          case Rnd mod 4 of
            0: R := TSBP(SF(sfBeginGUI))(Q);
            1: R := TSBP(SF(sfBeginMap))(Q);
          else
            if N = 11 then
              R := TGI(NM($733590, @TXRecordManager.Sub_00733590))(W^.Rec, M, Integer(Rnd mod (cStates + 3)) - 1)
            else
              R := TSBP(SF(sfBegin))(Q);
          end;
          BitsBegun := False;
          for A := 1 to Rnd mod 12 do
            if Rnd mod 15 = 0 then
              ScriptWrite(sfWSize)
            else
              ScriptWrite(sfWBeginBits + Integer(Rnd mod 14));
          if Rnd mod 20 = 0 then
            TSP0(SF(sfEnd))();     { twice }
          TSP0(SF(sfEnd))();
        end;
      14:        { a state is started by the game: 0x732414 decides, and records it }
        TN_PI(NM($863934, @TXStateMachine.Sub_00863934))(SomeMachine, Integer(Rnd mod (cStates + 1)) - 1);
    else
      begin      { action 8 }
        M := SomeMachine;
        for A := 0 to 3 do
        begin
          case Rnd mod 3 of
            0: S := RndStr(8);
            1: S := AnsiString(IntToStr(RndInt));
          else
            S := AnsiString(IntToStr(Rnd mod 1000)) + '.' + AnsiString(IntToStr(Rnd mod 1000));
          end;
          if NetSide = 0 then
            TStk(OA($865418))(GetP(M, $18), A, OLit(S))
          else
            TXStateMachine(M).FStack.Sub_00865418(A, S);
        end;
        R := TG(NM($733828, @TXRecordManager.Sub_00733828))(W^.Rec, M);
        if R and (GetP(W^.Rec, $118) = nil) then
          LogS('none ');
        for A := 1 to Rnd mod 6 do
          case Rnd mod 7 of
            0: TPIB(NM($733BB4, @TXRecordManager.Sub_00733BB4))(W^.Rec, Rnd mod 4, Rnd and 1 = 0);
            1: TPIB(NM($733C28, @TXRecordManager.Sub_00733C28))(W^.Rec, Rnd mod 4, Rnd and 1 = 0);
            2: TPIB(NM($733CA0, @TXRecordManager.Sub_00733CA0))(W^.Rec, Rnd mod 4, Rnd and 1 = 0);
            3: TN_PI(NM($733D50, @TXRecordManager.Sub_00733D50))(W^.Rec, Integer(Rnd mod 10) - 1);
            4: TN_PI(NM($733E7C, @TXRecordManager.Sub_00733E7C))(W^.Rec, Integer(Rnd mod 10) - 1);
            5: TN_PI(NM($733FB0, @TXRecordManager.Sub_00733FB0))(W^.Rec, Integer(Rnd mod 10) - 1);
            6: TN_PI(NM($7340E4, @TXRecordManager.Sub_007340E4))(W^.Rec, Integer(Rnd mod 8) - 1);
          end;
        TP(NM($733B68, @TXRecordManager.Sub_00733B68))(W^.Rec);
      end;
    end;
    LogI(Ord(R));
  end;
  LogWorld;
  O.Text := LogText;
end;

{ ---- the readers ---- }

var
  ReadPlan: array[0..99] of Integer;     { what the script state reads }
  ReadPlanCount: Integer;
  ReadDepth: Integer;

{ the state a package of action 0 starts: reads its fields }
procedure ReadStateRun(State: Pointer);
var
  K, N: Integer;
  P, Q: Pointer;
  F: Single;
  L: LongWord;
  R: Boolean;
  S: AnsiString;
  Data: array[0..63] of Byte;

  procedure LogString(T: Pointer);
  begin
    { the content only when all the bytes were there }
    if T = nil then
      LogI(0)
    else if ReadDepth = 0 then
      LogStr(T)
    else
      LogI(PInteger(PByte(T) - 4)^);
  end;

begin
  LogS('state ');
  LogFields(State, 'i1C');
  for K := 0 to ReadPlanCount - 1 do
  begin
    N := ReadPlan[K];
    P := SF(N);
    LogS('r');
    LogI(N);
    case N of
      sfRBeginBits, sfREndBits, sfRBool, sfRBit: LogI(Ord(TSB0(P)()));
      sfRString, sfRShort:
        if NetSide = 0 then
        begin
          Q := nil;
          TSS0(P)(Q);
          LogString(Q);
          FreeOrigStr(Q);
        end
        else
        begin
          S := '';
          S := TSSPort(P)();
          LogString(Pointer(S));
        end;
      sfRInt, sfRInt24, sfRSize: LogI(TSI0(P)());
      sfRSmall, sfRWord: LogI(TSI0(P)() and $FFFF);
      sfRByte: LogI(TSI0(P)() and $FF);
      sfRFloat, sfRPacked:
        begin
          if N = sfRFloat then
            F := TSF0(P)()
          else
            F := TSFFF(P)(-512, 512);
          L := PLongWord(@F)^;
          LogFields(@L, 'f0');
        end;
      sfRBuffer:
        begin
          FillChar(Data, SizeOf(Data), 0);
          R := TSBPI(P)(@Data, 17);
          LogI(Ord(R));
          LogHex(@Data, 17);
        end;
    end;
  end;
end;

{ a package of several actions as the writers of the port make it (they are compared above); version = format }
procedure BuildActions(P: TXPackageWriter; Version: Integer; NewPlan: Boolean);
var
  K, N, M, C, A: Integer;
  B: Byte;
  Pos: Integer;

  procedure Id;
  begin
    N := 1 + Rnd mod (cObjects + 1);      { a few unknown ones }
    if Rnd mod 6 = 0 then
      N := RndInt;
    if Version > 0 then
      P.Sub_005B4788(N)
    else
      P.Sub_005B4774(N);
  end;

  procedure GroupRef;
  begin
    P.Sub_005B4838(Rnd mod cPlayers);
    P.Sub_005B4838(Rnd mod cGroups);
  end;

  { one that is always there: 0x7352B0 does not test the player of a group }
  procedure MaybeGroup;
  begin
    case Rnd mod 12 of
      0: P.Sub_005B4838(255);
      1:
        begin
          P.Sub_005B4838(Rnd mod 9);
          P.Sub_005B4838(Rnd mod 9);
        end;
    else
      GroupRef;
    end;
  end;

  procedure Num;
  begin
    if Version > 0 then
      P.Sub_005B46E0(RndPos, -512, 512)
    else
      P.Sub_005B468C(RndPos);
  end;

  procedure Vec;
  var
    V: TAffineVector;
  begin
    V[0] := RndPos; V[1] := RndPos; V[2] := RndPos;
    if Version > 0 then
      P.Sub_005B46AC(V, -512, 512)
    else
      P.Sub_005B46A0(V);
  end;

  procedure Bits(Count: Integer);
  var
    A: Integer;
  begin
    P.Sub_005B4568;
    for A := 1 to Count do
      P.Sub_005B4874(Rnd and 1 = 0);
    P.Sub_005B4574;
  end;

begin
  P.Sub_005B4544(1200);
  if NewPlan then
  begin
    ReadPlanCount := Rnd mod 8;
    for K := 0 to ReadPlanCount - 1 do
      ReadPlan[K] := sfRBeginBits + Integer(Rnd mod 15);
  end;
  for M := 0 to Rnd mod 5 do
  begin
    C := Rnd mod 16;
    if C = 13 then
      C := 9;
    if C > 13 then
      C := 0;
    P.Sub_005B4838(C);
    case C of
      1:
        begin
          MaybeGroup;
          P.Sub_005B4760(Rnd and 1 = 0);
          for K := 1 to 4 do
            P.Sub_005B468C(RndPos);
        end;
      2:
        begin
          MaybeGroup;
          P.Sub_005B4788(Rnd);
          for K := 1 to 4 do Vec;
          Num;
          Pos := P.FPosition;
          Bits(13);
          if P.FBuffer[Pos + 1] and 16 <> 0 then
            for K := 1 to 3 do Num;
          Vec;
        end;
      3, 4:
        begin
          MaybeGroup;
          P.Sub_005B4788(Rnd);
          Vec;
          Vec;
          Num;
          Bits(4);
        end;
      5:
        begin
          MaybeGroup;
          P.Sub_005B479C(RndInt);
          P.Sub_005B4838(Rnd);
          P.Sub_005B479C(RndInt);
          P.Sub_005B479C(RndInt);
          P.Sub_005B4838(Rnd);
          Bits(3);
        end;
      6:
        begin
          MaybeGroup;
          Num;
          Vec;
          P.Sub_005B479C(RndInt);
          P.Sub_005B4760(Rnd and 1 = 0);
          A := Rnd mod 6;
          P.Sub_005B4760(A > 0);
          if A > 0 then
          begin
            P.Sub_005B479C(A);
            for K := 1 to A do
              case Rnd mod 5 of
                0: P.Sub_005B47F4('');
                1:
                  begin
                    P.Sub_005B47F4(RndStr(9) + 'x');      { an unknown wall }
                    P.Sub_005B479C(RndInt);
                    P.Sub_005B479C(RndInt);
                  end;
              else
                N := Rnd and 1;
                P.Sub_005B47F4('wall' + AnsiChar(48 + N));
                P.Sub_005B479C(N * 100 + 7);
                P.Sub_005B479C(Rnd mod 3);
              end;
          end;
        end;
      7:
        begin
          Id;
          Num;
          P.Sub_005B4838(Rnd);
          Num;
          Num;
        end;
      8:
        begin
          B := 1 + Rnd mod 5;
          P.Sub_005B4838(B);
          case B of
            1:
              begin
                GroupRef;
                P.Sub_005B4788(Rnd);
                A := Rnd mod 3;
                P.Sub_005B4838(A);
                if A = 1 then MaybeGroup;
                if A = 2 then Id;
                Vec;
                Num;
              end;
            2:
              begin
                Id;
                P.Sub_005B46E0(RndPos, -512, 512);
                P.Sub_005B46E0(RndPos, -512, 512);
              end;
            3: P.Sub_005B4838(Rnd mod (cPlayers + 1));
          end;
          for K := 1 to Rnd mod 5 do
          begin
            B := 1 + Rnd mod 7;
            P.Sub_005B4838(B);
            case B of
              1:
                if Version > 0 then
                  P.Sub_005B4838(Rnd)
                else
                  P.Sub_005B479C(RndInt);
              2:
                begin
                  P.Sub_005B479C(Rnd mod 4);
                  P.Sub_005B4774(RndInt);
                end;
              3:
                begin
                  P.Sub_005B479C(Rnd mod 4);
                  P.Sub_005B468C(RndPos);
                end;
              4:
                begin
                  P.Sub_005B479C(Rnd mod 4);
                  P.Sub_005B47F4(RndStr(9));
                end;
              5:
                begin
                  P.Sub_005B4838(Rnd mod 8);
                  P.Sub_005B4774(RndInt);
                end;
              6:
                begin
                  P.Sub_005B4838(Rnd mod 8);
                  P.Sub_005B468C(RndPos);
                end;
              7:
                begin
                  P.Sub_005B4838(Rnd mod 8);
                  P.Sub_005B47B0(RndStr(9));
                end;
            end;
          end;
          P.Sub_005B4838(0);
        end;
      9:
        begin
          P.Sub_005B4788(Rnd);
          C := Rnd mod 6;
          P.Sub_005B4774(C);
          for K := 1 to C do
          begin
            Id;
            B := Rnd;
            P.Sub_005B4838(B);
            P.Sub_005B4774(RndInt);
            if B and 1 <> 0 then Id;
            if B and 2 <> 0 then
              for A := 1 to 2 do
                if Version > 1 then
                  P.Sub_005B46E0(RndPos, -512, 512)
                else
                  P.Sub_005B468C(RndPos);
            if B and 4 <> 0 then P.Sub_005B468C(RndPos);
          end;
        end;
      10, 11: MaybeGroup;
      12:
        begin
          MaybeGroup;
          P.Sub_005B479C(RndInt);
        end;
      0:
        begin
          B := 1 + Rnd mod 5;
          P.Sub_005B4838(B);
          case B of
            1: MaybeGroup;
            2: Id;
            3: P.Sub_005B4838(Rnd mod (cPlayers + 1));
          end;
          A := Rnd mod (cStates + 1);
          if Version > 0 then
            P.Sub_005B4838(A)
          else
            P.Sub_005B4774(A);
          P.Sub_005B4838(0);
          for K := 0 to ReadPlanCount - 1 do
            case ReadPlan[K] of
              sfRBeginBits, sfRSize: ;
              sfREndBits: ;
              sfRBit, sfRByte, sfRBool: P.Sub_005B4838(Rnd);
              sfRString: P.Sub_005B47B0(RndStr(12));
              sfRShort: P.Sub_005B47F4(RndStr(12));
              sfRInt: P.Sub_005B4774(RndInt);
              sfRFloat: P.Sub_005B468C(RndPos);
              sfRInt24: P.Sub_005B4788(RndInt);
              sfRSmall, sfRWord, sfRPacked: P.Sub_005B479C(RndInt);
              sfRBuffer: for A := 1 to 17 do P.Sub_005B4838(Rnd);
            end;
          P.Sub_005B4838(1);
        end;
    end;
  end;
end;

{ 0x734DF0: a package of the other side. I[0] mod 4: 0, 1 correct, 2 cut at a place, 3 a wrong byte or field }
procedure R_RecRead(Side: Integer; var I: TInp; var O: TOut);
var
  B: TXPackageWriter;
  P: Pointer;
  N, C, M: Integer;
  D: Byte;
  Done: Boolean;
begin
  RecBegin(Side, dgLog or dgRecord or dgGetters);
  ReadDepth := I.I[0] and 2;
  B := TXPackageWriter.Create;
  BuildActions(B, GetL(W^.Rec, $13C), True);
  N := B.FPosition - 14;
  C := I.I[0] mod 4;
  if CallCW <> $127F then
    C := 0;           { damaged numbers can be signalling NaNs; the game runs with these exceptions masked }
  if (C = 2) and (N > 0) then
    N := I.I[0] div 4 mod N;
  P := NewPkg;
  TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
  M := Rnd mod LongWord(N + 1);
  D := Rnd;
  if (C = 3) and (M < N) then
    case Rnd mod 3 of
      0: B.FBuffer[14 + M] := D;              { another value }
      1:
        begin                                 { a byte is missing }
          Move(B.FBuffer[15 + M], B.FBuffer[14 + M], N - M - 1);
          Dec(N);
        end;
      2:                                      { an unknown action in front }
        begin
          D := 13 + Rnd mod 200;
          TN_BPI(NM($5B4620, @TXPackage.Sub_005B4620))(P, @D, 1);
        end;
    end;
  { 0x73503C goes through its count without looking for the end of the package: a damaged count of 2^30 stops both
    programs for minutes. Such counts are cut to 16 bits here. }
  if C = 3 then
    for M := 14 to 14 + N - 8 do
      if B.FBuffer[M] = 9 then
        PWord(@B.FBuffer[M + 6])^ := 0;
  if N > 0 then
    TN_BPI(NM($5B4620, @TXPackage.Sub_005B4620))(P, @B.FBuffer[14], N);
  B.Free;
  LogI(GetL(W^.Rec, $13C));
  LogHex(PByte(GetP(P, 8)) + 14, N);
  WorldExec := ReadStateRun;
  PutL(P, $10, Rnd mod 5);      { the reader starts at the front }
  Done := TN_BP(NM($734DF0, @TXRecordManager.Sub_00734DF0))(W^.Rec, P);
  if Handled then           { the handler of the original does not run in this harness: the exception ends its call }
    raise HandledClass.Create('handled in the port');
  LogI(Ord(Done));
  LogFields(P, 'iC');
  if Done then        { the rest of a refused package is not read by anybody }
    LogFields(P, 'i10');
  LogI(Unknowns);
  LogWorld;
  FreePkg(P);
  O.Text := LogText;
end;

procedure SetFrame(V: Integer);
begin
  if NetSide = 0 then
    OrigPokeLong($9052B4, V)
  else
    XAnimation.Sub_0086E040(V);
end;

{ 0x732078: the tick of the record manager for a host, a client, a recording and a replay: received packages are
  executed in their order, the synchronisation package (action 9) is made, the own package is sent, kept for the
  replay and replaced }
procedure R_RecTick(Side: Integer; var I: TInp; var O: TOut);
type
  TNew = function: Pointer;
  TDrop = procedure(P: Pointer);
var
  B: TXPackageWriter;
  K, Tick, N, Version: Integer;
  P, L: Pointer;
  T: Double;
begin
  RecBegin(Side, dgLog or dgRecord or dgGetters or dgTick);
  WorldExec := ReadStateRun;
  Version := GetL(W^.Rec, $13C);
  case Rnd mod 5 of
    0, 1: PutByte(W^.Rec, $1C, 2 + Rnd and 1);
    2, 3: PutByte(W^.Rec, $1C, 1);
    4: PutByte(W^.Rec, $1C, 0);
  end;
  PutByte(W^.Rec, $F0, 0);
  PutByte(W^.Rec, $133, Rnd and 1);
  SetFrame(Rnd mod 200000);
  if NetSide = 0 then
  begin
    PutByte(W^.Dms, $FA, Ord(Rnd mod 4 = 0));
    PutL(W^.SP, $198, Rnd);
    PutByte(W^.SP, $19C, Rnd and 1);
  end
  else
  begin
    TXDMScript(W^.Dms).FFA := Rnd mod 4 = 0;
    TXSpacePartition(W^.SP).FFreeSlot := Rnd;
    TXSpacePartition(W^.SP).FReuseFreeSlot := Rnd and 1 <> 0;
  end;
  for K := 0 to 2 do
    PutP(W^.Rec, $F8 + K * 4 + Ord(K = 2) * $38, NewList);      { received, replay, +$138 }
  PutL(W^.Rec, $100, 0);
  T := Rnd mod 4;
  PDouble(PByte(W^.Rec) + $108)^ := T;
  B := TXPackageWriter.Create;
  { received packages }
  for K := 1 to Rnd mod 4 do
  begin
    BuildActions(B, Version, K = 1);
    N := B.FPosition - 14;
    P := TNew(NM($5B3D08, @XRecordPackage.Sub_005B3D08))();
    TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
    if N > 0 then
      TN_BPI(NM($5B4620, @TXPackage.Sub_005B4620))(P, @B.FBuffer[14], N);
    ListAdd(GetP(W^.Rec, $F8), P);
  end;
  { a replay }
  if GetByte(W^.Rec, $F1) = 1 then
    for K := 0 to Rnd mod 4 do
    begin
      BuildActions(B, Version, K = 0);
      N := B.FPosition - 14;
      P := NewPkg;
      TN_PI(NM($5B4544, @TXPackage.Sub_005B4544))(P, 1200);
      PutF(P, 4, K);
      if N > 0 then
        TN_BPI(NM($5B4620, @TXPackage.Sub_005B4620))(P, @B.FBuffer[14], N);
      ListAdd(GetP(W^.Rec, $FC), P);
    end;
  B.Free;
  for Tick := 1 to 3 do
  begin
    LogS(#10'tick ');
    for K := 1 to Rnd mod 3 do      { own orders: 10 is written by a host only, the others by a client too }
      case Rnd mod 4 of
        0: TN_BP(NM($732850, @TXRecordManager.Sub_00732850))(W^.Rec, RndGroup);
        1: TN_BP(NM($732A2C, @TXRecordManager.Sub_00732A2C))(W^.Rec, RndGroup);
        2: TN_BP(NM($732BDC, @TXRecordManager.Sub_00732BDC))(W^.Rec, RndGroup);
        3: TN_BP(NM($732D8C, @TXRecordManager.Sub_00732D8C))(W^.Rec, RndGroup);
      end;
    TN_P0(NM($732078, @TXRecordManager.Sub_00732078))(W^.Rec);
    if Handled then
      raise HandledClass.Create('handled in the port');
    LogFields(W^.Rec, 'bF0 bF1 i12C i100');
    if NetSide = 0 then
      LogI(GetL(W^.SP, $198))
    else
      LogI(TXSpacePartition(W^.SP).FFreeSlot);
    if NetSide = 0 then
      LogI(PInteger(OA($9052B4))^)
    else
      LogI(XAnimation.Sub_0086E054);
    LogI(ListCount(GetP(W^.Rec, $F8)));
    L := GetP(W^.Rec, $FC);
    LogI(ListCount(L));
    for K := 0 to ListCount(L) - 1 do
    begin
      LogFields(ListItem(L, K), 'f4');
      LogPkgData(ListItem(L, K));
    end;
    LogPkg(GetP(W^.Rec, $F4));
    T := T + 0.75;
    PDouble(PByte(W^.Rec) + $108)^ := T;
  end;
  LogWorld;
  O.Text := LogText;
end;

{ 0x735C04, 0x735D44: a replay is loaded and saved again }
procedure R_RecReplay(Side: Integer; var I: TInp; var O: TOut);
var
  M: TMemoryStream;
  B: TXPackageWriter;
  L, S: Pointer;
  K, N: Integer;
  T: Double;
  F: Single;
  Zero: array[0..95] of Byte;

  procedure Text(const Q: AnsiString);
  var
    A: Integer;
  begin
    A := Length(Q);
    M.Write(A, 4);
    if A > 0 then
      M.Write(Q[1], A);
  end;

  procedure Node(Depth: Integer);
  var
    A, C: Integer;
  begin
    Text(RndStr(10));
    Text(RndStr(30));
    C := 0;
    if Depth < 3 then
      C := Rnd mod 4;
    M.Write(C, 4);
    for A := 1 to C do
      Node(Depth + 1);
  end;

begin
  RecBegin(Side, dgLog or dgRecord);
  M := TMemoryStream.Create;
  Node(0);
  T := RndPos;
  M.Write(T, 8);
  N := Rnd mod 3;
  M.Write(N, 4);
  F := -512;
  if Rnd mod 4 = 0 then
    F := RndPos;
  M.Write(F, 4);
  F := 512;
  M.Write(F, 4);
  FillChar(Zero, SizeOf(Zero), Byte(Rnd));
  M.Write(Zero, SizeOf(Zero));
  N := Rnd mod 4;
  M.Write(N, 4);
  B := TXPackageWriter.Create;
  for K := 1 to N do
  begin
    BuildActions(B, 1, True);
    F := K;
    M.Write(F, 4);
    B.Sub_005B42F4(M);
  end;
  B.Free;
  SetLength(NetIn, M.Size);
  Move(M.Memory^, NetIn[1], M.Size);
  M.Free;
  NetInPos := 0;
  NetCutA := 0;
  NetCutB := 0;
  PByte(FA(W^.Prj, $198, kPRJ))^ := Rnd mod 3;
  PutP(W^.Rec, $134, NewParser);
  L := NewList;
  PutP(W^.Rec, $FC, L);
  if Rnd and 1 = 0 then
    ListAdd(L, NewPkg);        { an older replay is dropped }
  S := NetStream;
  TN_PP(NM($735C04, @TXRecordManager.Sub_00735C04))(W^.Rec, S);
  LogFields(W^.Rec, 'i108 i10C i110 i114 i13C f140 f144');
  LogI(NetInPos);
  LogParser(GetP(W^.Rec, $134), 0);
  LogI(ListCount(L));
  for K := 0 to ListCount(L) - 1 do
  begin
    LogFields(ListItem(L, K), 'f4');
    LogPkg(ListItem(L, K));
  end;
  LogPkg(GetP(W^.Rec, $F4));
  TN_PP(NM($735D44, @TXRecordManager.Sub_00735D44))(W^.Rec, S);
  O.Text := LogText;
end;

{ An angle beyond 2^63 in action 7 (only damaged or invented packages of version 0 hold one): Sin and Cos of
  Delphi 7 (0x40342C, 0x403404) return 0, those of FPC the angle itself. }
function KnownHugeAngle(const I: TInp; const O0, O1: TOut): Boolean;
var
  P: Integer;
begin
  Result := False;
  if (O0.Exc <> '') or (O1.Exc <> '') then
    Exit;
  P := 1;
  while (P <= Length(O0.Text)) and (P <= Length(O1.Text)) and (O0.Text[P] = O1.Text[P]) do
    Inc(P);
  while (P > 1) and (O1.Text[P - 1] in ['0'..'9', 'A'..'F']) do
    Dec(P);
  Result := (Copy(O0.Text, P, 8) = '00000000') and
    (StrToInt64Def('$' + string(Copy(O1.Text, P, 8)), 0) and $7FFFFFFF >= $5F000000);
end;

{ a damaged package whose action 9 announces more objects than it holds: the original goes on behind its end, the port
  says so and stops (BoundPackageCounts) }
function KnownRead(const I: TInp; const O0, O1: TOut): Boolean;
begin
  Result := KnownHugeAngle(I, O0, O1)
    or ((I.I[0] mod 4 >= 2) and (Pos('objects are not in it', O1.Text) > 0));
end;

procedure RegisterRec;
begin
  CheckWorldLayouts;
  RecHooks;
  Add('XRecordManager: write actions', $7324DC, 0, 0, 1, False, GenNone, R_RecWrite);
  Add('XRecordManager: read actions', $734DF0, 0, 0, 1, False, GenNone, R_RecRead);
  Tests[High(Tests)].Known := KnownRead;
  Add('XRecordManager: tick', $732078, 0, 0, 1, False, GenNone, R_RecTick);
  Tests[High(Tests)].Known := KnownHugeAngle;
  Add('XRecordManager: replay file', $735C04, 0, 0, 1, False, GenNone, R_RecReplay);
end;
