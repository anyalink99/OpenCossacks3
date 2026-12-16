unit XTerrain;
interface
uses OSWVectorTypes, XCliff, XWater, Classes, Math, OSWScene, OSWState, XMath, OSWObjects, OSWGeometry, XHeightField, XTerrainData, XShaderLOD, XBrush, OSWTexture;
type
  TXTerrainBordersClass = class of TObject;
  TOnRayCast = function(const x, y, z, w: Single): Single of object;
  TRampType = (rtNone, rtLinear, rtQuadratic); // @size $01
  PRampType = ^TRampType;
  TXTerrain = class(TOSWDummyCube) // @size $F0
  public
    FTerrainData: TXTerrainData; // @offset $C8
    FHeightField: TXHeightField; // @offset $CC
    FTerrainSet: TXTerrainSet; // @offset $D0
    FWidth: Integer; // @offset $D4
    FHeight: Integer; // @offset $D8
    SpacePartition: TOSWBaseSceneObject; // @offset $DC
    FWaterManager: TXWaterManager; // @offset $E0
    ShaderLODs: TXShaderLODList; // @offset $E4
    Borders: TXTerrainBordersClass; // @offset $E8
    FRayCastPrecison: Single; // @offset $EC
    procedure RemoveHeightField; // @unbound
    procedure ResetRandomHeight; // @unbound
    procedure CheckRampBlocks(X, Y: Integer); // @unbound
    function IsLocalExtremum(X, Y: Integer): Boolean; // @unbound
    function GetOnRayCastNone(const X, Y, Z, Offset: Single): Single; // @unbound
    function RayCastIntersect(X, Y, Angle: Single; var Direction, Normal: TAffineVector; NormalOffset: Byte): Single; overload; // @unbound
    constructor Create(AOwner: TComponent); override; // @addr $80CD9C @slot $2C
    destructor Destroy; override; // @addr $80CF20
    function Blended: Boolean; override; // @addr $80CF1C @slot $48
    procedure SetWidth(Value: Integer); // @addr $80CFB0
    procedure SetHeight(Value: Integer); // @addr $80CFBC
    procedure ColorTerrain(X, Y: Single; Mode: TXBrushColorOp; Blend: Boolean; Color: TVector4f; Radius: Byte; Circular: Boolean; Exponent: Single); // @addr $80EE48 @ida "void __userpurge $name(void *Self@<eax>, unsigned char Mode@<dl>, bool Blend@<cl>, float Exponent, bool Circular, unsigned char Radius, float *Color, float Y, float X);"
    procedure DoRenderCover(var RCI: TRenderContextInfo); // @addr $811468
    procedure GetMinMaxHeightInQuad(var Minimum, Maximum: Single; const Quad: TXQuadrangle); // @addr $81096C
    function RayCastIntersectBorders(X, Y: Single): Single; // @addr $80FCB4
    function RayCastIntersect(X, Y: Single): Single; overload; // @addr $80FFE0 @identity GetGridHeight
    function RayCastIntersect2(X, Y: Single): Single; // @addr $810498
    procedure GetOnTriVertsBorders(const Position: TAffineVector; var A, B, C: TAffineVector); // @addr $8114B8
    procedure GetOnTriVerts(const Position: TAffineVector; var A, B, C: TAffineVector); // @addr $81197C
    procedure UpdateCliffProxy(X, Y: Integer); // @addr $80D0E0
    procedure UpdateCliffProxyHeight(X, Y: Integer); // @addr $80D62C
    function IsSolidRampCorrect(X, Y: Integer; Kind: PRampType; Bounds: PVector4i): Boolean; // @addr $80E26C
    procedure RemoveRamp(X, Y: Integer); // @addr $80EC30
    procedure PaintTerrain(X, Y: Single; var Tool: TXTerrainBrush; Apply: Boolean); // @addr $80EF04
    procedure FillCell(X, Y: Integer; const Pattern: AnsiString); // @addr $80DDD8
    procedure AddCliff(Proxy: TXCliffProxy); // @addr $80FB80
    procedure AddWater(Proxy: TXWaterProxy); // @addr $80FC44
    procedure Update; // @addr $80D024
    procedure SetSize(NewWidth, NewHeight: Integer); // @addr $80CF5C
    procedure SetTerrainSet(Value: TXTerrainSet); // @addr $80CFCC
    procedure Reset(Value: Byte); // @addr $80CFE4
    procedure ResetTerrain; // @addr $80CED8
    procedure RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $80F4A8
    procedure LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $80F5DC
    procedure Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean); // @addr $80F710
    procedure Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte); // @addr $80F848
    procedure RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single); // @addr $80F978
    function GetVertexValue(X, Y: Integer): ShortInt; // @addr $80E1A4
    function GetRampVertexValue(X, Y: Integer): Boolean; // @addr $80E208
    procedure LoadAsBinary(Stream: TStream; Legacy: Boolean); // @addr $80FAAC
    procedure SaveAsBinary(Stream: TStream); // @addr $80FB2C
    function GetOnAngleByAxisX(X, Y, Step: Single): Single; // @addr $811E70
    function GetOnAngleByAxisZ(X, Y, Step: Single): Single; // @addr $811ED4
    function RayCastIntersectFast(X, Y: Single): Single; // @addr $81118C
    function GetOnRayCastGround(const X, Y, Z, Offset: Single): Single; // @addr $811F38
    function GetOnRayCastWater(const X, Y, Z, Offset: Single): Single; // @addr $811F68
    function GetOnRayCastGroundWater(const X, Y, Z, Offset: Single): Single; // @addr $8120E8
    function GetNormal(X, Y: Single): TAffineVector; // @addr $811284 @ida "void __userpurge $name(void *Self@<eax>, float *Result@<edx>, float Y@<^0>, float X@<^4>);"
    function RayCastIntersect(const RayStart, RayVector: TVector; IntersectPoint, IntersectNormal: PVector4f): Boolean; overload; override; // @addr $810B70 @slot $64
  published
    property HeightField: TXHeightField read FHeightField;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property TerrainSet: TXTerrainSet read FTerrainSet write SetTerrainSet;
    property TerrainData: TXTerrainData read FTerrainData;
    property ParentSceneObject: TOSWBaseSceneObject read SpacePartition write SpacePartition;
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager;
    property TerrainBorders: TXTerrainBordersClass read Borders write Borders;
    property RayCastPrecision: Single read FRayCastPrecison write FRayCastPrecison;
  end;


implementation

uses OSWMisc, XTerrainBorders, XTerrainDataLite, OSWGraph, OSWOpenGL, OSWXOpenGL,
  XWaterField, XSpacePartition, XProject, XRenderPool;

type
  PXMinMaxQuadInf = ^TXMinMaxQuadInf;
  PMinMaxQuadCacheSlot = ^TMinMaxQuadCacheSlot;
  TMinMaxQuadCacheSlot = record
    Valid: Boolean;
    Terrain: Pointer;
    TerrainData: Pointer;
    BlockBoundsPtr: Pointer;
    Width: Integer;
    Height: Integer;
    BlockSize: Integer;
    BoundsValidSnap: Boolean;
    TextureDirtySnap: Boolean;
    ChangedFlagSnap: Boolean;
    MinBX: Integer;
    MaxBX: Integer;
    MinBY: Integer;
    MaxBY: Integer;
    HadOutOfBounds: Boolean;
    MinHeight: Single;
    MaxHeight: Single;
  end;

var
  gMinMaxQuadCache: array[0..1] of TMinMaxQuadCacheSlot;
  gMinMaxQuadCacheNext: Integer = 0;

procedure InvalidateMinMaxQuadCache(Terrain: TXTerrain);
begin
  if (Terrain = nil) or (gMinMaxQuadCache[0].Terrain = Pointer(Terrain)) then
    gMinMaxQuadCache[0].Valid := False;
  if (Terrain = nil) or (gMinMaxQuadCache[1].Terrain = Pointer(Terrain)) then
    gMinMaxQuadCache[1].Valid := False;
end;

{ @routine $80CD9C TXTerrain_Create }
constructor TXTerrain.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SetVisibilityCulling(vcNone);
  ObjectStyle := [osDirectDraw, osNoVisibilityCulling];
  FPosition.SetAsVector(PointMake(0, 0, 0));
  FHeightField := TXHeightField.Create(Self);
  AddChild(FHeightField);
  FTerrainData := TXTerrainData.Create;
  FHeightField.SetTerrainData(TerrainData);
  FTerrainSet := nil;
  FWidth := 0;
  FHeight := 0;
  FRayCastPrecison := 0.1;
  ShaderLODs := TXShaderLODList.Create;
  with ShaderLODs.Add do
  begin
    ShaderID := -1;
    ShaderIDIM := -2;
    MatDisableInIMMode := True;
    NoRenderInIMMode := False;
    SetMinDist(0);
    SetMaxDist(60);
    SetMinDistIM(0);
    SetMaxDistIM(25);
  end;
  ShaderLODs.CalcMinMax;
end;
{ @end $80CD9C }

{ @routine $80CED8 TXTerrain_ResetTerrain }
procedure TXTerrain.ResetTerrain;
begin
  InvalidateMinMaxQuadCache(Self);
  FPosition.SetAsVector(PointMake(0, 0, 0));
  SetSize(0, 0);
  SetTerrainSet(nil);
  Reset(0);
end;
{ @end $80CED8 }

{ @routine $80CF1C TXTerrain_Blended }
function TXTerrain.Blended: Boolean;
begin
  Result := False;
end;
{ @end $80CF1C }

{ @routine $80CF20 TXTerrain_Destroy }
destructor TXTerrain.Destroy;
begin
  InvalidateMinMaxQuadCache(Self);
  ShaderLODs.Free;
  TerrainData.Free;
  inherited Destroy;
end;
{ @end $80CF20 }

procedure TXTerrain.RemoveHeightField;
begin
  if Assigned(FHeightField) then
  begin
    Remove(FHeightField, False);
    FHeightField.Destroy;
  end;
end;

{ @routine $80CF5C TXTerrain_SetSize }
procedure TXTerrain.SetSize(NewWidth, NewHeight: Integer);
begin
  InvalidateMinMaxQuadCache(Self);
  FWidth := NewWidth;
  FHeight := NewHeight;
  TerrainData.SetSize(NewWidth, NewHeight);
  TXTerrainBorders(Borders).SetWidthStep(Max(Width, Height), TXTerrainBorders(Borders).SamplingStep);
end;
{ @end $80CF5C }

{ @routine $80CFB0 TXTerrain_SetWidth }
procedure TXTerrain.SetWidth(Value: Integer);
begin
  SetSize(Value, Height);
end;
{ @end $80CFB0 }

{ @routine $80CFBC TXTerrain_SetHeight }
procedure TXTerrain.SetHeight(Value: Integer);
begin
  SetSize(Width, Value);
end;
{ @end $80CFBC }

{ @routine $80CFCC TXTerrain_SetTerrainSet }
procedure TXTerrain.SetTerrainSet(Value: TXTerrainSet);
begin
  if Value <> nil then
  begin
    FTerrainSet := Value;
    FHeightField.SetTerrainSet(Value);
  end;
end;
{ @end $80CFCC }

{ @routine $80CFE4 TXTerrain_Reset }
procedure TXTerrain.Reset(Value: Byte);
begin
  InvalidateMinMaxQuadCache(Self);
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    TerrainData.ResetTileData(Value);
    TXTerrainBorders(Borders).ResetTileData(Value);
    FHeightField.StructureChanged;
  end;
end;
{ @end $80CFE4 }

procedure TXTerrain.ResetRandomHeight;
begin
  InvalidateMinMaxQuadCache(Self);
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    TerrainData.ResetRandomHeight;
    TXTerrainBorders(Borders).ResetRandomHeight;
    FHeightField.StructureChanged;
  end;
end;

