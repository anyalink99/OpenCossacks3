unit XTerrain;
{$I oc3.inc}

{ TXTerrain: the map terrain object of the native unit XTerrain (0x80CD9C..0x8122A7).
  VMT 0x80CB8C, instance size 0xF0, parent TOSWDummyCube (0x8739A4). Overridden slots: 11 Create (0x80CD9C), 18 Blended (0x80CF1C),
  25 RayCastIntersect (0x810B70). Published: HeightField, Width, Height, TerrainSet, TerrainData, ParentSceneObject,
  WaterManager, RayCastPrecision.
  The height queries (0x80FFE0, 0x810498, 0x81118C, 0x811284, 0x811F38) feed the game-object simulation: they are
  translated from the disassembly with the original Single types and evaluation order. }

interface

uses
  Classes, SysUtils, Math, OSWVectorTypes, OSWMisc, OSWTexture, OSWScene, OSWObjects, XShaderLOD, XTerrainData,
  XHeightField, XTerrainBorders, XTile, XWater;

type
  { the paint settings of 0x80EF04 (the script routine 0x6B3158 fills Field0..FieldA); Field8 is written back
    when the paint only samples the level }
  TMapTerrainPaint = packed record
    Field0: SmallInt;                    { 00 tile (-1 none) }
    Field2: SmallInt;                    { 02 cliff set / level value (-1 none) }
    Field4: SmallInt;                    { 04 water level (-1 none) }
    Field6: Boolean;                     { 06 ramp }
    Field7: Byte;                        { 07 cliff apply (level step index) }
    Field8: ShortInt;                    { 08 level }
    Field9: Byte;                        { 09 size (radius) }
    FieldA: Boolean;                     { 0A round }
    FieldB: Byte;                        { 0B }
    FieldC: Single;                      { 0C slope limits of the tile painter }
    Field10: Single;                     { 10 }
  end;

  TXTerrain = class(TOSWDummyCube)
  public
    FC8: TXTerrainData;                  { C8 TerrainData }
    FCC: TXHeightField;                  { CC HeightField }
    FD0: TXTerrainSet;                   { D0 TerrainSet }
    FD4: Integer;                        { D4 Width }
    FD8: Integer;                        { D8 Height }
    FDC: TOSWBaseSceneObject;            { DC ParentSceneObject (the space partition) }
    FE0: TXWaterManager;                 { E0 WaterManager }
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
    procedure Sub_0080EF04(var Settings: TMapTerrainPaint; Reproduce: Boolean; X, Y: Single);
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
  published
    property HeightField: TXHeightField read FCC;
    property Width: Integer read FD4 write SetWidth;
    property Height: Integer read FD8 write SetHeight;
    property TerrainSet: TXTerrainSet read FD0 write SetTerrainSet;
    property TerrainData: TXTerrainData read FC8;
    property ParentSceneObject: TOSWBaseSceneObject read FDC write FDC;
    property WaterManager: TXWaterManager read FE0 write FE0;
    property RayCastPrecision: Single read FEC write FEC;
  end;

implementation

uses
  D7Math, D7Compare, OSWGeometry, XMath, OSWOpenGL, OSWPersistentClasses, OSWVectorFileObjects, XCliff, XWaterField,
  XSpacePartition, XRenderPool, XTerrainDataLite, XMap, XProject;

{ 0x80D584: a plain pattern (no H/L split) whose length byte and first three letters are equal (the native compares
  S[0], the length byte, with S[1]) }
function Sub_0080D584(const S: ShortString): Boolean;
var
  T: ShortString;
begin
  T := S;
  Result := (not Sub_0084EC9C(AnsiString(T))) and ((T[1] = T[0]) and (T[1] = T[2]) and (T[2] = T[3]));
end;

{ 0x80DD30: a plain pattern whose four letters are equal }
function Sub_0080DD30(const S: ShortString): Boolean;
var
  T: ShortString;
begin
  T := S;
  Result := (not Sub_0084EC9C(AnsiString(T))) and ((T[2] = T[1]) and (T[2] = T[3]) and (T[3] = T[4]));
end;

type
  TRampRange = array[0..3] of Integer;                 { first/last X, first/last Y of the ramp (0x80E26C) }
  PRampRange = ^TRampRange;

