unit XTerrainDataLite;

interface

uses OSWVectorTypes, XTile, Classes, XMath, OSWGeometry, XTerrainData, XBrush;

type
  TXTerrainDataLiteChange = (tdlcHeights, tdlcTiles); // @size $01
  TXTerrainDataLiteChanges = set of TXTerrainDataLiteChange; // @size $01
  TXTerrainDataLite = class;
  TTerrainDataLiteChangeQuadEvent = procedure(const TDL: TXTerrainDataLite; X, Y: Integer; Change: TXTerrainDataLiteChange) of object;

  TTerrainDataLiteChangeAreaEvent = procedure(const tdl: TXTerrainDataLite; x1, y1, x2, y2: Integer; change: TXTerrainDataLiteChange) of object;

  TXTerrainDataLite = class(TObject) // @size $28
  public
    Width: Integer; // @offset $04
    Height: Integer; // @offset $08
    FReserved0C: Cardinal; // @offset $0C
    Surfaces: array of array of TXTileInf; // @offset $10
    Heights: array of array of Single; // @offset $14
    OnChange: TNotifyEvent; // @offset $18
    OnCellChange: TTerrainDataLiteChangeQuadEvent; // @offset $20
    constructor Create; // @addr $59B6E8
    destructor Destroy; override; // @addr $59B724
    function CheckRange(X, Y: Integer): Boolean; // @addr $59B780
    function IsInRange(X, Y: Integer): Boolean; // @addr $59B7CC
    function MakeTileCalculations: TVector4i; // @unbound
    procedure SetMapWidth(Value: Integer); // @unbound
    procedure SetMapHeight(Value: Integer); // @unbound
    procedure SetColorData(X, Y: Integer; Value: TVector4f); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    function GetColorData(X, Y: Integer): TVector4f; // @addr $59B808 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, void *Result);"
    function GetTileInf(X, Y: Integer): TXTileInf; // @addr $59B854 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, void *Result);"
    procedure SetTileInf(X, Y: Integer; Value: TXTileInf); // @addr $59B8A4 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, void *Value);"
    function GetHeightData(X, Y: Integer): Single; // @addr $59B8FC
    procedure SetHeightData(X, Y: Integer; Value: Single); // @addr $59B934
    procedure ResetTileData(Value: Byte); // @addr $59B96C
    procedure ResetSmoothHeight; // @unbound
    procedure ResetRandomHeight; // @unbound
    procedure ResetHeightData(Value: Single); // @addr $59BA08
    procedure SetSize(NewWidth, NewHeight: Integer); // @addr $59BA44
    procedure RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $59BAB0
    procedure LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $59BAD0
    procedure Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean); // @addr $59BAF8
    function GetRightHeight(X, Y: Integer): Single; // @addr $59BC80
    procedure Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte); // @addr $59BD88
    procedure QuadraticSeed(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single); // @addr $59BE50
    procedure RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single); // @addr $59C000
    procedure LoadAsBinary(Stream: TStream; Legacy: Boolean); // @addr $59C17C
    procedure SaveAsBinary(Stream: TStream); // @addr $59C32C
    procedure DoOnDestroyTerrainData; // @addr $59CA0C
    procedure DoOnChangeTerrainDataQuad(X, Y: Integer; Change: TXTerrainDataLiteChange); // @addr $59CA20
    procedure SetTileData(const Brush: TXTerrainUnion; var AffectedRadius: Byte); // @addr $59C900
    procedure SetColorsData(X, Y: Integer; Radius: Byte; Circular: Boolean; Mode: TXBrushColorOp; Color: TVector4f; Blend: Boolean; Exponent: Single); // @addr $59C704 @ida "void __userpurge $name(void *Self@<eax>, int X@<edx>, int Y@<ecx>, float Exponent, bool Blend, float *Color, unsigned char Mode, bool Circular, unsigned char Radius);"
  end;

implementation

uses SysUtils, OSWApplicationFileIO;

