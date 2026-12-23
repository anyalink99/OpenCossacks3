{ ---- path search: XTopology, XWorld (part of OC3Diff.lpr) ----
  A small map with obstacles is drawn into a world of the original and into one of the port by the routines of each
  side; zones, routes and way points are then built from it and compared. Width and height are multiples of 16: the
  original reads behind its block array on others (TXWorld.PortBlockExists). }

const
  dgPath = 64;        { the group of detours of the path tests }

type
  PPathSide = ^TPathSide;
  TPathSide = record
    World, Topo, CI: Pointer;
    TP: array[0..cObjects - 1] of Pointer;       { track points of the game objects }
  end;

  TT_New2 = function(Cls: Pointer; Alloc, A, B: Integer): Pointer;
  TT_New3 = function(Cls: Pointer; Alloc: Integer; A: Pointer; B, C: Integer): Pointer;
  TT_NewP = function(Cls: Pointer; Alloc: Integer; A: Pointer): Pointer;
  TT_Free = procedure(S: Pointer; Outer: Integer);
  TT_PII = procedure(S: Pointer; A, B: Integer);
  TT_PIII = procedure(S: Pointer; A, B, C: Integer);
  TT_PIIII = procedure(S: Pointer; A, B, C, D: Integer);
  TT_III = function(S: Pointer; A, B: Integer): Integer;
  TT_IIII = function(S: Pointer; A, B, C: Integer): Integer;
  TT_BII = function(S: Pointer; A, B: Integer): Boolean;
  TT_IIB = function(S: Pointer; A: Integer; B: Boolean): Integer;
  TT_BIB = function(S: Pointer; A: Integer; B: Boolean): Boolean;
  TT_Line = function(S: Pointer; Mode: Integer; X0, Y0, X1, Y1: Single): Boolean;
  TT_Line4 = function(S: Pointer; Mode: Integer; X0, Y0, X1, Y1: Single; var AX, AY, BX, BY: Single): Boolean;
  TT_Pts = procedure(S: Pointer; var P: Pointer);
  TT_PtsI = function(S: Pointer; var P: Pointer; Mode: Integer): Boolean;
  TT_PtsIB = procedure(S: Pointer; var P: Pointer; Mode: Integer; Compact: Boolean);
  TT_PtsF = function(S: Pointer; var P: Pointer; X0, Y0, X1, Y1: Single): Boolean;
  TT_IIPts = procedure(S: Pointer; A, B: Integer; var P: Pointer);
  TT_IIIPts = procedure(S: Pointer; A, B, C: Integer; var P: Pointer);
  TT_Region = function(S: Pointer; Component, Radius: Integer; X, Y: Single; var AX, AY: Single): Boolean;
  TT_Dist = function(S: Pointer; X0, Y0, X1, Y1: Single; Special: Boolean): Single;
  TT_Path = procedure(S: Pointer; Mode, Context: Integer; Option: Byte);

var
  Paths: array[0..1] of TPathSide;
  PathW, PathH: Integer;
  RegionLocal: LongWord = 0;

function PS: PPathSide; inline;
begin
  Result := @Paths[NetSide];
end;

{ fills the stack below the caller: the value a local of the next call has before it is set }
procedure StackFill(Value: LongWord); assembler; nostackframe;
asm
  push edi
  lea edi, [esp - 8000]
  mov ecx, 1996
  cld
  rep stosd
  pop edi
end;

{ 0x7D93CC, the middle of a cell. The walk around an obstacle (0x7DF3FC) of the original does not end when the marked
  cells lead into a ring without the start and the end: it adds points until the memory is full. It asks for the
  middle of a cell at every bend, so both sides are stopped here. }
var
  BendCount: Integer = 0;

procedure HookCellPos(S: Pointer; Y, X: Integer; R: PAffineVector);
begin
  Inc(BendCount);
  if BendCount > 100000 then
    RaiseException(cHangCode, 0, 0, nil);
  R^[0] := X * 0.5 - Integer(GetL(S, 4)) div 4 + 0.25;
  R^[1] := 0;
  R^[2] := Y * 0.5 - Integer(GetL(S, 8)) div 4 + 0.25;
end;

{ ---- dynamic arrays of both sides ---- }

function DynLen(P: Pointer): Integer;
begin
  if P = nil then
    Result := 0
  else
  begin
    Result := PInteger(PByte(P) - 4)^;
    if NetSide = 1 then
      Inc(Result);            { FPC keeps the highest index }
  end;
end;

