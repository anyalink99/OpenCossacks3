unit XTerrain;
{$I oc3.inc}

{ TXTerrain: the map terrain object of the native unit XTerrain (0x80CD9C..0x8122A7).
  VMT 0x80CB8C, instance size 0xF0, parent TOSWDummyCube (0x8739A4; not ported yet, so the class derives from its
  parent TOSWCameraInvariantObject here). Overridden slots: 11 Create (0x80CD9C), 18 Blended (0x80CF1C),
  25 RayCastIntersect (0x810B70). Published: HeightField, Width, Height, TerrainSet, TerrainData, ParentSceneObject,
  WaterManager, RayCastPrecision.
  The height queries (0x80FFE0, 0x810498, 0x81118C, 0x811284, 0x811F38) feed the game-object simulation: they are
  translated from the disassembly with the original Single types and evaluation order. }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWMisc, OSWTexture, OSWScene, XShaderLOD, XTerrainData, XHeightField,
  XTerrainBorders, XTile;

type
  TXTerrain = class(TOSWCameraInvariantObject)
  public
    FC8: TXTerrainData;                  { C8 TerrainData }
    FCC: TXHeightField;                  { CC HeightField }
    FD0: TXTerrainSet;                   { D0 TerrainSet }
    FD4: Integer;                        { D4 Width }
    FD8: Integer;                        { D8 Height }
    FDC: TOSWBaseSceneObject;            { DC ParentSceneObject (the space partition) }
    FE0: TObject;                        { E0 WaterManager (TXWaterManager) }
    FE4: TXShaderLODList;                { E4 cliff shader LODs }
    FE8: TXTerrainBorders;               { E8 borders }
    FEC: Single;                         { EC RayCastPrecision }

    constructor Create(AOwner: TComponent); override;                     { 0x80CD9C }
    destructor Destroy; override;                                         { 0x80CF20 }
    function Sub_004C99EC: Boolean; override;                             { 18 0x80CF1C }
    function Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean; override;                 { 25 0x810B70 }

    procedure Sub_0080CED8;                                               { reset }
    function Sub_0080CF1C: Boolean;
    procedure Sub_0080CF5C(AWidth, AHeight: Integer);                     { resize }
    procedure SetWidth(Value: Integer);                                   { 0x80CFB0 }
    procedure SetHeight(Value: Integer);                                  { 0x80CFBC }
    procedure SetTerrainSet(Value: TXTerrainSet);                         { 0x80CFCC }
    procedure Sub_0080CFE4(Value: Byte);                                  { reset the tiles }
    procedure Sub_0080D024;                                               { rebuild all cells }
    procedure Sub_0080D0E0(X, Y: Integer);                                { cell cliff pattern }
    procedure Sub_0080D62C(X, Y: Integer);                                { rebuild the cliff / water of a cell }
    procedure Sub_0080DDD8(X, Y: Integer; const AName: AnsiString);       { write cell pattern }
    function Sub_0080E1A4(X, Y: Cardinal): ShortInt;                      { corner level }
    function Sub_0080E208(X, Y: Cardinal): Boolean;                       { corner occupied }
    function Sub_0080E26C(X, Y: Integer; Flag: PByte; R: Pointer): Boolean;
    function Sub_0080EAF8(X, Y: Integer): Boolean;
    procedure Sub_0080EC30(X, Y: Integer);
    procedure Sub_0080EE48(B1, B2: Byte; X, Y: Single; const C: TVector; B3, B4: Byte; P: Single);
    procedure Sub_0080EF04(const Settings; Reproduce: Boolean; X, Y: Single);
    procedure Sub_0080F4A8(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);    { raise }
    procedure Sub_0080F5DC(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);    { lower }
    procedure Sub_0080F710(X, Y: Integer; Round: Boolean; Radius: Byte; Reproduce: Boolean); { plateau }
    procedure Sub_0080F848(X, Y: Integer; Round: Boolean; Radius: Byte);                  { smooth }
    procedure Sub_0080F978(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);    { noise }
    procedure Sub_0080FAAC(Stream: TStream; Legacy: Boolean);             { load }
    procedure Sub_0080FB2C(Stream: TStream);                              { save }
    procedure Sub_0080FB80(AProxy: TObject);
    procedure Sub_0080FC44(AWater: TObject);
    function Sub_0080FCB4(X, Z: Single): Single;                          { height outside the map (borders) }
    function Sub_0080FFE0(X, Z: Single): Single;                          { height }
    function Sub_00810498(X, Z: Single): Single;                          { height (alternate diagonal) }
    procedure Sub_0081096C(var MinH, MaxH: Single; const Box: array of TAffineVector);
    function Sub_00810B70(const RayStart, RayVector: TVector; IntersectPoint: PVector = nil;
      IntersectNormal: PVector = nil): Boolean;
    function Sub_0081118C(X, Z: Single): Single;                          { pattern height }
    function Sub_00811284(X, Z: Single): TAffineVector;                   { normal }
    procedure Sub_00811468(var rci: TRenderContextInfo);
    procedure Sub_008114B8(const P: TAffineVector; var A, B, C: TAffineVector);
    procedure Sub_0081197C(const P1: TAffineVector; var P2, A1, A2: TAffineVector);
    function Sub_00811E70(X, Y, Step: Single): Single;                    { slope along X }
    function Sub_00811ED4(X, Y, Step: Single): Single;                    { slope along Z }
    function Sub_00811F38(X, Y, Z, Offset: Single): Single;               { height + offset }
    function Sub_00811F68(X, Y, Z, Offset: Single): Single;               { water-aware height }
    function Sub_008120E8(X, Y, Z, Offset: Single): Single;

    property HeightField: TXHeightField read FCC;
    property Width: Integer read FD4 write SetWidth;
    property Height: Integer read FD8 write SetHeight;
    property TerrainSet: TXTerrainSet read FD0 write SetTerrainSet;
    property TerrainData: TXTerrainData read FC8;
    property ParentSceneObject: TOSWBaseSceneObject read FDC write FDC;
    property WaterManager: TObject read FE0 write FE0;
    property RayCastPrecision: Single read FEC write FEC;
    property Borders: TXTerrainBorders read FE8 write FE8;
    { aliases used by the ported dependants }
    property FFieldC8: TXTerrainData read FC8;
    property FFieldCC: TXHeightField read FCC;
    property FFieldD4: Integer read FD4;
    property FFieldD8: Integer read FD8;
    property FFieldE8: TXTerrainBorders read FE8;
    property FieldE8: TXTerrainBorders read FE8;
    property FTerrainData: TXTerrainData read FC8;
    property FWidth: Integer read FD4;
    property FHeight: Integer read FD8;
  end;