{ @routine $59B6E8 TXTerrainDataLite_Create }
constructor TXTerrainDataLite.Create;
begin
  Width := 0;
  Height := 0;
  OnChange := nil;
  OnCellChange := nil;
end;
{ @end $59B6E8 }

{ @routine $59B724 TXTerrainDataLite_Destroy }
destructor TXTerrainDataLite.Destroy;
begin
  DoOnDestroyTerrainData;
  SetLength(Surfaces, 0);
  SetLength(Heights, 0);
  inherited Destroy;
end;
{ @end $59B724 }

function TXTerrainDataLite.MakeTileCalculations: TVector4i;
var
  X, Y, I: Integer;

  function Norm(const Tile: TXTileInf): Byte;
  var
    Materials: set of Byte;
    Index: Byte;
  begin
    Materials := [];
    Include(Materials, Tile.Corners[0, 0]);
    Include(Materials, Tile.Corners[0, 1]);
    Include(Materials, Tile.Corners[1, 0]);
    Include(Materials, Tile.Corners[1, 1]);
    Result := 0;
    for Index := 0 to 255 do
      if Index in Materials then Inc(Result);
  end;

begin
  for I := 0 to 3 do Result[I] := 0;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
      Inc(Result[Norm(Surfaces[X, Y]) - 1]);
end;

{ @routine $59B780 TXTerrainDataLite_CheckRange }
function TXTerrainDataLite.CheckRange(X, Y: Integer): Boolean;
var W, H: Integer;
begin
  W := Width div 2;
  H := Height div 2;
  Result := IsInRangeI(X, -W, W) and IsInRangeI(Y, -H, H);
end;
{ @end $59B780 }

{ @routine $59B7CC TXTerrainDataLite_IsInRange }
function TXTerrainDataLite.IsInRange(X, Y: Integer): Boolean;
begin
  Result := IsInRangeI(X, 0, Width * 2 - 1) and IsInRangeI(Y, 0, Height * 2 - 1);
end;
{ @end $59B7CC }

{ @routine $59B808 TXTerrainDataLite_GetColorData }
function TXTerrainDataLite.GetColorData(X, Y: Integer): TVector4f;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Surfaces[X, Y].Color
  else Result := cNullTileInf.Color;
end;
{ @end $59B808 }

procedure TXTerrainDataLite.SetColorData(X, Y: Integer; Value: TVector4f);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
  begin
    Surfaces[X, Y].Color := Value;
    DoOnChangeTerrainDataQuad(X, Y, tdlcTiles);
  end;
end;

{ @routine $59B854 TXTerrainDataLite_GetTileInf }
function TXTerrainDataLite.GetTileInf(X, Y: Integer): TXTileInf;
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
    Result := Surfaces[X, Y]
  else Result := cNullTileInf;
end;
{ @end $59B854 }

{ @routine $59B8A4 TXTerrainDataLite_SetTileInf }
procedure TXTerrainDataLite.SetTileInf(X, Y: Integer; Value: TXTileInf);
begin
  if (X > -1) and (X < Width) and (Y > -1) and (Y < Height) then
  begin
    Surfaces[X, Y] := Value;
    DoOnChangeTerrainDataQuad(X, Y, tdlcTiles);
  end;
end;
{ @end $59B8A4 }

{ @routine $59B8FC TXTerrainDataLite_GetHeightData }
function TXTerrainDataLite.GetHeightData(X, Y: Integer): Single;
begin
  if (X > -1) and (X < Width + 1) and (Y > -1) and (Y < Height + 1) then
    Result := Heights[X, Y]
  else Result := 0;
end;
{ @end $59B8FC }

{ @routine $59B934 TXTerrainDataLite_SetHeightData }
procedure TXTerrainDataLite.SetHeightData(X, Y: Integer; Value: Single);
begin
  if (X > -1) and (X < Width + 1) and (Y > -1) and (Y < Height + 1) then
  begin
    Heights[X, Y] := Value;
    DoOnChangeTerrainDataQuad(X, Y, tdlcHeights);
  end;
end;
{ @end $59B934 }