procedure DynFree(var P: Pointer);
begin
  if P <> nil then
    if NetSide = 0 then
      System.FreeMem(PByte(P) - 8)
    else
      TXTopTrackPoints(P) := nil;
  P := nil;
end;

{ a list of route points: 16 bytes each }
function NewPoints(N: Integer): Pointer;
begin
  Result := nil;
  if N <= 0 then
    Exit;
  if NetSide = 0 then
  begin
    Result := System.GetMem(N * 16 + 8);
    FillChar(Result^, N * 16 + 8, 0);
    PInteger(Result)^ := 1;
    PInteger(PByte(Result) + 4)^ := N;
    Inc(PByte(Result), 8);
  end
  else
    SetLength(TXTopTrackPoints(Result), N);
end;

procedure LogPoints(P: Pointer);
var
  K: Integer;
begin
  LogS('pts ');
  LogI(DynLen(P));
  for K := 0 to DynLen(P) - 1 do
    LogFields(PByte(P) + K * 16, 'f0 f4 i8 bC');
end;

{ ---- the world ---- }

procedure SetCellTag(X, Y, V: Integer);
begin
  TT_PIII(NM($7D77BC, @TXWorld.Sub_007D77BC))(PS^.World, Y, X, V);
end;

function RndTag: Integer;
begin
  { those of the game: building, water, wall, terrain, borders, bridge, the land around a building site }
  case Rnd mod 9 of
    0, 1: Result := 80;
    2, 3: Result := 87;
    4: Result := 95;
    5: Result := 101;
    6: Result := 110;
    7: Result := 85;
  else
    Result := 10;
  end;
end;

procedure DrawRect(X0, Y0, X1, Y1, V: Integer);
var
  X, Y: Integer;
begin
  for Y := Max(0, Y0) to Min(PathH - 1, Y1) do
    for X := Max(0, X0) to Min(PathW - 1, X1) do
      SetCellTag(X, Y, V);
end;

{ rectangles, walls with a gap, water across the map, single cells; the map may be cut in parts }
procedure DrawMap;
var
  K, N, X, Y, Kind, T: Integer;
begin
  Kind := Rnd mod 6;
  N := Rnd mod 8;
  if Kind = 0 then
    N := 0;                                { an open map }
  for K := 1 to N do
  begin
    X := Rnd mod LongWord(PathW);
    Y := Rnd mod LongWord(PathH);
    DrawRect(X, Y, X + Integer(Rnd mod 12), Y + Integer(Rnd mod 12), RndTag);
  end;
  if Kind in [1, 2] then
    for K := 1 to 1 + Rnd mod 4 do
    begin
      T := RndTag;
      if Rnd and 1 = 0 then
      begin
        X := Rnd mod LongWord(PathW);
        DrawRect(X, 0, X + Integer(Rnd mod 2), PathH - 1, T);
        if Rnd mod 3 <> 0 then
        begin
          Y := Rnd mod LongWord(PathH);
          DrawRect(X, Y, X + 1, Y + Integer(Rnd mod 3), 0);
        end;
      end
      else
      begin
        Y := Rnd mod LongWord(PathH);
        DrawRect(0, Y, PathW - 1, Y + Integer(Rnd mod 2), T);
        if Rnd mod 3 <> 0 then
        begin
          X := Rnd mod LongWord(PathW);
          DrawRect(X, Y, X + Integer(Rnd mod 3), Y + 1, 0);
        end;
      end;
    end;
  if Kind in [3, 4] then
    for K := 1 to PathW * PathH * Integer(1 + Rnd mod 7) div 20 do
      SetCellTag(Rnd mod LongWord(PathW), Rnd mod LongWord(PathH), RndTag);
  if Rnd mod 40 = 0 then
    DrawRect(0, 0, PathW - 1, PathH - 1, 101);    { no free cell }
end;

procedure DropPath;
begin
  if PS^.World = nil then
    Exit;
  if NetSide = 0 then
    TT_Free(OA($7D73C0))(PS^.World, 1)
  else
  begin
    TXWorld(PS^.World).FTopology.Destroy;
    TXWorld(PS^.World).FTopology := nil;
    TXWorld(PS^.World).Free;
  end;
  PS^.World := nil;
  PS^.Topo := nil;
end;

procedure NewPath;
var
  Early: Boolean;