implementation

uses
  OSWGeometry, XMath;

constructor TXTerrain.Create(AOwner: TComponent);
var
  L: TXShaderLOD;
begin
  inherited Create(AOwner);
  VisibilityCulling := vcNone;                         // 0x4CC3C0 with 1
  ObjectStyle := [osDirectDraw, TOSWObjectStyle(3)];   // byte 9 at 0x80CED4
  Position.Sub_00890CD0(Sub_004A2224(0, 0, 0));
  FCC := TXHeightField.Create(Self);
  Sub_004C9E8C(FCC);                                   // slot 29 AddChild
  FC8 := TXTerrainData.Create;
  FCC.Data := FC8;
  FD0 := nil;
  FD4 := 0;
  FD8 := 0;
  FEC := 0.1;                                          // 0x3DCCCCCD
  FE4 := TXShaderLODList.Create;
  L := FE4.Sub_00546B28;
  L.ShaderID := -1;
  L.ShaderIDIM := -2;
  L.MatDisableInIMMode := True;
  L.NoRenderInIMMode := False;
  L.Sub_00546540(0);
  L.Sub_00546568(60);
  L.Sub_00546590(0);
  L.Sub_005465B8(25);
  FE4.Sub_00546C34;
end;

destructor TXTerrain.Destroy;
begin
  FE4.Free;
  FC8.Free;
  inherited Destroy;
end;

function TXTerrain.Sub_004C99EC: Boolean;
begin
  Result := Sub_0080CF1C;
end;

function TXTerrain.Sub_0080CF1C: Boolean;
begin
  Result := False;