{ @routine $59B96C TXTerrainDataLite_ResetTileData }
procedure TXTerrainDataLite.ResetTileData(Value: Byte);
var X, Y: Integer;
begin
  Randomize;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      with Surfaces[X, Y] do
      begin
        Corners[0, 0] := Value;
        Corners[1, 0] := Value;
        Corners[0, 1] := Value;
        Corners[1, 1] := Value;
        Variant := Random(256);
        Color := cNullTileInf.Color;
      end;
      DoOnChangeTerrainDataQuad(X, Y, tdlcTiles);
    end;
end;
{ @end $59B96C }

{ @routine $59BA08 TXTerrainDataLite_ResetHeightData }
procedure TXTerrainDataLite.ResetHeightData(Value: Single);
var
  X, Y: Integer;
begin
  for X := 0 to Width do
    for Y := 0 to Height do
      Heights[X, Y] := Value;
end;
{ @end $59BA08 }

procedure TXTerrainDataLite.ResetSmoothHeight;
var
  X, Y: Integer;
begin
  for X := -Width div 8 to Width div 8 do
    for Y := -Height div 8 to Height div 8 do
      Smooth(X * 4, Y * 4, False, 4);
end;

{ @routine $59BA44 TXTerrainDataLite_SetSize }
procedure TXTerrainDataLite.SetSize(NewWidth, NewHeight: Integer);
begin
  DoOnDestroyTerrainData;
  Width := NewWidth;
  Height := NewHeight;
  SetLength(Surfaces, Width, Height);
  SetLength(Heights, Width + 1, Height + 1);
  ResetTileData(0);
  ResetHeightData(0);
end;
{ @end $59BA44 }

procedure TXTerrainDataLite.SetMapWidth(Value: Integer);
begin
  SetSize(Value, Height);
end;

procedure TXTerrainDataLite.SetMapHeight(Value: Integer);
begin
  SetSize(Width, Value);
end;

{ @routine $59BAB0 TXTerrainDataLite_RaiseTerrain }
procedure TXTerrainDataLite.RaiseTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  QuadraticSeed(X, Y, Square, Radius, Delta);
end;
{ @end $59BAB0 }