begin
  PS^.World := nil;      { that of the last scenario is only released when it ended without an exception }
  PathW := 16 * (1 + Rnd mod 4);
  PathH := 16 * (1 + Rnd mod 4);
  if NetSide = 0 then
    PS^.World := TT_New2(OA($7D719C))(OVMT('TXWorld'), 1, PathH, PathW)
  else
    PS^.World := TXWorld.Create(PathH, PathW);
  PS^.CI := GetP(PS^.World, $54);
  Early := Rnd and 1 = 0;
  if Early then
    DrawMap;
  if NetSide = 0 then
    PS^.Topo := TT_New3(OA($7DAD44))(OVMT('TXTopology'), 1, PS^.World, PathW, PathH)
  else
    PS^.Topo := TXTopology.Create(TXWorld(PS^.World), PathW, PathH);
  PutP(PS^.World, $60, PS^.Topo);
  if not Early then
    DrawMap;
  { as _init_InitializeTopology of the scripts }
  TN_PI(NM($7DB0D0, @TXTopology.Sub_007DB0D0))(PS^.Topo, 90);
  TN_PI(NM($7DB0F8, @TXTopology.Sub_007DB0F8))(PS^.Topo, 70);
  PutL(PS^.Topo, $28, 7);
  TN_PI(NM($7DB120, @TXTopology.Sub_007DB120))(PS^.Topo, 8);
  TN_PI(NM($7DB17C, @TXTopology.Sub_007DB17C))(PS^.Topo, 3);
  if Rnd mod 5 = 0 then
  begin
    PutL(PS^.Topo, $C, 5 + Rnd mod 12);     { zone size }
    PutL(PS^.Topo, $10, 4 + Rnd mod 12);    { largest radius }
  end;
end;

procedure PathBegin(Side: Integer);
begin
  NetSide := Side;
  LogReset;
  StrPoolReset;
  DetourSelect(dgLog or dgPath);
  BendCount := 0;
  NewPath;
end;

function MapF(P: Pointer; X, Y: Integer): PInteger;
begin
  Result := PInteger(PByte(PPointer(PByte(P) + X * 4)^) + Y * 4);
end;

procedure LogZone(Z: Pointer);
var
  K, N: Integer;
  P: PByte;
begin
  LogFields(Z, 'i4 i8 fC f10 f14 f18 i1C i20 f24 i28 b2C b2D b2E b2F b30 b31 b32 f34 i38 i3C i40 i44 i4C');
  if (GetP(Z, $48) <> nil) and (GetL(PS^.Topo, $2C) > 0) then
    LogHex(GetP(Z, $48), GetL(PS^.Topo, $2C));
  P := GetP(Z, $54);
  N := DynLen(P);
  LogS('near ');
  LogI(N);
  for K := 0 to N - 1 do
  begin
    LogFields(P + K * 28, 'i0 b4 i8 iC i10 i14');
    LogPoints(GetP(P, K * 28 + $18));
  end;
  P := GetP(Z, $58);
  N := DynLen(P);
  LogS('hops ');
  for K := 0 to N - 1 do
    LogFields(P + K * 8, 'i0 i4');
  LogPoints(GetP(Z, $5C));
  LogPoints(GetP(Z, $60));
end;

procedure LogZones;
var
  K, N: Integer;
  P: Pointer;
begin
  P := GetP(PS^.Topo, $4C);
  N := DynLen(P);
  LogS('zones ');
  LogI(N);
  for K := 0 to N - 1 do
    LogZone(GetP(P, K * 4));
end;

procedure LogCells;
var
  X, Y: Integer;
  A, B, C: Pointer;