end;

procedure TXTerrain.Sub_0080CED8;
begin
  Position.Sub_00890CD0(Sub_004A2224(0, 0, 0));
  Sub_0080CF5C(0, 0);
  SetTerrainSet(nil);
  Sub_0080CFE4(0);
end;

procedure TXTerrain.Sub_0080CF5C(AWidth, AHeight: Integer);
begin
  FD4 := AWidth;
  FD8 := AHeight;
  FC8.Sub_0082F4D0(AWidth, AHeight);
  FE8.Sub_00779344(Max(FD4, FD8), FE8.SamplingStep);
end;

procedure TXTerrain.SetWidth(Value: Integer);
begin
  Sub_0080CF5C(Value, FD8);
end;

procedure TXTerrain.SetHeight(Value: Integer);
begin
  Sub_0080CF5C(FD4, Value);
end;

procedure TXTerrain.SetTerrainSet(Value: TXTerrainSet);
begin
  if Value <> nil then
  begin
    FD0 := Value;
    FCC.TerrainSet := Value;
  end;
end;

procedure TXTerrain.Sub_0080CFE4(Value: Byte);
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_0082F260(Value);
    FE8.Sub_00779370(Value);
    FCC.Sub_004CB85C;
  end;
end;

procedure TXTerrain.Sub_0080D024;
var
  X, Y: Integer;
  Cell: TCell;
begin
  for X := 0 to FD4 - 1 do
    for Y := 0 to FD8 - 1 do
    begin
      Cell := FC8.Sub_0082ED00(X, Y);
      Cell.Changed := True;
      FC8.Sub_0082ED4C(X, Y, Cell);
    end;
  for X := 0 to FD4 - 1 do
    for Y := 0 to FD8 - 1 do
    begin
      Sub_0080D0E0(X, Y);
      Sub_0080D62C(X, Y);
    end;
  FE8.Sub_0077B6E4;
  FE8.Sub_0077AA2C;
end;

procedure TXTerrain.Sub_0080D0E0(X, Y: Integer);
begin
  // PORT: body pending — 0x80D0E0 (1127 bytes): picks the cliff pattern name of a cell (corner levels A/B/C, split
  // cells) and writes it with Sub_0080DDD8; the recovered carrier is not reliable, port from the disassembly
end;

procedure TXTerrain.Sub_0080D62C(X, Y: Integer);
begin
  // PORT: body pending — 0x80D62C (1790 bytes): rebuilds the cliff proxy and the water proxy of a dirty cell
  // (XCliff, XCliffLibrary, XWater); also 0x80D584 / 0x80DD30 (flat pattern tests)
end;

procedure TXTerrain.Sub_0080DDD8(X, Y: Integer; const AName: AnsiString);
begin
  // PORT: body pending — 0x80DDD8 (968 bytes): writes a cell's cliff pattern (XCliff, XCliffLibrary, XWater)
end;

function TXTerrain.Sub_0080E1A4(X, Y: Cardinal): ShortInt;
var
  Cell: TCell;
begin
  if Sub_0050FBA0(X, 0, FD4 * 2 - 1) and Sub_0050FBA0(Y, 0, FD8 * 2 - 1) then
  begin
    Cell := FC8.Sub_0082ED00(X shr 1, Y shr 1);
    Result := Cell.Heights[X and 1, Y and 1];
  end
  else
    Result := 0;
end;

function TXTerrain.Sub_0080E208(X, Y: Cardinal): Boolean;
var
  Cell: TCell;
begin
  { the native tests Y against the width as well (0x80E22E) }
  if Sub_0050FBA0(X, 0, FD4 * 2 - 1) and Sub_0050FBA0(Y, 0, FD4 * 2 - 1) then
  begin
    Cell := FC8.Sub_0082ED00(X shr 1, Y shr 1);
    Result := Cell.Occupied[X and 1, Y and 1];
  end
  else
    Result := False;
end;

function TXTerrain.Sub_0080E26C(X, Y: Integer; Flag: PByte; R: Pointer): Boolean;
begin
  // PORT: body pending — 0x80E26C (2186 bytes): ramp test of a corner node; port from the disassembly
  if Flag <> nil then Flag^ := 0;
  Result := False;