procedure TXTerrain.CheckRampBlocks(X, Y: Integer);
var
  Block: TXCliffBlock;
  ID: AnsiString;
  Connected: Boolean;

  function CellCliffBlockID(I, J: Integer): AnsiString;
  begin
    if Assigned(TerrainData.GetCliffProxy(I, J)) then
    begin
      if Assigned(TerrainData.GetCliffProxy(I, J).MasterObject) then
        Result := TXCliffBlock(TerrainData.GetCliffProxy(I, J).MasterObject).IDString
      else Result := '';
    end
    else Result := '';
  end;

begin
  if Assigned(TerrainData.GetCliffProxy(X, Y)) then
  begin
    Block := TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject);
    if Assigned(Block) and IsIDStringRamped(Block.IDString) then
    begin
      ID := Block.IDString;
      Delete(ID, 5, 1);
      Connected := False;
      Connected := Connected or (Pos(ID, CellCliffBlockID(X - 1, Y)) > 0);
      Connected := Connected or (Pos(ID, CellCliffBlockID(X, Y + 1)) > 0);
      Connected := Connected or (Pos(ID, CellCliffBlockID(X + 1, Y)) > 0);
      Connected := Connected or (Pos(ID, CellCliffBlockID(X, Y - 1)) > 0);
      if not Connected then
      begin
        Block.CountOfClients := Block.CountOfClients - 1;
        if Block.CountOfClients < 1 then
          TerrainSet.GetCliffBlockSet(TerrainData.CliffType(X, Y)).RemoveCliffBlock(Block);
        SpacePartition.Remove(TerrainData.GetCliffProxy(X, Y), False);
        TerrainData.GetCliffProxy(X, Y).Destroy;
        TerrainData.SetCliffProxy(X, Y, nil);
        SpacePartition.Remove(TerrainData.GetWaterProxy(X, Y), False);
        TerrainData.GetWaterProxy(X, Y).Destroy;
        TerrainData.SetWaterProxy(X, Y, nil);
      end;
    end;
  end;
end;

{ @routine $80D024 TXTerrain_Update }
procedure TXTerrain.Update;
var
  X, Y, W, H: Integer;
  HasCliffData: Boolean;

  function IsCellEmptyCliff(CX, CY: Integer): Boolean;
  begin
    with TerrainData.Cliffs[CX, CY] do
      Result := (TerrainData.Objects[CX, CY] = nil) and
        (TerrainData.OtherObjects[CX, CY] = nil) and
        (EdgeX <= -1) and
        (Corners[0, 0] = 0) and (Corners[0, 1] = 0) and
        (Corners[1, 0] = 0) and (Corners[1, 1] = 0) and
        (not Flags[0, 0]) and (not Flags[0, 1]) and
        (not Flags[1, 0]) and (not Flags[1, 1]);
  end;

begin
  InvalidateMinMaxQuadCache(Self);
  W := Width;
  H := Height;
  HasCliffData := False;
  if Assigned(TerrainData) and (W > 0) and (H > 0) then
  begin
    for X := 0 to W - 1 do
      for Y := 0 to H - 1 do
      begin
        TerrainData.Cliffs[X, Y].NeedsUpdate := True;
        if (not HasCliffData) and (not IsCellEmptyCliff(X, Y)) then
          HasCliffData := True;
      end;
    if High(TerrainData.BlockBounds) >= 0 then
      for X := 0 to High(TerrainData.BlockBounds) do
        for Y := 0 to High(TerrainData.BlockBounds[X]) do
          TerrainData.BlockBounds[X, Y].Valid := False;
    TerrainData.BoundsValid := False;
    TerrainData.TextureDirty := True;
    if HasCliffData then
    begin
      for X := 0 to W - 1 do
        for Y := 0 to H - 1 do
        begin
          if not IsCellEmptyCliff(X, Y) then
          begin
            UpdateCliffProxy(X, Y);
            UpdateCliffProxyHeight(X, Y);
          end
          else
            TerrainData.Cliffs[X, Y].NeedsUpdate := False;
        end;
    end
    else
    begin
      for X := 0 to W - 1 do
        for Y := 0 to H - 1 do
          TerrainData.Cliffs[X, Y].NeedsUpdate := False;
    end;
    if Assigned(FHeightField) then
      FHeightField.DoChangeSectors;
  end;
  TXTerrainBorders(Borders).NormalizeTerrainData;
  TXTerrainBorders(Borders).ReinitHF;
end;
{ @end $80D024 }

{ @routine $80D0E0 TXTerrain_UpdateCliffProxy }
procedure TXTerrain.UpdateCliffProxy(X, Y: Integer);
var
  I, J: Byte;
  Pattern: ShortString;
  Cell: TXCliffInf;
  First, Second: TVector2L;
  FirstCell, SecondCell: TXCliffInf;
begin
  if Assigned(TerrainData) and IsInRangeI(X, 0, Width - 1) and
    OSWGeometry.IsInRange(Y, 0, Height - 1) then
    with TerrainData do
      if LinearNeighbour(X, Y, First, Second) then
      begin
        FirstCell := GetCliffInf(First[0], First[1]);
        SecondCell := GetCliffInf(Second[0], Second[1]);
        if not IsNullCliffInf(FirstCell) or not IsNullCliffInf(SecondCell) then
        begin
          NormalizeCliffInf(FirstCell);
          NormalizeCliffInf(SecondCell);
          Pattern := Matrices2bToStr(Matrix2lMake(FirstCell.Corners[0, 0],
            FirstCell.Corners[0, 1], FirstCell.Corners[1, 0], FirstCell.Corners[1, 1]),
            Matrix2lMake(SecondCell.Corners[0, 0], SecondCell.Corners[0, 1],
              SecondCell.Corners[1, 0], SecondCell.Corners[1, 1]), FirstCell.Flags);
          if Pattern = '' then
          begin
            Pattern := CliffInfToStr(FirstCell);
            FillCell(First[0], First[1], Pattern);
            Pattern := CliffInfToStr(SecondCell);
            FillCell(Second[0], Second[1], Pattern);
          end
          else
          begin
            FillCell(First[0], First[1], Pattern + '0');
            FillCell(Second[0], Second[1], Pattern + '1');
          end;
        end;
      end
      else
      begin
        Cell := GetCliffInf(X, Y);
        if Cell.NeedsUpdate then
        begin
          NormalizeCliffInf(Cell);
          Pattern := '';
          for I := 0 to 1 do
            for J := 0 to 1 do
              case Cell.Corners[J, I] of
                0: Pattern := Pattern + 'A';
                1: Pattern := Pattern + 'B';
                2: Pattern := Pattern + 'C';
              end;
          if BoolToByte(Cell.Flags[0, 0]) + BoolToByte(Cell.Flags[0, 1]) +
            BoolToByte(Cell.Flags[1, 0]) + BoolToByte(Cell.Flags[1, 1]) = 4 then
            Pattern := '';
          FillCell(X, Y, Pattern);
        end;
      end;
end;
{ @end $80D0E0 }

{ @routine $80D62C TXTerrain_UpdateCliffProxyHeight }
procedure TXTerrain.UpdateCliffProxyHeight(X, Y: Integer);
var
  CornerHeights: TVector;
  Pattern: AnsiString;
  Cell: TXCliffInf;

  // @nested $80D584 IsIDStringNull
  function IsIDStringNull(Pattern: ShortString): Boolean; // @addr $80D584
  begin
    Result := not IsIDStringRamped(Pattern) and (Length(Pattern) >= 4) and
      ((Pattern[1] = Pattern[2]) and (Pattern[2] = Pattern[3]) and (Pattern[3] = Pattern[4]));
  end;

begin
  if Assigned(TerrainData) then
    if IsInRangeI(X, 0, Width - 1) and IsInRangeI(Y, 0, Height - 1) then
      if TerrainData.GetCliffProxy(X, Y) <> nil then
        if TerrainData.GetCliffProxy(X, Y).MasterObject <> nil then
          if TerrainData.GetCliffInf(X, Y).NeedsUpdate then
          begin
            if TerrainData.GetWaterProxy(X, Y) <> nil then
            begin
              SpacePartition.Remove(TerrainData.GetWaterProxy(X, Y), False);
              TerrainData.GetWaterProxy(X, Y).Destroy;
              TerrainData.SetWaterProxy(X, Y, nil);
            end;
            Cell := TerrainData.GetCliffInf(X, Y);
            TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject).CountOfClients :=
              TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject).CountOfClients - 1;
            if TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject).CountOfClients < 1 then
              TerrainSet.GetCliffBlockSet(Cell.Level).RemoveCliffBlock(TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject));
            Pattern := TXCliffBlock(TerrainData.GetCliffProxy(X, Y).MasterObject).IDString;
            SpacePartition.Remove(TerrainData.GetCliffProxy(X, Y), False);
            TerrainData.GetCliffProxy(X, Y).Destroy;
            TerrainData.SetCliffProxy(X, Y, nil);
            Cell.NeedsUpdate := False;
            TerrainData.SetCliffInf(X, Y, Cell);
            InvalidateMinMaxQuadCache(Self);
            if not IsIDStringNull(Pattern) then
            begin
              TerrainData.SetCliffProxy(X, Y, TXCliffProxy.Create(SpacePartition));
              with TerrainData do
                SetVector(CornerHeights, GetHeightData(X, Height - Y), GetHeightData(X + 1, Height - Y),
                  GetHeightData(X, Height - (Y + 1)), GetHeightData(X + 1, Height - (Y + 1)));
              TerrainData.GetCliffProxy(X, Y).SetMasterObject(TerrainSet.GetCliffBlockSet(TerrainData.CliffType(X, Y)).GetCliffBlock(Pattern, Cell.Mode, CornerHeights));
              if Cell.EdgeX > -1 then
              begin
                TerrainData.SetWaterProxy(X, Y, TXWaterProxy.Create(SpacePartition));
                TerrainData.GetWaterProxy(X, Y).Terrain := Self;
                TerrainData.GetWaterProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5, Cell.EdgeY, Y - Height * 0.5, 0));
                AddWater(TerrainData.GetWaterProxy(X, Y));
              end;
              if IsIDStringRamped(Pattern) then
              begin
                if TerrainData.GetCliffProxy(X, Y) <> nil then
                  TerrainData.GetCliffProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5,
                    MinCellValue(TerrainData.GetCliffInf(X, Y)), Y - Height * 0.5, 0));
              end
              else if TerrainData.GetCliffProxy(X, Y) <> nil then
                TerrainData.GetCliffProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5,
                  GetMetrix(TerrainData.GetCliffInf(X, Y)), Y - Height * 0.5, 0));
              AddCliff(TerrainData.GetCliffProxy(X, Y));
            end
            else
            begin
              with TerrainData do
                SetVector(CornerHeights, GetHeightData(X, Height - Y), GetHeightData(X + 1, Height - Y),
                  GetHeightData(X, Height - (Y + 1)), GetHeightData(X + 1, Height - (Y + 1)));
              if Cell.EdgeX > -1 then
              begin
                TerrainData.SetWaterProxy(X, Y, TXWaterProxy.Create(SpacePartition));
                TerrainData.GetWaterProxy(X, Y).Terrain := Self;
                if TerrainData.GetWaterProxy(X, Y) <> nil then
                  TerrainData.GetWaterProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5, Cell.EdgeY, Y - Height * 0.5, 0));
                AddWater(TerrainData.GetWaterProxy(X, Y));
              end;
            end;
          end;
end;
{ @end $80D62C }

{ @routine $80DDD8 TXTerrain_FillCell }
procedure TXTerrain.FillCell(X, Y: Integer; const Pattern: AnsiString);
var
  CornerHeights: TVector;
  Cell: TXCliffInf;

  // @nested $80DD30 IsIDStringNull
  function IsIDStringNull(Pattern: ShortString): Boolean; // @addr $80DD30
  begin
    Result := not IsIDStringRamped(Pattern) and
      ((Pattern[1] = Pattern[2]) and (Pattern[2] = Pattern[3]) and (Pattern[3] = Pattern[4]));
  end;