const
  { 0x8FA718 (XTerrainData's level steps, read through the slot 0x8FBB24) }
  cXTerrainLevelSteps: array[0..4] of ShortInt = (-2, -1, 0, 1, 2);

type
  PXTerrainBorderBrushRef = ^TXTerrainBorderBrushRef;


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
var
  D: TXTerrainData;
  A, B: TPoint;
  CA, CB, C: TCell;
  Text: ShortString;
  I, J, N: Integer;
  SY, SMax: Single;
begin
  if FC8 = nil then Exit;
  if not Sub_0050FBA0(X, 0, FD4 - 1) then Exit;
  SY := Y;
  SMax := FD8 - 1;
  if not Sub_004A6B30(SY, 0, SMax) then Exit;
  D := FC8;
  if D.Sub_00831FD8(X, Y, A, B) then
  begin
    CA := D.Sub_0082ED00(A.X, A.Y);
    CB := D.Sub_0082ED00(B.X, B.Y);
    if Sub_0082E0B0(CA) and Sub_0082E0B0(CB) then Exit;
    Sub_0082E078(CA);
    Sub_0082E078(CB);
    Text := Sub_0050DCCC(Sub_0050FDA8(CA.Heights[0, 0], CA.Heights[0, 1], CA.Heights[1, 0], CA.Heights[1, 1]),
      Sub_0050FDA8(CB.Heights[0, 0], CB.Heights[0, 1], CB.Heights[1, 0], CB.Heights[1, 1]),
      TMatrix2B(CA.Occupied));
    if Text = '' then
    begin
      Text := Sub_0084ECE0(TXCliffLevels(CA.Heights));
      Sub_0080DDD8(A.X, A.Y, AnsiString(Text));
      Text := Sub_0084ECE0(TXCliffLevels(CB.Heights));
      Sub_0080DDD8(B.X, B.Y, AnsiString(Text));
    end
    else
    begin
      Sub_0080DDD8(A.X, A.Y, AnsiString(Text) + '0');
      Sub_0080DDD8(B.X, B.Y, AnsiString(Text) + '1');
    end;
  end
  else
  begin
    C := D.Sub_0082ED00(X, Y);
    if C.Changed then
    begin
      Sub_0082E078(C);
      Text := '';
      for I := 0 to 1 do
        for J := 0 to 1 do
          case Byte(C.Heights[J, I]) of
            0: Text := AnsiString(Text) + 'A';
            1: Text := AnsiString(Text) + 'B';
            2: Text := AnsiString(Text) + 'C';
          end;
      N := Ord(Sub_0050FC1C(Byte(C.Occupied[0, 0]))) + Ord(Sub_0050FC1C(Byte(C.Occupied[0, 1]))) +
        Ord(Sub_0050FC1C(Byte(C.Occupied[1, 0]))) + Ord(Sub_0050FC1C(Byte(C.Occupied[1, 1])));
      if N = 4 then Text := '';
      Sub_0080DDD8(X, Y, AnsiString(Text));
    end;
  end;
end;

procedure TXTerrain.Sub_0080D62C(X, Y: Integer);
var
  D: TXTerrainData;
  C38, C25: TCell;
  Name: AnsiString;
  S: ShortString;
  H: TVector;
  Blk: TXCliffBlock;
  M: TOSWBaseSceneObject;
begin
  if FC8 = nil then Exit;
  if not Sub_0050FBA0(X, 0, FD4 - 1) then Exit;
  if not Sub_0050FBA0(Y, 0, FD8 - 1) then Exit;
  if FC8.Sub_0082F1C8(X, Y) = nil then Exit;
  if FC8.Sub_0082F1C8(X, Y).MasterObject = nil then Exit;
  C38 := FC8.Sub_0082ED00(X, Y);
  if not C38.Changed then Exit;
  if FC8.Sub_0082F214(X, Y) <> nil then
  begin
    FDC.Sub_004CBC20(FC8.Sub_0082F214(X, Y), False);
    FC8.Sub_0082F214(X, Y).Free;
    FC8.Sub_0082F238(X, Y, nil);
  end;
  Blk := TXCliffBlock(FC8.Sub_0082F1C8(X, Y).MasterObject);
  Dec(Blk.FCountOfClients);
  if TXCliffBlock(FC8.Sub_0082F1C8(X, Y).MasterObject).FCountOfClients < 1 then
    { PORT: the native passes a byte of a cell record that is not read yet at this point (stack garbage) as the
      block set index; the cell's own sub-cell material is used here. The block set routine it then calls
      (0x850668) is an empty method, so only the lazy loading of that set can differ. }
    FD0.Sub_0082E360(C38.Value);
  Name := TXCliffBlock(FC8.Sub_0082F1C8(X, Y).MasterObject).FIDString;
  FDC.Sub_004CBC20(FC8.Sub_0082F1C8(X, Y), False);
  FC8.Sub_0082F1C8(X, Y).Free;
  FC8.Sub_0082F1EC(X, Y, nil);
  C25 := FC8.Sub_0082ED00(X, Y);
  C25.Changed := False;
  FC8.Sub_0082ED4C(X, Y, C25);
  S := Name;
  if not Sub_0080D584(S) then
  begin
    FC8.Sub_0082F1EC(X, Y, TXCliffProxy.Create(FDC));
    D := FC8;
    Sub_004A225C(H, D.Sub_0082EDCC(X, D.FHeight - Y), D.Sub_0082EDCC(X + 1, D.FHeight - Y),
      D.Sub_0082EDCC(X, D.FHeight - (Y + 1)), D.Sub_0082EDCC(X + 1, D.FHeight - (Y + 1)));
    M := TXCliffBlockSet(FD0.Sub_0082E360(FC8.Sub_00830818(X, Y))).Sub_008505D0(Name, C25.Variant, H);
    FC8.Sub_0082F1C8(X, Y).MasterObject := M;
    if C25.ThresholdLow > -1 then
    begin
      FC8.Sub_0082F238(X, Y, TXWaterProxy.Create(FDC));
      TXWaterProxy(FC8.Sub_0082F214(X, Y)).FTerrain := Self;
      FC8.Sub_0082F214(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - FD4 * 0.5, C25.ThresholdHigh,
        Y - FD8 * 0.5, 0));
      Sub_0080FC44(FC8.Sub_0082F214(X, Y));
    end;
    if Sub_0084EC9C(Name) then
    begin
      if FC8.Sub_0082F1C8(X, Y) <> nil then
        FC8.Sub_0082F1C8(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - FD4 * 0.5,
          Sub_0082E10C(FC8.Sub_0082ED00(X, Y)), Y - FD8 * 0.5, 0));
    end
    else if FC8.Sub_0082F1C8(X, Y) <> nil then
      FC8.Sub_0082F1C8(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - FD4 * 0.5,
        Sub_0082E0C4(FC8.Sub_0082ED00(X, Y)), Y - FD8 * 0.5, 0));
    Sub_0080FB80(FC8.Sub_0082F1C8(X, Y));
  end
  else
  begin
    D := FC8;
    Sub_004A225C(H, D.Sub_0082EDCC(X, D.FHeight - Y), D.Sub_0082EDCC(X + 1, D.FHeight - Y),
      D.Sub_0082EDCC(X, D.FHeight - (Y + 1)), D.Sub_0082EDCC(X + 1, D.FHeight - (Y + 1)));
    if C25.ThresholdLow > -1 then
    begin
      FC8.Sub_0082F238(X, Y, TXWaterProxy.Create(FDC));
      TXWaterProxy(FC8.Sub_0082F214(X, Y)).FTerrain := Self;
      if FC8.Sub_0082F214(X, Y) <> nil then
        FC8.Sub_0082F214(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - FD4 * 0.5, C25.ThresholdHigh,
          Y - FD8 * 0.5, 0));
      Sub_0080FC44(FC8.Sub_0082F214(X, Y));
    end;
  end;
end;

procedure TXTerrain.Sub_0080DDD8(X, Y: Integer; const AName: AnsiString);
var
  D: TXTerrainData;
  C38, C25: TCell;
  S: ShortString;
  H: TVector;
  M: TOSWBaseSceneObject;