end;

function TXTerrain.Sub_0080EAF8(X, Y: Integer): Boolean;
begin
  // PORT: body missing — 0x80EAF8 (311 bytes) is absent from the recovery
  Result := False;
end;

procedure TXTerrain.Sub_0080EC30(X, Y: Integer);
begin
  // PORT: body pending — 0x80EC30 (536 bytes): clears the occupied corners around a node (uses 0x80E26C / 0x80EAF8)
end;

procedure TXTerrain.Sub_0080EE48(B1, B2: Byte; X, Y: Single; const C: TVector; B3, B4: Byte; P: Single);
begin
  // PORT: verify — 0x80EE48 (183 bytes): paints the borders, then the terrain data at the node of (X, Y), then
  // refreshes the height field; the argument order of TXTerrainData.Sub_0083171C is taken from the recovery
  FE8.Sub_007793EC(B1, B2, X, Y, C, B3, B4, P);
  FC8.Sub_0083171C(Sub_004A6AA0(2 * X + FD4), Sub_004A6AA0(-Y * 2 + FD8), B3, B4 <> 0, B1, C, B2 <> 0, P);
  FCC.Sub_004CB85C;
end;

procedure TXTerrain.Sub_0080EF04(const Settings; Reproduce: Boolean; X, Y: Single);
begin
  // PORT: body pending — 0x80EF04 (1437 bytes): terrain paint (tile / cliff / water / ramp); the recovered carrier
  // belongs to another routine, port from the disassembly
end;

procedure TXTerrain.Sub_0080F4A8(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);
var
  I, J, NX, NY: Integer;
  D: TXTerrainData;
  Cell: TCell;
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_0082F87C(X, Y, Round, Radius, Delta);
    for I := X - (Radius + 1) to X + (Radius + 1) do
      for J := Y - (Radius + 1) to Y + (Radius + 1) do
      begin
        D := FC8;
        if D.Sub_0082EB00(I, J) then
        begin
          NX := D.FWidth div 2 + I;
          NY := -J + D.FHeight div 2;
          Cell := D.Sub_0082ED00(NX, NY);
          Cell.Changed := True;
          D.Sub_0082ED4C(NX, NY, Cell);
          Sub_0080D62C(NX, NY);
        end;
      end;
    FCC.Sub_004CB85C;
    FE8.Sub_00779C48(X, Y, Round, Radius, Delta);
  end;
end;

procedure TXTerrain.Sub_0080F5DC(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);
var
  I, J, NX, NY: Integer;
  D: TXTerrainData;
  Cell: TCell;
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_0082F89C(X, Y, Round, Radius, Delta);
    for I := X - (Radius + 1) to X + (Radius + 1) do
      for J := Y - (Radius + 1) to Y + (Radius + 1) do
      begin
        D := FC8;
        if D.Sub_0082EB00(I, J) then
        begin
          NX := D.FWidth div 2 + I;
          NY := -J + D.FHeight div 2;
          Cell := D.Sub_0082ED00(NX, NY);
          Cell.Changed := True;
          D.Sub_0082ED4C(NX, NY, Cell);
          Sub_0080D62C(NX, NY);
        end;
      end;
    FCC.Sub_004CB85C;
    FE8.Sub_00779ED0(X, Y, Round, Radius, Delta);
  end;
end;

procedure TXTerrain.Sub_0080F710(X, Y: Integer; Round: Boolean; Radius: Byte; Reproduce: Boolean);
var
  I, J, NX, NY: Integer;
  D: TXTerrainData;
  Cell: TCell;
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_0082F8D0(X, Y, Round, Radius, Reproduce);
    for I := X - (Radius + 1) to X + (Radius + 1) do
      for J := Y - (Radius + 1) to Y + (Radius + 1) do
      begin
        D := FC8;
        if D.Sub_0082EB00(I, J) then
        begin
          NX := D.FWidth div 2 + I;
          NY := -J + D.FHeight div 2;
          Cell := D.Sub_0082ED00(NX, NY);
          Cell.Changed := True;
          D.Sub_0082ED4C(NX, NY, Cell);
          Sub_0080D62C(NX, NY);
        end;
      end;
    FCC.Sub_004CB85C;
    FE8.Sub_0077A158(X, Y, Round, Radius, Reproduce);
  end;