{ @routine $59BAD0 TXTerrainDataLite_LowerTerrain }
procedure TXTerrainDataLite.LowerTerrain(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
begin
  QuadraticSeed(X, Y, Square, Radius, -Delta);
end;
{ @end $59BAD0 }

{ @routine $59BAF8 TXTerrainDataLite_Plateau }
procedure TXTerrainDataLite.Plateau(X, Y: Integer; Circular: Boolean; Radius: Byte; Apply: Boolean);
var I, J, CellX, CellY: Integer;
begin
  if not Apply then
  begin
    if (X + Width div 2 > -1) and (X + Width div 2 < Width + 1) and
       (Y + Height div 2 > -1) and (Y + Height div 2 < Height + 1) then
      cPlateauHeight := GetHeightData(X + Width div 2, Y + Height div 2);
  end
  else
  begin
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if CheckRange(I, J) then
        begin
          CellX := I + Width div 2;
          CellY := J + Height div 2;
          if not Circular then SetHeightData(CellX, CellY, cPlateauHeight)
          else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
            SetHeightData(CellX, CellY, cPlateauHeight);
        end;
  end;
end;
{ @end $59BAF8 }

{ @routine $59BC80 TXTerrainDataLite_GetRightHeight }
function TXTerrainDataLite.GetRightHeight(X, Y: Integer): Single;
begin
  Result := GetHeightData(X, Y);
end;
{ @end $59BC80 }

{ @routine $59BD88 TXTerrainDataLite_Smooth }
procedure TXTerrainDataLite.Smooth(X, Y: Integer; Circular: Boolean; Radius: Byte);
var I, J: Integer;
  // @nested $59BC90 Sturm
  procedure Sturm(X, Y: Integer); // @addr $59BC90
  var CellX, CellY: Integer;
    AverageX, AverageY, Left, Right, Top, Bottom, Center: Single;
  begin
    CellX := X + Width div 2;
    CellY := Y + Height div 2;
    Left := GetRightHeight(CellX - 1, CellY);
    Right := GetRightHeight(CellX + 1, CellY);
    Top := GetRightHeight(CellX, CellY - 1);
    Bottom := GetRightHeight(CellX, CellY + 1);
    Center := GetRightHeight(CellX, CellY);
    AverageX := (Left + Right) / 2;
    AverageY := (Top + Bottom) / 2;
    SetHeightData(CellX, CellY, GetHeightData(CellX, CellY) + ((AverageX + AverageY) / 2 - Center) / 2);
  end;
begin
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if CheckRange(I, J) then
        if not Circular then Sturm(I, J)
        else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then Sturm(I, J);
end;
{ @end $59BD88 }

{ @routine $59BE50 TXTerrainDataLite_QuadraticSeed }
procedure TXTerrainDataLite.QuadraticSeed(X, Y: Integer; Square: Boolean; Radius: Byte; Delta: Single);
var SlopeX, SlopeY, Falloff: Single;
  I, J, CellX, CellY: Integer;
  Scale, NewHeight: Single;
begin
  if Radius = 0 then
  begin
    NewHeight := GetHeightData(X + Width div 2, Y + Height div 2) + Delta;
    SetHeightData(X + Width div 2, Y + Height div 2, NewHeight);
  end
  else
  begin
    SlopeX := OSWGeometry.Tan(OSWGeometry.DegToRad(25.0));
    SlopeY := SlopeX;
    Scale := Delta / Quadratic(Radius, Radius, SlopeX, SlopeY);
    for I := X - Radius to X + Radius do
      for J := Y - Radius to Y + Radius do
        if CheckRange(I, J) then
        begin
          CellX := I + Width div 2;
          CellY := J + Height div 2;
          Falloff := Quadratic(I - X, J - Y, SlopeX, SlopeY) * Scale;
          NewHeight := GetHeightData(CellX, CellY) + Delta - Falloff;
          if Square or (Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J)) then
            SetHeightData(CellX, CellY, NewHeight);
        end;
  end;
end;
{ @end $59BE50 }

{ @routine $59C000 TXTerrainDataLite_RandomHeight }
procedure TXTerrainDataLite.RandomHeight(X, Y: Integer; Circular: Boolean; Radius: Byte; Amplitude: Single);
var I, J, CellX, CellY, N: Integer;
begin
  Randomize;
  for I := X - Radius to X + Radius do
    for J := Y - Radius to Y + Radius do
      if CheckRange(I, J) then
      begin
        CellX := I + Width div 2;
        CellY := J + Height div 2;
        if not Circular then SetHeightData(CellX, CellY, (Random - 0.5) * Amplitude)
        else if Sqr(Radius) + 0.001 >= Sqr(X - I) + Sqr(Y - J) then
          SetHeightData(CellX, CellY, (Random - 0.5) * Amplitude);
      end;
  for N := 0 to OSWGeometry.Trunc(Amplitude * 0.25) do
  begin
    Smooth(X, Y, Circular, Radius);
    Smooth(X, Y, Circular, Radius);
  end;
end;
{ @end $59C000 }

procedure TXTerrainDataLite.ResetRandomHeight;
var
  I, X, Y: Integer;
begin
  ResetHeightData(0);
  for I := 0 to Height * Width div 100 do
  begin
    X := Random(Width + 1) - Width div 2;
    Y := Random(Height + 1) - Height div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  for I := 0 to Height * Width div 1000 do
  begin
    X := Random(Width + 1) - Width div 2;
    Y := Random(Height + 1) - Height div 2;
    QuadraticSeed(X, Y, BinToBool(Random(2)), Random(20), BinToSign(Random(2)) * Random);
  end;
  ResetSmoothHeight;
end;