begin
  if (X < 0) or (X >= FD4) or (Y < 0) or (Y >= FD8) then Exit;
  D := FC8;
  C38 := D.Sub_0082ED00(X, Y);
  if not C38.Changed then
    if not Sub_0084EC9C(AName) then Exit;
  C25 := D.Sub_0082ED00(X, Y);
  C25.Changed := False;
  D.Sub_0082ED4C(X, Y, C25);
  if D.Sub_0082F1C8(X, Y) <> nil then
  begin
    FDC.Sub_004CBC20(D.Sub_0082F1C8(X, Y), False);
    D.Sub_0082F1C8(X, Y).Free;
    D.Sub_0082F1EC(X, Y, nil);
  end;
  if D.Sub_0082F214(X, Y) <> nil then
  begin
    FDC.Sub_004CBC20(D.Sub_0082F214(X, Y), False);
    D.Sub_0082F214(X, Y).Free;
    D.Sub_0082F238(X, Y, nil);
  end;
  S := AName;
  if not Sub_0080DD30(S) then
  begin
    Sub_004A225C(H, D.Sub_0082EDCC(X, D.FHeight - Y), D.Sub_0082EDCC(X + 1, D.FHeight - Y),
      D.Sub_0082EDCC(X, D.FHeight - (Y + 1)), D.Sub_0082EDCC(X + 1, D.FHeight - (Y + 1)));
    D.Sub_0082F1EC(X, Y, TXCliffProxy.Create(FDC));
    M := TXCliffBlockSet(FD0.Sub_0082E360(D.Sub_00830818(X, Y))).Sub_008505D0(AName, C25.Variant, H);
    D.Sub_0082F1C8(X, Y).MasterObject := M;
    D.Sub_0082F1C8(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - D.FWidth * 0.5,
      Sub_0082E10C(D.Sub_0082ED00(X, Y)), Y - D.FHeight * 0.5, 0));
    Sub_0080FB80(D.Sub_0082F1C8(X, Y));
  end;
  if C25.ThresholdLow > -1 then
  begin
    D.Sub_0082F238(X, Y, TXWaterProxy.Create(FDC));
    TXWaterProxy(D.Sub_0082F214(X, Y)).FTerrain := Self;
    D.Sub_0082F214(X, Y).Position.Sub_00890CD0(Sub_004A21E8(X - D.FWidth * 0.5, C25.ThresholdHigh,
      Y - D.FHeight * 0.5, 0));
    Sub_0080FC44(D.Sub_0082F214(X, Y));
  end;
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
var
  A1, A2, B1, B2, E1, E2, F1, F2, I, J, NX, NY: Integer;
  Lo, Hi: Boolean;
  D, L, Lv: ShortInt;
  BX, BY, NBX, NBY: Byte;
  CX, CY: Cardinal;
  C: TCell;
begin
  Result := False;
  if Flag <> nil then Flag^ := 0;
  if not Sub_0050FBA0(X, 0, FD4 * 2 - 1) then Exit;
  if not Sub_0050FBA0(Y, 0, FD8 * 2 - 1) then Exit;
  if not Sub_0080E208(X, Y) then Exit;
  Result := False;
  Sub_0082DFF4(X, 0, A1, A2);
  Sub_0082DFF4(Y, 0, B1, B2);
  if not Result then
  begin
    Lo := True;
    Hi := True;
    if A1 = 0 then begin A1 := -2; A2 := 0; end else begin A1 := 0; A2 := 2; end;
    if B1 = 0 then begin B1 := -2; B2 := 0; end else begin B1 := 0; B2 := 2; end;
    D := ShortInt(Byte(Sub_0080E1A4(X, Y)) - Byte(FC8.Sub_0083068C(X, Y)));
    L := FC8.Sub_0083068C(X, Y);
    for I := A1 to A2 do
      for J := B1 to B2 do
        if (I <> 0) or (J <> 0) then
        begin
          NX := I * 2 + X;
          NY := J * 2 + Y;
          Lo := Lo and (Sub_0080E1A4(NX, NY) = L + D - 1) and Sub_0080E208(NX, NY);
          Hi := Hi and (Sub_0080E1A4(NX, NY) = L + D + 1) and Sub_0080E208(NX, NY);
        end;
    E1 := A1;
    E2 := A2;
    F1 := B1;
    F2 := B2;
    if E1 = 0 then E1 := -1;
    if E2 = 0 then E2 := 1;
    if F1 = 0 then F1 := -1;
    if F2 = 0 then F2 := 1;
    for I := E1 to E2 do
      for J := F1 to F2 do
        if not (Sub_0050FBA0(I, A1, A2) and Sub_0050FBA0(J, B1, B2)) then
          if (Sub_004A6AF8(I) = Sub_0050DBB8(E1, E2)) xor (Sub_004A6AF8(J) = Sub_0050DBB8(F1, F2)) then
          begin
            NX := I * 2 + X;
            NY := J * 2 + Y;
            if (I <> 0) and (J <> 0) then
            begin
              Lo := Lo and (Sub_0080E1A4(NX, NY) = L + D - 1);
              Hi := Hi and (Sub_0080E1A4(NX, NY) = L + D + 1);
            end
            else
            begin
              Lo := Lo and (Sub_0080E1A4(NX, NY) <= L + D);
              Hi := Hi and (Sub_0080E1A4(NX, NY) >= L + D);
            end;
          end;
    Result := Result or Lo or Hi;
    if Lo and (Flag <> nil) and (R <> nil) then
    begin
      Flag^ := 2;
      if E1 = -1 then
      begin
        PRampRange(R)^[0] := -1;
        PRampRange(R)^[1] := 4;
      end
      else
      begin
        PRampRange(R)^[0] := -4;
        PRampRange(R)^[1] := 1;
      end;
      if F1 = -1 then
      begin
        PRampRange(R)^[2] := -1;
        PRampRange(R)^[3] := 4;
      end
      else
      begin
        PRampRange(R)^[2] := -4;
        PRampRange(R)^[3] := 1;
      end;
    end;
  end;
  if not Result then
  begin
    CY := Cardinal(Y) shr 1;
    CX := Cardinal(X) shr 1;
    if (Sub_0082E170(FC8.Sub_0082ED00(CX, CY), 1) = 2) or (Sub_0082E170(FC8.Sub_0082ED00(CX, CY), 0) = 2) then
      if Sub_0080E208(X, Y) then
      begin
        Lo := True;
        BX := X and 1;
        BY := Y and 1;
        C := FC8.Sub_0082ED00(CX, CY);
        if C.Heights[Ord(Sub_0050FC28(BX)), Ord(Sub_0050FC28(BY))] = C.Heights[BX, BY] then Exit;
        if Lo then
          Lo := FC8.Sub_0082ED00(Cardinal(X) shr 1, Cardinal(Y) shr 1).Occupied[BX, BY];
        NBX := BX;
        NBY := BY;
        C := FC8.Sub_0082ED00(CX, CY);
        if C.Heights[Ord(Sub_0050FC28(BX)), BY] = C.Heights[BX, BY] then
          NBY := Ord(Sub_0050FC28(BY))
        else
          NBX := Ord(Sub_0050FC28(BX));
        Lv := Sub_0082E10C(FC8.Sub_0082ED00(CX, CY));
        for I := -1 to 1 do
          for J := 0 to 2 do
          begin
            NX := Sub_004A6AF8(Integer(NBX) - Integer(BX)) * (J * 2) + X;
            NY := Sub_004A6AF8(Integer(NBY) - Integer(BY)) * (J * 2) + Y;
            if Integer(NBX) - Integer(BX) = 0 then NX := NX + I * 2;
            if Integer(NBY) - Integer(BY) = 0 then NY := NY + I * 2;
            if J <> 0 then
            begin
              Lo := Lo and (Sub_0080E1A4(NX, NY) = Lv);
              if I = 0 then
                Lo := Lo and Sub_0080E208(NX, NY);
            end
            else if I <> 0 then
              Lo := Lo and (Sub_0080E1A4(NX, NY) = Lv + 1)
            else
              Lo := Lo and Sub_0080E208(NX, NY) and (Sub_0080E1A4(NX, NY) = Lv + 1);
          end;
        Result := Result or Lo;
        if Lo and (Flag <> nil) and (R <> nil) then
        begin
          Sub_0082DFF4(X, 0, A1, A2);
          Sub_0082DFF4(Y, 0, B1, B2);
          if Integer(NBX) - Integer(BX) = 0 then
          begin
            PRampRange(R)^[0] := A1;
            PRampRange(R)^[1] := A2;
            if Integer(NBY) - Integer(BY) < 0 then
            begin
              PRampRange(R)^[2] := -4;
              PRampRange(R)^[3] := -1;
            end
            else
            begin
              PRampRange(R)^[2] := 1;
              PRampRange(R)^[3] := 4;
            end;
          end
          else
          begin
            if Integer(NBX) - Integer(BX) < 0 then
            begin
              PRampRange(R)^[0] := -4;
              PRampRange(R)^[1] := -1;
            end
            else
            begin
              PRampRange(R)^[0] := 1;
              PRampRange(R)^[1] := 4;
            end;
            PRampRange(R)^[2] := B1;
            PRampRange(R)^[3] := B2;
          end;
          Flag^ := 1;
        end;
      end;
  end;
  if not Result then
    if Sub_0082E170(FC8.Sub_0082ED00(Cardinal(X) shr 1, Cardinal(Y) shr 1), 1) = 3 then
      Result := True;