end;

procedure TXTerrain.Sub_0080F848(X, Y: Integer; Round: Boolean; Radius: Byte);
var
  I, J, NX, NY: Integer;
  D: TXTerrainData;
  Cell: TCell;
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_0082FD6C(X, Y, Round, Radius);
    for I := X - (Radius + 1) to X + (Radius + 1) do
      for J := Y - (Radius + 1) to Y + (Radius + 1) do
      begin
        D := FC8;
        if D.Sub_0082EB00(I, J) then
        begin
          NX := D.FWidth div 2 + I;
          NY := -J + D.FHeight div 2;
          Cell := D.Sub_0082ED00(NX, NY);
          Cell.Changed := True;
          D.Sub_0082ED4C(NX, NY, Cell);
          Sub_0080D62C(NX, NY);
        end;
      end;
    FCC.Sub_004CB85C;
    FE8.Sub_0077A3E8(X, Y, Round, Radius);
  end;
end;

procedure TXTerrain.Sub_0080F978(X, Y: Integer; Round: Boolean; Radius: Byte; Delta: Single);
var
  I, J, NX, NY: Integer;
  D: TXTerrainData;
  Cell: TCell;
begin
  if (FC8 <> nil) and (FCC <> nil) then
  begin
    FC8.Sub_008300D4(X, Y, Round, Radius, Delta);
    for I := X - (Radius + 1) to X + (Radius + 1) do
      for J := Y - (Radius + 1) to Y + (Radius + 1) do
      begin
        D := FC8;
        if D.Sub_0082EB00(I, J) then
        begin
          NX := D.FWidth div 2 + I;
          NY := -J + D.FHeight div 2;
          Cell := D.Sub_0082ED00(NX, NY);
          Cell.Changed := True;
          D.Sub_0082ED4C(NX, NY, Cell);
          Sub_0080D62C(NX, NY);
        end;
      end;
    FCC.Sub_004CB85C;
    FE8.Sub_0077A658(X, Y, Round, Radius, Delta);
  end;
end;

procedure TXTerrain.Sub_0080FAAC(Stream: TStream; Legacy: Boolean);
var
  Version: Integer;
begin
  if FC8 <> nil then
  begin
    Stream.Read(Version, 4);
    FC8.Sub_008302B0(Stream, Legacy);
    FD4 := FC8.FWidth;
    FD8 := FC8.FHeight;
    if Version > 0 then
      FE8.Sub_00789260(Stream, Legacy)
    else
      FE8.Sub_007790E4(False);
    Sub_0080D024;
  end;
end;

procedure TXTerrain.Sub_0080FB2C(Stream: TStream);
var
  Version: Integer;
begin
  if FC8 <> nil then
  begin
    Version := Ord(FE8.Enabled);
    Stream.Write(Version, 4);
    FC8.Sub_008305A0(Stream);
    if Version > 0 then
      FE8.Sub_00789330(Stream);
  end;
end;

procedure TXTerrain.Sub_0080FB80(AProxy: TObject);
begin
  // PORT: body pending — 0x80FB80 (193 bytes): attaches a cliff proxy to the parent scene object and its render pool
end;

procedure TXTerrain.Sub_0080FC44(AWater: TObject);
begin
  // PORT: body pending — 0x80FC44 (112 bytes): attaches a water proxy (XWater)
end;

function TXTerrain.Sub_0080FCB4(X, Z: Single): Single;
begin
  // PORT: body pending — 0x80FCB4 (806 bytes): height on the eight border grids (FE8 grids, TXTerrainDataLite
  // Sub_0059B8FC); port from the disassembly
  Result := 0;
end;

function TXTerrain.Sub_0080FFE0(X, Z: Single): Single;
var
  HW, HH, IX, IZ, GX, GZ, K1, K2, CX, CY: Integer;
  V1, V2, V3: TAffineVector;
  P: THmgPlane;
  HF: TXHeightField;
  Occ: Boolean;
  SX, SZ: Single;
  Cell: TCell;