begin
  if (X >= 0) and (X < Width) and (Y >= 0) and (Y < Height) then
    with TerrainData do
      if (GetCliffInf(X, Y).NeedsUpdate) or IsIDStringRamped(Pattern) then
      begin
        Cell := GetCliffInf(X, Y);
        Cell.NeedsUpdate := False;
        SetCliffInf(X, Y, Cell);
        InvalidateMinMaxQuadCache(Self);
        if GetCliffProxy(X, Y) <> nil then
        begin
          SpacePartition.Remove(GetCliffProxy(X, Y), False);
          GetCliffProxy(X, Y).Destroy;
          SetCliffProxy(X, Y, nil);
        end;
        if GetWaterProxy(X, Y) <> nil then
        begin
          SpacePartition.Remove(GetWaterProxy(X, Y), False);
          GetWaterProxy(X, Y).Destroy;
          SetWaterProxy(X, Y, nil);
        end;
        if not IsIDStringNull(Pattern) then
        begin
          SetVector(CornerHeights, GetHeightData(X, Height - Y), GetHeightData(X + 1, Height - Y),
            GetHeightData(X, Height - (Y + 1)), GetHeightData(X + 1, Height - (Y + 1)));
          SetCliffProxy(X, Y, TXCliffProxy.Create(SpacePartition));
          GetCliffProxy(X, Y).SetMasterObject(TerrainSet.GetCliffBlockSet(CliffType(X, Y)).GetCliffBlock(Pattern, Cell.Mode, CornerHeights));
          GetCliffProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5,
            MinCellValue(GetCliffInf(X, Y)), Y - Height * 0.5, 0));
          AddCliff(GetCliffProxy(X, Y));
        end;
        if Cell.EdgeX > -1 then
        begin
          SetWaterProxy(X, Y, TXWaterProxy.Create(SpacePartition));
          GetWaterProxy(X, Y).Terrain := Self;
          GetWaterProxy(X, Y).FPosition.SetAsVector(VectorMake(X - Width * 0.5, Cell.EdgeY, Y - Height * 0.5, 0));
          AddWater(GetWaterProxy(X, Y));
        end;
      end;
end;
{ @end $80DDD8 }

{ @routine $80E1A4 TXTerrain_GetVertexValue }
function TXTerrain.GetVertexValue(X, Y: Integer): ShortInt;
begin
  if IsInRangeI(X, 0, 2 * Width - 1) and IsInRangeI(Y, 0, 2 * Height - 1) then
    Result := TerrainData.GetCliffInf(X shr 1, Y shr 1).Corners[X and 1, Y and 1]
  else Result := 0;
end;
{ @end $80E1A4 }

{ @routine $80E208 TXTerrain_GetRampVertexValue }
function TXTerrain.GetRampVertexValue(X, Y: Integer): Boolean;
begin
  if IsInRangeI(X, 0, 2 * Width - 1) and IsInRangeI(Y, 0, 2 * Height - 1) then
    Result := TerrainData.GetCliffInf(X shr 1, Y shr 1).Flags[X and 1, Y and 1]
  else Result := False;
end;
{ @end $80E208 }

function TXTerrain.IsLocalExtremum(X, Y: Integer): Boolean;
var
  MinX, MaxX, MinY, MaxY, I, J, TestX, TestY: Integer;
  Delta: ShortInt;
begin
  Result := True;
  with TerrainData do Delta := GetVertexValue(X, Y) - GetCliffInfINum(X, Y);
  CalculateSignedShifts(X, 0, MinX, MaxX);
  CalculateSignedShifts(Y, 0, MinY, MaxY);
  Result := (Delta = 1) and GetRampVertexValue(X, Y);
  with TerrainData do
    for I := MinX to MaxX do
      for J := MinY to MaxY do
      begin
        TestX := X + I;
        TestY := Y + J;
        if Abs(I) + Abs(J) <> 2 then
          Result := Result and (GetVertexValue(TestX, TestY) - GetCliffInfINum(X, Y) = 1);
      end;
end;

{ @routine $80E26C TXTerrain_IsSolidRampCorrect }
function TXTerrain.IsSolidRampCorrect(X, Y: Integer; Kind: PRampType; Bounds: PVector4i): Boolean;
var
  FirstX, LastX, FirstY, LastY, MinX, MaxX, MinY, MaxY: Integer;
  TestX, TestY, I, J: Integer;
  Lower, Higher: Boolean;
  CornerX, CornerY, OtherX, OtherY: Byte;
  Delta, Base: ShortInt;
begin
  Result := False;
  if Kind <> nil then Kind^ := rtNone;
  if IsInRangeI(X, 0, Width * 2 - 1) and IsInRangeI(Y, 0, Height * 2 - 1) and
    GetRampVertexValue(X, Y) then
  begin
    Result := False;
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    if not Result then
    begin
      Lower := True;
      Higher := True;
      if FirstX = 0 then begin FirstX := -2; LastX := 0; end
      else begin FirstX := 0; LastX := 2; end;
      if FirstY = 0 then begin FirstY := -2; LastY := 0; end
      else begin FirstY := 0; LastY := 2; end;
      Delta := GetVertexValue(X, Y) - TerrainData.GetCliffInfINum(X, Y);
      Base := TerrainData.GetCliffInfINum(X, Y);
      for I := FirstX to LastX do
        for J := FirstY to LastY do
          if (I <> 0) or (J <> 0) then
          begin
            TestX := X + 2 * I;
            TestY := Y + 2 * J;
            Lower := Lower and (GetVertexValue(TestX, TestY) = Base + Delta - 1) and GetRampVertexValue(TestX, TestY);
            Higher := Higher and (GetVertexValue(TestX, TestY) = Base + Delta + 1) and GetRampVertexValue(TestX, TestY);
          end;
      MinX := FirstX; MaxX := LastX; MinY := FirstY; MaxY := LastY;
      if MinX = 0 then MinX := -1;
      if MaxX = 0 then MaxX := 1;
      if MinY = 0 then MinY := -1;
      if MaxY = 0 then MaxY := 1;
      for I := MinX to MaxX do
        for J := MinY to MaxY do
          if not IsInRangeI(I, FirstX, LastX) or not IsInRangeI(J, FirstY, LastY) then
            if (Sign(I) = MinAbs(MinX, MaxX)) xor (Sign(J) = MinAbs(MinY, MaxY)) then
              if (I <> 0) and (J <> 0) then
              begin
                TestX := X + 2 * I;
                TestY := Y + 2 * J;
                Lower := Lower and (GetVertexValue(TestX, TestY) = Base + Delta - 1);
                Higher := Higher and (GetVertexValue(TestX, TestY) = Base + Delta + 1);
              end
              else
              begin
                TestX := X + 2 * I;
                TestY := Y + 2 * J;
                Lower := Lower and (GetVertexValue(TestX, TestY) <= Base + Delta);
                Higher := Higher and (GetVertexValue(TestX, TestY) >= Base + Delta);
              end;
      Result := Result or Lower or Higher;
      if Lower and (Kind <> nil) and (Bounds <> nil) then
      begin
        Kind^ := rtQuadratic;
        if MinX = -1 then begin Bounds^[0] := -1; Bounds^[1] := 4; end
        else begin Bounds^[0] := -4; Bounds^[1] := 1; end;
        if MinY = -1 then begin Bounds^[2] := -1; Bounds^[3] := 4; end
        else begin Bounds^[2] := -4; Bounds^[3] := 1; end;
      end;
    end;
    if not Result then
      if ((CountOfCells(TerrainData.GetCliffInf(X shr 1, Y shr 1), 1) = 2) or
        (CountOfCells(TerrainData.GetCliffInf(X shr 1, Y shr 1), 0) = 2)) and GetRampVertexValue(X, Y) then
      begin
        Lower := True;
        CornerX := X and 1;
        CornerY := Y and 1;
        with TerrainData.GetCliffInf(X shr 1, Y shr 1) do
          if Corners[CornerX, CornerY] =
            Corners[ByteNot(CornerX), ByteNot(CornerY)] then Exit;
        Lower := Lower and (TerrainData.GetCliffInf(X shr 1, Y shr 1).Flags[CornerX, CornerY]);
        OtherX := CornerX;
        OtherY := CornerY;
        with TerrainData.GetCliffInf(X shr 1, Y shr 1) do
          if Corners[CornerX, CornerY] = Corners[ByteNot(CornerX), CornerY] then
            OtherY := ByteNot(CornerY)
          else OtherX := ByteNot(CornerX);
        Delta := MinCellValue(TerrainData.GetCliffInf(X shr 1, Y shr 1));
        for I := -1 to 1 do
          for J := 0 to 2 do
          begin
            TestX := X + 2 * J * Sign(OtherX - CornerX);
            TestY := Y + 2 * J * Sign(OtherY - CornerY);
            if OtherX - CornerX = 0 then TestX := TestX + I * 2;
            if OtherY - CornerY = 0 then TestY := TestY + I * 2;
            if J <> 0 then
            begin
              Lower := Lower and (GetVertexValue(TestX, TestY) = Delta);
              if I = 0 then Lower := Lower and GetRampVertexValue(TestX, TestY);
            end
            else if I <> 0 then
              Lower := Lower and (GetVertexValue(TestX, TestY) = Delta + 1)
            else Lower := Lower and GetRampVertexValue(TestX, TestY) and (GetVertexValue(TestX, TestY) = Delta + 1);
          end;
        Result := Result or Lower;
        if Lower and (Kind <> nil) and (Bounds <> nil) then
        begin
          CalculateSignedShifts(X, 0, FirstX, LastX);
          CalculateSignedShifts(Y, 0, FirstY, LastY);
          if OtherX - CornerX = 0 then
          begin
            Bounds^[0] := FirstX; Bounds^[1] := LastX;
            if OtherY - CornerY < 0 then begin Bounds^[2] := -4; Bounds^[3] := -1; end
            else begin Bounds^[2] := 1; Bounds^[3] := 4; end;
          end
          else
          begin
            if OtherX - CornerX < 0 then begin Bounds^[0] := -4; Bounds^[1] := -1; end
            else begin Bounds^[0] := 1; Bounds^[1] := 4; end;
            Bounds^[2] := FirstY; Bounds^[3] := LastY;
          end;
          Kind^ := rtLinear;
        end;
      end;
    if not Result then
      if CountOfCells(TerrainData.GetCliffInf(X shr 1, Y shr 1), 1) = 3 then Result := True;
  end;
end;
{ @end $80E26C }

{ @routine $80EC30 TXTerrain_RemoveRamp }
procedure TXTerrain.RemoveRamp(X, Y: Integer);
var
  FirstX, LastX, FirstY, LastY, I, J: Integer;
  Delta: ShortInt;
  Valid: Boolean;
  Cell: TXCliffInf;
  // @nested $80EAF8 IsEmptyRampCorrect
  function IsEmptyRampCorrect(X, Y: Integer): Boolean; // @addr $80EAF8
  var
    DX, DY, I, J: Integer;
    Bounds: TVector4i;
    Kind: TRampType;
  begin
    Result := True;
    if IsInRangeI(X, 0, Width * 2 - 1) and IsInRangeI(Y, 0, Height * 2 - 1) and
      GetRampVertexValue(X, Y) then
    begin
      Result := False;
      if Odd(X) then DX := -1 else DX := 1;
      if Odd(Y) then DY := -1 else DY := 1;
      for I := 0 to 1 do
        for J := 0 to 1 do
          if ((I = 1) or (J = 1)) and IsSolidRampCorrect(I * DX + X, J * DY + Y, @Kind, @Bounds) then
          begin Result := True; Exit; end;
      for I := 0 to 3 do
        for J := 0 to 3 do
          if ((I = 3) or (J = 3)) and IsSolidRampCorrect(I * DX + X, J * DY + Y, @Kind, @Bounds) then
          begin Result := True; Exit; end;
    end;
  end;