begin
  A := GetP(PS^.Topo, $44);
  B := GetP(PS^.Topo, $48);
  C := GetP(PS^.Topo, $50);
  for X := 0 to PathW - 1 do
  begin
    LogS(#10'x ');
    for Y := 0 to PathH - 1 do
    begin
      LogI(MapF(A, X, Y)^);
      LogI(MapF(B, X, Y)^);
      if MapF(C, X, Y * 2 + 1)^ <> -1 then
      begin
        LogS('c ');
        LogI(MapF(C, X, Y * 2)^);
        LogI(MapF(C, X, Y * 2 + 1)^);
      end;
    end;
  end;
end;

{ the counters of the quad trees }
procedure LogTrees;
var
  A, B, C, D: Integer;
  T, L, R: Pointer;
begin
  T := GetP(PS^.World, $68);
  for A := 0 to DynLen(T) - 1 do
  begin
    LogFields(PByte(T) + A * 12, 'i0 b4');
    L := GetP(T, A * 12 + 8);
    for B := 0 to DynLen(L) - 1 do
      for C := 0 to DynLen(GetP(L, B * 4)) - 1 do
      begin
        R := GetP(GetP(L, B * 4), C * 4);
        for D := 0 to DynLen(R) - 1 do
          LogI(GetL(R, D * 4));
      end;
  end;
end;

function ZoneCount: Integer;
begin
  Result := DynLen(GetP(PS^.Topo, $4C));
end;

{ 0x7DCBC0, 0x7DE2C0, 0x7E3970: the zones of a map, then changes of the map and the update of the zones there }
procedure R_Topo(Side: Integer; var I: TInp; var O: TOut);
var
  K, X, Y, DX, DY: Integer;
  S: Pointer;
begin
  PathBegin(Side);
  TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  LogTrees;
  LogZones;
  LogCells;
  for K := 1 to 1 + Rnd mod 3 do
  begin
    X := Integer(Rnd mod LongWord(PathW + 8)) - 4;
    Y := Integer(Rnd mod LongWord(PathH + 8)) - 4;
    DX := Rnd mod 14;
    DY := Rnd mod 14;
    { a building is put up or torn down; now and then nothing changed }
    if Rnd mod 5 <> 0 then
      if Rnd and 1 = 0 then
        DrawRect(X, Y, X + DX, Y + DY, 0)
      else
        DrawRect(X, Y, X + DX, Y + DY, RndTag);
    TT_PIIII(NM($7DE2C0, @TXTopology.Sub_007DE2C0))(PS^.Topo, X - 1, Y - 1, X + DX + 1, Y + DY + 1);
    LogS(#10'update ');
    LogZones;
    LogCells;
  end;
  LogTrees;
  if Rnd mod 4 = 0 then
  begin
    LogS(#10'save ');
    S := NetStream;
    TN_PP(NM($7E3970, @TXTopology.Sub_007E3970))(PS^.Topo, S);
  end;
  LogFields(PS^.CI, 'i14 b28');
  O.Text := LogText;
  DropPath;
end;

function RndX: Single;
begin
  Result := RndF(-PathW / 4, PathW / 4);
  case Rnd mod 8 of
    0: Result := Round(Result * 2) / 2;               { on the line between two cells }
    1: Result := (Round(Result * 2) + 0.5) / 2;       { the middle of a cell }
    2: Result := Result * 1.05;                       { now and then behind the border }
  end;
  { on the border itself 0x7DFE14 reads the row behind the last one }
  if Result = PathW / 4 then
    Result := Result - 0.25;
end;

function RndY: Single;
begin
  Result := RndF(-PathH / 4, PathH / 4);
  case Rnd mod 8 of
    0: Result := Round(Result * 2) / 2;
    1: Result := (Round(Result * 2) + 0.5) / 2;
    2: Result := Result * 1.05;
  end;
  if Result = PathH / 4 then
    Result := Result - 0.25;
end;

procedure RndPoints(out P: Pointer; N: Integer);
var
  K: Integer;
begin
  P := NewPoints(N);
  for K := 0 to N - 1 do
  begin
    PutF(P, K * 16, RndX);
    PutF(P, K * 16 + 4, RndY);
    if (K > 1) and (Rnd mod 4 = 0) then
    begin      { on a line with the two before }
      PutF(P, K * 16, 2 * PSingle(PByte(P) + K * 16 - 16)^ - PSingle(PByte(P) + K * 16 - 32)^);
      PutF(P, K * 16 + 4, 2 * PSingle(PByte(P) + K * 16 - 12)^ - PSingle(PByte(P) + K * 16 - 28)^);
    end;
    PutL(P, K * 16 + 8, LongWord(-1));
    { the last point of a route is never switched off; 0x7DB9C8 would read before the list }
    PutByte(P, K * 16 + 12, Ord((K = 0) or (K = N - 1) or (Rnd mod 5 <> 0)));
  end;
end;

{ queries on built zones }
procedure R_TopoAsk(Side: Integer; var I: TInp; var O: TOut);
var
  K, N, Z, A, B: Integer;
  Q, T: Pointer;
  R: Boolean;
  X0, Y0, X1, Y1: Single;
  F: array[0..3] of Single;
  P: Pointer;

  procedure Need;          { zones a path is wanted to }
  var
    J: Integer;
  begin
    for J := 0 to N - 1 do
      PutByte(GetP(GetP(PS^.Topo, $4C), J * 4), $2D, Ord(Rnd mod 4 = 0));
  end;

begin
  PathBegin(Side);
  TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  N := ZoneCount;
  LogI(N);
  for K := 0 to N - 1 do
    PutF(GetP(GetP(PS^.Topo, $4C), K * 4), $34, 1 + Rnd mod 5);     { the scripts' price of a zone }
  for K := 1 to 25 do
  begin
    X0 := RndX;
    Y0 := RndY;
    X1 := RndX;
    Y1 := RndY;
    if Rnd mod 6 = 0 then
      X1 := X0;
    if Rnd mod 6 = 0 then
      Y1 := Y0;
    FillChar(F, SizeOf(F), 0);
    P := nil;
    Z := Integer(Rnd mod LongWord(N + 1)) - Ord(Rnd mod 20 = 0);
    if (N > 0) and (Z >= N) then
      Z := 0;
    PutL(PS^.CI, $14, 70 + 20 * (Rnd and 1));
    A := Rnd mod 16;
    if (N = 0) and (A in [4..7, 9]) then
      A := 0;
    LogS(#10'q');
    LogI(A);
    case A of
      0: LogI(Ord(TT_Line(NM($7DB414, @TXTopology.Sub_007DB414))(PS^.Topo, Rnd and 1, X0, Y0, X1, Y1)));
      1:
        begin
          LogI(Ord(TT_Line4(NM($7DB468, @TXTopology.Sub_007DB468))(PS^.Topo, Rnd and 1, X0, Y0, X1, Y1, F[0], F[1],
            F[2], F[3])));
          LogFields(@F, 'f0 f4 f8 fC');
        end;
      2, 3:
        begin       { GetPath sets the path priority first }
          PutL(PS^.CI, $14, 70);
          LogI(Ord(TT_PtsF(NM($7DFE14, @TXTopology.Sub_007DFE14))(PS^.Topo, P, X0, Y0, X1, Y1)));
          LogPoints(P);
        end;
      4: TT_IIIPts(NM($7E028C, @TXTopology.Sub_007E028C))(PS^.Topo, Rnd mod LongWord(PathW), Rnd mod LongWord(PathH),
           Z, P);
      5:
        begin
          B := Rnd mod LongWord(N);
          TT_IIPts(NM($7DEBE4, @TXTopology.Sub_007DEBE4))(PS^.Topo, Max(Z, 0), B, P);
        end;
      6:
        begin
          Need;
          LogI(TT_IIB(NM($7E04C4, @TXTopology.Sub_007E04C4))(PS^.Topo, Z, Rnd and 1 = 0));
          LogZones;
        end;
      7:
        if Rnd and 1 = 0 then
        begin
          LogI(Ord(TT_BII(NM($7E0810, @TXTopology.Sub_007E0810))(PS^.Topo, Z, Rnd mod LongWord(N))));
          LogZones;
        end
        else
        begin
          Need;
          LogI(Ord(TT_BIB(NM($7E0854, @TXTopology.Sub_007E0854))(PS^.Topo, Max(Z, 0), Rnd and 1 = 0)));
          LogZones;
        end;
      8: LogI(TT_IIII(NM($7E34DC, @TXTopology.Sub_007E34DC))(PS^.Topo, Z, Integer(Rnd mod LongWord(N + 2)) - 1,
           Integer(Rnd mod 8) - 3));
      9, 10:
        begin
          F[0] := TT_Dist(NM($7E3680, @TXTopology.Sub_007E3680))(PS^.Topo, X0, Y0, X1, Y1, Rnd and 1 = 0);
          LogFields(@F, 'f0');
        end;
      11, 12:
        begin
          { the original stores a local it never sets as the best distance (0x7DCAAC, 0x7DCAE2, 0x7DCB61); the
            port takes 0 for it, so the stack is filled with 0 here }
          B := Integer(Rnd mod 5) - 1;
          A := Integer(Rnd mod 30) - 6;
          Q := NM($7DC8E0, @TXTopology.Sub_007DC8E0);
          T := PS^.Topo;
          X0 := EnsureRange(X0, -PathW / 4, PathW / 4);     { outside: R_Region }
          Y0 := EnsureRange(Y0, -PathH / 4, PathH / 4);
          StackFill(RegionLocal);
          R := TT_Region(Q)(T, B, A, X0, Y0, F[0], F[1]);
          LogI(Ord(R));
          LogFields(@F, 'f0 f4');
        end;
      13:
        begin
          RndPoints(P, Rnd mod 9);
          TT_Pts(NM($7DB4DC, @TXTopology.Sub_007DB4DC))(PS^.Topo, P);
        end;
      14:
        begin
          RndPoints(P, Rnd mod 9);
          TT_PtsIB(NM($7DB5E4, @TXTopology.Sub_007DB5E4))(PS^.Topo, P, Rnd and 1, Rnd and 1 = 0);
        end;
      15:
        begin
          RndPoints(P, 2 + Rnd mod 4);
          PutL(PS^.CI, $14, 70);
          LogI(Ord(TT_PtsI(NM($7DB9C8, @TXTopology.Sub_007DB9C8))(PS^.Topo, P, 1)));
        end;
    end;
    LogPoints(P);
    DynFree(P);
  end;
  LogCells;
  LogZones;
  TN_P0(NM($7E38C4, @TXTopology.Sub_007E38C4))(PS^.Topo);
  LogZones;
  LogFields(PS^.CI, 'i14 b28');
  O.Text := LogText;
  DropPath;
end;

{ 0x7DC8E0: a place in a region near a point, also a point behind the border of the map }
procedure R_Region(Side: Integer; var I: TInp; var O: TOut);
var
  K, A, B: Integer;
  X, Y: Single;
  F: array[0..1] of Single;
  Q, T: Pointer;
  R: Boolean;
begin
  PathBegin(Side);
  TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  for K := 1 to 40 do
  begin
    X := RndX * 1.1;
    Y := RndY * 1.1;
    F[0] := 0;
    F[1] := 0;
    B := Integer(Rnd mod 5) - 1;
    A := Integer(Rnd mod 30) - 6;
    Q := NM($7DC8E0, @TXTopology.Sub_007DC8E0);
    T := PS^.Topo;
    StackFill(RegionLocal);
    R := TT_Region(Q)(T, B, A, X, Y, F[0], F[1]);
    if (Abs(X) > PathW / 4) or (Abs(Y) > PathH / 4) then
      LogS('outside ');
    LogI(Ord(R));
    LogFields(@F, 'f0 f4');
  end;
  O.Text := LogText;
  DropPath;
end;

{ only the lines of points outside the map differ }
function KnownRegionOutside(const I: TInp; const O0, O1: TOut): Boolean;
var
  A, B: TStringList;
  K: Integer;
begin
  Result := False;
  if (O0.Exc <> '') or (O1.Exc <> '') then
    Exit;
  A := TStringList.Create;
  B := TStringList.Create;
  A.Text := O0.Text;
  B.Text := O1.Text;
  if A.Count = B.Count then
  begin
    Result := True;
    for K := 0 to A.Count - 1 do
      if (A[K] <> B[K]) and (Copy(A[K], 1, 8) <> 'outside ') then
        Result := False;
  end;
  A.Free;
  B.Free;
end;

{ ---- several units at once ---- }

procedure SetV(P: Pointer; X, Y, Z: Single);
begin
  PSingle(P)^ := X;
  PSingle(PByte(P) + 4)^ := Y;
  PSingle(PByte(P) + 8)^ := Z;
end;

{ the world of OC3DiffWorld.inc stands on the map of this scenario; its objects get track points made by the
  constructor of the side, without way points }
procedure NeedTracks;
var
  K: Integer;
  T: Pointer;
begin
  NeedWorld;
  PutP(W^.Map, 4, PS^.World);
  if (NetSide = 0) and (PPointer(OA($9051F4))^ = nil) then
  begin
    OrigPokeLong($9051F4, LongWord(NewList));          { the pool of way points }
    PutByte(PPointer(OA($9051F4))^, $18, 0);
  end;
  for K := 0 to cObjects - 1 do
    if W^.GO[K] <> nil then
    begin
      if PS^.TP[K] = nil then
      begin
        if NetSide = 0 then
          T := TT_NewP(OA($7D2B88))(OVMT('TXTrackPoint'), 1, W^.GO[K])
        else
          T := TXTrackPoint.Create(TXGameObject(W^.GO[K]));
        PS^.TP[K] := T;
      end;
      T := PS^.TP[K];
      TN_P0(NM($7D5AC0, @TXTrackPoint.Sub_007D5AC0))(T);
      PutL(T, $44, 0);
      PutByte(T, $1C, 0);
      PutByte(T, $48, 0);
      SetV(PByte(T) + $20, 0, 0, 0);
      SetV(PByte(T) + $10, 0, 0, 0);
      PPointer(GoF(W^.GO[K], $CC))^ := T;
      SetV(GoF(W^.GO[K], $B8), 0, 0, 0);     { nothing left from the scenario before }
      SetV(CoordsF(PPointer(FA(W^.GO[K], $44, kSC))^), 0, 0, 0);
    end;
end;

procedure LogTrack(T: Pointer);
var
  K: Integer;
  L: Pointer;
begin
  L := GetP(T, $C);
  LogS('way ');
  LogI(ListCount(L));
  for K := 0 to ListCount(L) - 1 do
    LogFields(ListItem(L, K), 'f4 f8 fC i10 b14');
  LogFields(T, 'i44 b48 b1C f10 f14 f18 f20 f24 f28');
end;

function GoId(G: Pointer): Integer;
begin
  if G = nil then
    Result := 0
  else
    Result := PInteger(GoF(G, $174))^;
end;

{ 0x7DB764, a nested routine of the smoothing of a way (0x7DB9C8): the next enabled point of the list, or -1. The
  smoothing goes on with the point -1 when the walk past blocked points has switched off the rest of the list: it
  reads the memory in front of the list, in the original as well. Such a way depends on what lies there and can not
  be compared. The hook does the work of the routine and marks these scenarios. }
var
  UndefinedWay: Boolean = False;

function NextEnabledPoint(Index: Integer; Ret: PtrUInt; Unused: Integer; Frame: PPointer): Integer;
var
  P: PByte;
  K: Integer;
begin
  Result := -1;
  P := PPointer(PPointer(PByte(Frame) - 4)^)^;     { the var parameter Points of 0x7DB9C8 }
  for K := Index + 1 to DynLen(P) - 1 do
    if P[K * 16 + 12] <> 0 then
      Exit(K);
  if (Ret = PtrUInt(OA($7DBA2B))) or (Ret = PtrUInt(OA($7DBBBC))) or (Ret = PtrUInt(OA($7DBEA2))) then
    UndefinedWay := True;
end;

procedure HookNextEnabled; assembler; nostackframe;
asm
  mov edx, [esp]
  push dword ptr [esp+4]
  call NextEnabledPoint
end;

function KnownUndefinedWay(const I: TInp; const O0, O1: TOut): Boolean;
begin
  Result := UndefinedWay;
end;

{ 0x7E0D8C: the ways of up to 21 units to their places, as the scripts ask for them after an order }
procedure R_TopoPlan(Side: Integer; var I: TInp; var O: TOut);
const
  Fills: array[0..2] of LongWord = (0, LongWord(-1), 1);
var
  Q: Pointer;
  K, N, Turn, S: Integer;
  G, T, L: Pointer;
  CX, CY, DX, DY, Spread: Single;
begin
  if Side = 0 then
    UndefinedWay := False;
  PathBegin(Side);
  NeedTracks;
  PutByte(W^.Map, $14, 1 + Rnd mod 200);
  S := Rnd;
  if Side = 0 then
    OrigPokeLong($8F2008, S)
  else
    OC3Random.RandSeed := S;
  TN_P0(NM($7DCBC0, @TXTopology.Sub_007DCBC0))(PS^.Topo);
  for Turn := 1 to 1 + Rnd mod 3 do
  begin
    CX := RndX;
    CY := RndY;
    DX := RndX;
    DY := RndY;
    Spread := RndF(0, 4);
    N := 0;
    for K := 1 to cObjects - 1 do
    begin
      G := W^.GO[K];
      if (G = nil) or (Rnd mod 3 = 0) then
        Continue;
      T := PS^.TP[K];
      if Rnd mod 6 = 0 then
        SetV(CoordsF(PPointer(FA(G, $44, kSC))^), RndX, 0, RndY)
      else
        SetV(CoordsF(PPointer(FA(G, $44, kSC))^),
          EnsureRange(CX + RndF(-Spread, Spread), -PathW / 4, PathW / 4 - 0.01), 0,
          EnsureRange(CY + RndF(-Spread, Spread), -PathH / 4, PathH / 4 - 0.01));
      if Rnd mod 8 = 0 then
        SetV(GoF(G, $B8), RndX, 0, RndY)
      else if Rnd mod 8 = 0 then
        SetV(GoF(G, $B8), DX, 0, DY)
      else
        SetV(GoF(G, $B8), EnsureRange(DX + (K mod 5) * 0.6 - 1.2, -PathW / 4, PathW / 4 - 0.01), 0,
          EnsureRange(DY + (K div 5) * 0.6 - 1.2, -PathH / 4, PathH / 4 - 0.01));
      PLongWord(GoF(G, $C4))^ := Rnd mod 3;       { the kind of the unit; 0: any place will do }
      PutByte(T, $1C, 0);
      if Rnd mod 12 = 0 then
      begin       { a unit on a detour }
        PutByte(T, $1C, 1);
        SetV(PByte(T) + $10, RndX, 0, RndY);
      end;
      if Rnd and 1 = 0 then       { way points of an older order }
        TN_PP(NM($7D5A40, @TXTrackPoint.Sub_007D5A40))(T, GoF(G, $B8));
      TN_PP(NM($7DC60C, @TXTopology.Sub_007DC60C))(PS^.Topo, G);
      Inc(N);
      if (N = 1) and (Rnd mod 6 = 0) then
        Break;
    end;
    { locals that both versions read without having set them: the index at [ebp-$4C] (0x7E206F) when the first unit
      has no way point between start and place, and the height of the point at [ebp-$F8], which 0x7DB468 does not
      write (0x7E33E5, 0x7E3456): the same value for both sides }
    T := PS^.Topo;
    if Rnd mod 4 = 0 then
    begin
      Q := NM($7E0D8C, @TXTopology.Sub_007E0D8C);
      StackFill(Fills[Rnd mod 3]);
      TT_Path(Q)(T, 0, 90, 6);
    end
    else
    begin
      Q := NM($7E0D7C, @TXTopology.Sub_007E0D7C);
      StackFill(Fills[Rnd mod 3]);
      TN_P0(Q)(T);
    end;
    LogS(#10'units ');
    L := GetP(PS^.Topo, $38);
    for K := 0 to ListCount(L) - 1 do
      LogI(GoId(ListItem(L, K)));
    TN_P0(NM($7DC630, @TXTopology.Sub_007DC630))(PS^.Topo);
    for K := 1 to cObjects - 1 do
      if W^.GO[K] <> nil then
      begin
        LogS(#10'unit ');
        LogI(K);
        LogFields(GoF(W^.GO[K], $B8), 'f0 f4 f8');
        LogTrack(PS^.TP[K]);
      end;
    LogZones;
  end;
  LogCells;
  LogFields(PS^.CI, 'i14 b28');
  if Side = 0 then
    LogI(PInteger(OA($8F2008))^)
  else
    LogI(OC3Random.RandSeed);
  O.Text := LogText;
  DropPath;
end;

procedure CheckPathLayouts;
begin
  CheckLayout(TXWorld.InstanceSize, 'TXWorld', [@TXWorld(nil).FField0229, @TXWorld(nil).FField0713,
    @TXWorld(nil).FField0642, @TXWorld(nil).FTopology, @TXWorld(nil).FField0641], [$20, $48, $54, $60, $68]);
  CheckLayout(TXTopology.InstanceSize, 'TXTopology', [@TXTopology(nil).FMaskMode, @TXTopology(nil).FZoneMap,
    @TXTopology(nil).FZones, @TXTopology(nil).FCells], [$28, $44, $4C, $50]);
  CheckLayout(TXTopZone.InstanceSize, 'TXTopZone', [@TXTopZone(nil).FRegular, @TXTopZone(nil).FMasks,
    @TXTopZone(nil).FNeighbours, @TXTopZone(nil).FAlternative], [$32, $48, $54, $60]);
  { from FOnFailed on ($30) the fields are 4 bytes lower in the port: it does not align a method pointer to 8 }
  CheckLayout(OSize('TXCollisionInterface'), 'TXCollisionInterface', [@TXCollisionInterface(nil).FPriority,
    @TXCollisionInterface(nil).FTestPriorityOption], [$14, $28]);
  if SizeOf(TXTopTrackPoint) <> 16 then
    WriteLn('layout TXTopTrackPoint: size ', SizeOf(TXTopTrackPoint));
  if SizeOf(TXNeighbour) <> 28 then
    WriteLn('layout TXNeighbour: size ', SizeOf(TXNeighbour));
end;

procedure RegisterPath;
begin
  CheckPathLayouts;
  Detour(dgPath, OA($7D93CC), @HookCellPos);
  Detour(dgPath, @TXWorld.Sub_007D93CC, @HookCellPos);
  Detour(dgPath, OA($7DB764), @HookNextEnabled);
  Add('XTopology: build and update', $7DCBC0, 0, 0, 1, False, GenNone, R_Topo);
  Tests[High(Tests)].Share := 40;
  Add('XTopology: queries', $7E0854, 0, 0, 1, False, GenNone, R_TopoAsk);
  Tests[High(Tests)].Share := 20;
  Add('XTopology: place in a region', $7DC8E0, 0, 0, 1, False, GenNone, R_Region);
  Tests[High(Tests)].Share := 20;
  Tests[High(Tests)].Known := KnownRegionOutside;
  Tests[High(Tests)].Defect := 'a point outside the map is moved to its border; the original drops that result';
  Add('XTopology: ways of units', $7E0D8C, 0, 0, 1, False, GenNone, R_TopoPlan);
  Tests[High(Tests)].Share := 20;
  Tests[High(Tests)].Known := KnownUndefinedWay;
end;