begin
  Z := -Z;
  HW := FD4 div 2;
  HH := FD8 div 2;
  if (-HW > X) or (HW < X) or (-HH > Z) or (HH < Z) then
  begin
    Result := Sub_0080FCB4(X, Z);
    Exit;
  end;
  IX := Sub_004A6AA0(X);
  IZ := Sub_004A6AA0(Z);
  GX := IX + HW;
  GZ := Sub_004A6AA0(-Z) + HH;
  if IZ = Z then Dec(GZ);
  Sub_004A2188(V1, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ), IZ + 1);
  Sub_004A2188(V2, IX, FC8.Sub_0082EDCC(GX, GZ + 1), IZ);
  if (X - IX + 1) - (Z - IZ) > 1 then
    Sub_004A2188(V3, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ + 1), IZ)
  else
    Sub_004A2188(V3, IX, FC8.Sub_0082EDCC(GX, GZ), IZ + 1);
  K1 := Sub_004A6AA0(2 * X + FD4);
  K2 := Sub_004A6AA0(2 * Z + FD8);
  HF := FCC;
  Occ := HF.Sub_0081348C(K1, K2) or HF.Sub_0081348C(K1 - 2, K2) or HF.Sub_0081348C(K1 + 2, K2) or
    HF.Sub_0081348C(K1, K2 - 2) or HF.Sub_0081348C(K1, K2 + 2);
  if Occ then
  begin
    V1[1] := FCC.Sub_00817C30(GX + 1 - HW, GZ - HH);
    V2[1] := FCC.Sub_00817C30(GX - HW, GZ + 1 - HH);
    if (X - IX + 1) - (Z - IZ) > 1 then
      Sub_004A2188(V3, IX + 1, FCC.Sub_00817C30(GX + 1 - HW, GZ + 1 - HH), IZ)
    else
      Sub_004A2188(V3, IX, FCC.Sub_00817C30(GX - HW, GZ - HH), IZ + 1);
  end;
  P := Sub_004A5784(V1, V2, V3);
  Result := -(P[0] * X + P[2] * Z + P[3]) / P[1];
  if not Occ then
  begin
    SX := HW + X;
    SZ := HH + Z;
    GX := Sub_004A698C(SX);
    GZ := Sub_004A698C(SZ);
    if SZ - GZ > 0.5 then CY := 1 else CY := 0;
    if SX - GX > 0.5 then CX := 1 else CX := 0;
    Cell := FC8.Sub_0082ED00(GX, GZ);
    Result := Cell.Heights[CX, CY] + Result;
  end;
end;

function TXTerrain.Sub_00810498(X, Z: Single): Single;
var
  IX, IZ, GX, GZ, K1, K2, CX, CY: Integer;
  V1, V2, V3: TAffineVector;
  P: THmgPlane;
  D: TXTerrainData;
  HF: TXHeightField;
  Occ: Boolean;
  SX, SZ: Single;
  Cell: TCell;