begin
  if IsInRangeI(X, 0, Width * 2 - 1) and IsInRangeI(Y, 0, Height * 2 - 1) then
  begin
    with TerrainData do
      Delta := GetVertexValue(X, Y) - GetCliffInfINum(X, Y);
    CalculateSignedShifts(X, 0, FirstX, LastX);
    CalculateSignedShifts(Y, 0, FirstY, LastY);
    Valid := False;
    if Delta = 1 then
    begin
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsSolidRampCorrect(I, J, nil, nil) then
          begin Valid := True; Break; end;
    end
    else if Delta = 0 then
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsEmptyRampCorrect(I, J) then
          begin Valid := True; Break; end;
    if not Valid and GetRampVertexValue(X, Y) then
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsInRangeI(I, 0, Width * 2 - 1) and IsInRangeI(J, 0, Height * 2 - 1) then
          begin
            Cell := TerrainData.GetCliffInf(I shr 1, J shr 1);
            Cell.Flags[I and 1, J and 1] := False;
            Cell.NeedsUpdate := True;
            TerrainData.SetCliffInf(I shr 1, J shr 1, Cell);
            InvalidateMinMaxQuadCache(Self);
          end;
  end;
end;
{ @end $80EC30 }

{ @routine $80EE48 TXTerrain_ColorTerrain }
procedure TXTerrain.ColorTerrain(X, Y: Single; Mode: TXBrushColorOp; Blend: Boolean; Color: TVector4f; Radius: Byte; Circular: Boolean; Exponent: Single);
var
  CellX, CellY: Integer;
begin
  TXTerrainBorders(Borders).ColorTerrain(X, Y, Mode, Blend, Color, Radius, Circular, Exponent);
  CellX := OSWGeometry.Floor(2 * X + Width);
  CellY := OSWGeometry.Floor(-Y * 2 + Height);
  TerrainData.SetColorsData(CellX, CellY, Radius, Circular, Mode, Color, Blend, Exponent);
  FHeightField.StructureChanged;
end;
{ @end $80EE48 }

{ @routine $80EF04 TXTerrain_PaintTerrain }
procedure TXTerrain.PaintTerrain(X, Y: Single; var Tool: TXTerrainBrush; Apply: Boolean);
var
  Radius, I, J: Integer;
  AffectedRadius: Byte;
  CenterX, CenterY, CellX, CellY, CliffRadius: Integer;
  Brush: TXTerrainUnion;
begin
  TXTerrainBorders(Borders).PaintTerrain(X, Y, Tool, Apply);
  CenterX := OSWGeometry.Round(X) + Width div 2;
  CenterY := OSWGeometry.Round(-Y) + Height div 2;
  CellX := OSWGeometry.Floor(2 * X + Width);
  CellY := OSWGeometry.Floor(-Y * 2 + Height);
  if Apply then
  begin
    InvalidateMinMaxQuadCache(Self);
    if Tool.Ramp then
    begin
      Brush.Mode := stRamp; Brush.X := CellX; Brush.Y := CellY; Brush.Apply := True;
      Brush.CliffLevel := Tool.CliffIndex; Brush.Radius := 1; Brush.Circular := Tool.Circular;
      Brush.MinimumSlopeX := Tool.MinimumSlopeX; Brush.MinimumSlopeY := Tool.MinimumSlopeY;
      TerrainData.SetRampData(Brush, AffectedRadius);
      Radius := 5;
      for I := (CenterX - Radius) * 2 to (CenterX + Radius) * 2 do
        for J := (CenterY - Radius) * 2 to (CenterY + Radius) * 2 do
          RemoveRamp(I, J);
      for I := CenterX - Radius to CenterX + Radius do
        for J := CenterY - Radius to CenterY + Radius do
          UpdateCliffProxy(I, J);
      FHeightField.StructureChanged;
    end;
    if (Tool.SurfaceIndex > -1) and (not Tool.Ramp) then
    begin
      Brush.Mode := stTile; Brush.X := CellX; Brush.Y := CellY; Brush.SurfaceIndex := Tool.SurfaceIndex;
      Brush.Radius := Tool.Radius; Brush.Circular := Tool.Circular;
      Brush.MinimumSlopeX := Tool.MinimumSlopeX; Brush.MinimumSlopeY := Tool.MinimumSlopeY;
      TerrainData.SetTileData(Brush, AffectedRadius);
      FHeightField.StructureChanged;
    end;
    if (Tool.CliffIndex > -1) and (Tool.EdgeIndex < 0) and (not Tool.Ramp) then
    begin
      Brush.Mode := stCliff; Brush.X := CellX; Brush.Y := CellY; Brush.CliffLevel := Tool.CliffIndex;
      Brush.CliffAction := Tool.Action; Brush.TargetLevel := Tool.SampleLevel;
      Brush.Radius := Tool.Radius; Brush.Circular := Tool.Circular;
      Brush.MinimumSlopeX := Tool.MinimumSlopeX; Brush.MinimumSlopeY := Tool.MinimumSlopeY;
      TerrainData.SetCliffData(Brush, AffectedRadius);
      Radius := AffectedRadius + 1;
      CliffRadius := Brush.Radius + 10;
      for I := CenterX * 2 - CliffRadius * 2 to CenterX * 2 + CliffRadius * 2 do
        for J := CenterY * 2 - CliffRadius * 2 to CenterY * 2 + CliffRadius * 2 do
          TerrainData.DoCorrectWaterLayer(I, J, Tool.CliffIndex, AffectedRadius);
      for I := (CenterX - CliffRadius) * 2 to (CenterX + CliffRadius) * 2 do
        for J := (CenterY - CliffRadius) * 2 to (CenterY + CliffRadius) * 2 do
          RemoveRamp(I, J);
      for I := CenterX - CliffRadius to CenterX + CliffRadius do
        for J := CenterY - CliffRadius to CenterY + CliffRadius do
          UpdateCliffProxy(I, J);
      FHeightField.StructureChanged;
    end;
    if (Tool.CliffIndex > -1) and (Tool.EdgeIndex > -1) and (not Tool.Ramp) then
    begin
      Brush.Mode := stWater; Brush.X := CellX; Brush.Y := CellY; Brush.CliffLevel := Tool.CliffIndex;
      Brush.CliffAction := Tool.Action; Brush.EdgeIndex := Tool.EdgeIndex; Brush.EdgeLevel := Tool.SampleLevel;
      Brush.Radius := Tool.Radius; Brush.Circular := Tool.Circular;
      Brush.MinimumSlopeX := Tool.MinimumSlopeX; Brush.MinimumSlopeY := Tool.MinimumSlopeY;
      TerrainData.SetWaterData(Brush, AffectedRadius);
      CliffRadius := Brush.Radius + 10 + 4;
      for I := CenterX * 2 - CliffRadius * 2 to CenterX * 2 + CliffRadius * 2 do
        for J := CenterY * 2 - CliffRadius * 2 to CenterY * 2 + CliffRadius * 2 do
          TerrainData.DoCorrectWaterLayer(I, J, Tool.CliffIndex, AffectedRadius);
      for I := (CenterX - CliffRadius) * 2 to (CenterX + CliffRadius) * 2 do
        for J := (CenterY - CliffRadius) * 2 to (CenterY + CliffRadius) * 2 do
          RemoveRamp(I, J);
      for I := CenterX - CliffRadius to CenterX + CliffRadius do
        for J := CenterY - CliffRadius to CenterY + CliffRadius do
          UpdateCliffProxy(I, J);
      FHeightField.StructureChanged;
    end;
  end
  else if TerrainData.IsInRange(CellX, CellY) then
    Tool.SampleLevel := TerrainData.GetCliffInf(CellX shr 1, CellY shr 1).Corners[CellX and 1, CellY and 1] + CliffApplyToInt[Tool.Action];
end;
{ @end $80EF04 }

{ @routine $80F4A8 TXTerrain_RaiseTerrain }
procedure TXTerrain.RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var
  I, J, CellX, CellY, HalfW, HalfH, R1, MinI, MaxI, MinJ, MaxJ: Integer;
begin
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    InvalidateMinMaxQuadCache(Self);
    TerrainData.RaiseTerrain(X, Y, Square, Radius, Delta);
    HalfW := TerrainData.Width div 2;
    HalfH := TerrainData.Height div 2;
    R1 := Succ(Integer(Radius));
    MinI := X - R1; if MinI < -HalfW then MinI := -HalfW;
    MaxI := X + R1; if MaxI > HalfW then MaxI := HalfW;
    MinJ := Y - R1; if MinJ < -HalfH then MinJ := -HalfH;
    MaxJ := Y + R1; if MaxJ > HalfH then MaxJ := HalfH;
    for I := MinI to MaxI do
    begin
      CellX := I + HalfW;
      if (CellX < 0) or (CellX >= TerrainData.Width) then Continue;
      for J := MinJ to MaxJ do
      begin
        CellY := -J + HalfH;
        if (CellY < 0) or (CellY >= TerrainData.Height) then Continue;
        TerrainData.Cliffs[CellX, CellY].NeedsUpdate := True;
        if TerrainData.Objects[CellX, CellY] <> nil then
          UpdateCliffProxyHeight(CellX, CellY);
      end;
    end;
    FHeightField.StructureChanged;
    if (Abs(X) + Integer(Radius) + 2 >= HalfW) or (Abs(Y) + Integer(Radius) + 2 >= HalfH) then
      TXTerrainBorders(Borders).RaiseTerrain(X, Y, Square, Radius, Delta);
  end;
end;
{ @end $80F4A8 }

{ @routine $80F5DC TXTerrain_LowerTerrain }
procedure TXTerrain.LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var
  I, J, CellX, CellY, HalfW, HalfH, R1, MinI, MaxI, MinJ, MaxJ: Integer;
begin
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    InvalidateMinMaxQuadCache(Self);
    TerrainData.LowerTerrain(X, Y, Square, Radius, Delta);
    HalfW := TerrainData.Width div 2;
    HalfH := TerrainData.Height div 2;
    R1 := Succ(Integer(Radius));
    MinI := X - R1; if MinI < -HalfW then MinI := -HalfW;
    MaxI := X + R1; if MaxI > HalfW then MaxI := HalfW;
    MinJ := Y - R1; if MinJ < -HalfH then MinJ := -HalfH;
    MaxJ := Y + R1; if MaxJ > HalfH then MaxJ := HalfH;
    for I := MinI to MaxI do
    begin
      CellX := I + HalfW;
      if (CellX < 0) or (CellX >= TerrainData.Width) then Continue;
      for J := MinJ to MaxJ do
      begin
        CellY := -J + HalfH;
        if (CellY < 0) or (CellY >= TerrainData.Height) then Continue;
        TerrainData.Cliffs[CellX, CellY].NeedsUpdate := True;
        if TerrainData.Objects[CellX, CellY] <> nil then
          UpdateCliffProxyHeight(CellX, CellY);
      end;
    end;
    FHeightField.StructureChanged;
    if (Abs(X) + Integer(Radius) + 2 >= HalfW) or (Abs(Y) + Integer(Radius) + 2 >= HalfH) then
      TXTerrainBorders(Borders).LowerTerrain(X, Y, Square, Radius, Delta);
  end;
end;
{ @end $80F5DC }

{ @routine $80F710 TXTerrain_Plateau }
procedure TXTerrain.Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean);
var
  I, J, CellX, CellY, HalfW, HalfH, R1, MinI, MaxI, MinJ, MaxJ: Integer;