end;

{ 0x80EAF8 is a nested routine of 0x80EC30 in the native (it reads Self from the parent frame) }
function TXTerrain.Sub_0080EAF8(X, Y: Integer): Boolean;
var
  DX, DY, I, J: Integer;
  F: Byte;
  R: TRampRange;
begin
  Result := True;
  if not Sub_0050FBA0(X, 0, FD4 * 2 - 1) then Exit;
  if not Sub_0050FBA0(Y, 0, FD8 * 2 - 1) then Exit;
  if not Sub_0080E208(X, Y) then Exit;
  Result := False;
  if X and 1 <> 0 then DX := -1 else DX := 1;
  if Y and 1 <> 0 then DY := -1 else DY := 1;
  for I := 0 to 1 do
    for J := 0 to 1 do
      if (I = 1) or (J = 1) then
        if Sub_0080E26C(X + I * DX, Y + J * DY, @F, @R) then
        begin
          Result := True;
          Exit;
        end;
  for I := 0 to 3 do
    for J := 0 to 3 do
      if (I = 3) or (J = 3) then
        if Sub_0080E26C(X + I * DX, Y + J * DY, @F, @R) then
        begin
          Result := True;
          Exit;
        end;
end;

procedure TXTerrain.Sub_0080EC30(X, Y: Integer);
var
  L: ShortInt;
  A1, A2, B1, B2, I, J: Integer;
  Found: Boolean;
  C: TCell;
begin
  if not Sub_0050FBA0(X, 0, FD4 * 2 - 1) then Exit;
  if not Sub_0050FBA0(Y, 0, FD8 * 2 - 1) then Exit;
  L := ShortInt(Byte(Sub_0080E1A4(X, Y)) - Byte(FC8.Sub_0083068C(X, Y)));
  Sub_0082DFF4(X, 0, A1, A2);
  Sub_0082DFF4(Y, 0, B1, B2);
  Found := False;
  if L = 1 then
  begin
    for I := X + A1 to X + A2 do
      for J := Y + B1 to Y + B2 do
        if Sub_0080E26C(I, J, nil, nil) then
        begin
          Found := True;
          Break;                                       { the native leaves the inner loop only }
        end;
  end
  else if L = 0 then
  begin
    for I := X + A1 to X + A2 do
      for J := Y + B1 to Y + B2 do
        if Sub_0080EAF8(I, J) then
        begin
          Found := True;
          Break;
        end;
  end;
  if Found then Exit;
  if not Sub_0080E208(X, Y) then Exit;
  for I := X + A1 to X + A2 do
    for J := Y + B1 to Y + B2 do
      if Sub_0050FBA0(I, 0, FD4 * 2 - 1) and Sub_0050FBA0(J, 0, FD8 * 2) then  { the native bound of Y has no -1 }
      begin
        C := FC8.Sub_0082ED00(Cardinal(I) shr 1, Cardinal(J) shr 1);
        C.Occupied[I and 1, J and 1] := False;
        C.Changed := True;
        FC8.Sub_0082ED4C(Cardinal(I) shr 1, Cardinal(J) shr 1, C);
      end;
end;

procedure TXTerrain.Sub_0080EE48(B1, B2: Byte; X, Y: Single; const C: TVector; B3, B4: Byte; P: Single);
begin
  { 0x80EE48: paints the borders, then the terrain data at the node of (X, Y), then refreshes the height field }
  FE8.Sub_007793EC(B1, B2, X, Y, C, B3, B4, P);
  FC8.Sub_0083171C(Sub_004A6AA0(2 * X + FD4), Sub_004A6AA0(-Y * 2 + FD8), B3, B4 <> 0, B1, C, B2 <> 0, P);
  FCC.Sub_004CB85C;
end;

procedure TXTerrain.Sub_0080EF04(var Settings: TMapTerrainPaint; Reproduce: Boolean; X, Y: Single);
var
  NX, NY, KX, KY, R, I, J: Integer;
  P: TXTerrainPaint;
  Res: Byte;
  C: TCell;