begin
  Z := -Z;
  if (-FD4 * 0.5 > X) or (FD4 * 0.5 < X) or (-FD8 * 0.5 > Z) or (FD8 * 0.5 < Z) then
  begin
    Result := Sub_0080FCB4(X, Z);
    Exit;
  end;
  IX := Sub_004A6AA0(X);
  IZ := Sub_004A6AA0(Z);
  GX := FD4 div 2 + IX;
  GZ := Sub_004A6AA0(-Z) + FD8 div 2;
  D := FC8;
  Sub_004A2188(V1, IX + 1, D.Sub_0082EDCC(GX + 1, GZ), IZ + 1);
  Sub_004A2188(V2, IX, D.Sub_0082EDCC(GX, GZ + 1), IZ);
  if (Z - IZ) < (X - IX) then
    Sub_004A2188(V3, IX + 1, D.Sub_0082EDCC(GX + 1, GZ + 1), IZ)
  else
    Sub_004A2188(V3, IX, D.Sub_0082EDCC(GX, GZ), IZ + 1);
  K1 := Sub_004A6AA0(2 * X + FD4);
  K2 := Sub_004A6AA0(2 * Z + FD8);
  HF := FCC;
  Occ := HF.Sub_0081348C(K1, K2) or HF.Sub_0081348C(K1 - 2, K2) or HF.Sub_0081348C(K1 + 2, K2) or
    HF.Sub_0081348C(K1, K2 - 2) or HF.Sub_0081348C(K1, K2 + 2);
  if Occ then
  begin
    V1[1] := FCC.Sub_00817C30(GX + 1 - FD4 div 2, GZ - FD8 div 2);
    V2[1] := FCC.Sub_00817C30(GX - FD4 div 2, GZ + 1 - FD8 div 2);
    if (Z - IZ) < (X - IX) then
      V3[1] := FCC.Sub_00817C30(GX + 1 - FD4 div 2, GZ + 1 - FD8 div 2)
    else
      V3[1] := FCC.Sub_00817C30(GX - FD4 div 2, GZ - FD8 div 2);
  end;
  P := Sub_004A5784(V1, V2, V3);
  Result := -(P[0] * X + P[2] * Z + P[3]) / P[1];
  if not Occ then
  begin
    SX := FD4 div 2 + X;
    SZ := FD8 div 2 + Z;
    GX := Sub_004A698C(SX);
    GZ := Sub_004A698C(SZ);
    if SZ - GZ > 0.5 then CY := 1 else CY := 0;
    if SX - GX > 0.5 then CX := 1 else CX := 0;
    Cell := FC8.Sub_0082ED00(GX, GZ);
    Result := Cell.Heights[CX, CY] + Result;
  end;
end;

procedure TXTerrain.Sub_0081096C(var MinH, MaxH: Single; const Box: array of TAffineVector);
var
  MinX, MaxX, MinZ, MaxZ, X, Z, A, B: Integer;
begin
  // PORT: verify — 0x81096C (516 bytes) translated from the recovery; Box is the four corners (native: a pointer to
  // 4 x TAffineVector), FC8.FBlockSize the block size
  MaxX := -MaxInt;
  MaxZ := -MaxInt;
  MinX := MaxInt;
  MinZ := MaxInt;
  for X := 0 to 3 do
  begin
    if MinX > Sub_004A6AA0(Box[X][0] / FC8.FBlockSize) then MinX := Sub_004A6AA0(Box[X][0] / FC8.FBlockSize);
    if Sub_004A6AA0(Box[X][2] / FC8.FBlockSize) < MinZ then MinZ := Sub_004A6AA0(Box[X][2] / FC8.FBlockSize);
    if Sub_004A6A6C(Box[X][0] / FC8.FBlockSize) > MaxX then MaxX := Sub_004A6A6C(Box[X][0] / FC8.FBlockSize);
    if Sub_004A6A6C(Box[X][2] / FC8.FBlockSize) > MaxZ then MaxZ := Sub_004A6A6C(Box[X][2] / FC8.FBlockSize);
  end;
  MinH := 3.4E38;
  MaxH := -3.4E38;
  for X := MinX to MaxX do
    for Z := MinZ to MaxZ do
    begin
      A := FD4 div 2 div FC8.FBlockSize + X;
      B := FD8 div 2 div FC8.FBlockSize - Z;
      if FC8.Sub_0082EE7C(A, B) < MinH then MinH := FC8.Sub_0082EE7C(A, B);
      if FC8.Sub_0082EEE4(A, B) > MaxH then MaxH := FC8.Sub_0082EEE4(A, B);
    end;
end;