begin
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    InvalidateMinMaxQuadCache(Self);
    TerrainData.Plateau(X, Y, Circular, Radius, Apply);
    HalfW := TerrainData.Width div 2;
    HalfH := TerrainData.Height div 2;
    R1 := Succ(Integer(Radius));
    MinI := X - R1; if MinI < -HalfW then MinI := -HalfW;
    MaxI := X + R1; if MaxI > HalfW then MaxI := HalfW;
    MinJ := Y - R1; if MinJ < -HalfH then MinJ := -HalfH;
    MaxJ := Y + R1; if MaxJ > HalfH then MaxJ := HalfH;
    for I := MinI to MaxI do
    begin
      CellX := I + HalfW;
      if (CellX < 0) or (CellX >= TerrainData.Width) then Continue;
      for J := MinJ to MaxJ do
      begin
        CellY := -J + HalfH;
        if (CellY < 0) or (CellY >= TerrainData.Height) then Continue;
        TerrainData.Cliffs[CellX, CellY].NeedsUpdate := True;
        if TerrainData.Objects[CellX, CellY] <> nil then
          UpdateCliffProxyHeight(CellX, CellY);
      end;
    end;
    FHeightField.StructureChanged;
    if (not Apply) or (Abs(X) + Integer(Radius) + 2 >= HalfW) or (Abs(Y) + Integer(Radius) + 2 >= HalfH) then
      TXTerrainBorders(Borders).Plateau(X, Y, Circular, Radius, Apply);
  end;
end;
{ @end $80F710 }

{ @routine $80F848 TXTerrain_Smooth }
procedure TXTerrain.Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte);
var
  I, J, CellX, CellY, HalfW, HalfH, R1, MinI, MaxI, MinJ, MaxJ: Integer;
begin
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    InvalidateMinMaxQuadCache(Self);
    TerrainData.Smooth(X, Y, Circular, Radius);
    HalfW := TerrainData.Width div 2;
    HalfH := TerrainData.Height div 2;
    R1 := Succ(Integer(Radius));
    MinI := X - R1; if MinI < -HalfW then MinI := -HalfW;
    MaxI := X + R1; if MaxI > HalfW then MaxI := HalfW;
    MinJ := Y - R1; if MinJ < -HalfH then MinJ := -HalfH;
    MaxJ := Y + R1; if MaxJ > HalfH then MaxJ := HalfH;
    for I := MinI to MaxI do
    begin
      CellX := I + HalfW;
      if (CellX < 0) or (CellX >= TerrainData.Width) then Continue;
      for J := MinJ to MaxJ do
      begin
        CellY := -J + HalfH;
        if (CellY < 0) or (CellY >= TerrainData.Height) then Continue;
        TerrainData.Cliffs[CellX, CellY].NeedsUpdate := True;
        if TerrainData.Objects[CellX, CellY] <> nil then
          UpdateCliffProxyHeight(CellX, CellY);
      end;
    end;
    FHeightField.StructureChanged;
    if (Abs(X) + Integer(Radius) + 2 >= HalfW) or (Abs(Y) + Integer(Radius) + 2 >= HalfH) then
      TXTerrainBorders(Borders).Smooth(X, Y, Circular, Radius);
  end;
end;
{ @end $80F848 }

{ @routine $80F978 TXTerrain_RandomHeight }
procedure TXTerrain.RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single);
var
  I, J, CellX, CellY, HalfW, HalfH, R1, MinI, MaxI, MinJ, MaxJ: Integer;
begin
  if Assigned(TerrainData) and Assigned(FHeightField) then
  begin
    InvalidateMinMaxQuadCache(Self);
    TerrainData.RandomHeight(X, Y, Circular, Radius, Amplitude);
    HalfW := TerrainData.Width div 2;
    HalfH := TerrainData.Height div 2;
    R1 := Succ(Integer(Radius));
    MinI := X - R1; if MinI < -HalfW then MinI := -HalfW;
    MaxI := X + R1; if MaxI > HalfW then MaxI := HalfW;
    MinJ := Y - R1; if MinJ < -HalfH then MinJ := -HalfH;
    MaxJ := Y + R1; if MaxJ > HalfH then MaxJ := HalfH;
    for I := MinI to MaxI do
    begin
      CellX := I + HalfW;
      if (CellX < 0) or (CellX >= TerrainData.Width) then Continue;
      for J := MinJ to MaxJ do
      begin
        CellY := -J + HalfH;
        if (CellY < 0) or (CellY >= TerrainData.Height) then Continue;
        TerrainData.Cliffs[CellX, CellY].NeedsUpdate := True;
        if TerrainData.Objects[CellX, CellY] <> nil then
          UpdateCliffProxyHeight(CellX, CellY);
      end;
    end;
    FHeightField.StructureChanged;
    if (Abs(X) + Integer(Radius) + 2 >= HalfW) or (Abs(Y) + Integer(Radius) + 2 >= HalfH) then
      TXTerrainBorders(Borders).RandomHeight(X, Y, Circular, Radius, Amplitude);
  end;
end;
{ @end $80F978 }

{ @routine $80FAAC TXTerrain_LoadAsBinary }
procedure TXTerrain.LoadAsBinary(Stream: TStream; Legacy: Boolean);
var HasBorders: Integer;
begin
  if Assigned(TerrainData) then
  begin
    InvalidateMinMaxQuadCache(Self);
    Stream.Read(HasBorders, 4);
    TerrainData.LoadAsBinary(Stream, Legacy);
    FWidth := TerrainData.Width;
    FHeight := TerrainData.Height;
    if HasBorders > 0 then TXTerrainBorders(Borders).LoadFromStream(Stream, Legacy)
    else TXTerrainBorders(Borders).SetEnabled(False);
    Update;
  end;
end;
{ @end $80FAAC }

{ @routine $80FB2C TXTerrain_SaveAsBinary }
procedure TXTerrain.SaveAsBinary(Stream: TStream);
var HasBorders: Integer;
begin
  if Assigned(TerrainData) then
  begin
    HasBorders := Ord(TXTerrainBorders(Borders).Enabled);
    Stream.Write(HasBorders, 4);
    TerrainData.SaveAsBinary(Stream);
    if HasBorders > 0 then TXTerrainBorders(Borders).SaveToStream(Stream);
  end;
end;
{ @end $80FB2C }

{ @routine $80FB80 TXTerrain_AddCliff }
procedure TXTerrain.AddCliff(Proxy: TXCliffProxy);
begin
  SpacePartition.AddChild(Proxy);
  if Proxy.MasterObject <> nil then
  begin
    if TXCliffBlock(Proxy.MasterObject).Mesh.Material.LibMaterial.Tag <> ShaderLODs.MaxDist then
    begin
      ShaderLODs.Get(0).SetMaxDist(TXCliffBlock(Proxy.MasterObject).Mesh.Material.LibMaterial.Tag);
      ShaderLODs.CalcMinMax;
    end;
    TXSpaceChild(Proxy.FSpatialData).FRenderCallbacks := TXRenderShaderLODList(TXSpacePartition(SpacePartition).FShaderPools.RequestPoolFor(
      ShaderLODs, TXCliffBlock(Proxy.MasterObject).Mesh.Material.LibMaterial,
      TXSpacePartition(SpacePartition).DoRenderCliffPool, TXSpacePartition(SpacePartition).DoRenderCliffPool, 0));
  end;
end;
{ @end $80FB80 }

{ @routine $80FC44 TXTerrain_AddWater }
procedure TXTerrain.AddWater(Proxy: TXWaterProxy);
begin
  SpacePartition.AddChild(Proxy);
  if Proxy <> nil then
  begin
    TXSpaceChild(Proxy.FSpatialData).FNearRenderGroup := TXSpacePartition(SpacePartition).FNearPools.RequestPoolFor(WaterManager, nil,
      0, WaterManager.GetCurrentMaxDist, TXSpacePartition(SpacePartition).DoRenderWaterPool);
    TXSpaceChild(Proxy.FSpatialData).FNearRenderGroup.RenderData := 100;
    WaterManager.ReflectionObject := TXSpaceChild(Proxy.FSpatialData).FNearRenderGroup;
  end;
end;
{ @end $80FC44 }

{ @routine $80FCB4 TXTerrain_RayCastIntersectBorders }
function TXTerrain.RayCastIntersectBorders(X, Y: Single): Single;
var Grid: TXTerrainDataLite;
  GridX, GridY, FloorX, FloorY, HalfWidth, HalfHeight: Integer;
  Plane: TVector4f;
  A, B, C: TAffineVector;
begin
  Grid := nil;
  GridX := 0;
  GridY := 0;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  HalfWidth := Width div 2;
  HalfHeight := Height div 2;
  if X < -HalfWidth then
  begin
    if Y < -HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorthWest];
      GridX := FloorX + HalfWidth + Grid.Height;
      GridY := FloorY + HalfHeight + Grid.Width;
    end
    else if Y > HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouthWest];
      GridX := FloorX + HalfWidth + Grid.Height;
      GridY := FloorY - HalfHeight;
    end
    else
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdWest];
      GridX := FloorX + HalfWidth + Grid.Height;
      GridY := FloorY + HalfHeight;
    end;
  end
  else if X > HalfWidth then
  begin
    if Y < -HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorthEast];
      GridX := FloorX - HalfWidth;
      GridY := FloorY + HalfHeight + Grid.Width;
    end
    else if Y > HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouthEast];
      GridX := FloorX - HalfWidth;
      GridY := FloorY - HalfHeight;
    end
    else
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdEast];
      GridX := FloorX - HalfWidth;
      GridY := FloorY + HalfHeight;
    end;
  end
  else
  begin
    if Y < -HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorth];
      GridX := FloorX + HalfWidth;
      GridY := FloorY + HalfHeight + Grid.Width;
    end
    else if Y > HalfHeight then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouth];
      GridX := FloorX + HalfWidth;
      GridY := FloorY - HalfHeight;
    end;
  end;
  if Assigned(Grid) then
  begin
    if GridX = -1 then GridX := 0;
    if GridY = -1 then GridY := 0;
    SetVector(A, FloorY + 1, Grid.GetHeightData(GridY + 1, GridX), FloorX + 1);
    SetVector(B, FloorY, Grid.GetHeightData(GridY, GridX + 1), FloorX);
    if (Y + Height - FloorY) + 1 - (X + Width - FloorX) > 1 then
      SetVector(C, FloorY + 1, Grid.GetHeightData(GridY + 1, GridX + 1), FloorX)
    else SetVector(C, FloorY, Grid.GetHeightData(GridY, GridX), FloorX + 1);
    Plane := PlaneMake(A, B, C);
    Result := -(Plane[0] * FloorY + Plane[2] * FloorX + Plane[3]) / Plane[1];
  end
  else Result := 0;
end;
{ @end $80FCB4 }

{ @routine $80FFE0 TXTerrain_GetGridHeight }
function TXTerrain.RayCastIntersect(X, Y: Single): Single; // @identity GetGridHeight
var
  SubX, SubY: Integer;
  WorldX, WorldY: Single;
  CornerX, CornerY, GridX, GridY: Integer;
  FloorX, FloorY: Integer;
  HalfCliff: Boolean;
  HalfWidth, HalfHeight: Integer;
  Plane: TVector4f;
  A, B, C: TAffineVector;