begin
  FillChar(P, SizeOf(P), 0);
  Res := 0;
  FE8.Sub_0077984C(PXTerrainBorderBrushRef(@Settings)^, Reproduce, X, Y);
  NX := Sub_004A6A5C(X) + FD4 div 2;
  NY := Sub_004A6A5C(-Y) + FD8 div 2;
  KX := Sub_004A6AA0(2 * X + FD4);
  KY := Sub_004A6AA0(-Y * 2 + FD8);
  if Reproduce then
  begin
    if Settings.Field6 then
    begin
      P.Kind := 3;
      P.X := KX;
      P.Y := KY;
      P.Pad19 := 1;
      P.Value := Settings.Field2;
      P.Radius := 1;
      P.Round := Settings.FieldA;
      P.SlopeX := Settings.FieldC;
      P.SlopeZ := Settings.Field10;
      FC8.Sub_00832264(P, Res);
      R := 5;
      for I := (NX - R) * 2 to (NX + R) * 2 do
        for J := (NY - R) * 2 to (NY + R) * 2 do
          Sub_0080EC30(I, J);
      for I := NX - R to NX + R do
        for J := NY - R to NY + R do
          Sub_0080D0E0(I, J);
      FCC.Sub_004CB85C;
    end;
    if (Settings.Field0 > -1) and not Settings.Field6 then
    begin
      P.Kind := 0;
      P.X := KX;
      P.Y := KY;
      P.Height := Settings.Field0;
      P.Radius := Settings.Field9;
      P.Round := Settings.FieldA;
      P.SlopeX := Settings.FieldC;
      P.SlopeZ := Settings.Field10;
      FC8.Sub_00831AC8(P, Res);
      FCC.Sub_004CB85C;
    end;
    if (Settings.Field2 > -1) and (Settings.Field4 < 0) and not Settings.Field6 then
    begin
      P.Kind := 1;
      P.X := KX;
      P.Y := KY;
      P.Value := Settings.Field2;
      P.Mode := Settings.Field7;
      P.Height := Settings.Field8;
      P.Radius := Settings.Field9;
      P.Round := Settings.FieldA;
      P.SlopeX := Settings.FieldC;
      P.SlopeZ := Settings.Field10;
      FC8.Sub_00831C08(P, Res);
      R := P.Radius + 10;
      for I := NX * 2 - R * 2 to NX * 2 + R * 2 do
        for J := NY * 2 - R * 2 to NY * 2 + R * 2 do
          FC8.Sub_008310CC(I, J, ShortInt(Lo(Settings.Field2)), Res);
      for I := (NX - R) * 2 to (NX + R) * 2 do
        for J := (NY - R) * 2 to (NY + R) * 2 do
          Sub_0080EC30(I, J);
      for I := NX - R to NX + R do
        for J := NY - R to NY + R do
          Sub_0080D0E0(I, J);
      FCC.Sub_004CB85C;
    end;
    if (Settings.Field2 > -1) and (Settings.Field4 > -1) and not Settings.Field6 then
    begin
      P.Kind := 2;
      P.X := KX;
      P.Y := KY;
      P.Value := Settings.Field2;
      P.Mode := Settings.Field7;
      P.Height := Settings.Field4;
      P.Height2 := Settings.Field8;
      P.Radius := Settings.Field9;
      P.Round := Settings.FieldA;
      P.SlopeX := Settings.FieldC;
      P.SlopeZ := Settings.Field10;
      FC8.Sub_00831E10(P, Res);
      R := P.Radius + 10 + 4;
      for I := NX * 2 - R * 2 to NX * 2 + R * 2 do
        for J := NY * 2 - R * 2 to NY * 2 + R * 2 do
          FC8.Sub_008310CC(I, J, ShortInt(Lo(Settings.Field2)), Res);
      for I := (NX - R) * 2 to (NX + R) * 2 do
        for J := (NY - R) * 2 to (NY + R) * 2 do
          Sub_0080EC30(I, J);
      for I := NX - R to NX + R do
        for J := NY - R to NY + R do
          Sub_0080D0E0(I, J);
      FCC.Sub_004CB85C;
    end;
  end
  else if FC8.Sub_0082EB4C(KX, KY) then
  begin
    C := FC8.Sub_0082ED00(Cardinal(KX) shr 1, Cardinal(KY) shr 1);
    Settings.Field8 := ShortInt(Byte(C.Heights[KX and 1, KY and 1]) + Byte(cXTerrainLevelSteps[Settings.Field7]));
  end;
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
var
  P: TXCliffProxy;
  L: TXShaderLODList;
  Part: TXSpacePartition;
  Ev: TXPoolRenderEvent;
begin
  P := TXCliffProxy(AProxy);
  FDC.Sub_004C9E8C(P);
  if P.MasterObject <> nil then
  begin
    L := FE4;
    if TXCliffBlock(P.MasterObject).FMesh.Material.LibMaterial.FTag <> L.MaxDist then
    begin
      L.Sub_00546B1C(0).Sub_00546568(TXCliffBlock(P.MasterObject).FMesh.Material.LibMaterial.FTag);
      FE4.Sub_00546C34;
    end;
    Part := TXSpacePartition(FDC);
    Ev := Part.PoolRenderObjects;
    TXSpaceChild(P.TagObject).FField0691 := TXRenderShaderLODPoolCollection(Part.FSortedShaderPool).Sub_00546174(
      FE4, TXCliffBlock(P.MasterObject).FMesh.Material.LibMaterial, Ev, Ev, 0);
  end;
end;

procedure TXTerrain.Sub_0080FC44(AWater: TObject);
var
  W: TOSWBaseSceneObject;
  Part: TXSpacePartition;
  Item: TXRenderPoolItem;
begin
  W := TOSWBaseSceneObject(AWater);
  FDC.Sub_004C9E8C(W);
  if W <> nil then
  begin
    Part := TXSpacePartition(FDC);
    Item := TXRenderPoolCollection(Part.FSortedPool).Sub_00545E0C(FE0, nil, 0,
      TXWaterManager(FE0).Sub_00852264, Part.PoolRenderWater);
    TXSpaceChild(W.TagObject).FField0528 := Item;
    Item.Order := 100;
    TXWaterManager(FE0).Member1122 := Item;
  end;
end;

function TXTerrain.Sub_0080FCB4(X, Z: Single): Single;
var
  A, B, HW, HH, GX, GZ: Integer;
  G: TXTerrainDataLite;
  V1, V2, V3: TAffineVector;
  P: THmgPlane;
