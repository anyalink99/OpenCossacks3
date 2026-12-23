{ ---- the heights of a generated map (part of OC3Diff.lpr) ----
  XMapGenerator 0x71E200..0x71FDC4: hill points, hill map, noise, mixing, the two scalings by the smallest and the
  largest height, erosion and offsets, on made-up settings; also with heights without a value (0/0 of a flat hill map),
  which the original carries on: every comparison has to go the same way there.
  XPattern 0x755F30: a pattern of heights stood on the ground of OC3DiffTerr.inc, turned, with smoothing. }

const
  cGenN = 16;           { the size of the maps: a power of two for the noise }

type
  TFnGen2 = procedure(G: Pointer; W, H: Integer);
  TFnGen0 = procedure(G: Pointer);
  TFnGenMap = procedure(G, Map: Pointer; W, H: Integer);
  TFnGenCell = procedure(G: Pointer; X, Y: Integer; var OX, OY: Integer);
  TFnStand = procedure(P, Player: Pointer; Update: Boolean; X, Z, Angle, A, B: Single);

type
  TSingleRow = array[0..cGenN] of Single;
  PSingleRow = ^TSingleRow;
  PSingleRows = ^TSingleRows;
  TSingleRows = array[0..cGenN] of PSingleRow;

var
  GenObj: array[0..1] of Pointer;
  GenParam: array[0..1] of Pointer;
  GenList: array[0..1] of Pointer;
  GenItem: array[0..1, 0..2] of Pointer;
  GenMaps: array[0..1, 0..4] of PSingleRows;                { height 1, height 2, map 1, offsets x and z }
  GenLocal: array[0..1] of array of array of Pointer;
  GenMin, GenMax: array of Single;
  PatObj: array[0..1] of Pointer;
  PatHeights: array of array of Single;
  PatMask: array of array of Boolean;

const
  { +10.. of a local parameter: the Single fields and the number of passes at +2C, in the order of the original }
  cGenFields = 12;

{ a dynamic array that is never freed. The number before the data is the length in the original and the highest index
  in Free Pascal, so each side has its own arrays }
function DynNew(Count, ItemSize: Integer): Pointer;
begin
  Result := PByte(AllocMem(8 + Count * ItemSize)) + 8;
  PLongInt(PByte(Result) - 8)^ := 1000;
  PLongInt(PByte(Result) - 4)^ := Count - NetSide;
end;

procedure NeedGenerator;
var
  K, X, Y: Integer;
  L, T, R, P: Pointer;
  Items: PPointer;