function TXTerrain.Sub_004CA8F4(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  Result := Sub_00810B70(RayStart, RayVector, IntersectPoint, IntersectNormal);
end;

function TXTerrain.Sub_00810B70(const RayStart, RayVector: TVector; IntersectPoint: PVector;
  IntersectNormal: PVector): Boolean;
begin
  // PORT: body pending — 0x810B70 (1555 bytes): ray march against Sub_0080FFE0 with bisection down to
  // RayCastPrecision, clipped to the map plus borders; port from the disassembly
  Result := False;
end;

function TXTerrain.Sub_0081118C(X, Z: Single): Single;
var
  IX, IZ: Integer;
  Cell: TCell;
begin
  SetRoundMode(rmNearest);                             // 0x43A3F0 with 0
  IX := Sub_004A6A5C(X) + FD4 div 2;
  IZ := Sub_004A6A5C(Z) + FD8 div 2;
  if FCC.Sub_0081348C(IX * 2, IZ * 2) then
  begin
    Cell := FC8.Sub_0082ED00(IX, FD8 - IZ);
    Result := Sub_0082E10C(Cell) + FC8.Sub_0082EDCC(IX, IZ) + 0.5;
  end
  else
  begin
    Cell := FC8.Sub_0082ED00(IX, FD8 - IZ);
    Result := Cell.Heights[0, 0] + FC8.Sub_0082EDCC(IX, IZ);
  end;
end;

function TXTerrain.Sub_00811284(X, Z: Single): TAffineVector;
var
  IX, IZ, GX, GZ: Integer;
  A, B, C, D1, D2: TAffineVector;
begin
  Z := -Z;
  IX := Sub_004A6AA0(X);
  IZ := Sub_004A6AA0(Z);
  GX := FD4 div 2 + IX;
  GZ := Sub_004A6AA0(-Z) + FD8 div 2;
  if IZ = Z then Dec(GZ);
  Sub_004A2188(A, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ), IZ + 1);
  Sub_004A2188(B, IX, FC8.Sub_0082EDCC(GX, GZ + 1), IZ);
  if (X - IX + 1) - (Z - IZ) > 1 then
    Sub_004A2188(C, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ + 1), IZ)
  else
    Sub_004A2188(C, IX, FC8.Sub_0082EDCC(GX, GZ), IZ + 1);
  Sub_004A2504(C, B, D1);
  Sub_004A2504(C, A, D2);
  Sub_004A2A60(D2, D1, Result);
  if Result[1] < 0 then
    Sub_004A359C(Result);
end;

procedure TXTerrain.Sub_00811468(var rci: TRenderContextInfo);
begin
  // PORT: body pending — 0x811468 (77 bytes): renders the height field with its own matrix (glPushMatrix,
  // glMultMatrixf, TXHeightField.Sub_00815A78, glPopMatrix)
end;

procedure TXTerrain.Sub_008114B8(const P: TAffineVector; var A, B, C: TAffineVector);
begin
  // PORT: body pending — 0x8114B8 (1211 bytes): triangle of the border grids under P
end;

procedure TXTerrain.Sub_0081197C(const P1: TAffineVector; var P2, A1, A2: TAffineVector);
begin
  // PORT: body pending — 0x81197C (1260 bytes): triangle under P1 (height field overlay aware; uses 0x8114B8)
end;

function TXTerrain.Sub_00811E70(X, Y, Step: Single): Single;
begin
  Result := FC8.Sub_008328C0(Sub_004A6AA0(X) + FD4 div 2, Sub_004A6AA0(-Y) + FD8 div 2, Sub_004A6A5C(Step));
end;

function TXTerrain.Sub_00811ED4(X, Y, Step: Single): Single;
begin
  Result := FC8.Sub_00832A2C(Sub_004A6AA0(X) + FD4 div 2, Sub_004A6AA0(-Y) + FD8 div 2, Sub_004A6A5C(Step));
end;

function TXTerrain.Sub_00811F38(X, Y, Z, Offset: Single): Single;
begin
  Result := Sub_00810498(X, -Z) + Offset;
end;

function TXTerrain.Sub_00811F68(X, Y, Z, Offset: Single): Single;
begin
  // PORT: body pending — 0x811F68 (382 bytes): highest water level at (X, Z) from the cliff water proxies
  // (XCliff.GetWaterOffset) and the water fields (XWaterField, XSpacePartition.Sub_0082229C), compared with the
  // terrain height; port from the disassembly
  Result := Sub_00811F38(X, Y, Z, Offset);
end;

function TXTerrain.Sub_008120E8(X, Y, Z, Offset: Single): Single;
begin
  // PORT: body pending — 0x8120E8 (392 bytes): as 0x811F68 (third height probe of TXGameObject.Sub_007CA724)
  Result := Sub_00811F38(X, Y, Z, Offset);
end;

end.