begin
  Y := -Y;
  HalfWidth := Width div 2;
  HalfHeight := Height div 2;
  if (X < -HalfWidth) or (X > HalfWidth) or (Y < -HalfHeight) or (Y > HalfHeight) then
  begin
    Result := RayCastIntersectBorders(X, Y);
    Exit;
  end;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  GridX := FloorX + HalfWidth;
  GridY := OSWGeometry.Floor(-Y) + HalfHeight;
  if Y = FloorY then GridY := GridY - 1;
  SetVector(A, FloorX + 1, TerrainData.GetHeightData(GridX + 1, GridY), FloorY + 1);
  SetVector(B, FloorX, TerrainData.GetHeightData(GridX, GridY + 1), FloorY);
  if (X - FloorX) + 1 - (Y - FloorY) > 1 then
    SetVector(C, FloorX + 1, TerrainData.GetHeightData(GridX + 1, GridY + 1), FloorY)
  else SetVector(C, FloorX, TerrainData.GetHeightData(GridX, GridY), FloorY + 1);
  SubX := OSWGeometry.Floor(2 * X + Width);
  SubY := OSWGeometry.Floor(2 * Y + Height);
  with FHeightField do
    HalfCliff := IsRamped(SubX, SubY) or IsRamped(SubX - 2, SubY) or
      IsRamped(SubX + 2, SubY) or IsRamped(SubX, SubY - 2) or IsRamped(SubX, SubY + 2);
  if HalfCliff then
  begin
    A[1] := FHeightField.GetHeightValue(GridX + 1 - HalfWidth, GridY - HalfHeight);
    B[1] := FHeightField.GetHeightValue(GridX - HalfWidth, GridY + 1 - HalfHeight);
    if (X - FloorX) + 1 - (Y - FloorY) > 1 then
      SetVector(C, FloorX + 1, FHeightField.GetHeightValue(GridX + 1 - HalfWidth, GridY + 1 - HalfHeight), FloorY)
    else SetVector(C, FloorX, FHeightField.GetHeightValue(GridX - HalfWidth, GridY - HalfHeight), FloorY + 1);
  end;
  Plane := PlaneMake(A, B, C);
  Result := -(Plane[0] * X + Plane[2] * Y + Plane[3]) / Plane[1];
  if not HalfCliff then
  begin
    WorldX := X + HalfWidth;
    WorldY := Y + HalfHeight;
    GridX := OSWGeometry.Trunc(WorldX);
    GridY := OSWGeometry.Trunc(WorldY);
    if WorldY - GridY > 0.5 then CornerY := 1 else CornerY := 0;
    if WorldX - GridX > 0.5 then CornerX := 1 else CornerX := 0;
    Result := Result + TerrainData.GetCliffInf(GridX, GridY).Corners[CornerX, CornerY];
  end;
end;
{ @end $80FFE0 }

{ @routine $810498 TXTerrain_RayCastIntersect2 }
function TXTerrain.RayCastIntersect2(X, Y: Single): Single;
var
  SubX, SubY: Integer;
  WorldX, WorldY: Single;
  CornerX, CornerY, GridX, GridY: Integer;
  FloorX, FloorY: Integer;
  HalfCliff: Boolean;
  A, B, C: TAffineVector;
  Plane: TVector4f;
begin
  Y := -Y;
  if (X < -Width * 0.5) or (X > Width * 0.5) or (Y < -Height * 0.5) or (Y > Height * 0.5) then
  begin
    Result := RayCastIntersectBorders(X, Y);
    Exit;
  end;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  GridX := FloorX + Width div 2;
  GridY := OSWGeometry.Floor(-Y) + Height div 2;
  with TerrainData do
  begin
    SetVector(A, FloorX + 1, GetHeightData(GridX + 1, GridY), FloorY + 1);
    SetVector(B, FloorX, GetHeightData(GridX, GridY + 1), FloorY);
    if X - FloorX > Y - FloorY then
      SetVector(C, FloorX + 1, GetHeightData(GridX + 1, GridY + 1), FloorY)
    else SetVector(C, FloorX, GetHeightData(GridX, GridY), FloorY + 1);
  end;
  SubX := OSWGeometry.Floor(2 * X + Width);
  SubY := OSWGeometry.Floor(2 * Y + Height);
  with FHeightField do
    HalfCliff := IsRamped(SubX, SubY) or IsRamped(SubX - 2, SubY) or
      IsRamped(SubX + 2, SubY) or IsRamped(SubX, SubY - 2) or IsRamped(SubX, SubY + 2);
  if HalfCliff then
  begin
    A[1] := FHeightField.GetHeightValue(GridX + 1 - Width div 2, GridY - Height div 2);
    B[1] := FHeightField.GetHeightValue(GridX - Width div 2, GridY + 1 - Height div 2);
    if X - FloorX > Y - FloorY then
      C[1] := FHeightField.GetHeightValue(GridX + 1 - Width div 2, GridY + 1 - Height div 2)
    else C[1] := FHeightField.GetHeightValue(GridX - Width div 2, GridY - Height div 2);
  end;
  Plane := PlaneMake(A, B, C);
  Result := -(Plane[0] * X + Plane[2] * Y + Plane[3]) / Plane[1];
  if not HalfCliff then
  begin
    WorldX := X + Width div 2;
    WorldY := Y + Height div 2;
    GridX := OSWGeometry.Trunc(WorldX);
    GridY := OSWGeometry.Trunc(WorldY);
    if WorldY - GridY > 0.5 then CornerY := 1 else CornerY := 0;
    if WorldX - GridX > 0.5 then CornerX := 1 else CornerX := 0;
    Result := Result + TerrainData.GetCliffInf(GridX, GridY).Corners[CornerX, CornerY];
  end;
end;
{ @end $810498 }

function TXTerrain.RayCastIntersect(X, Y, Angle: Single; var Direction, Normal: TAffineVector; NormalOffset: Byte): Single;
type
  TPoint2f = record X, Y: Single end;
const
  FirstOffsetX: array[0..5] of ShortInt = (-1, 0, 1, 1, 0, -1);
  FirstOffsetY: array[0..5] of ShortInt = (0, 1, 1, 0, -1, -1);
  SecondOffsetX: array[0..5] of ShortInt = (0, 1, 1, 0, -1, -1);
  SecondOffsetY: array[0..5] of ShortInt = (1, 1, 0, -1, -1, 0);
var
  CX, CY, GridX, GridY, I, X1, Y1, X2, Y2: Integer;
  Origin, Ray: TVector;
  A, B, C: TAffineVector;
  Hit: TVector;
  U, V, W: TPoint2f;
  DX, DY, DZ: Single;
  Plane: TVector;

  function FETF(A, B: Single): Boolean;
  begin
    Result := False;
    if Abs(A - B) < 0.00001 then Result := True;
  end;

  function Clamp(Value: Single): Single;
  begin
    if Value >= 0 then Result := Value - 0.000005
    else Result := Value + 0.000005;
  end;

  function ProductToSign(P, Q: TPoint2f): ShortInt;
  begin
    Result := OSWGeometry.Sign(P.X * Q.Y - Q.X * P.Y);
  end;

begin
  Result := 0;
  if not Assigned(TerrainData) or (X < -Width div 2) or (X > Width div 2) or
    (Y < -Height div 2) or (Y > Height div 2) then Exit;
  SetRoundMode(rmNearest);
  CX := OSWGeometry.Round(X);
  CY := OSWGeometry.Round(Y);
  if FETF(OSWGeometry.Frac(X), 0) or FETF(OSWGeometry.Frac(X), 0.5) then X := Clamp(X);
  if FETF(OSWGeometry.Frac(Y), 0) or FETF(OSWGeometry.Frac(Y), 0.5) then Y := Clamp(Y);
  for I := 0 to 5 do
  begin
    X1 := CX + FirstOffsetX[I]; Y1 := CY + FirstOffsetY[I];
    X2 := CX + SecondOffsetX[I]; Y2 := CY + SecondOffsetY[I];
    if (X1 < -Width div 2) or (X1 > Width div 2) or (Y1 < -Height div 2) or (Y1 > Height div 2) then Continue;
    if (X2 < -Width div 2) or (X2 > Width div 2) or (Y2 < -Height div 2) or (Y2 > Height div 2) then Continue;
    U.X := X1 - X; U.Y := Y1 - Y;
    V.X := X2 - X; V.Y := Y2 - Y;
    W.X := CX - X; W.Y := CY - Y;
    with TerrainData do
      if (ProductToSign(U, V) = ProductToSign(V, W)) and
        (ProductToSign(V, W) = ProductToSign(W, U)) then
      begin
        GridX := X1 + Width div 2; GridY := Y1 + Height div 2;
        SetVector(A, X1, Y1, GetHeightData(GridX, GridY) + GetCliffInf(GridX, Self.Height - GridY).Corners[0, 0]);
        GridX := X2 + Width div 2; GridY := Y2 + Height div 2;
        SetVector(B, X2, Y2, GetHeightData(GridX, GridY) + GetCliffInf(GridX, Self.Height - GridY).Corners[0, 0]);
        Break;
      end;
  end;
  with TerrainData do
  begin
    GridX := CX + Width div 2; GridY := CY + Height div 2;
    SetVector(C, CX, CY, GetHeightData(GridX, GridY) + GetCliffInf(GridX, Self.Height - GridY).Corners[0, 0]);
  end;
  SetVector(Origin, X, Y, 20, 0);
  SetVector(Ray, 0, 0, -1, 0);
  SetVector(Hit, NullVector, 0);
  SetVector(Direction, NullVector);
  SetVector(Normal, NullVector);
  RayCastTriangleIntersect(Origin, Ray, A, B, C, @Hit, nil);
  Normal := CalcPlaneNormal(A, B, C);
  NegateVector(Normal);
  SetVector(Normal, VectorAdd(Normal, AffineVectorMake(0, 0, NormalOffset)));
  Angle := OSWGeometry.DegToRad(Angle);
  DX := Cos(Angle);
  DY := Sin(Angle);
  Plane := PlaneMake(A, B, C);
  DZ := -(Plane[0] * DX + Plane[1] * DY + Plane[3]) / Plane[2];
  SetVector(Direction, DX, DY, DZ);
  NormalizeVector(Direction);
  Result := Hit[2];
end;

{ @routine $81096C TXTerrain_GetMinMaxHeightInQuad }
procedure TXTerrain.GetMinMaxHeightInQuad(var Minimum, Maximum: Single; const Quad: TXQuadrangle);
var
  TD: TXTerrainData;
  BlockSize, HalfBlocksX, HalfBlocksY, BlocksW, BlocksH: Integer;
  MinX, MaxX, MinY, MaxY, MinBX, MaxBX, MinBY, MaxBY, I, X, Y, SlotIdx: Integer;
  InvBlockSize, QMinX, QMaxX, QMinZ, QMaxZ, V, LocalMin, LocalMax: Single;
  HadOutOfBounds, CurChangedFlag: Boolean;
  CurBlockBoundsPtr: Pointer;
  ColPtr: PXMinMaxQuadInf;
  CacheSlot: PMinMaxQuadCacheSlot;