begin
  A := Sub_004A6AA0(X);
  B := Sub_004A6AA0(Z);
  HW := FD4 div 2;
  HH := FD8 div 2;
  G := nil;
  GX := 0;
  GZ := 0;
  if -HW > X then
  begin
    if -HH > Z then
    begin
      G := FE8.FGrids[0];                              { A8 }
      GX := HW + A + G.FHeight;
      GZ := HH + B + G.FWidth;
    end
    else if NotTrue(HH >= Z) then  { 80FD44 }
    begin
      G := FE8.FGrids[5];                              { BC }
      GX := HW + A + G.FHeight;
      GZ := B - HH;
    end
    else
    begin
      G := FE8.FGrids[3];                              { B4 }
      GX := HW + A + G.FHeight;
      GZ := HH + B;
    end;
  end
  else if NotTrue(HW >= X) then  { 80FD92 }
  begin
    if -HH > Z then
    begin
      G := FE8.FGrids[2];                              { B0 }
      GX := A - HW;
      GZ := HH + B + G.FWidth;
    end
    else if NotTrue(HH >= Z) then  { 80FDD3 }
    begin
      G := FE8.FGrids[7];                              { C4 }
      GX := A - HW;
      GZ := B - HH;
    end
    else
    begin
      G := FE8.FGrids[4];                              { B8 }
      GX := A - HW;
      GZ := HH + B;
    end;
  end
  else if -HH > Z then
  begin
    G := FE8.FGrids[1];                                { AC }
    GX := HW + A;
    GZ := HH + B + G.FWidth;
  end
  else if NotTrue(HH >= Z) then  { 80FE47 }
  begin
    G := FE8.FGrids[6];                                { C0 }
    GX := HW + A;
    GZ := B - HH;
  end;
  { (inside the map the native leaves the grid register unset; the callers never get here then) }
  if G = nil then
  begin
    Result := 0;
    Exit;
  end;
  if GX = -1 then GX := 0;
  if GZ = -1 then GZ := 0;
  Sub_004A2188(V1, B + 1, G.Sub_0059B8FC(GZ + 1, GX), A + 1);
  Sub_004A2188(V2, B, G.Sub_0059B8FC(GZ, GX + 1), A);
  if ((FD8 + Z) - B + 1.0) - ((FD4 + X) - A) > 1.0 then
    Sub_004A2188(V3, B + 1, G.Sub_0059B8FC(GZ + 1, GX + 1), A)
  else
    Sub_004A2188(V3, B, G.Sub_0059B8FC(GZ, GX), A + 1);
  P := Sub_004A5784(V1, V2, V3);
  Result := -(B * P[0] + A * P[2] + P[3]) / P[1];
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
  if (-HW > X) or NotTrue(HW >= X) or (-HH > Z) or NotTrue(HH >= Z) then  { 810033, 810051 }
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
  if (-FD4 * 0.5 > X) or NotTrue(FD4 * 0.5 >= X) or (-FD8 * 0.5 > Z) or NotTrue(FD8 * 0.5 >= Z) then  { 8104DC, 81050C }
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
  { 0x81096C: Box is the four corners (native: a pointer to 4 x TAffineVector) }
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
var
  MX, MZ, HX, HZ, K: Integer;
  Step, P, Q, H, E: TVector;
  Cr: array[0..3] of TAffineVector;
  Sign, HY: Single;
  AllPos: Boolean;
  DV: TAffineVector;

  { the point of the map rectangle closest to the segment S..T }
  procedure Closest(const S, T: TAffineVector);
  var
    I: Integer;
    Best: Single;
    C0, C1, Hit: TAffineVector;
  begin
    Best := 3.4E38;
    FillChar(Hit, SizeOf(Hit), 0);
    for I := 0 to 3 do
    begin
      Sub_004A5B0C(Cr[I], Cr[(I + 1) mod 4], S, T, C0, C1);
      if NotTrue(Sub_004A5AD4(C0, S, T) >= Best) then  { 810E2C, 8110B2 }
      begin
        Best := Sub_004A5AD4(C0, S, T);
        Hit := C0;
      end;
    end;
    IntersectPoint^ := Sub_004A21E8(Hit[0], Hit[1], Hit[2], 0);
  end;