begin
  NeedTerrain;
  if GenMin = nil then
  begin
    SetLength(GenMin, 3);
    SetLength(GenMax, 3);
  end;
  if GenObj[NetSide] <> nil then
    Exit;
  for K := 0 to High(GenMaps[0]) do
  begin
    GenMaps[NetSide, K] := DynNew(cGenN + 1, SizeOf(Pointer));
    for X := 0 to cGenN do
      GenMaps[NetSide, K]^[X] := DynNew(cGenN + 1, SizeOf(Single));
  end;
  SetLength(GenLocal[NetSide], 6, 6);
  if NetSide = 1 then
  begin
    GenParam[1] := TXGlobalParams.NewInstance;
    GenList[1] := TXTerrainLocalParamsCollection.Create;
    for K := 0 to 2 do
      GenItem[1, K] := TXTerrainLocalParamsCollection(GenList[1]).Sub_0072F8B8;
    GenObj[1] := TXMapGenerator.NewInstance;
    TXTerrain(Ters[1]).FE8.FBorderSize := cBorder;
    with TXMapGenerator(GenObj[1]) do
    begin
      FGlobalParams := TXGlobalParams(GenParam[1]);
      FLocalParams := TXTerrainLocalParamsCollection(GenList[1]);
      FVectors := TAffineVectorList.Create;
      FProject := TComponent(TXProject.NewInstance);
      TXProject(FProject).FRender := TXRender(TXRender.NewInstance);
      TXProject(FProject).FRender.FRenderTree := TXRenderTree(TXRenderTree.NewInstance);
      TXProject(FProject).FRender.FRenderTree.FTerrain := TXTerrain(Ters[1]);
      Pointer(FHeight1) := GenMaps[1, 0];
      Pointer(FHeight2) := GenMaps[1, 1];
      Pointer(FMap1) := GenMaps[1, 2];
      Pointer(FMap2) := GenMaps[1, 3];
      Pointer(FMap3) := GenMaps[1, 4];
      Pointer(FLocalMap) := Pointer(GenLocal[1]);
      Pointer(FField0090) := Pointer(GenMin);
      Pointer(FField0094) := Pointer(GenMax);
    end;
    Exit;
  end;
  GenParam[0] := AllocMem($64);
  GenList[0] := ONew('TXTerrainLocalParamsCollection');
  L := ONew('TList');
  Items := AllocMem(3 * SizeOf(Pointer));
  for K := 0 to 2 do
  begin
    GenItem[0, K] := AllocMem($40);
    Items[K] := GenItem[0, K];
  end;
  PutP(L, 4, Items);
  PutL(L, 8, 3);
  PutL(L, $C, 3);
  PutP(GenList[0], 8, L);
  GenObj[0] := ONew('TXMapGenerator');
  PutP(GenObj[0], 4, GenParam[0]);
  PutP(GenObj[0], 8, GenList[0]);
  PutP(GenObj[0], $C, OCreate('TAffineVectorList', $4A9B84));
  P := AllocMem($100);
  R := AllocMem($100);
  T := AllocMem($100);
  PutP(P, $58, R);
  PutP(R, $34, T);
  PutP(T, $B4, Ters[0]);
  PutF(PPointer(PByte(Ters[0]) + $E8)^, $118, cBorder);
  PutP(GenObj[0], $10, P);
  PutP(GenObj[0], $7C, GenMaps[0, 0]);
  PutP(GenObj[0], $80, GenMaps[0, 1]);
  PutP(GenObj[0], $98, GenMaps[0, 2]);
  PutP(GenObj[0], $9C, GenMaps[0, 3]);
  PutP(GenObj[0], $A0, GenMaps[0, 4]);
  PutP(GenObj[0], $8C, Pointer(GenLocal[0]));
  PutP(GenObj[0], $90, Pointer(GenMin));
  PutP(GenObj[0], $94, Pointer(GenMax));
end;

procedure GenSettings;
var
  K, F, Cells, Mn, Mx, X, Y, Borders: Integer;
  V: array[0..cGenFields - 1] of LongWord;
  P: PLongWord;
  Start, Sharp: Single;

  procedure S(Index: Integer; Value: Single);
  begin
    V[Index] := PLongWord(@Value)^;
  end;

begin
  Borders := Rnd and 1;
  Cells := 1 + Rnd mod 2;
  Mn := 0;
  Mx := Cells - 1;
  if Borders = 1 then
    Mx := Cells * 3 - 1;
  Start := RndF(0, 3);
  Sharp := RndF(0.3, 1);
  if NetSide = 1 then
    with TXMapGenerator(GenObj[1]) do
    begin
      FWidth := cGenN - 2;
      FHeight := cGenN - 2;
      FBorder := 2;
      FHasBorders := Borders = 1;
      FSeed := Rnd;
      FGlobalParams.FSize := cGenN;
      FGlobalParams.FStartRange := Start;
      FGlobalParams.FSharpness := Sharp;
      FGlobalParams.FCellsResolution := Cells;
      FGlobalParams.FAllCellsResolution := Mx - Mn + 1;
      FGlobalParams.FMinCellIndex := Mn;
      FGlobalParams.FMaxCellIndex := Mx;
      P := @FGlobalParams.FSize;
    end
  else
  begin
    PutL(GenObj[0], $20, cGenN - 2);
    PutL(GenObj[0], $24, cGenN - 2);
    PutL(GenObj[0], $28, 2);
    PutByte(GenObj[0], $2C, Borders);
    PutL(GenObj[0], $18, Integer(Rnd));
    PutL(GenObj[0], $1C, 0);
    PutL(GenParam[0], 8, cGenN);
    PutF(GenParam[0], $C, Start);
    PutF(GenParam[0], $10, Sharp);
    PutL(GenParam[0], $1C, Cells);
    PutL(GenParam[0], $58, Mx - Mn + 1);
    PutL(GenParam[0], $5C, Mn);
    PutL(GenParam[0], $60, Mx);
  end;
  for K := 0 to 2 do
  begin
    S(0, RndF(0, 0.06));                                   { hill points density }
    S(1, RndF(0, 2) * (Rnd and 1));                        { highest hill }
    S(2, RndF(0, 2));
    S(3, RndF(0, 1.5));                                    { the two parts of the mixing }
    S(4, RndF(0, 1.5));
    S(5, RndF(0, 3));                                      { offset }
    S(6, RndF(0, 0.3));                                    { smoothing }
    V[7] := Rnd mod 3;
    S(8, RndF(0, 0.5));
    S(9, RndF(-1, 0));
    S(10, RndF(0, 2) * (Rnd and 1));
    S(11, RndF(0, 3));
    if NetSide = 1 then
      P := @TXTerrainLocalParamsItem(GenItem[1, K]).FHillPointsDensity
    else
      P := PLongWord(PByte(GenItem[0, K]) + $10);
    for F := 0 to cGenFields - 1 do
      P[F] := V[F];
  end;
  for X := 0 to High(GenLocal[NetSide]) do
    for Y := 0 to High(GenLocal[NetSide][X]) do
    begin
      K := Rnd mod 3;
      GenLocal[NetSide][X][Y] := GenItem[NetSide, K];
    end;