begin
  TD := TerrainData;
  if (TD = nil) or (TD.BlockSize <= 0) then
  begin
    Minimum := 3.4e38;
    Maximum := -3.4e38;
    Exit;
  end;

  BlockSize := TD.BlockSize;
  InvBlockSize := 1.0 / BlockSize;

  QMinX := Quad[0][0];
  QMaxX := QMinX;
  QMinZ := Quad[0][2];
  QMaxZ := QMinZ;
  for I := 1 to 3 do
  begin
    V := Quad[I][0];
    if V < QMinX then QMinX := V
    else if V > QMaxX then QMaxX := V;
    V := Quad[I][2];
    if V < QMinZ then QMinZ := V
    else if V > QMaxZ then QMaxZ := V;
  end;

  MinX := OSWGeometry.Floor(QMinX * InvBlockSize);
  MaxX := OSWGeometry.Ceil(QMaxX * InvBlockSize);
  MinY := OSWGeometry.Floor(QMinZ * InvBlockSize);
  MaxY := OSWGeometry.Ceil(QMaxZ * InvBlockSize);

  HalfBlocksX := (Width div 2) div BlockSize;
  HalfBlocksY := (Height div 2) div BlockSize;
  BlocksW := TD.Width div BlockSize + 1;
  if Length(TD.BlockBounds) < BlocksW then
    BlocksW := Length(TD.BlockBounds);
  if BlocksW > 0 then
  begin
    BlocksH := TD.Height div BlockSize + 1;
    if Length(TD.BlockBounds[0]) < BlocksH then
      BlocksH := Length(TD.BlockBounds[0]);
  end
  else
    BlocksH := 0;

  MinBX := MinX + HalfBlocksX;
  MaxBX := MaxX + HalfBlocksX;
  MinBY := HalfBlocksY - MaxY;
  MaxBY := HalfBlocksY - MinY;

  if (MinBX > MaxBX) or (MinBY > MaxBY) then
  begin
    Minimum := 3.4e38;
    Maximum := -3.4e38;
    Exit;
  end;

  HadOutOfBounds := (MinBX < 0) or (MaxBX >= BlocksW) or (MinBY < 0) or (MaxBY >= BlocksH);
  if MinBX < 0 then MinBX := 0;
  if MaxBX >= BlocksW then MaxBX := BlocksW - 1;
  if MinBY < 0 then MinBY := 0;
  if MaxBY >= BlocksH then MaxBY := BlocksH - 1;

  CurChangedFlag := (FHeightField <> nil) and FHeightField.ChangedFlag;
  CurBlockBoundsPtr := Pointer(TD.BlockBounds);

  // 2-slot LRU cache (avoids FarQuad/VisibleQuad thrashing inside CalculateQuadrangle)
  for SlotIdx := 0 to 1 do
  begin
    CacheSlot := @gMinMaxQuadCache[SlotIdx];
    if CacheSlot^.Valid and (CacheSlot^.Terrain = Pointer(Self)) then
    begin
      if (CacheSlot^.TerrainData <> Pointer(TD)) or
         (CacheSlot^.BlockBoundsPtr <> CurBlockBoundsPtr) or
         (CacheSlot^.Width <> Width) or
         (CacheSlot^.Height <> Height) or
         (CacheSlot^.BlockSize <> BlockSize) or
         (CacheSlot^.BoundsValidSnap and (not TD.BoundsValid)) or
         ((not CacheSlot^.TextureDirtySnap) and TD.TextureDirty) or
         ((not CacheSlot^.ChangedFlagSnap) and CurChangedFlag) then
        CacheSlot^.Valid := False
      else
      begin
        if TD.BoundsValid then CacheSlot^.BoundsValidSnap := True;
        if not TD.TextureDirty then CacheSlot^.TextureDirtySnap := False;
        if not CurChangedFlag then CacheSlot^.ChangedFlagSnap := False;
        if (CacheSlot^.MinBX = MinBX) and
           (CacheSlot^.MaxBX = MaxBX) and
           (CacheSlot^.MinBY = MinBY) and
           (CacheSlot^.MaxBY = MaxBY) and
           (CacheSlot^.HadOutOfBounds = HadOutOfBounds) then
        begin
          Minimum := CacheSlot^.MinHeight;
          Maximum := CacheSlot^.MaxHeight;
          gMinMaxQuadCacheNext := 1 - SlotIdx;
          Exit;
        end;
      end;
    end;
  end;

  if HadOutOfBounds then
  begin
    LocalMin := 0.0;
    LocalMax := 0.0;
  end
  else
  begin
    LocalMin := 3.4e38;
    LocalMax := -3.4e38;
  end;

  if (MinBX <= MaxBX) and (MinBY <= MaxBY) then
  begin
    for X := MinBX to MaxBX do
    begin
      ColPtr := PXMinMaxQuadInf(@TD.BlockBounds[X, MinBY]);
      for Y := MinBY to MaxBY do
      begin
        if not ColPtr^.Valid then
          TD.UpdateMinMaxHeightData(X, Y);
        if ColPtr^.MinHeight < LocalMin then
          LocalMin := ColPtr^.MinHeight;
        if ColPtr^.MaxHeight > LocalMax then
          LocalMax := ColPtr^.MaxHeight;
        Inc(ColPtr);
      end;
    end;
  end;

  SlotIdx := gMinMaxQuadCacheNext;
  gMinMaxQuadCacheNext := 1 - SlotIdx;
  gMinMaxQuadCache[SlotIdx].Valid := True;
  gMinMaxQuadCache[SlotIdx].Terrain := Pointer(Self);
  gMinMaxQuadCache[SlotIdx].TerrainData := Pointer(TD);
  gMinMaxQuadCache[SlotIdx].BlockBoundsPtr := CurBlockBoundsPtr;
  gMinMaxQuadCache[SlotIdx].Width := Width;
  gMinMaxQuadCache[SlotIdx].Height := Height;
  gMinMaxQuadCache[SlotIdx].BlockSize := BlockSize;
  gMinMaxQuadCache[SlotIdx].BoundsValidSnap := TD.BoundsValid;
  gMinMaxQuadCache[SlotIdx].TextureDirtySnap := TD.TextureDirty;
  gMinMaxQuadCache[SlotIdx].ChangedFlagSnap := CurChangedFlag;
  gMinMaxQuadCache[SlotIdx].MinBX := MinBX;
  gMinMaxQuadCache[SlotIdx].MaxBX := MaxBX;
  gMinMaxQuadCache[SlotIdx].MinBY := MinBY;
  gMinMaxQuadCache[SlotIdx].MaxBY := MaxBY;
  gMinMaxQuadCache[SlotIdx].HadOutOfBounds := HadOutOfBounds;
  gMinMaxQuadCache[SlotIdx].MinHeight := LocalMin;
  gMinMaxQuadCache[SlotIdx].MaxHeight := LocalMax;

  Minimum := LocalMin;
  Maximum := LocalMax;
end;
{ @end $81096C }

{ @routine $810B70 TXTerrain_RayCastIntersect }
function TXTerrain.RayCastIntersect(const RayStart, RayVector: TVector;
  IntersectPoint, IntersectNormal: PVector4f): Boolean;
var
  Side: Single;
  Behind: Boolean;
  Position, Previous, FineStep: TVector;
  HeightAtPoint: Single;
  HalfX, HalfY, MaxX, MaxY, I: Integer;
  UnreferencedRayLocal: array[0..3] of Byte; // Four unused bytes between HeightAtPoint and Step in the FPC frame.
  Step, Finish: TVector;
  Closest, OnEdge, OnRay: TAffineVector;
  Corners: TQuad;
begin
  Result := True;
  if VectorNorm(RayVector) < XMath.Epsilon then Exit;
  MaxX := Width + OSWGeometry.Round(TXTerrainBorders(Borders).BorderSize * 2);
  MaxY := Height + OSWGeometry.Round(TXTerrainBorders(Borders).BorderSize * 2);
  HalfX := MaxX div 2;
  HalfY := MaxY div 2;
  Step := VectorScale(RayVector, 2);
  FineStep := Step;
  Position := RayStart;
  Previous := Position;
  SetVector(Corners[0], XMath.Epsilon, 0, XMath.Epsilon);
  SetVector(Corners[1], MaxX - XMath.Epsilon, 0, XMath.Epsilon);
  SetVector(Corners[2], MaxX - XMath.Epsilon, 0, MaxY - XMath.Epsilon);
  SetVector(Corners[3], XMath.Epsilon, 0, MaxY - XMath.Epsilon);
  for I := 0 to 3 do
  begin
    Corners[I][0] := Corners[I][0] - HalfX;
    Corners[I][2] := Corners[I][2] - HalfY;
    Corners[I][1] := RayCastIntersect(Corners[I][0], Corners[I][2]);
  end;
  if RayCastIntersect(RayStart[0], RayStart[2]) < RayStart[1] then Side := 1
  else Side := -1;
  while True do
  begin
    Behind := True;
    for I := 0 to 3 do
      if VectorAngleCosine(AffineVectorMake(RayVector),
        VectorSubtract(Corners[I], AffineVectorMake(Position))) > 0 then
        Behind := False;
    if Behind then
    begin
      Result := False;
      if IntersectPoint <> nil then
      begin
        Side := 3.4e38;
        Closest := Corners[0];
        Finish := VectorAdd(Previous, FineStep);
        for I := 0 to 3 do
        begin
          SegmentSegmentClosestPoint(Corners[I], Corners[(I + 1) mod 4],
            AffineVectorMake(Previous), AffineVectorMake(Finish), OnEdge, OnRay);
          if PointSegmentDistance(OnEdge, AffineVectorMake(Previous), AffineVectorMake(Finish)) < Side then
          begin
            Side := PointSegmentDistance(OnEdge, AffineVectorMake(Previous), AffineVectorMake(Finish));
            Closest := OnEdge;
          end;
        end;
        IntersectPoint^ := VectorMake(Closest[0], Closest[1], Closest[2], 0);
      end;
      Exit;
    end;
    HeightAtPoint := RayCastIntersect(Position[0], Position[2]);
    if (HeightAtPoint - Position[1]) * Side >= 0 then
    begin
      if IntersectPoint = nil then Exit;
      FineStep := VectorScale(Step, -0.5);
      while VectorLength(FineStep) >= FRayCastPrecison do
      begin
        HeightAtPoint := RayCastIntersect(Position[0], Position[2]);
        if (HeightAtPoint - Position[1]) * Side <= 0 then
        begin
          ScaleVector(FineStep, -1);
          Side := -Side;
        end;
        if not IsInRangeI(HalfX + OSWGeometry.Round(Position[0]), 0, MaxX) then Break;
        if not IsInRangeI(HalfY + OSWGeometry.Round(-Position[2]), 0, MaxY) then Break;
        Position := VectorAdd(Position, FineStep);
        ScaleVector(FineStep, 0.5);
      end;
      if IsInRangeI(HalfX + OSWGeometry.Round(Position[0]), 0, MaxX) and
        IsInRangeI(HalfY + OSWGeometry.Round(-Position[2]), 0, MaxY) then
        IntersectPoint^ := Position
      else
      begin
        Result := False;
        Side := 3.4e38;
        for I := 0 to 3 do
        begin
          SegmentSegmentClosestPoint(Corners[I], Corners[(I + 1) mod 4],
            AffineVectorMake(RayStart), AffineVectorMake(Position), OnEdge, OnRay);
          if PointSegmentDistance(OnEdge, AffineVectorMake(RayStart), AffineVectorMake(Position)) < Side then
          begin
            Side := PointSegmentDistance(OnEdge, AffineVectorMake(RayStart), AffineVectorMake(Position));
            Closest := OnEdge;
          end;
        end;
        IntersectPoint^ := VectorMake(Closest[0], Closest[1], Closest[2], 0);
      end;
      Exit;
    end;
    Previous := Position;
    Position := VectorAdd(Position, Step);
  end;
  Result := False;
end;
{ @end $810B70 }

{ @routine $81118C TXTerrain_RayCastIntersectFast }
function TXTerrain.RayCastIntersectFast(X, Y: Single): Single;
var CellX, CellY: Integer;
begin
  SetRoundMode(rmNearest);
  CellX := OSWGeometry.Round(X) + Width div 2;
  CellY := OSWGeometry.Round(Y) + Height div 2;
  if FHeightField.IsRamped(CellX * 2, CellY * 2) then
    Result := TerrainData.GetHeightData(CellX, CellY) + MinCellValue(TerrainData.GetCliffInf(CellX, Height - CellY)) + 0.5
  else Result := TerrainData.GetHeightData(CellX, CellY) + TerrainData.GetCliffInf(CellX, Height - CellY).Corners[0, 0];
end;
{ @end $81118C }

{ @routine $811284 TXTerrain_GetNormal }
function TXTerrain.GetNormal(X, Y: Single): TAffineVector;
var
  IX, IY, GridX, GridY: Integer;
  A, B, C: TAffineVector;
begin
  Y := -Y;
  IX := OSWGeometry.Floor(X);
  IY := OSWGeometry.Floor(Y);
  GridX := IX + Width div 2;
  GridY := OSWGeometry.Floor(-Y) + Height div 2;
  if IY = Y then GridY := GridY - 1;
  SetVector(A, IX + 1, TerrainData.GetHeightData(GridX + 1, GridY), IY + 1);
  SetVector(B, IX, TerrainData.GetHeightData(GridX, GridY + 1), IY);
  if X - IX + 1 - (Y - IY) > 1 then
    SetVector(C, IX + 1, TerrainData.GetHeightData(GridX + 1, GridY + 1), IY)
  else
    SetVector(C, IX, TerrainData.GetHeightData(GridX, GridY), IY + 1);
  Result := VectorCrossProduct(VectorSubtract(C, A), VectorSubtract(C, B));
  if Result[1] < 0 then NegateVector(Result);