{ @routine $59C17C TXTerrainDataLite_LoadAsBinary }
procedure TXTerrainDataLite.LoadAsBinary(Stream: TStream; Legacy: Boolean);
var
  X, Y: Integer;
  HeightData: ^Single;
  SurfaceData: ^TXTileInf;
  Cell: packed record
    Corners: array[0..3] of Byte;
    Variant: Byte;
  end;
begin
  DoOnDestroyTerrainData;
  Stream.Read(Width, 4);
  Stream.Read(Height, 4);
  SetLength(Surfaces, Width, Height);
  SetLength(Heights, Width + 1, Height + 1);
  for X := 0 to Width do
    for Y := 0 to Height do
    begin
      HeightData := @Heights[X, Y];
      Stream.Read(HeightData^, 4);
    end;
  if Legacy then
  begin
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
      begin
        SurfaceData := @Surfaces[X, Y];
        Stream.Read(Cell, 5);
        Move(Cell.Corners, SurfaceData^.Corners, 4);
        SurfaceData^.Variant := Cell.Variant;
        SurfaceData^.Color := cNullTileInf.Color;
      end;
  end
  else
    for X := 0 to Width - 1 do
      for Y := 0 to Height - 1 do
      begin
        SurfaceData := @Surfaces[X, Y];
        Stream.Read(SurfaceData^, 24);
      end;
end;
{ @end $59C17C }

{ @routine $59C32C TXTerrainDataLite_SaveAsBinary }
procedure TXTerrainDataLite.SaveAsBinary(Stream: TStream);
var X, Y: Integer;
  HeightData: ^Single;
  SurfaceData: ^TXTileInf;
begin
  Stream.Write(Width, 4);
  Stream.Write(Height, 4);
  for X := 0 to Width do
    for Y := 0 to Height do
    begin
      HeightData := @Heights[X, Y];
      Stream.Write(HeightData^, 4);
    end;
  for X := 0 to Width - 1 do
    for Y := 0 to Height - 1 do
    begin
      SurfaceData := @Surfaces[X, Y];
      Stream.Write(SurfaceData^, 24);
    end;
end;
{ @end $59C32C }

{ @routine $59C704 TXTerrainDataLite_SetColorsData }
procedure TXTerrainDataLite.SetColorsData(X, Y: Integer; Radius: Byte; Circular: Boolean; Mode: TXBrushColorOp; Color: TVector4f; Blend: Boolean; Exponent: Single);
var
  I, J, SampleX, SampleY: Integer;
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  // @nested $59C3F8 SetColorTile
  procedure SetColorTile(X, Y: Integer); // @addr $59C3F8
  var I, J, FirstX, LastX, FirstY, LastY: Integer;
    Original, Tint: TVector4f;
    Weight: Single;
  begin
    if IsInRange(X, Y) then
    begin
      CalculateSignedShifts(X, 0, FirstX, LastX);
      CalculateSignedShifts(Y, 0, FirstY, LastY);
      for I := X + FirstX + 1 to X + LastX do
        for J := Y + FirstY + 1 to Y + LastY do
          if IsInRange(I, J) then
          begin
            if RadiusSquared > 0 then Weight := OSWGeometry.Power(DistanceSquared / RadiusSquared, Exponent)
            else Weight := 1;
            Original := Surfaces[I shr 1, J shr 1].Color;
            if Mode = mbcoClear then
            begin
              if Blend and (RadiusSquared > 0) then
                Tint := VectorLerp(XYZWHmgVector, Original, Weight)
              else Tint := XYZWHmgVector;
            end
            else if Blend and (RadiusSquared > 0) then Tint := VectorLerp(Color, Original, Weight)
            else Tint := Color;
            case Mode of
              mbcoReplace, mbcoClear: Surfaces[I shr 1, J shr 1].Color := Tint;
              mbcoAdd: Surfaces[I shr 1, J shr 1].Color := ClampVector(VectorSubtract(Original, Tint), NullHmgVector, XYZWHmgVector);
              mbcoMul: Surfaces[I shr 1, J shr 1].Color := ClampVector(VectorScale(Original, Tint), NullHmgVector, XYZWHmgVector);
              mbcoMix:
                begin
                  CombineVector(Original, Tint, Weight);
                  Surfaces[I shr 1, J shr 1].Color := ClampVector(Original, NullHmgVector, XYZWHmgVector);
                end;
            end;
            Surfaces[I shr 1, J shr 1].Color[3] := 1;
            DoOnChangeTerrainDataQuad(I shr 1, J shr 1, tdlcTiles);
          end;
    end;
  end;