begin
  Result := True;
  if NotTrue(Sub_004A3278(RayVector) >= cXMathEpsilon) then Exit;  { 810B9B }
  MX := Sub_004A6A5C(FE8.BorderSize * 2) + FD4;
  MZ := Sub_004A6A5C(FE8.BorderSize * 2) + FD8;
  HX := MX div 2;
  HZ := MZ div 2;
  Step := Sub_004A36CC(RayVector, 2);
  P := RayStart;
  Q := P;
  Sub_004A2188(Cr[0], cXMathEpsilon, 0, cXMathEpsilon);
  Sub_004A2188(Cr[1], MX - cXMathEpsilon, 0, cXMathEpsilon);
  Sub_004A2188(Cr[2], MX - cXMathEpsilon, 0, MZ - cXMathEpsilon);
  Sub_004A2188(Cr[3], cXMathEpsilon, 0, MZ - cXMathEpsilon);
  for K := 0 to 3 do
  begin
    Cr[K][0] := Cr[K][0] - HX;
    Cr[K][2] := Cr[K][2] - HZ;
    Cr[K][1] := Sub_0080FFE0(Cr[K][0], Cr[K][2]);
  end;
  if NotTrue(Sub_0080FFE0(RayStart[0], RayStart[2]) >= RayStart[1]) then  { 810CED }
    Sign := 1
  else
    Sign := -1;
  { PORT: the native adds a vector of its frame that this path never writes (stack garbage) to the last march
    point when the ray heads away from every corner; a zero vector is used, so the reported point is the map
    border point closest to that march point }
  FillChar(H, SizeOf(H), 0);
  repeat
    AllPos := True;
    for K := 0 to 3 do
    begin
      DV := Sub_004A2504(Cr[K], Sub_004A215C(P));
      if Sub_004A3528(Sub_004A215C(RayVector), DV) > 0 then
        AllPos := False;
    end;
    if AllPos then
    begin
      Result := False;
      if IntersectPoint = nil then Exit;
      E := Sub_004A238C(Q, H);
      Closest(Sub_004A215C(Q), Sub_004A215C(E));
      Exit;
    end;
    HY := Sub_0080FFE0(P[0], P[2]);
    if (HY - P[1]) * Sign >= 0 then Break;        { 810EE2, jb: goes on with NaN }
    Q := P;
    P := Sub_004A238C(P, Step);
  until False;
  if IntersectPoint = nil then Exit;
  H := Sub_004A36CC(Step, -0.5);
  while Sub_004A3224(H) >= FEC do
  begin
    HY := Sub_0080FFE0(P[0], P[2]);
    if NotTrue((HY - P[1]) * Sign > 0) then
    begin
      Sub_004A35F4(H, -1);
      Sign := -Sign;
    end;
    if not (Sub_0050FBA0(Sub_004A6A5C(P[0]) + HX, 0, MX) and Sub_0050FBA0(Sub_004A6A5C(-P[2]) + HZ, 0, MZ)) then
      Break;
    P := Sub_004A238C(P, H);
    Sub_004A35F4(H, 0.5);
  end;
  if Sub_0050FBA0(Sub_004A6A5C(P[0]) + HX, 0, MX) and Sub_0050FBA0(Sub_004A6A5C(-P[2]) + HZ, 0, MZ) then
  begin
    IntersectPoint^ := P;
    Exit;
  end;
  Result := False;
  Closest(Sub_004A215C(RayStart), Sub_004A215C(P));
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
    Result := KeepExt(Sub_0082E10C(Cell)) + FC8.Sub_0082EDCC(IX, IZ) + 0.5;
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
  if not ((IZ < Z) or (IZ > Z)) then Dec(GZ);  { 8112F0 }
  Sub_004A2188(A, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ), IZ + 1);
  Sub_004A2188(B, IX, FC8.Sub_0082EDCC(GX, GZ + 1), IZ);
  if (X - IX + 1) - (Z - IZ) > 1 then
    Sub_004A2188(C, IX + 1, FC8.Sub_0082EDCC(GX + 1, GZ + 1), IZ)
  else
    Sub_004A2188(C, IX, FC8.Sub_0082EDCC(GX, GZ), IZ + 1);
  Sub_004A2504(C, B, D1);
  Sub_004A2504(C, A, D2);
  Sub_004A2A60(D2, D1, Result);
  if NotTrue(Result[1] >= 0) then  { 81144B }
    Sub_004A359C(Result);
end;

procedure TXTerrain.Sub_00811468(var rci: TRenderContextInfo);
begin
  glPushMatrix;
  if ocTransformation in FCC.FChanges then
    FCC.Sub_004C9F24;
  glMultMatrixf(PGLfloat(FCC.FLocalMatrix));
  FCC.Sub_00815A78(rci, FCC.FBoundsMin, FCC.FBoundsMax);
  glPopMatrix;
end;

procedure TXTerrain.Sub_008114B8(const P: TAffineVector; var A, B, C: TAffineVector);
var
  PX, PZ: Single;
  FX, FZ, GX, GZ: Integer;
  G: TXTerrainDataLite;
begin
  PX := P[0];
  PZ := P[2];
  FX := Sub_004A6AA0(PX);
  FZ := Sub_004A6AA0(PZ);
  G := nil;
  GX := 0;
  GZ := 0;
  if -FD4 * 0.5 > PX then
  begin
    if -FD8 * 0.5 > PZ then
    begin
      G := FE8.FGrids[0];                              { A8 }
      GX := Sub_004A6AA0(PX) + FD4 div 2 + G.FHeight;
      GZ := Sub_004A6AA0(PZ) + FD8 div 2 + G.FWidth;
    end
    else if NotTrue(FD8 * 0.5 >= PZ) then  { 81158C }
    begin
      G := FE8.FGrids[5];                              { BC }
      GX := Sub_004A6AA0(PX) + FD4 div 2 + G.FHeight;
      GZ := Sub_004A6AA0(PZ) - FD8 div 2;
    end
    else
    begin
      G := FE8.FGrids[3];                              { B4 }
      GX := Sub_004A6AA0(PX) + FD4 div 2 + G.FHeight;
      GZ := Sub_004A6AA0(PZ) + FD8 div 2;
    end;
  end
  else if NotTrue(FD4 * 0.5 >= PX) then  { 81162E }
  begin
    if -FD8 * 0.5 > PZ then
    begin
      G := FE8.FGrids[2];                              { B0 }
      GX := Sub_004A6AA0(PX) - FD4 div 2;
      GZ := Sub_004A6AA0(PZ) + FD8 div 2 + G.FWidth;
    end
    else if NotTrue(FD8 * 0.5 >= PZ) then  { 8116AB }
    begin
      G := FE8.FGrids[7];                              { C4 }
      GX := Sub_004A6AA0(PX) - FD4 div 2;
      GZ := Sub_004A6AA0(PZ) - FD8 div 2;
    end
    else
    begin
      G := FE8.FGrids[4];                              { B8 }
      GX := Sub_004A6AA0(PX) - FD4 div 2;
      GZ := Sub_004A6AA0(PZ) + FD8 div 2;
    end;
  end
  else if -FD8 * 0.5 > PZ then
  begin
    G := FE8.FGrids[1];                                { AC }
    GX := Sub_004A6AA0(PX) + FD4 div 2;
    GZ := Sub_004A6AA0(PZ) + FD8 div 2 + G.FWidth;
  end
  else if NotTrue(FD8 * 0.5 >= PZ) then  { 8117A9 }
  begin
    G := FE8.FGrids[6];                                { C0 }
    GX := Sub_004A6AA0(PX) + FD4 div 2;
    GZ := Sub_004A6AA0(PZ) - FD8 div 2;
  end;
  { (inside the map the native leaves the grid register unset; the caller never gets here then) }
  if G = nil then Exit;
  if GX = -1 then GX := 0;
  if GZ = -1 then GZ := 0;
  Sub_004A2188(B, -FX - 1, G.Sub_0059B8FC(GZ + 1, GX), FZ + 1);
  Sub_004A2188(C, -FX, G.Sub_0059B8FC(GZ, GX + 1), FZ);
  if NotTrue(((FD8 + PZ) - FZ + 1.0) - ((FD4 + PX) - FX) >= 1.0) then  { 8118A9 }
    Sub_004A2188(A, -FX - 1, G.Sub_0059B8FC(GZ, GX), FZ)
  else
  begin
    A := B;
    B := C;
    C := A;
    Sub_004A2188(A, -FX, G.Sub_0059B8FC(GZ + 1, GX + 1), FZ + 1);
  end;
end;