end;
{ @end $811284 }

{ @routine $811468 TXTerrain_DoRenderCover }
procedure TXTerrain.DoRenderCover(var RCI: TRenderContextInfo);
begin
  glPushMatrix;
  if ocTransformation in FHeightField.FChanges then FHeightField.RebuildMatrix;
  glMultMatrixf(FHeightField.FMatrix);
  FHeightField.RenderCover(RCI, FHeightField.VisibleMinimum, FHeightField.VisibleMaximum);
  glPopMatrix;
end;
{ @end $811468 }

{ @routine $8114B8 TXTerrain_GetOnTriVertsBorders }
procedure TXTerrain.GetOnTriVertsBorders(const Position: TAffineVector; var A, B, C: TAffineVector);
var Grid: TXTerrainDataLite;
  X, Y: Single;
  Color: TVector4f;
  GridX, GridY, FloorX, FloorY: Integer;
begin
  Grid := nil;
  GridX := 0;
  GridY := 0;
  X := Position[0];
  Y := Position[2];
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  if X < -Width * 0.5 then
  begin
    if Y < -Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorthWest];
      GridX := OSWGeometry.Floor(X) + (Width div 2) + Grid.Height;
      GridY := OSWGeometry.Floor(Y) + (Height div 2) + Grid.Width;
    end
    else if Y > Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouthWest];
      GridX := OSWGeometry.Floor(X) + (Width div 2) + Grid.Height;
      GridY := OSWGeometry.Floor(Y) - (Height div 2);
    end
    else
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdWest];
      GridX := OSWGeometry.Floor(X) + (Width div 2) + Grid.Height;
      GridY := OSWGeometry.Floor(Y) + (Height div 2);
    end;
  end
  else if X > Width * 0.5 then
  begin
    if Y < -Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorthEast];
      GridX := OSWGeometry.Floor(X) - (Width div 2);
      GridY := OSWGeometry.Floor(Y) + (Height div 2) + Grid.Width;
    end
    else if Y > Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouthEast];
      GridX := OSWGeometry.Floor(X) - (Width div 2);
      GridY := OSWGeometry.Floor(Y) - (Height div 2);
    end
    else
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdEast];
      GridX := OSWGeometry.Floor(X) - (Width div 2);
      GridY := OSWGeometry.Floor(Y) + (Height div 2);
    end;
  end
  else
  begin
    if Y < -Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdNorth];
      GridX := OSWGeometry.Floor(X) + (Width div 2);
      GridY := OSWGeometry.Floor(Y) + (Height div 2) + Grid.Width;
    end
    else if Y > Height * 0.5 then
    begin
      Grid := TXTerrainBorders(Borders).Grids[bdSouth];
      GridX := OSWGeometry.Floor(X) + (Width div 2);
      GridY := OSWGeometry.Floor(Y) - (Height div 2);
    end;
  end;
  if Assigned(Grid) then
  begin
    if GridX = -1 then GridX := 0;
    if GridY = -1 then GridY := 0;
    SetVector(B, -FloorX - 1, Grid.GetHeightData(GridY + 1, GridX), FloorY + 1);
    SetVector(C, -FloorX, Grid.GetHeightData(GridY, GridX + 1), FloorY);
    if (Y + Height - FloorY) + 1 - (X + Width - FloorX) < 1 then
      SetVector(A, -FloorX - 1, Grid.GetHeightData(GridY, GridX), FloorY)
    else
    begin
      A := B;
      B := C;
      C := A;
      SetVector(A, -FloorX, Grid.GetHeightData(GridY + 1, GridX + 1), FloorY + 1);
    end;
  end;
end;
{ @end $8114B8 }

{ @routine $81197C TXTerrain_GetOnTriVerts }
procedure TXTerrain.GetOnTriVerts(const Position: TAffineVector; var A, B, C: TAffineVector);
var
  X, Y: Single;
  Color: TVector4f;
  TexCoord: THeightFieldTexCoord;
  H00, H10, H01, H11: Single;
  FloorX, FloorY, GridX, GridY, SubX, SubY: Integer;
  HalfCliff: Boolean;
begin
  X := Position[0];
  Y := Position[2];
  if (X < -Width * 0.5) or (X > Width * 0.5) or (Y < -Height * 0.5) or (Y > Height * 0.5) then
  begin
    GetOnTriVertsBorders(Position, A, B, C);
    Exit;
  end;
  FloorX := OSWGeometry.Floor(X);
  FloorY := OSWGeometry.Floor(Y);
  GridX := FloorX + Width div 2;
  GridY := OSWGeometry.Floor(-Y) + Height div 2;
  SetVector(B, FloorX + 1, TerrainData.GetHeightData(GridX + 1, GridY), FloorY + 1);
  SetVector(C, FloorX, TerrainData.GetHeightData(GridX, GridY + 1), FloorY);
  if X - FloorX > Y - FloorY then
  begin
    A := B;
    B := C;
    C := A;
    SetVector(A, FloorX + 1, TerrainData.GetHeightData(GridX + 1, GridY + 1), FloorY);
  end
  else SetVector(A, FloorX, TerrainData.GetHeightData(GridX, GridY), FloorY + 1);
  SubX := OSWGeometry.Floor(2 * X + Width);
  SubY := OSWGeometry.Floor(2 * Y + Height);
  HalfCliff := FHeightField.IsRamped(SubX, SubY) or FHeightField.IsRamped(SubX - 2, SubY) or
     FHeightField.IsRamped(SubX + 2, SubY) or FHeightField.IsRamped(SubX, SubY - 2) or
     FHeightField.IsRamped(SubX, SubY + 2) or FHeightField.IsRamped(SubX - 2, SubY - 2) or
     FHeightField.IsRamped(SubX - 2, SubY + 2) or FHeightField.IsRamped(SubX + 2, SubY - 2) or
     FHeightField.IsRamped(SubX + 2, SubY + 2);
  if HalfCliff then
  begin
    FHeightField.OnGetHeight(GridX - Width div 2, GridY - Height div 2, H00, Color, TexCoord);
    FHeightField.OnGetHeight(GridX + 1 - Width div 2, GridY - Height div 2, H10, Color, TexCoord);
    FHeightField.OnGetHeight(GridX - Width div 2, GridY + 1 - Height div 2, H01, Color, TexCoord);
    FHeightField.OnGetHeight(GridX + 1 - Width div 2, GridY + 1 - Height div 2, H11, Color, TexCoord);
    B[1] := H10;
    C[1] := H01;
    if X - FloorX > Y - FloorY then A[1] := H11 else A[1] := H00;
  end;
end;
{ @end $81197C }

{ @routine $811E70 TXTerrain_GetOnAngleByAxisX }
function TXTerrain.GetOnAngleByAxisX(X, Y, Step: Single): Single;
begin
  Result := TerrainData.GetAngleAxisX(OSWGeometry.Floor(X) + Width div 2, OSWGeometry.Floor(-Y) + Height div 2, OSWGeometry.Round(Step));
end;
{ @end $811E70 }

{ @routine $811ED4 TXTerrain_GetOnAngleByAxisZ }
function TXTerrain.GetOnAngleByAxisZ(X, Y, Step: Single): Single;
begin
  Result := TerrainData.GetAngleAxisZ(OSWGeometry.Floor(X) + Width div 2, OSWGeometry.Floor(-Y) + Height div 2, OSWGeometry.Round(Step));
end;
{ @end $811ED4 }

function TXTerrain.GetOnRayCastNone(const X, Y, Z, Offset: Single): Single;
begin
  Result := Y;
end;

{ @routine $811F38 TXTerrain_GetOnRayCastGround }
function TXTerrain.GetOnRayCastGround(const X, Y, Z, Offset: Single): Single;
begin
  Result := RayCastIntersect2(X, -Z) + Offset;
end;
{ @end $811F38 }

{ @routine $811F68 TXTerrain_GetOnRayCastWater }
function TXTerrain.GetOnRayCastWater(const X, Y, Z, Offset: Single): Single;
var
  Ground: Single;
  Found: Boolean;
  Water: TOSWBaseSceneObject;
  Cell: TXSpaceSector;
  I: Integer;
  WaterField: TOSWBaseSceneObject;
begin
  Found := False;
  Ground := -3.4e38;
  Water := TerrainData.GetWaterProxy(OSWGeometry.Floor(X) + Width div 2, OSWGeometry.Floor(Z) + Height div 2);
  if Water <> nil then
  begin
    Found := True;
    Ground := TXWaterProxy(Water).GetWaterOffset + Water.FPosition.FCoords[1];
  end;
  Cell := TXSpacePartition(SpacePartition).GetSpaceSectorByPosition(X, Z);
  if (Cell <> nil) and (Cell.Count < gProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    for I := 0 to Cell.Count - 1 do
    begin
      if TXSpaceChild(Cell.List^[I]).FSceneObject is TXWaterField then
      begin
        WaterField := TXSpaceChild(Cell.List^[I]).FSceneObject;
        if TXWaterField(WaterField).AbsoluteY > Ground then
        begin
          Found := True;
          Ground := TXWaterField(WaterField).AbsoluteY;
        end;
      end;
    end;
  end
  else
    for I := 0 to gProject.FMap.FWaterFields.GetWaterFieldCount - 1 do
    begin
      WaterField := gProject.FMap.FWaterFields.GetByIndex(I);
      if TXWaterField(WaterField).IsOnField(X, Z) and (TXWaterField(WaterField).AbsoluteY > Ground) then
      begin
        Found := True;
        Ground := TXWaterField(WaterField).AbsoluteY;
      end;
    end;
  if Found then Result := Ground + Offset
  else Result := Y;
end;
{ @end $811F68 }

{ @routine $8120E8 TXTerrain_GetOnRayCastGroundWater }
function TXTerrain.GetOnRayCastGroundWater(const X, Y, Z, Offset: Single): Single;
var
  Ground: Single;
  Proxy: TXWaterProxy;
  Field: TXWaterField;
  Cell: TXSpaceSector;
  I: Integer;
begin
  Ground := RayCastIntersect2(X, -Z);
  Proxy := TXWaterProxy(TerrainData.GetWaterProxy(OSWGeometry.Floor(X) + Width div 2, OSWGeometry.Floor(Z) + Height div 2));
  if (Proxy <> nil) and (Proxy.GetWaterOffset + Proxy.FPosition.FCoords[1] > Ground) then
    Ground := Proxy.GetWaterOffset + Proxy.FPosition.FCoords[1];
  Cell := TXSpacePartition(SpacePartition).GetSpaceSectorByPosition(X, Z);
  if (Cell <> nil) and (Cell.Count < gProject.FMap.FWaterFields.GetWaterFieldCount) then
  begin
    for I := 0 to Cell.Count - 1 do
    begin
      if TXSpaceChild(Cell.List^[I]).FSceneObject is TXWaterField then
      begin
        Field := TXWaterField(TXSpaceChild(Cell.List^[I]).FSceneObject);
        if Field.AbsoluteY > Ground then Ground := Field.AbsoluteY;
      end;
    end;
  end
  else
    for I := 0 to gProject.FMap.FWaterFields.GetWaterFieldCount - 1 do
    begin
      Field := gProject.FMap.FWaterFields.GetByIndex(I);
      if Field.IsOnField(X, Z) and (Field.AbsoluteY > Ground) then
        Ground := Field.AbsoluteY;
    end;
  Result := Ground + Offset;
end;
{ @end $8120E8 }

// @unit-initialization $8122A0
// @unit-finalization $812270
initialization
end.