begin
  CenterX := Centre(X);
  CenterY := Centre(Y);
  if Circular then RadiusSquared := Sqr(2 * Radius)
  else RadiusSquared := Sqr(2 * Radius) * 2;
  if IsInRange(X, Y) then
    for I := -Radius to Radius do
      for J := -Radius to Radius do
      begin
        SampleX := X + I * 2;
        SampleY := Y + J * 2;
        DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
        if not Circular or (DistanceSquared <= RadiusSquared) then SetColorTile(SampleX, SampleY);
      end;
end;
{ @end $59C704 }

{ @routine $59C900 TXTerrainDataLite_SetTileData }
procedure TXTerrainDataLite.SetTileData(const Brush: TXTerrainUnion; var AffectedRadius: Byte);
var
  CenterX, CenterY, RadiusSquared, DistanceSquared: Single;
  I, J, SampleX, SampleY: Integer;
  // @nested $59C810 SetTile
  procedure SetTile(X, Y: Integer; Value: Byte); // @addr $59C810
  var
    I, J, FirstX, LastX, FirstY, LastY: Integer;
  begin
    if IsInRange(X, Y) then
    begin
      CalculateSignedShifts(X, 0, FirstX, LastX);
      CalculateSignedShifts(Y, 0, FirstY, LastY);
      for I := X + FirstX to X + LastX do
        for J := Y + FirstY to Y + LastY do
          if IsInRange(I, J) then
          begin
            with Surfaces[I shr 1, J shr 1] do
            begin
              Corners[I and 1, J and 1] := Value;
              Variant := Random(256);
            end;
            DoOnChangeTerrainDataQuad(I shr 1, J shr 1, tdlcTiles);
          end;
    end;
  end;
begin
  AffectedRadius := Brush.Radius;
  if (Brush.Mode = stTile) and (Brush.SurfaceIndex > -1) then
  begin
    CenterX := Centre(Brush.X);
    CenterY := Centre(Brush.Y);
    RadiusSquared := Sqr(2 * Brush.Radius);
    if IsInRange(Brush.X, Brush.Y) then
      for I := -Brush.Radius to Brush.Radius do
        for J := -Brush.Radius to Brush.Radius do
        begin
          SampleX := Brush.X + I * 2;
          SampleY := Brush.Y + J * 2;
          DistanceSquared := Sqr(Centre(SampleX) - CenterX) + Sqr(Centre(SampleY) - CenterY);
          if not Brush.Circular or (DistanceSquared <= RadiusSquared) then
            SetTile(SampleX, SampleY, Brush.SurfaceIndex);
        end;
  end;
end;
{ @end $59C900 }

{ @routine $59CA0C TXTerrainDataLite_DoOnDestroyTerrainData }
procedure TXTerrainDataLite.DoOnDestroyTerrainData;
begin
  if Assigned(OnChange) then OnChange(Self);
end;
{ @end $59CA0C }

{ @routine $59CA20 TXTerrainDataLite_DoOnChangeTerrainDataQuad }
procedure TXTerrainDataLite.DoOnChangeTerrainDataQuad(X, Y: Integer; Change: TXTerrainDataLiteChange);
begin
  if Assigned(OnCellChange) then OnCellChange(Self, X, Y, Change);
end;
{ @end $59CA20 }

procedure TXTerrainDataLite.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadAsBinary(Stream, False);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXTerrainDataLite.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveAsBinary(Stream);
  finally
    Stream.Free;
  end;
end;

// @unit-initialization $59CA74
// @unit-finalization $59CA44
initialization
finalization
end.