procedure TXTerrain.Sub_0081197C(const P1: TAffineVector; var P2, A1, A2: TAffineVector);
var
  PX, PZ, Z18, Z1C, Z20, Z24: Single;
  FX, FZ, GX, GZ, KX, KZ: Integer;
  HF: TXHeightField;
  Col: TVector;
  Tex: TTexPoint;
begin
  PX := P1[0];
  PZ := P1[2];
  { 8119C5, 8119F5 }
  if (-FD4 * 0.5 > PX) or NotTrue(FD4 * 0.5 >= PX) or (-FD8 * 0.5 > PZ) or NotTrue(FD8 * 0.5 >= PZ) then
  begin
    Sub_008114B8(P1, P2, A1, A2);
    Exit;
  end;
  FX := Sub_004A6AA0(PX);
  FZ := Sub_004A6AA0(PZ);
  GX := FD4 div 2 + FX;
  GZ := Sub_004A6AA0(-PZ) + FD8 div 2;
  Sub_004A2188(A1, FX + 1, FC8.Sub_0082EDCC(GX + 1, GZ), FZ + 1);
  Sub_004A2188(A2, FX, FC8.Sub_0082EDCC(GX, GZ + 1), FZ);
  if (PZ - FZ) < (PX - FX) then
  begin
    P2 := A1;
    A1 := A2;
    A2 := P2;
    Sub_004A2188(P2, FX + 1, FC8.Sub_0082EDCC(GX + 1, GZ + 1), FZ);
  end
  else
    Sub_004A2188(P2, FX, FC8.Sub_0082EDCC(GX, GZ), FZ + 1);
  KX := Sub_004A6AA0(2 * PX + FD4);
  KZ := Sub_004A6AA0(2 * PZ + FD8);
  HF := FCC;
  if not (HF.Sub_0081348C(KX, KZ) or HF.Sub_0081348C(KX - 2, KZ) or HF.Sub_0081348C(KX + 2, KZ) or
    HF.Sub_0081348C(KX, KZ - 2) or HF.Sub_0081348C(KX, KZ + 2) or HF.Sub_0081348C(KX - 2, KZ - 2) or
    HF.Sub_0081348C(KX - 2, KZ + 2) or HF.Sub_0081348C(KX + 2, KZ - 2) or HF.Sub_0081348C(KX + 2, KZ + 2)) then
    Exit;
  FCC.FOnGetHeight(GX - FD4 div 2, GZ - FD8 div 2, Z18, Col, Tex);
  FCC.FOnGetHeight(GX + 1 - FD4 div 2, GZ - FD8 div 2, Z1C, Col, Tex);
  FCC.FOnGetHeight(GX - FD4 div 2, GZ + 1 - FD8 div 2, Z20, Col, Tex);
  FCC.FOnGetHeight(GX + 1 - FD4 div 2, GZ + 1 - FD8 div 2, Z24, Col, Tex);
  A1[1] := Z1C;
  A2[1] := Z20;
  if (PZ - FZ) < (PX - FX) then
    P2[1] := Z24
  else
    P2[1] := Z18;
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
var
  Found: Boolean;
  Best: Single;
  W: TOSWBaseSceneObject;
  S: TXSpaceSector;
  WF: TXWaterFields;
  O: TObject;
  I: Integer;
begin
  Found := False;
  Best := -3.4E38;
  W := FC8.Sub_0082F214(Sub_004A6AA0(X) + FD4 div 2, Sub_004A6AA0(Z) + FD8 div 2);
  if W <> nil then
  begin
    Found := True;
    Best := TXWaterProxy(W).GetWaterOffset + W.Position.FCoords[1];
  end;
  S := TXSpacePartition(FDC).SectorAt(X, Z);
  WF := TXWaterFields(G_008FA508.FMap.FWaterFields);
  if (S <> nil) and (WF.Sub_0073B8DC > S.FCount) then
  begin
    for I := 0 to S.FCount - 1 do
    begin
      O := TXSpaceChild(S.FList^[I]).FSceneObject;
      if O is TXWaterField then
        if TXWaterField(O).Sub_0073B660 > Best then
        begin
          Found := True;
          Best := TXWaterField(O).Sub_0073B660;
        end;
    end;
  end
  else
    for I := 0 to TXWaterFields(G_008FA508.FMap.FWaterFields).Sub_0073B8DC - 1 do
    begin
      O := TXWaterFields(G_008FA508.FMap.FWaterFields).Sub_0073B9F8(I);
      if TXWaterField(O).Sub_0073B5E8(X, Z) then
        if TXWaterField(O).Sub_0073B660 > Best then
        begin
          Found := True;
          Best := TXWaterField(O).Sub_0073B660;
        end;
    end;
  if Found then
    Result := Best + Offset
  else
    Result := Y;
end;

function TXTerrain.Sub_008120E8(X, Y, Z, Offset: Single): Single;
var
  Best: Single;
  W: TOSWBaseSceneObject;
  S: TXSpaceSector;
  WF: TXWaterFields;
  O: TObject;
  I: Integer;
begin
  Best := Sub_00810498(X, -Z);
  W := FC8.Sub_0082F214(Sub_004A6AA0(X) + FD4 div 2, Sub_004A6AA0(Z) + FD8 div 2);
  if W <> nil then
    if TXWaterProxy(W).GetWaterOffset + W.Position.FCoords[1] > Best then
      Best := TXWaterProxy(W).GetWaterOffset + W.Position.FCoords[1];
  S := TXSpacePartition(FDC).SectorAt(X, Z);
  WF := TXWaterFields(G_008FA508.FMap.FWaterFields);
  if (S <> nil) and (WF.Sub_0073B8DC > S.FCount) then
  begin
    for I := 0 to S.FCount - 1 do
    begin
      O := TXSpaceChild(S.FList^[I]).FSceneObject;
      if O is TXWaterField then
        if TXWaterField(O).Sub_0073B660 > Best then
          Best := TXWaterField(O).Sub_0073B660;
    end;
  end
  else
    for I := 0 to TXWaterFields(G_008FA508.FMap.FWaterFields).Sub_0073B8DC - 1 do
    begin
      O := TXWaterFields(G_008FA508.FMap.FWaterFields).Sub_0073B9F8(I);
      if TXWaterField(O).Sub_0073B5E8(X, Z) then
        if TXWaterField(O).Sub_0073B660 > Best then
          Best := TXWaterField(O).Sub_0073B660;
    end;
  Result := Best + Offset;
end;

end.