end;

procedure GenLog(const Name: string; const M: array of Integer);
var
  K, X, Y: Integer;
  V: Single;
begin
  LogS(#10 + Name);
  for K := 0 to High(M) do
    for X := 0 to cGenN do
      for Y := 0 to cGenN do
      begin
        V := GenMaps[NetSide, M[K]]^[X]^[Y];
        if V <> V then
          LogS('N')
        else
          LogFields(@V, 'f0');
      end;
end;

procedure R_Generator(Side: Integer; var I: TInp; var O: TOut);
var
  K, X, Y, OX, OY, Odd: Integer;
  G: Pointer;
begin
  NetSide := Side;
  LogReset;
  NeedGenerator;
  GenSettings;
  G := GenObj[Side];
  Odd := Rnd mod 4;
  for K := 0 to High(GenMaps[0]) do
    for X := 0 to cGenN do
      for Y := 0 to cGenN do
      begin
        GenMaps[Side, K]^[X]^[Y] := RndF(-2, 2);
        { heights without a value: now and then, or most of the map }
        if ((Odd = 1) and (Rnd mod 50 = 0)) or ((Odd = 2) and (Rnd mod 50 <> 0)) then
          GenMaps[Side, K]^[X]^[Y] := BitsS($FFC00000);
      end;
  for K := 1 to 20 do
  begin
    TFnGenCell(NM($71E200, @TXMapGenerator.Sub_0071E200))(G, Rnd mod 24, Rnd mod 24, OX, OY);
    LogI(OX);
    LogI(OY);
  end;
  LogS(#10'71F420 ');
  TFnGen2(NM($71F420, @TXMapGenerator.Sub_0071F420))(G, cGenN, cGenN);
  GenLog('hills scaled', [1]);
  LogS(#10'71EF40 ');
  TFnGenMap(NM($71EF40, @TXMapGenerator.Sub_0071EF40))(G, GenMaps[Side, 2], cGenN, cGenN);
  GenLog('map scaled', [2]);
  LogS(#10'71F968 ');
  TFnGenMap(NM($71F968, @TXMapGenerator.Sub_0071F968))(G, GenMaps[Side, 2], cGenN, cGenN);
  GenLog('erosion', [2]);
  LogS(#10'71E438 ');
  TFnGen2(NM($71E438, @TXMapGenerator.Sub_0071E438))(G, cGenN, cGenN);
  LogS(#10'71E930 ');
  TFnGen2(NM($71E930, @TXMapGenerator.Sub_0071E930))(G, cGenN, cGenN);
  GenLog('hills', [1]);
  LogS(#10'71EA5C ');
  TFnGen0(NM($71EA5C, @TXMapGenerator.Sub_0071EA5C))(G);
  GenLog('noise', [0]);
  LogS(#10'71EE14 ');
  TFnGen2(NM($71EE14, @TXMapGenerator.Sub_0071EE14))(G, cGenN, cGenN);
  GenLog('mixed', [0]);
  LogS(#10'720010 ');
  TFnGen0(NM($720010, @TXMapGenerator.Sub_00720010))(G);
  LogS(#10'71FCE0 ');
  TFnGen2(NM($71FCE0, @TXMapGenerator.Sub_0071FCE0))(G, cGenN, cGenN);
  GenLog('offsets', [3, 4]);
  LogS(#10'71FDC4 ');
  TFnGenMap(NM($71FDC4, @TXMapGenerator.Sub_0071FDC4))(G, GenMaps[Side, 2], cGenN, cGenN);
  GenLog('moved', [2]);
  O.Text := LogText;
end;

{ ---- a pattern of heights ---- }

procedure NeedPattern;
var
  C, K: Pointer;
  N: Integer;
begin
  NeedTerrain;
  if PatObj[NetSide] <> nil then
    Exit;
  if NetSide = 1 then
  begin
    PatObj[1] := TXPattern.NewInstance;
    C := TXPatternCollection.NewInstance;
    TXPatternCollection(C).FTerrain := TXTerrain(Ters[1]);
    with TXPattern(PatObj[1]) do
    begin
      FOwner := TObject(C);
      FObjects := TPersistentObjectList.Create;
      FDecals := TPersistentObjectList.Create;
      FWaters := TPersistentObjectList.Create;
      FLoaded := True;
      FObjectsLoaded := True;
      FDecalsLoaded := True;
      FWatersLoaded := True;
    end;
    Exit;
  end;
  PatObj[0] := ONew('TXPattern');
  C := ONew('TXPatternCollection');
  PutP(C, $10, Ters[0]);
  PutP(PatObj[0], 4, C);
  for N := 2 to 4 do
    PutP(PatObj[0], N * 4, OCreate('TPersistentObjectList', $89DD0C));
  PutL(PatObj[0], $89, $01010101);
end;

procedure R_Pattern(Side: Integer; var I: TInp; var O: TOut);
var
  X, Y, K, W, H, Radius, Factor, Offset: Integer;
  F: LongWord;
  V, Scale, Min, HOfs, TScale, OX, OZ, Px, Pz, An: Single;
  P: PByte;
begin
  NetSide := Side;
  LogReset;
  NeedPattern;
  DrawTerrain;
  W := 2 + Rnd mod 8;
  H := 2 + Rnd mod 8;
  PatHeights := nil;
  PatMask := nil;
  SetLength(PatHeights, H + 1, W + 1);
  SetLength(PatMask, H, W);
  for Y := 0 to H do
    for X := 0 to W do
      PatHeights[Y][X] := RndF(-2, 2);
  for Y := 0 to H - 1 do
    for X := 0 to W - 1 do
      PatMask[Y][X] := Rnd mod 6 = 0;
  F := Rnd;
  Scale := RndF(0, 2);
  Min := RndF(-1, 1) * (Rnd and 1);
  HOfs := RndF(-1, 1) * (Rnd and 1);
  TScale := RndF(0, 1);
  OX := RndF(-1, 1) * (Rnd and 1);
  OZ := RndF(-1, 1) * (Rnd and 1);
  Radius := 1 + Rnd mod 3;
  Factor := Rnd mod 3;
  Offset := Rnd mod 2;
  Px := Integer(Rnd mod 20) - 10;
  Pz := Integer(Rnd mod 16) - 8;
  if Rnd and 1 = 0 then
  begin
    Px := Px + RndF(0, 1);
    Pz := Pz + RndF(0, 1);
  end;
  An := (Rnd mod 4) * (Pi / 2);
  if Rnd and 3 = 0 then
    An := RndF(-7, 7);
  if Side = 1 then
    with TXPattern(PatObj[1]) do
    begin
      FWidth := W;
      FHeight := H;
      Pointer(FMask) := Pointer(PatMask);
      Pointer(FHeights) := Pointer(PatHeights);
      FHeightFieldStand := True;
      FHeightFieldReplace := F and 3 = 0;
      FHeightFieldReplaceForWater := F and 12 = 0;
      FHeightFieldScale := Scale;
      FHeightFieldSmooth := F and 16 = 0;
      FHeightFieldSmoothRadius := Radius;
      FHeightFieldSmoothFactor := Factor;
      FHeightFieldSmoothOffset := Offset;
      FHeightFieldMin := Min;
      FHeightFieldOffset := HOfs;
      FTerrainScale := TScale;
      FObjectsScale := 1;
      FOffsetX := OX;
      FOffsetZ := OZ;
    end
  else
  begin
    PutL(PatObj[0], $1C, W);
    PutL(PatObj[0], $20, H);
    PutP(PatObj[0], $24, Pointer(PatMask));
    PutP(PatObj[0], $28, Pointer(PatHeights));
    PutByte(PatObj[0], $39, 1);
    PutByte(PatObj[0], $3A, Ord(F and 3 = 0));
    PutByte(PatObj[0], $3B, Ord(F and 12 = 0));
    PutF(PatObj[0], $48, Scale);
    PutByte(PatObj[0], $4C, Ord(F and 16 = 0));
    PutL(PatObj[0], $50, Radius);
    PutL(PatObj[0], $54, Factor);
    PutL(PatObj[0], $58, Offset);
    PutF(PatObj[0], $5C, Min);
    PutF(PatObj[0], $64, HOfs);
    PutF(PatObj[0], $68, TScale);
    PutF(PatObj[0], $6C, 1);
    PutF(PatObj[0], $74, OX);
    PutF(PatObj[0], $78, OZ);
  end;
  TFnStand(NM($755F30, @TXPattern.Sub_00755F30))(PatObj[Side], nil, False, Px, Pz, An, 0, 90);
  for X := 0 to cTerW do
    for Y := 0 to cTerH do
    begin
      V := TerData.FHeights[X][Y];
      if V <> V then
        LogS('N')
      else
        LogFields(@V, 'f0');
    end;
  for K := 0 to 7 do
    for X := 0 to High(TerLite[K].FHeights) do
      for Y := 0 to High(TerLite[K].FHeights[X]) do
      begin
        V := TerLite[K].FHeights[X][Y];
        if V <> V then
          LogS('N')
        else
          LogFields(@V, 'f0');
      end;
  O.Text := LogText;
end;

{ ---- is a point inside a polygon (XMath 0x510A48) ---- }

type
  TFnInside = function(List, P: Pointer): Boolean;
  TFnAddPoint = function(List, P: Pointer): Integer;
  TFnListVoid = procedure(List: Pointer);

var
  PolyList: array[0..1] of Pointer;

procedure R_Inside(Side: Integer; var I: TInp; var O: TOut);
var
  K, N: Integer;
  V, A, B: TAffineVector;
  T: Single;
begin
  NetSide := Side;
  LogReset;
  if PolyList[Side] = nil then
    if Side = 0 then
      PolyList[0] := OCreate('TAffineVectorList', $4A9B84)
    else
      PolyList[1] := TAffineVectorList.Create;
  TFnListVoid(NM($4A96C4, @TAffineVectorList.Sub_004A96C4))(PolyList[Side]);
  N := 3 + Rnd mod 6;
  FillChar(A, SizeOf(A), 0);
  FillChar(B, SizeOf(B), 0);
  for K := 1 to N do
  begin
    B := A;
    A[0] := RndF(-100, 100);
    A[1] := 0;
    A[2] := RndF(-100, 100);
    TFnAddPoint(NM($4A9C10, @TAffineVectorList.Sub_004A9C10))(PolyList[Side], @A);
  end;
  for K := 1 to 60 do
  begin
    if Rnd and 3 = 0 then
    begin
      V[0] := RndF(-100, 100);
      V[2] := RndF(-100, 100);
    end
    else
    begin                                            { on the last edge, as near as the numbers allow }
      T := RndF(0, 1);
      V[0] := A[0] + (B[0] - A[0]) * T;
      V[2] := A[2] + (B[2] - A[2]) * T;
    end;
    V[1] := 0;
    LogI(Ord(TFnInside(NM($510A48, @XMath.Sub_00510A48))(PolyList[Side], @V)));
  end;
  O.Text := LogText;
end;

procedure RegisterGen;
begin
  Add('XMapGenerator: heights', $71EF40, 0, 0, 1, False, GenNone, R_Generator);
  Tests[High(Tests)].Share := 2;
  Add('XMath: point in a polygon', $510A48, 0, 0, 1, False, GenNone, R_Inside);
  Tests[High(Tests)].Share := 2;
  Add('XPattern: heights on the ground', $755F30, 0, 0, 1, False, GenNone, R_Pattern);
  Tests[High(Tests)].Share := 2;
end;
