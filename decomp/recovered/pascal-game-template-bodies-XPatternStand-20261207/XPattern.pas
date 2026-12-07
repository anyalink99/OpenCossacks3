unit XPattern;
{ Source revision of GB00755F30 (game-template-bodies-100-20261123): TXPattern.Stand (0x755F30), the routine that
  stamps a pattern onto the terrain, in the real unit XPattern with the unit's real classes and field types. The
  declarations of TXPatternObject, TXPatternDecal, TXPatternWater and TXPattern are those of the XPattern revision
  (pascal-game-template-bodies-XPattern-20261203; see the layouts there), with the routines of TXPattern that Stand
  calls declared as dep_<VA> static methods; TXPatternCollection (VMT 0x7545D4) follows TXPattern natively.

  Anonymous TypeInfo: TXPatternObject .1, TXPatternDecal .2, TXPatternWater .3, TXPattern .4, its five grids
  .5-.14 (inner level first), TXPatternCollection .15, the implementation section .16, and Stand's local
  `array of array of Boolean` (the stamped-cell mask) .17 (inner) / .18 (outer): the native records 0x755EE8/0x755F0C.

  Reconciled with the template's view TX: the mask grid FMask and the flags FPatternMaskStand/
  FPatternMaskReverceStand are Boolean (Delphi 7 compiles `Flag and Mask` of two plain Boolean operands as a byte
  `and`, and `not Mask` as `xor 1`, the template's Byte arithmetic); the tile, height and cliff grids are the
  XPattern cells (TXPatternTileCell, the 2x2 TXPatternHeightCell of 4-byte sub-cells, and the 13-byte TXPatternCliffCell whose byte 10
  is the signed level Stand compares with -1); the object, decal and water lists hold TXPatternObject/
  TXPatternDecal/TXPatternWater (the template's TPR/TPR2/TPR3); vectors are TAffineVector/TVector. }

interface

uses
  OSWPersistentClasses, OSWVectorTypes, XSeasonType, GB00755F30;

type
  TXPatternTileCell = record
    Tiles: array[0..1, 0..1] of Byte;
    Variant: Byte;
    Color: TVector;
  end;

  { one quarter of a 2x2 grid cell: a 4-byte record (Stand passes it by value to 0x75505C, which stores it at 0x1C
    of the terrain's sub-cell object: the caller loads and pushes it as a record, not as a Single) }
  TXPatternSubCell = record
    Value: LongWord;
  end;

  TXPatternHeightCell = array[0..1, 0..1] of TXPatternSubCell;

  TXPatternCliffCell = packed record
    Corners: array[0..1, 0..1] of Byte;
    Edges: array[0..1, 0..1] of Byte;
    Flags: array[0..1] of Byte;
    Level: ShortInt;
    Extra: array[0..1] of Byte;
  end;

  TXPatternObject = class(TObject)
    FRaceName: AnsiString;                        { 04 }
    FBaseName: AnsiString;                        { 08 }
    FPosition: TVector;                           { 0C }
    FDirection: TVector;                          { 1C }
    FUp: TVector;                                 { 2C }
    FScaling: TVector;                            { 3C }
  end;

  TXPatternDecal = class(TObject)
    FWidth: Single;                               { 04 }
    FHeight: Single;                              { 08 }
    FPosition: TAffineVector;                     { 0C }
    FTexOffset: TAffineVector;                    { 18 }
    FScaleFactor: TAffineVector;                  { 24 }
    FTexScale: TAffineVector;                     { 30 }
    FTexRollAngle: Single;                        { 3C }
    FEpsilon: Single;                             { 40 }
    FTexRotateEnable: Boolean;                    { 44 }
    FTexScaleEnable: Boolean;                     { 45 }
    FTexOffsetEnable: Boolean;                    { 46 }
    FTexOffsetByRotate: Boolean;                  { 47 }
    FLibMaterialName: AnsiString;                 { 48 }
    FName: AnsiString;                            { 4C }
    FSummerLibMaterialName: AnsiString;           { 50 }
    FAutumnLibMaterialName: AnsiString;           { 54 }
    FWinterLibMaterialName: AnsiString;           { 58 }
    FSpringLibMaterialName: AnsiString;           { 5C }
  end;

  TXPatternWater = class(TObject)
    FName: AnsiString;                            { 04 }
    FWidth: Single;                               { 08 }
    FHeight: Single;                              { 0C }
    FPosition: TAffineVector;                     { 10 }
  end;

  TXPattern = class(TObject)
    FOwner: TObject;                              { 04 }
    FObjects: TPersistentObjectList;              { 08 }
    FDecals: TPersistentObjectList;               { 0C }
    FWaters: TPersistentObjectList;               { 10 }
    FName: AnsiString;                            { 14 }
    FTilesStand: Boolean;                         { 18 }
    FGameObjectsStand: Boolean;                   { 19 }
    FDecalsStand: Boolean;                        { 1A }
    FWidth: Integer;                              { 1C }
    FHeight: Integer;                             { 20 }
    FMask: array of array of Boolean;             { 24 }
    FHeights: array of array of Single;           { 28 }
    FTiles: array of array of TXPatternTileCell;  { 2C }
    FCellHeights: array of array of TXPatternHeightCell; { 30 }
    FCliffs: array of array of TXPatternCliffCell; { 34 }
    FHasCliffs: Boolean;                          { 38 }
    FHeightFieldStand: Boolean;                   { 39 }
    FHeightFieldReplace: Boolean;                 { 3A }
    FHeightFieldReplaceForWater: Boolean;         { 3B }
    FHeightFieldUseRndScale: Boolean;             { 3C }
    FHeightFieldMinScale: Single;                 { 40 }
    FHeightFieldMaxScale: Single;                 { 44 }
    FHeightFieldScale: Single;                    { 48 }
    FHeightFieldSmooth: Boolean;                  { 4C }
    FHeightFieldSmoothRadius: Integer;            { 50 }
    FHeightFieldSmoothFactor: Integer;            { 54 }
    FHeightFieldSmoothOffset: Integer;            { 58 }
    FHeightFieldMin: Single;                      { 5C }
    FHeightFieldMax: Single;                      { 60 }
    FHeightFieldOffset: Single;                   { 64 }
    FTerrainScale: Single;                        { 68 }
    FObjectsScale: Single;                        { 6C }
    FRotationAngle: Single;                       { 70 }
    FOffsetX: Single;                             { 74 }
    FOffsetZ: Single;                             { 78 }
    FObjectsOffset: Boolean;                      { 7C }
    FObjectsHeightOffset: Boolean;                { 7D }
    FIgnoreMatrix: Boolean;                       { 7E }
    FObjAutoOffset: Boolean;                      { 7F }
    FPatternMaskStand: Boolean;                   { 80 }
    FPatternMaskReverceStand: Boolean;            { 81 }
    FCollisionStand: Boolean;                     { 82 }
    FSeasonStand: Boolean;                        { 83 }
    FNativeSeason: TXSeasonType;                  { 84 }
    FSummer: Boolean;                             { 85 }
    FAutumn: Boolean;                             { 86 }
    FWinter: Boolean;                             { 87 }
    FSpring: Boolean;                             { 88 }
    FLoaded: Boolean;                             { 89 }
    FObjectsLoaded: Boolean;                      { 8A }
    FDecalsLoaded: Boolean;                       { 8B }
    FWatersLoaded: Boolean;                       { 8C }
    procedure dep_0075CA34;
    procedure dep_0075CF6C;
    procedure dep_0075CFB8;
    procedure dep_0075D004;
    procedure dep_00755168(X, Y: Integer; Value: Boolean);
    procedure dep_007551A8(X, Y: Integer; Value: Single);
    function dep_007553A0(X, Y: Integer): Single;
    procedure dep_00755664(X, Y: Integer; const Cell: TXPatternTileCell; Mode: Integer);
    function dep_00755920(X, Y: Integer): TXPatternTileCell;
    function dep_00755BC8(const Cell: TXPatternTileCell; Angle: Single): TXPatternTileCell;
    function dep_00755D1C(const Cell: TXPatternHeightCell; Angle: Single): TXPatternHeightCell;
    function dep_007550F8(X, Y: Integer): Integer;
    procedure dep_0075505C(X, Y: Integer; Value: TXPatternSubCell);
    function dep_00755C6C(const Cell: TXPatternCliffCell; Angle: Single): TXPatternCliffCell;
    procedure dep_00755010(X, Y: Integer; const Cell: TXPatternCliffCell);
    procedure dep_00755DB4(X, Y, Z, B: Single);
    function dep_0075C370: Integer;
    function dep_0075C378: Integer;
    function dep_0075C380: Integer;
    function dep_00754E88(Index: Integer): TXPatternObject;
    function dep_00754E9C(Index: Integer): TXPatternDecal;
    function dep_00754EB0(Index: Integer): TXPatternWater;
    procedure Stand(P1: TP1; P2: Boolean; P18, P14, A, P4, P5: Single);
  end;

  { declared after TXPattern natively (VMT 0x7545D4, instance size 0x2C, parent TObject); its layout is not needed
    here: a member-less type stub (owner decision Q-META6-1 A); the Stand routine reads the owner through the
    view GB00755F30.TD4 }
  TXPatternCollection = class(TObject)
  end;

implementation

var
  dep_008FC428: PSingle;
  dep_008FC6BC: PAffineVector;

procedure TXPattern.dep_0075CA34; begin end;
procedure TXPattern.dep_0075CF6C; begin end;
procedure TXPattern.dep_0075CFB8; begin end;
procedure TXPattern.dep_0075D004; begin end;
procedure TXPattern.dep_00755168(X, Y: Integer; Value: Boolean); begin end;
procedure TXPattern.dep_007551A8(X, Y: Integer; Value: Single); begin end;
function TXPattern.dep_007553A0(X, Y: Integer): Single; begin end;
procedure TXPattern.dep_00755664(X, Y: Integer; const Cell: TXPatternTileCell; Mode: Integer); begin end;
function TXPattern.dep_00755920(X, Y: Integer): TXPatternTileCell; begin end;
function TXPattern.dep_00755BC8(const Cell: TXPatternTileCell; Angle: Single): TXPatternTileCell; begin end;
function TXPattern.dep_00755D1C(const Cell: TXPatternHeightCell; Angle: Single): TXPatternHeightCell; begin end;
function TXPattern.dep_007550F8(X, Y: Integer): Integer; begin end;
procedure TXPattern.dep_0075505C(X, Y: Integer; Value: TXPatternSubCell); begin end;
function TXPattern.dep_00755C6C(const Cell: TXPatternCliffCell; Angle: Single): TXPatternCliffCell; begin end;
procedure TXPattern.dep_00755010(X, Y: Integer; const Cell: TXPatternCliffCell); begin end;
procedure TXPattern.dep_00755DB4(X, Y, Z, B: Single); begin end;
function TXPattern.dep_0075C370: Integer; begin end;
function TXPattern.dep_0075C378: Integer; begin end;
function TXPattern.dep_0075C380: Integer; begin end;
function TXPattern.dep_00754E88(Index: Integer): TXPatternObject; begin end;
function TXPattern.dep_00754E9C(Index: Integer): TXPatternDecal; begin end;
function TXPattern.dep_00754EB0(Index: Integer): TXPatternWater; begin end;

procedure TXPattern.Stand(P1: TP1; P2: Boolean; P18, P14, A, P4, P5: Single);
var
  L10: Single;
  J, W, H: Integer;
  L20: Single;
  L24, L28: Integer;
  L29, L2A: Boolean;
  L30, L34: Single;
  L38: Integer;
  L39: Boolean;
  L40: Single;
  M: array of array of Boolean;
  L48: TO48;
  L4C, L50: Integer;
  L54, L58, L5C, L60, L64, L68, L6C, L70: Single;
  L94: TXPatternTileCell;
  LA1: TXPatternCliffCell;
  LB4: TXPatternHeightCell;
  LC0, LCC: TAffineVector;
  LD8: TXPatternTileCell;
  LF0, LFC, L108, L114, L120, L12C, L138, L144: TAffineVector;
  I, X0, Y0, K: Integer;
  PR: TXPatternObject;
  PR2: TXPatternDecal;
  PR3: TXPatternWater;
  G: TGC;
  O2: TO2;
  O3: TO3;
begin
  I := I;
  I := I;
  if not FLoaded then dep_0075CA34;
  if not FObjectsLoaded then dep_0075CF6C;
  if not FDecalsLoaded then dep_0075CFB8;
  if not FWatersLoaded then dep_0075D004;
  if Abs(A - dep_004A6A5C(A / (Pi / 2)) * (Pi / 2)) < dep_008FC428^ then begin
    L144 := dep_004A2170(FOffsetX, 0, FOffsetZ);
    dep_004A3B9C(L144, -A);
    L30 := P18 + L144[0];
    L34 := P14 + L144[2];
  end else begin
    L30 := P18 + FOffsetX;
    L34 := P14 + FOffsetZ;
  end;
  L4C := (FWidth - 1) div 2;
  L50 := (FHeight - 1) div 2;
  X0 := dep_004A6AA0(L30 - L4C);
  Y0 := dep_004A6AA0(L34 - L50);
  W := FWidth + X0 - 1;
  H := FHeight + Y0 - 1;
  L54 := dep_004A6AA0((W + X0) / 2) + 0.5;
  L5C := (W + X0) / 2 - L54;
  L58 := dep_004A6AA0((H + Y0) / 2) + 0.5;
  L60 := (H + Y0) / 2 - L58;
  L138 := dep_004A2188(L5C, 0, L60);
  dep_004A3B9C(L138, 2 * Pi - A);
  L5C := L138[0] + L54;
  L60 := L138[2] + L58;
  SetLength(M, H - Y0 + 1, W - X0 + 1);
  for J := 0 to H - Y0 do
    M[J, W - X0] := True;
  for I := 0 to W - X0 do
    M[H - Y0, I] := True;
  for J := Y0 to H - 1 do
    for I := X0 to W - 1 do begin
      L39 := FMask[J - Y0, I - X0];
      L24 := dep_004A6A5C(dep_004A6A5C(Cos(A)) * (J - L58 + 0.5) + dep_004A6A5C(Sin(A)) * (I - L54 + 0.5) + L58 - 0.5);
      L28 := dep_004A6A5C(dep_004A6A5C(Cos(A)) * (I - L54 + 0.5) - dep_004A6A5C(Sin(A)) * (J - L58 + 0.5) + L54 - 0.5);
      if FPatternMaskStand and L39 then
        dep_00755168(L24, L28, L39);
      if FPatternMaskReverceStand and not L39 then
        dep_00755168(L24, L28, not L39);
      M[J - Y0, I - X0] := L39;
    end;
  if FHeightFieldUseRndScale then
    L20 := dep_004A2B6C(dep_00403A28(FHeightFieldMinScale, FHeightFieldMaxScale))
  else
    L20 := FHeightFieldScale;
  L10 := TD4(FOwner).F10.dep_00810498(L30, -L34);
  if FHeightFieldStand then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L40 := FHeights[J - Y0, I - X0];
        if not FHeightFieldReplaceForWater then
          L40 := (L40 - FHeightFieldMin) * L20 + FHeightFieldMin
        else
          L40 := L40 * L20;
        if not M[J - Y0, I - X0] then
          if FHeightFieldReplaceForWater then
            dep_007551A8(L24, L28, L40 + FHeightFieldOffset)
          else if FHeightFieldReplace then
            dep_007551A8(L24, L28, L10 + L40 + FHeightFieldOffset)
          else
            dep_007551A8(L24, L28, (L10 - dep_007553A0(L24, L28)) * FTerrainScale + L40 + FHeightFieldOffset + dep_007553A0(L24, L28));
      end;
  if FTilesStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(dep_004A6A5C(Cos(A))) * (J - (H + Y0) / 2) + dep_004A6A5C(dep_004A6A5C(Sin(A))) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(dep_004A6A5C(Cos(A))) * (I - (W + X0) / 2) - dep_004A6A5C(dep_004A6A5C(Sin(A))) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := FTiles[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          dep_00755664(L24, L28, dep_00755BC8(L94, A), 1);
      end;
  if FCollisionStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LB4 := FCellHeights[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then begin
          LB4 := dep_00755D1C(LB4, A);
          if dep_007550F8(L24 * 2, L28 * 2) = 0 then
            dep_0075505C(L24 * 2, L28 * 2, LB4[0, 0]);
          if dep_007550F8(L24 * 2, L28 * 2 + 1) = 0 then
            dep_0075505C(L24 * 2, L28 * 2 + 1, LB4[0, 1]);
          if dep_007550F8(L24 * 2 + 1, L28 * 2) = 0 then
            dep_0075505C(L24 * 2 + 1, L28 * 2, LB4[1, 0]);
          if dep_007550F8(L24 * 2 + 1, L28 * 2 + 1) = 0 then
            dep_0075505C(L24 * 2 + 1, L28 * 2 + 1, LB4[1, 1]);
        end;
      end;
  L2A := False;
  if FHasCliffs then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        LA1 := FCliffs[J - Y0, I - X0];
        if not M[J - Y0, I - X0] then
          dep_00755010(L24, L28, dep_00755C6C(LA1, A));
        if LA1.Level > -1 then
          L2A := True;
      end;
  if FHeightFieldStand and FHeightFieldSmooth then
    for J := Y0 to H do
      for I := X0 to W do begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        if not M[J - Y0, I - X0] then
          if (J = Y0) or (J = H) or (I = X0) or (W = I) or M[J - Y0 + 1, I - X0] or M[J - Y0 - 1, I - X0]
            or M[J - Y0, I - X0 + 1] or M[J - Y0, I - X0 + 1] or M[J - Y0 + 1, I - X0 + 1] or M[J - Y0 + 1, I - X0 - 1]
            or M[J - Y0 - 1, I - X0 - 1] or M[J - Y0 - 1, I - X0 + 1] then
            for K := 0 to FHeightFieldSmoothFactor - 1 do
              dep_00755DB4(dep_004A6A5C((L28 - L30) * (FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L28),
                dep_004A6A5C((L24 - L34) * ((FHeightFieldSmoothRadius - FHeightFieldSmoothOffset) * 0.8) / Sqrt(Sqr(L28 - L30) + Sqr(L24 - L34)) + L24), FHeightFieldSmoothRadius, 0);
      end;
  if L2A then begin
    TD4(FOwner).F10.dep_0080F848(dep_004A6A5C(L30), -dep_004A6A5C(L34), 1, dep_004A6A5C(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
    TD4(FOwner).F10.dep_0080F848(dep_004A6A5C(L30), -dep_004A6A5C(L34), 1, dep_004A6A5C(Sqrt(Sqr(FWidth) + Sqr(FHeight)) / 2) + 1);
  end;
  if FTilesStand then
    for J := Y0 to H - 1 do
      for I := X0 to W - 1 do
        if M[J - Y0, I - X0] then begin
          if (J <> Y0) and not M[J - Y0 - 1, I - X0] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 0];
            L94.Tiles[1, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 0];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> H) and not M[J - Y0 + 1, I - X0] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 1];
            L94.Tiles[1, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (I <> X0) and not M[J - Y0, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 0];
            L94.Tiles[1, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (W <> I) and not M[J - Y0, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 0];
            L94.Tiles[0, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> Y0) and (I <> X0) and not M[J - Y0 - 1, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 0];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> Y0) and (W <> I) and not M[J - Y0 - 1, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 0];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> H) and (I <> X0) and not M[J - Y0 + 1, I - X0 - 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[1, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
          if (J <> W) and (W <> I) and not M[J - Y0 + 1, I - X0 + 1] then begin
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
            L94.Tiles[0, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 1];
            L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
            L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
            dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
          end;
        end;
  if FTilesStand then
    for I := X0 to W - 1 do begin
      J := Y0;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 1];
        L94.Tiles[1, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 1];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
      J := H - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J + 1 - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J + 1 - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 0];
        L94.Tiles[1, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 0];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
    end;
  if FTilesStand then
    for J := Y0 to H - 1 do begin
      I := X0;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[0, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 0];
        L94.Tiles[0, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[1, 1];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
      I := W - 1;
      if not M[J - Y0, I - X0] then begin
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94 := dep_00755BC8(dep_00755920(L24, L28), -A);
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I + 1 - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I + 1 - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        L94.Tiles[1, 0] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 0];
        L94.Tiles[1, 1] := dep_00755BC8(dep_00755920(L24, L28), -A).Tiles[0, 1];
        L24 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (J - (H + Y0) / 2) + dep_004A6A5C(Sin(A)) * (I - (W + X0) / 2) + (H + Y0) / 2);
        L28 := dep_004A6AA0(dep_004A6A5C(Cos(A)) * (I - (W + X0) / 2) - dep_004A6A5C(Sin(A)) * (J - (H + Y0) / 2) + (W + X0) / 2);
        dep_00755664(L24, L28, dep_00755BC8(L94, A), 0);
      end;
    end;
  if P2 and FHeightFieldStand then
    TD4(FOwner).F10.dep_0080D024;
  if (P1 <> nil) and FGameObjectsStand then
    for J := 0 to dep_0075C370 - 1 do begin
      PR := dep_00754E88(J);
      LC0 := dep_004A2188(PR.FPosition[0], 0, PR.FPosition[2]);
      LCC := dep_004A3C7C(LC0, 2 * Pi - A);
      dep_004A35D4(LCC, FObjectsScale);
      if FObjectsOffset then
        LFC := dep_004A2188(L30 + LCC[0], 0, L34 + LCC[2])
      else
        LFC := dep_004A2188(L5C + LCC[0], 0, L60 + LCC[2]);
      if FObjectsHeightOffset then
        LFC[1] := PR.FPosition[1] * FObjectsScale * L20;
      L29 := False;
      if ((P4 > 0) or (P5 < 90)) and dep_004A6B30(LFC[0], -TD4(FOwner).F10.FD4 div 2, TD4(FOwner).F10.FD4 div 2)
        and dep_004A6B30(LFC[2], -TD4(FOwner).F10.FD8 div 2, TD4(FOwner).F10.FD8 div 2) then begin
        G := TD4(FOwner).F10.FC8;
        LF0 := dep_004A2188(TD4(FOwner).F10.FD4 div 2 + LFC[0], 0, -LFC[2] + TD4(FOwner).F10.FD8 div 2);
        L24 := dep_004A6AA0(LF0[0]);
        L28 := dep_004A6AA0(LF0[2]);
        L108 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28), L28);
        L114 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28 + 1), L28 + 1);
        LC0 := dep_004A3308(dep_004A2504(L120, L108));
        LCC := dep_004A3308(dep_004A2504(L120, L114));
        L12C := dep_004A3308(dep_004A2A60(LCC, LC0));
        L64 := dep_004A31FC(dep_004A2A60(L12C, dep_008FC6BC^));
        L68 := dep_004A29D0(L12C, dep_008FC6BC^);
        L6C := dep_004A6520(dep_0050DBF0(L64, L68));
        if L6C > 90 then
          L6C := 180 - L6C;
        L108 := dep_004A2144(L24, G.dep_0082EDCC(L24, L28), L28);
        L114 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28 + 1), L28 + 1);
        L120 := dep_004A2144(L24 + 1, G.dep_0082EDCC(L24 + 1, L28), L28);
        LC0 := dep_004A3308(dep_004A2504(L120, L108));
        LCC := dep_004A3308(dep_004A2504(L120, L114));
        L12C := dep_004A3308(dep_004A2A60(LCC, LC0));
        L64 := dep_004A31FC(dep_004A2A60(L12C, dep_008FC6BC^));
        L68 := dep_004A29D0(L12C, dep_008FC6BC^);
        L70 := dep_004A6520(dep_0050DBF0(L64, L68));
        if L70 > 90 then
          L70 := 180 - L70;
        if (L6C < P5) and (L70 < P5) and (L6C > P4) and (L70 > P4) then
          L29 := True;
      end else
        L29 := True;
      if L29 then begin
        L48 := P1.dep_0078EC3C(PR.FRaceName, PR.FBaseName, LFC, 0, 0, 0, 0, 0, 0, 0);
        if L48 <> nil then begin
          if FObjAutoOffset and not L48.dep_007CA824 then begin
            L10 := TD4(FOwner).F10.dep_00810498(LFC[0], -LFC[2]);
            LFC[1] := LFC[1] + L10;
            L48.F44.dep_00890D00(LFC);
          end;
          if FObjectsHeightOffset then begin
            L48.dep_007CA724(False);
            L48.F44.dep_00890D00(LFC);
          end;
          if not FIgnoreMatrix then begin
            L48.F48.dep_00890CD0(PR.FDirection);
            L48.F50.dep_00890CD0(dep_004A36CC(PR.FScaling, FObjectsScale));
            L48.F4C.dep_00890CD0(PR.FUp);
            L48.dep_007CCA74(dep_004A6520(A));
            LFC[1] := L48.F44.dep_00890D28[1];
            L48.F44.dep_00890D00(LFC);
          end;
        end else
          dep_008CECB0('TXPattern.Stand()-pattern: ' + FName + ', failed to create gameobject: ' + PR.FRaceName + ' ' + PR.FBaseName);
      end;
    end;
  if FDecalsStand then
    for J := 0 to dep_0075C378 - 1 do begin
      PR2 := dep_00754E9C(J);
      LC0 := dep_004A2188(PR2.FPosition[0], 0, PR2.FPosition[2]);
      LCC := dep_004A3C7C(LC0, 2 * Pi - A);
      dep_004A35D4(LCC, FObjectsScale);
      if FObjectsOffset then
        LFC := dep_004A2188(L30 + LCC[0], 0, L34 + LCC[2])
      else
        LFC := dep_004A2188(L5C + LCC[0], 0, L60 + LCC[2]);
      O2 := dep_0080C5D0(TD4(FOwner).F18.F10.dep_00710220);
      if O2 <> nil then begin
        O2.dep_0080B234(PR2.FWidth);
        O2.dep_0080B24C(PR2.FHeight);
        O2.F44.dep_00890D00(LFC);
        O2.FB8 := PR2.FTexOffset[0];
        O2.FBC := PR2.FTexOffset[1];
        O2.FC0 := PR2.FTexOffset[2];
        O2.dep_0080B208(dep_004A368C(PR2.FScaleFactor, FObjectsScale));
        O2.FD0 := PR2.FTexScale[0];
        O2.FD4 := PR2.FTexScale[1];
        O2.FD8 := PR2.FTexScale[2];
        O2.dep_0080A294(PR2.FTexRollAngle);
        O2.dep_0080B264(PR2.FEpsilon);
        O2.F110 := PR2.FTexRotateEnable;
        O2.F111 := PR2.FTexScaleEnable;
        O2.F112 := PR2.FTexOffsetEnable;
        O2.F113 := PR2.FTexOffsetByRotate;
        O2.FA0.dep_004EF2C0(PR2.FLibMaterialName);
        O2.FA8 := PR2.FName;
        O2.F13C := PR2.FSummerLibMaterialName;
        O2.F140 := PR2.FAutumnLibMaterialName;
        O2.F144 := PR2.FWinterLibMaterialName;
        O2.F148 := PR2.FSpringLibMaterialName;
        O2.dep_004CB434(dep_004A6520(A));
        O2.dep_0080B0CC;
      end;
    end;
  for J := 0 to dep_0075C380 - 1 do begin
    PR3 := dep_00754EB0(J);
    LC0 := dep_004A2188(PR3.FPosition[0], PR3.FPosition[1], PR3.FPosition[2]);
    if not FHeightFieldReplaceForWater then
      LC0[1] := LC0[1] + L10;
    LCC := dep_004A3C7C(LC0, 2 * Pi - A);
    dep_004A35D4(LCC, FObjectsScale);
    if FObjectsOffset then
      LFC := dep_004A2188(L30 + LCC[0], LCC[1], L34 + LCC[2])
    else
      LFC := dep_004A2188(L5C + LCC[0], LCC[1], L60 + LCC[2]);
    O3 := TD4(FOwner).F18.F24.dep_0073B8E4;
    if O3 <> nil then begin
      O3.FA0 := PR3.FName;
      O3.dep_0073AB0C(PR3.FWidth);
      O3.dep_0073AAC8(PR3.FHeight);
      O3.F44.dep_00890D00(LFC);
    end;
  end;
end;


end.
