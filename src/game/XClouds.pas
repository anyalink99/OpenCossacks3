unit XClouds;

interface

uses XColorTable, Classes, SysUtils, OSWState, OSWScene, OSWGeometry, OSWMisc, OSWTexture, OSWSerializer, XDateTimeManager, XAir, XMaterialLibraryInterface;

type

  TXCloudItem = class(TCollectionItem) // @size $44
  public
    FName: AnsiString; // @offset $0C
    FLibMaterialName: AnsiString; // @offset $10
    FMinHeight: Single; // @offset $14
    FMaxHeight: Single; // @offset $18
    FMinWidth: Single; // @offset $1C
    FMaxWidth: Single; // @offset $20
    FMinWeather: Word; // @offset $24
    FMaxWeather: Word; // @offset $26
    FMinUpHeight: Single; // @offset $28
    FMaxUpHeight: Single; // @offset $2C
    FPriority: Single; // @offset $30
    FSeason: Byte; // @offset $34
    FBillboardFactor: Single; // @offset $38
    FAlphaLerpDistance: Single; // @offset $3C
    FSpeedFactor: Single; // @offset $40
    destructor Destroy; override; // @addr $58FE9C
    procedure PrepareData; // @addr $58FF60
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $58FFD8
    procedure Assign(Source: TPersistent); override; // @addr $58FEC4 @slot $08
    constructor Create(Collection: TCollection); override; // @addr $58FE64 @slot $1C
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property LibMaterialName: AnsiString read FLibMaterialName write FLibMaterialName;
    property MinHeight: Single read FMinHeight write FMinHeight;
    property MaxHeight: Single read FMaxHeight write FMaxHeight;
    property MinWidth: Single read FMinWidth write FMinWidth;
    property MaxWidth: Single read FMaxWidth write FMaxWidth;
    property MinWeather: Word read FMinWeather write FMinWeather;
    property MaxWeather: Word read FMaxWeather write FMaxWeather;
    property MinUpHeight: Single read FMinUpHeight write FMinUpHeight;
    property MaxUpHeight: Single read FMaxUpHeight write FMaxUpHeight;
    property Priority: Single read FPriority write FPriority;
    property Season: Byte read FSeason write FSeason;
    property BillboardFactor: Single read FBillboardFactor write FBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write FAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
  end;

  TXCloudsCollection = class(TCollection) // @size $1C
  public
    FFileName: AnsiString; // @offset $18
    constructor Create; // @addr $590310
    function AddCloudItem: TXCloudItem; // @addr $59034C
    function GetCloudItem(Index: Integer): TXCloudItem; // @addr $590364
    procedure LoadFromFile(const Path: AnsiString); // @addr $59038C
    procedure LoadFromStream(Stream: TStream); // @addr $5903F8
    procedure DeleteCloudItem(Index: Word); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property FileName: AnsiString read FFileName;
  end;

  TXCloud = class(TOSWCustomSceneObject) // @size $C4
  public
    FActive: Boolean; // @offset $A8
    FHDispersion: Single; // @offset $AC
    FBillboardFactor: Single; // @offset $B0
    FAlphaLerpDistance: Single; // @offset $B4
    FSpeedFactor: Single; // @offset $B8
    CloudHeight: Single; // @offset $BC
    CloudWidth: Single; // @offset $C0
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $590628 @slot $98
    procedure SetActive(Value: Boolean); // @addr $5909D4
    procedure SetHDispersion(Value: Single); // @addr $5909DC
    procedure SetBillboardFactor(Value: Single); // @addr $5909EC
    procedure SetAlphaLerpDistance(Value: Single); // @addr $5909FC
    procedure SetSpeedFactor(Value: Single); // @addr $590A0C
    destructor Destroy; override; // @addr $5904B4
    procedure PrepareData; // @addr $59094C
    procedure LoadFromBinStream(Stream: TStream); // @addr $590A1C
    procedure SaveToBinStream(Stream: TStream); // @addr $590BD8
    constructor Create(AOwner: TComponent); override; // @addr $590458 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5904DC @slot $30
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
  published
    property Visible;
    property Active: Boolean read FActive write SetActive;
    property HDispersion: Single read FHDispersion write SetHDispersion;
    property BillboardFactor: Single read FBillboardFactor write SetBillboardFactor;
    property AlphaLerpDistance: Single read FAlphaLerpDistance write SetAlphaLerpDistance;
    property SpeedFactor: Single read FSpeedFactor write SetSpeedFactor;
  end;

  TXCloudsBlock = class(TOSWBaseSceneObject) // @size $76C
  public
    FActive: Boolean; // @offset $A0
    Horizon: Single; // @offset $A4
    FHeight: Single; // @offset $A8
    FFogDensity: Single; // @offset $AC
    FSpeedFactor: Single; // @offset $B0
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $B4
    FCloudsCollection: TXCloudsCollection; // @offset $B8
    FAir: TXAir; // @offset $BC
    FDateTimeManager: TXDateTimeManager; // @offset $C0
    FColorTableInterface: TXColorTableInterface; // @offset $C4
    FFileName: AnsiString; // @offset $C8
    FRenderedClouds: Integer; // @offset $CC
    FogColor: TVector; // @offset $D0
    LastSpawnTime: Double; // @offset $E0
    MaterialLibraryFile: AnsiString; // @offset $E8
    WeatherTable: array[0..3, 0..99] of array of Word; // @offset $EC
    CloudCounts: array[0..9] of Word; // @offset $72C
    SpawnIntervals: array[0..9] of Single; // @offset $740
    FReserved768: Cardinal; // @offset $768
    function AddCloud: TXCloud; // @addr $5918E4
    destructor Destroy; override; // @addr $590DC4
    procedure UpdateCloudIndices; // @addr $591904
    procedure LoadFromFile(const Path: AnsiString); // @addr $591BD0
    procedure PrepareData; // @addr $590E00
    procedure LoadFromBinStream(Stream: TStream); // @addr $591FFC
    procedure SaveToBinStream(Stream: TStream); // @addr $59216C
    procedure LoadFromStream(Stream: TStream); // @addr $591C3C
    constructor Create(AOwner: TComponent); override; // @addr $590D30 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5911CC
    procedure MakeRandomClouds; // @addr $591534
    procedure ApplyCloudsFog(var RCI: TRenderContextInfo); // @addr $590ED8
    procedure UnApplyCloudsFog(var RCI: TRenderContextInfo); // @addr $590F18
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $590F74 @slot $98
    procedure SetFrustum(var RCI: TRenderContextInfo); // @addr $592788
    function DeleteCloud(Index: Integer): Boolean; // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
  published
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Horizont: Single read Horizon write Horizon;
    property Height: Single read FHeight write FHeight;
    property FogDensity: Single read FFogDensity write FFogDensity;
    property SpeedFactor: Single read FSpeedFactor write FSpeedFactor;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property CloudsCollection: TXCloudsCollection read FCloudsCollection;
    property Air: TXAir read FAir write FAir;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write FDateTimeManager;
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write FColorTableInterface;
    property FileName: AnsiString read FFileName;
    property RenderedClouds: Integer read FRenderedClouds;
  end;

implementation

uses OSWOpenGL, OSWXOpenGL, OSWApplicationFileIO, XMisc;

var
  CloudProjectionEpsilon: Single = 0.0001; // @addr $8F7098

{ @routine $58FE64 TXCloudItem_Create }
constructor TXCloudItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;
{ @end $58FE64 }

{ @routine $58FE9C TXCloudItem_Destroy }
destructor TXCloudItem.Destroy;
begin
  inherited Destroy;
end;
{ @end $58FE9C }

{ @routine $58FEC4 TXCloudItem_Assign }
procedure TXCloudItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXCloudItem then
  begin
    Name := TXCloudItem(Source).Name;
    LibMaterialName := TXCloudItem(Source).LibMaterialName;
    MinHeight := TXCloudItem(Source).MinHeight;
    MaxHeight := TXCloudItem(Source).MaxHeight;
    MinWidth := TXCloudItem(Source).MinWidth;
    MaxWidth := TXCloudItem(Source).MaxWeather;
    MinWeather := TXCloudItem(Source).MinWeather;
    MaxWeather := TXCloudItem(Source).MaxWeather;
    Priority := TXCloudItem(Source).Priority;
    Season := TXCloudItem(Source).Season;
    BillboardFactor := TXCloudItem(Source).BillboardFactor;
    AlphaLerpDistance := TXCloudItem(Source).AlphaLerpDistance;
    MinUpHeight := TXCloudItem(Source).MinUpHeight;
    MaxUpHeight := TXCloudItem(Source).MaxUpHeight;
    SpeedFactor := TXCloudItem(Source).SpeedFactor;
  end;
end;
{ @end $58FEC4 }

{ @routine $58FF60 TXCloudItem_PrepareData }
procedure TXCloudItem.PrepareData;
begin
  Name := 'DefName';
  MinHeight := 500;
  MaxHeight := 500;
  MinWidth := 500;
  MaxWidth := 500;
  MaxWeather := 99;
  MinWeather := 0;
  MinUpHeight := 0;
  MaxUpHeight := 50;
  Priority := 1;
  Season := 2;
  BillboardFactor := 5000;
  AlphaLerpDistance := 100;
  SpeedFactor := 1;
end;
{ @end $58FF60 }

{ @routine $58FFD8 TXCloudItem_LoadFromStruct }
function TXCloudItem.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Weather: Word;
  Text: AnsiString;
  Value: Single;
  SeasonValue: Byte;
begin
  Result := False;
  if not (Assigned(Node)) then Exit;
  Text := '';
  Node.DoAsString(Text, 'name');
  Name := Text;
  Text := '';
  Node.DoAsString(Text, 'libmaterialname');
  LibMaterialName := Text;
  Value := 32;
  Node.DoAsSingle(Value, 'minheight');
  MinHeight := Value;
  Value := 1024;
  Node.DoAsSingle(Value, 'maxheight');
  MaxHeight := Value;
  Value := 32;
  Node.DoAsSingle(Value, 'minwidth');
  MinWidth := Value;
  Value := 1024;
  Node.DoAsSingle(Value, 'maxwidth');
  MaxWidth := Value;
  Weather := 0;
  Node.DoAsWord(Weather, 'minweather');
  MinWeather := Weather;
  Weather := 99;
  Node.DoAsWord(Weather, 'maxweather');
  MaxWeather := Weather;
  Value := 0;
  Node.DoAsSingle(Value, 'minupheight');
  MinUpHeight := Value;
  Value := 50;
  Node.DoAsSingle(Value, 'maxupheight');
  MaxUpHeight := Value;
  Value := 50;
  Node.DoAsSingle(Value, 'maxupheight');
  MaxUpHeight := Value;
  SeasonValue := 3;
  Node.DoAsByte(SeasonValue, 'season');
  Season := SeasonValue;
  Value := 10;
  Node.DoAsSingle(Value, 'priority');
  Priority := Value;
  Value := 5000;
  Node.DoAsSingle(Value, 'billboardfactor');
  BillboardFactor := Value;
  Value := 100;
  Node.DoAsSingle(Value, 'alphalerpdistance');
  AlphaLerpDistance := Value;
  Value := 1;
  Node.DoAsSingle(Value, 'speedfactor');
  SpeedFactor := Value;
  Result := True;
end;
{ @end $58FFD8 }

function TXCloudItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
begin
  Result := False;
  if Node = nil then Exit;
  Node.DoAsString(FName, 'name');
  Node.DoAsString(FLibMaterialName, 'libmaterialname');
  Node.DoAsSingle(FMinHeight, 'minheight');
  Node.DoAsSingle(FMaxHeight, 'maxheight');
  Node.DoAsSingle(FMinWidth, 'minwidth');
  Node.DoAsSingle(FMaxWidth, 'maxwidth');
  Node.DoAsWord(FMinWeather, 'minweather');
  Node.DoAsWord(FMaxWeather, 'maxweather');
  Node.DoAsSingle(FMinUpHeight, 'minupheight');
  Node.DoAsSingle(FMaxUpHeight, 'maxupheight');
  Node.DoAsSingle(FMaxUpHeight, 'maxupheight');
  Node.DoAsByte(FSeason, 'season');
  Node.DoAsSingle(FPriority, 'priority');
  Node.DoAsSingle(FBillboardFactor, 'billboardfactor');
  Node.DoAsSingle(FAlphaLerpDistance, 'alphalerpdistance');
  Node.DoAsSingle(FSpeedFactor, 'speedfactor');
  Result := True;
end;

{ @routine $590310 TXCloudsCollection_Create }
constructor TXCloudsCollection.Create;
begin
  inherited Create(TXCloudItem);
end;
{ @end $590310 }

{ @routine $59034C TXCloudsCollection_AddCloudItem }
function TXCloudsCollection.AddCloudItem: TXCloudItem;
begin
  Result := TXCloudItem(Add);
  Result.PrepareData;
end;
{ @end $59034C }

procedure TXCloudsCollection.DeleteCloudItem(Index: Word);
begin
  Delete(Index);
end;

{ @routine $590364 TXCloudsCollection_GetCloudItem }
function TXCloudsCollection.GetCloudItem(Index: Integer): TXCloudItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXCloudItem(Items[Index])
  else Result := nil;
end;
{ @end $590364 }

{ @routine $59038C TXCloudsCollection_LoadFromFile }
procedure TXCloudsCollection.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $59038C }

{ @routine $5903F8 TXCloudsCollection_LoadFromStream }
procedure TXCloudsCollection.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do
  begin
    AddCloudItem.LoadFromStruct(Parser.GetSection(I));
  end;
  Parser.Free;
end;
{ @end $5903F8 }

procedure TXCloudsCollection.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    GetCloudItem(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $590458 TXCloud_Create }
constructor TXCloud.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Material.RegUserEnabled := False;
  Material.NotifyTexEnabled := False;
  ObjectStyle := ObjectStyle + [osDirectDraw];
end;
{ @end $590458 }

{ @routine $5904B4 TXCloud_Destroy }
destructor TXCloud.Destroy;
begin
  inherited Destroy;
end;
{ @end $5904B4 }

{ @routine $5904DC TXCloud_DoProgress }
procedure TXCloud.DoProgress(const Times: TProgressTimes);
begin
  if Active and (FParent is TXCloudsBlock) then
  begin
    if Assigned(TXCloudsBlock(FParent).DateTimeManager) and Assigned(TXCloudsBlock(FParent).Air) then
    begin
      FPosition.FCoords[0] := FPosition.FCoords[0] + TXCloudsBlock(FParent).Air.WindVector[0] * Times.DeltaTime * TXCloudsBlock(FParent).DateTimeManager.GetCurrentIntervalFactor * SpeedFactor * TXCloudsBlock(FParent).SpeedFactor;
      FPosition.FCoords[2] := FPosition.FCoords[2] + TXCloudsBlock(FParent).Air.WindVector[2] * Times.DeltaTime * TXCloudsBlock(FParent).DateTimeManager.GetCurrentIntervalFactor * SpeedFactor * TXCloudsBlock(FParent).SpeedFactor;
    end;
    if Sqr(FPosition.FCoords[0]) + Sqr(FPosition.FCoords[2]) > Sqr(Sqrt(2) * TXCloudsBlock(FParent).Horizon) * 1.1 then
    begin
      SetVisible(False);
      SetActive(False);
    end
    else
    begin
      FPosition.FCoords[1] := HDispersion;
      FDirection.SetVector(FPosition.FCoords[0], FPosition.FCoords[1] + BillboardFactor, FPosition.FCoords[2]);
    end;
  end;
end;
{ @end $5904DC }

{ @routine $590628 TXCloud_DoRender }
procedure TXCloud.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  Color: TVector;
  Horizontal, Vertical, Corner1, Corner2, Corner3, Corner4: TAffineVector;
begin
  if FVisible then
  begin
    Vertical := VectorCrossProduct(FDirection.GetAsAffineVector, XVector);
    Horizontal := VectorCrossProduct(FDirection.GetAsAffineVector, Vertical);
    Vertical := VectorScale(Vertical, CloudHeight / 2);
    Horizontal := VectorScale(Horizontal, CloudWidth / 2);
    Corner1 := VectorAdd(FPosition.GetAsAffineVector, Vertical);
    Corner1 := VectorAdd(Corner1, Horizontal);
    Corner2 := VectorAdd(FPosition.GetAsAffineVector, Vertical);
    Corner2 := VectorSubtract(Corner2, Horizontal);
    Corner3 := VectorSubtract(FPosition.GetAsAffineVector, Vertical);
    Corner3 := VectorSubtract(Corner3, Horizontal);
    Corner4 := VectorSubtract(FPosition.GetAsAffineVector, Vertical);
    Corner4 := VectorAdd(Corner4, Horizontal);
    SetVector(Color, 1, 1, 1, 1);
    if FParent is TXCloudsBlock then
      if Assigned(TXCloudsBlock(FParent).ColorTableInterface) then
        Color := TXColorTableInterface(TXCloudsBlock(FParent).ColorTableInterface).GetCloudColor;
    if FParent is TXCloudsBlock then
      if Sqrt(Sqr(FPosition.FCoords[0]) + Sqr(FPosition.FCoords[2])) > AlphaLerpDistance then
        Color[3] := ClampValue(1 - (Sqrt(Sqr(FPosition.FCoords[0]) + Sqr(FPosition.FCoords[2])) -
          AlphaLerpDistance) / (TXCloudsBlock(FParent).Horizon - AlphaLerpDistance), 0, 1) - 0.1;
    if RenderSelf and not RCI.IgnoreMaterials then
    begin
      Material.Apply(RCI);
      glColor4fv(@Color);
      repeat
        glBegin(7);
        glTexCoord2f(0, 0); glVertex3fv(@Corner1);
        glTexCoord2f(1, 0); glVertex3fv(@Corner2);
        glTexCoord2f(1, 1); glVertex3fv(@Corner3);
        glTexCoord2f(0, 1); glVertex3fv(@Corner4);
        glEnd;
      until not Material.UnApply(RCI);
    end;
  end;
end;
{ @end $590628 }

{ @routine $59094C TXCloud_PrepareData }
procedure TXCloud.PrepareData;
begin
  SetVisible(False);
  SetActive(False);
  SetHDispersion(0);
  SetBillboardFactor(5);
  SetAlphaLerpDistance(100);
  SetSpeedFactor(1);
  CloudWidth := 4;
  CloudHeight := 4;
  FPosition.SetAsAffineVector(NullVector);
  Material.FaceCulling := fcNoCull;
  Material.MaterialOptions := [moNoLighting];
end;
{ @end $59094C }

{ @routine $5909D4 TXCloud_SetActive }
procedure TXCloud.SetActive(Value: Boolean);
begin
  FActive := Value;
end;
{ @end $5909D4 }

{ @routine $5909DC TXCloud_SetHDispersion }
procedure TXCloud.SetHDispersion(Value: Single);
begin
  FHDispersion := Value;
end;
{ @end $5909DC }

{ @routine $5909EC TXCloud_SetBillboardFactor }
procedure TXCloud.SetBillboardFactor(Value: Single);
begin
  FBillboardFactor := Value;
end;
{ @end $5909EC }

{ @routine $5909FC TXCloud_SetAlphaLerpDistance }
procedure TXCloud.SetAlphaLerpDistance(Value: Single);
begin
  FAlphaLerpDistance := Value;
end;
{ @end $5909FC }

{ @routine $590A0C TXCloud_SetSpeedFactor }
procedure TXCloud.SetSpeedFactor(Value: Single);
begin
  FSpeedFactor := Value;
end;
{ @end $590A0C }

procedure TXCloud.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $590A1C TXCloud_LoadFromBinStream }
procedure TXCloud.LoadFromBinStream(Stream: TStream);
var
  Value: Single;
  Flag: Boolean;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Flag, SizeOf(Flag));
    SetVisible(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    SetActive(Flag);
    Stream.Read(Value, SizeOf(Value));
    SetHDispersion(Value);
    Stream.Read(Value, SizeOf(Value));
    SetBillboardFactor(Value);
    Stream.Read(Value, SizeOf(Value));
    SetAlphaLerpDistance(Value);
    Stream.Read(Value, SizeOf(Value));
    SetSpeedFactor(Value);
    Stream.Read(Value, SizeOf(Value));
    CloudHeight := Value;
    Stream.Read(Value, SizeOf(Value));
    CloudWidth := Value;
    Stream.Read(Value, SizeOf(Value));
    SetPitchAngle(Value);
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(0, Value);
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(1, Value);
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(2, Value);
    Stream.Read(Value, SizeOf(Value));
    FPosition.SetCoordinate(3, Value);
    Material.SetLibMaterialName(LoadStrStream(Stream));
  end;
end;
{ @end $590A1C }

procedure TXCloud.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $590BD8 TXCloud_SaveToBinStream }
procedure TXCloud.SaveToBinStream(Stream: TStream);
var
  Value: Single;
  Flag: Boolean;
begin
  if Assigned(Stream) then
  begin
    Flag := FVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := Active;
    Stream.Write(Flag, SizeOf(Flag));
    Value := HDispersion;
    Stream.Write(Value, SizeOf(Value));
    Value := BillboardFactor;
    Stream.Write(Value, SizeOf(Value));
    Value := AlphaLerpDistance;
    Stream.Write(Value, SizeOf(Value));
    Value := SpeedFactor;
    Stream.Write(Value, SizeOf(Value));
    Value := CloudHeight;
    Stream.Write(Value, SizeOf(Value));
    Value := CloudWidth;
    Stream.Write(Value, SizeOf(Value));
    Value := GetPitchAngle;
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.FCoords[0];
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.FCoords[1];
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.FCoords[2];
    Stream.Write(Value, SizeOf(Value));
    Value := FPosition.FCoords[3];
    Stream.Write(Value, SizeOf(Value));
    SaveStrStream(Stream, Material.LibMaterialName);
  end;
end;
{ @end $590BD8 }

{ @routine $590D30 TXCloudsBlock_Create }
constructor TXCloudsBlock.Create(AOwner: TComponent);
var
  I: Integer;
  Cloud: TXCloud;
begin
  inherited Create(AOwner);
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FCloudsCollection := TXCloudsCollection.Create;
  for I := 1 to 1000 do
  begin
    Cloud := AddCloud;
    Cloud.PrepareData;
    Cloud.Material.SetMaterialLibrary(MaterialLibraryInterface.MaterialLibrary);
  end;
end;
{ @end $590D30 }

{ @routine $590DC4 TXCloudsBlock_Destroy }
destructor TXCloudsBlock.Destroy;
begin
  MaterialLibraryInterface.Free;
  CloudsCollection.Free;
  inherited Destroy;
end;
{ @end $590DC4 }

{ @routine $590E00 TXCloudsBlock_PrepareData }
procedure TXCloudsBlock.PrepareData;
var
  I: Integer;
begin
  SetVisible(True);
  Active := True;
  Horizon := 700;
  Height := 100;
  FogDensity := 0.004;
  SpeedFactor := 100;
  LastSpawnTime := 0;
  SetVector(FogColor, 1, 1, 1, 1);
  for I := 0 to 9 do
  begin
    CloudCounts[I] := 10;
    SpawnIntervals[I] := 3;
  end;
  for I := 0 to GetCount - 1 do
    if Get(I) is TXCloud then TXCloud(Get(I)).PrepareData;
  SetObjectsSorting(osNone);
  UpdateCloudIndices;
end;
{ @end $590E00 }

{ @routine $590ED8 TXCloudsBlock_ApplyCloudsFog }
procedure TXCloudsBlock.ApplyCloudsFog(var RCI: TRenderContextInfo);
begin
  RCI.States.SetGLState(stFog);
  glFogi($B65, 2049);
  glFogf($B62, FogDensity);
  glFogfv($B66, @FogColor);
end;
{ @end $590ED8 }

{ @routine $590F18 TXCloudsBlock_UnApplyCloudsFog }
procedure TXCloudsBlock.UnApplyCloudsFog(var RCI: TRenderContextInfo);
begin
  if Assigned(Scene) and Assigned(Scene.CurrentBuffer) and Scene.CurrentBuffer.FogEnabled then
  begin
    glFogf($B62, Scene.CurrentBuffer.FogEnvironment.Color.Channels[3]);
    Scene.CurrentBuffer.FogEnvironment.ApplyFog(False);
  end
  else
    RCI.States.UnSetGLState(stFog);
end;
{ @end $590F18 }

{ @routine $590F74 TXCloudsBlock_DoRender }
procedure TXCloudsBlock.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  ColorMaterialEnabled, DepthWrite: Boolean;
  Projection, ModelView, Combined: TMatrix;
  Frustum: TRenderContextClippingInfo;
  I: Integer;
begin
  FRenderedClouds := 0;
  if FVisible then
  begin
    glMatrixMode($1700);
    glPushMatrix;
    glTranslatef(RCI.CameraPosition[2], RCI.CameraPosition[1] + Height, -RCI.CameraPosition[0]);
    glMatrixMode($1701);
    glPushMatrix;
    glLoadIdentity;
    SetFrustum(RCI);
    glMatrixMode($1700);
    glGetFloatv($BA7, @Projection);
    glGetFloatv($BA6, @ModelView);
    Combined := MatrixMultiply(ModelView, Projection);
    Frustum := RCI.Frustum;
    Frustum.Planes := ExtractFrustumFromModelViewProjection(Combined);
    DepthWrite := RCI.States.DepthWriteMask;
    RCI.States.SetDepthWriteMask(False);
    ColorMaterialEnabled := stColorMaterial in RCI.States.EnabledStates;
    RCI.States.SetGLState(stColorMaterial);
    ApplyCloudsFog(RCI);
    for I := 0 to GetCount - 1 do
      if TXCloud(Get(I)).Active then
        if IsVolumeClipped1(Get(I).FPosition.FCoords, TXCloud(Get(I)).CloudWidth / 4 + TXCloud(Get(I)).CloudHeight / 4, Frustum) then
        begin
          Get(I).DoRender(RCI, RenderSelf, RenderChildren);
          FRenderedClouds := FRenderedClouds + 1;
        end;
    UnApplyCloudsFog(RCI);
    RCI.States.ResetGLMaterialColors;
    if ColorMaterialEnabled then RCI.States.SetGLState(stColorMaterial)
    else RCI.States.UnSetGLState(stColorMaterial);
    RCI.States.SetDepthWriteMask(DepthWrite);
    glMatrixMode($1701);
    glPopMatrix;
    glMatrixMode($1700);
    glPopMatrix;
  end;
end;
{ @end $590F74 }

{ @routine $5911CC TXCloudsBlock_DoProgress }
procedure TXCloudsBlock.DoProgress(const Times: TProgressTimes);
var
  I, J: Integer;
  Cloud: TXCloud;
  Item: TXCloudItem;
  Season: Byte;
  Weather: Word;
  Band: Byte;
  TimeScale: Single;
  Origin, Side, SpawnPosition: TAffineVector;
begin
  if Active then
  begin
    if Assigned(DateTimeManager) then
    begin
      if DateTimeManager.GetMonth <> 12 then Season := DateTimeManager.GetMonth div 3
      else Season := 0;
      TimeScale := DateTimeManager.GetCurrentIntervalFactor;
    end
    else
    begin
      Season := 0;
      TimeScale := 1;
    end;
    if Assigned(Air) then
    begin
      Weather := Air.Weather;
      SetVector(Origin, Air.WindVector);
      Origin[1] := 0;
      NormalizeVector(Origin);
    end
    else
    begin
      Weather := 40;
      SetVector(Origin, 1, 0, 0);
    end;
    ScaleVector(Origin, -Horizon);
    Band := Weather div 10;
    if Times.NewTime - LastSpawnTime > SpawnIntervals[Band] * 10 / TimeScale / SpeedFactor then
    begin
      LastSpawnTime := Times.NewTime;
      for I := 0 to CloudCounts[Band] - 1 do
      begin
        if Length(WeatherTable[Season, Weather]) <> 0 then
          Item := CloudsCollection.GetCloudItem(WeatherTable[Season, Weather][Random(Length(WeatherTable[Season, Weather]))])
        else Item := nil;
        if Assigned(Item) then
        begin
          J := 0;
          Cloud := nil;
          for J := 0 to GetCount - 1 do
            if not TXCloud(Get(J)).Active and not Get(J).FVisible then
            begin
              Cloud := TXCloud(Get(J));
              Break;
            end;
          if Assigned(Cloud) then
          begin
            Randomize;
            Cloud.SetVisible(True);
            Cloud.SetActive(True);
            Cloud.CloudWidth := OSWGeometry.Lerp(Item.MinWidth, Item.MaxWidth, Random);
            Cloud.CloudHeight := OSWGeometry.Lerp(Item.MinHeight, Item.MaxHeight, Random);
            Cloud.Material.SetLibMaterialName(Item.LibMaterialName);
            Cloud.SetHDispersion(OSWGeometry.Lerp(Item.MinUpHeight, Item.MaxUpHeight, Random));
            Cloud.SetBillboardFactor(Item.BillboardFactor);
            Cloud.SetSpeedFactor(Item.SpeedFactor);
            Side := VectorRotateAroundY(VectorNormalize(Origin), cPiDiv2);
            ScaleVector(Side, (Random - 0.5) * Horizon * 2);
            SpawnPosition := VectorAdd(Origin, Side);
            Cloud.FPosition.SetAsAffineVector(SpawnPosition);
          end;
        end;
      end;
    end;
    for J := GetCount - 1 downto 0 do Get(J).DoProgress(Times);
  end;
end;
{ @end $5911CC }

{ @routine $591534 TXCloudsBlock_MakeRandomClouds }
procedure TXCloudsBlock.MakeRandomClouds;
var
  I, J, K: Integer;
  Cloud: TXCloud;
  Item: TXCloudItem;
  Season: Byte;
  Weather: Word;
  Band: Byte;
  TimeScale: Single;
  Origin, Side, SpawnPosition: TAffineVector;
begin
  if Assigned(DateTimeManager) then
  begin
    if DateTimeManager.GetMonth <> 12 then Season := DateTimeManager.GetMonth div 3
    else Season := 0;
    TimeScale := DateTimeManager.GetCurrentIntervalFactor;
  end
  else
  begin
    Season := 0;
    TimeScale := 1;
  end;
  if Assigned(Air) then
  begin
    Weather := Air.Weather;
    SetVector(Origin, Air.WindVector);
    Origin[1] := 0;
    NormalizeVector(Origin);
  end
  else
  begin
    Weather := 40;
    SetVector(Origin, 1, 0, 0);
  end;
  ScaleVector(Origin, -Horizon);
  Band := Weather div 10;
  for K := 0 to GetCount - 1 do
    with TXCloud(Get(K)) do
    begin
      SetActive(False);
      SetVisible(False);
    end;
  for K := 0 to GetCount - 1 do
    for I := 0 to CloudCounts[Band] - 1 do
    begin
      if Length(WeatherTable[Season, Weather]) <> 0 then
        Item := CloudsCollection.GetCloudItem(WeatherTable[Season, Weather][Random(Length(WeatherTable[Season, Weather]))])
      else Item := nil;
      if Assigned(Item) then
      begin
        Cloud := nil;
        for J := 0 to GetCount - 1 do
          if not TXCloud(Get(J)).Active and not Get(J).FVisible then
          begin
            Cloud := TXCloud(Get(J));
            Break;
          end;
        if Assigned(Cloud) then
        begin
          Randomize;
          Cloud.SetVisible(True);
          Cloud.SetActive(True);
          Cloud.CloudWidth := OSWGeometry.Lerp(Item.MinWidth, Item.MaxWidth, Random);
          Cloud.CloudHeight := OSWGeometry.Lerp(Item.MinHeight, Item.MaxHeight, Random);
          Cloud.Material.SetLibMaterialName(Item.LibMaterialName);
          Cloud.SetHDispersion(OSWGeometry.Lerp(Item.MinUpHeight, Item.MaxUpHeight, Random));
          Cloud.SetBillboardFactor(Item.BillboardFactor);
          Cloud.SetSpeedFactor(Item.SpeedFactor);
          Side := VectorRotateAroundY(VectorNormalize(Origin), cPiDiv2);
          ScaleVector(Side, (Random - 0.5) * Horizon * 2);
          SpawnPosition := VectorAdd(Origin, Side);
          Cloud.FPosition.SetAsAffineVector(SpawnPosition);
          Cloud.FPosition.FCoords[0] := Cloud.FPosition.FCoords[0] + Air.WindVector[0] * (Random - 0.5) * Horizon * 2;
          Cloud.FPosition.FCoords[2] := Cloud.FPosition.FCoords[2] + Air.WindVector[2] * (Random - 0.5) * Horizon * 2;
          Cloud.FPosition.FCoords[1] := Cloud.HDispersion;
          Cloud.FDirection.SetVector(Cloud.FPosition.FCoords[0], Cloud.FPosition.FCoords[1] + Cloud.BillboardFactor, Cloud.FPosition.FCoords[2]);
        end
        else Exit;
      end;
    end;
end;
{ @end $591534 }

{ @routine $5918E4 TXCloudsBlock_AddCloud }
function TXCloudsBlock.AddCloud: TXCloud;
begin
  Result := TXCloud(AddNewChild(TXCloud));
  Result.PrepareData;
end;
{ @end $5918E4 }

function TXCloudsBlock.DeleteCloud(Index: Integer): Boolean;
var
  Cloud: TOSWBaseSceneObject;
begin
  Result := False;
  if (Index >= 0) and (Index < GetCount) and (Get(Index) is TXCloud) then
  begin
    Cloud := Get(Index);
    Remove(Cloud, False);
    Cloud.Destroy;
    Result := True;
  end;
end;

{ @routine $591904 TXCloudsBlock_UpdateCloudIndices }
procedure TXCloudsBlock.UpdateCloudIndices;
var
  I, J, Season, Weather, N: Integer;
begin
  for Season := 0 to 3 do
    for Weather := 0 to 99 do WeatherTable[Season, Weather] := nil;
  for I := 0 to CloudsCollection.Count - 1 do
  begin
    CloudsCollection.GetCloudItem(I).MaxWeather := OSWGeometry.Round(ClampValue(CloudsCollection.GetCloudItem(I).MaxWeather, 0, 99));
    CloudsCollection.GetCloudItem(I).MinWeather := OSWGeometry.Round(ClampValue(CloudsCollection.GetCloudItem(I).MinWeather, 0, 99));
    for Weather := OSWGeometry.Round(CloudsCollection.GetCloudItem(I).MinWeather) to OSWGeometry.Round(CloudsCollection.GetCloudItem(I).MaxWeather) do
    begin
      Season := CloudsCollection.GetCloudItem(I).Season;
      N := Length(WeatherTable[Season, Weather]);
      SetLength(WeatherTable[Season, Weather], N + 1);
      WeatherTable[Season, Weather][N] := I;
    end;
  end;
  for Season := 0 to 3 do
    for Weather := 0 to 99 do
      for I := 0 to Length(WeatherTable[Season, Weather]) - 1 do
        for J := 0 to Length(WeatherTable[Season, Weather]) - 2 - I do
          if CloudsCollection.GetCloudItem(WeatherTable[Season, Weather][J]).Priority >
             CloudsCollection.GetCloudItem(WeatherTable[Season, Weather][J + 1]).Priority then
          begin
            N := WeatherTable[Season, Weather][J];
            WeatherTable[Season, Weather][J] := WeatherTable[Season, Weather][J + 1];
            WeatherTable[Season, Weather][J + 1] := N;
          end;
end;
{ @end $591904 }

{ @routine $591BD0 TXCloudsBlock_LoadFromFile }
procedure TXCloudsBlock.LoadFromFile(const Path: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(Path) then
  begin
    Stream := CreateFileStream(Path, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
      FFileName := Path;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $591BD0 }

{ @routine $591C3C TXCloudsBlock_LoadFromStream }
procedure TXCloudsBlock.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
  Flag: Boolean;
  Value: Single;
  Path: AnsiString;
  Amount: Word;
  I, Index: Integer;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  Root := Parser.GetSection(0);
  if Assigned(Root) then
  begin
    Flag := True;
    Root.DoAsBoolean(Flag, 'visible');
    SetVisible(Flag);
    Flag := True;
    Root.DoAsBoolean(Flag, 'active');
    Active := Flag;
    Value := 400;
    Root.DoAsSingle(Value, 'horizont');
    Horizon := Value;
    Value := 100;
    Root.DoAsSingle(Value, 'height');
    Height := Value;
    Value := 0.01;
    Root.DoAsSingle(Value, 'fogdensity');
    FogDensity := Value;
    Value := 100;
    Root.DoAsSingle(Value, 'speedfactor');
    SpeedFactor := Value;
    Node := Root.GetChild('materiallibraryinterface');
    if Assigned(Node) then
    begin
      Path := '';
      Node.DoAsString(Path, 'loadfromfile');
      if Path <> '' then
      begin
        MaterialLibraryInterface.Clear;
        MaterialLibraryInterface.LoadFromFile(Path);
        MaterialLibraryFile := Path;
      end;
    end;
    Node := Root.GetChild('cloudscollection');
    if Assigned(Node) then
    begin
      Path := '';
      Node.DoAsString(Path, 'loadfromfile');
      if Path <> '' then
      begin
        CloudsCollection.LoadFromFile(Path);
        UpdateCloudIndices;
      end;
    end;
    Node := Root.GetChild('cloudscount');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do
      begin
        Index := StrToIntDef(Node.GetChildByIndex(I).Name, 255);
        if Index <= 9 then
        begin
          Amount := 20;
          Node.GetChildByIndex(I).DoAsWord(Amount, #0);
          CloudCounts[Index] := Amount;
        end;
      end;
    Node := Root.GetChild('deltacreatetime');
    if Assigned(Node) then
      for I := 0 to Node.GetCount - 1 do
      begin
        Index := StrToIntDef(Node.GetChildByIndex(I).Name, 255);
        if Index <= 9 then
        begin
          Value := 30;
          Node.GetChildByIndex(I).DoAsSingle(Value, #0);
          SpawnIntervals[Index] := Value;
        end;
      end;
  end;
  Parser.Free;
end;
{ @end $591C3C }

procedure TXCloudsBlock.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCloudsBlock.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root, Node: TOSWParserStruct;
  Flag: Boolean;
  Value: Single;
  Path: AnsiString;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Root := Parser.AddSection(nil, '', '', '');
  Flag := Visible;
  Root.DoAsBoolean(Flag, 'visible');
  Flag := Active;
  Root.DoAsBoolean(Flag, 'active');
  Value := Horizon;
  Root.DoAsSingle(Value, 'horizont');
  Value := Height;
  Root.DoAsSingle(Value, 'height');
  Value := FogDensity;
  Root.DoAsSingle(Value, 'fogdensity');
  Value := SpeedFactor;
  Root.DoAsSingle(Value, 'speedfactor');
  Node := Root.AddChild('materiallibraryinterface');
  Node.DoAsString(MaterialLibraryFile, 'loadfromfile');
  Node := Root.AddChild('cloudscollection');
  Path := CloudsCollection.FileName;
  Node.DoAsString(Path, 'loadfromfile');
  Node := Root.AddChild('cloudscount');
  for I := 0 to 9 do Node.DoAsWord(CloudCounts[I], IntToStr(I));
  Node := Root.AddChild('deltacreatetime');
  for I := 0 to 9 do Node.DoAsSingle(SpawnIntervals[I], IntToStr(I));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

procedure TXCloudsBlock.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $591FFC TXCloudsBlock_LoadFromBinStream }
procedure TXCloudsBlock.LoadFromBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Amount, I: Integer;
begin
  if Assigned(Stream) then
  begin
    Stream.Read(Flag, SizeOf(Flag));
    SetVisible(Flag);
    Stream.Read(Flag, SizeOf(Flag));
    Active := Flag;
    Stream.Read(Value, SizeOf(Value));
    Horizon := Value;
    Stream.Read(Value, SizeOf(Value));
    Height := Value;
    Stream.Read(Value, SizeOf(Value));
    FogDensity := Value;
    Stream.Read(Value, SizeOf(Value));
    SpeedFactor := Value;
    Stream.Read(Amount, SizeOf(Amount));
    LastSpawnTime := 0;
    for I := 0 to GetCount - 1 do
      if Get(I) is TXCloud then TXCloud(Get(I)).PrepareData;
    for I := 0 to Amount - 1 do
      if Get(I mod GetCount) is TXCloud then
        TXCloud(Get(I mod GetCount)).LoadFromBinStream(Stream);
  end;
end;
{ @end $591FFC }

procedure TXCloudsBlock.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $59216C TXCloudsBlock_SaveToBinStream }
procedure TXCloudsBlock.SaveToBinStream(Stream: TStream);
var
  Flag: Boolean;
  Value: Single;
  Amount, I: Integer;
begin
  if Assigned(Stream) then
  begin
    Flag := FVisible;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := Active;
    Stream.Write(Flag, SizeOf(Flag));
    Value := Horizon;
    Stream.Write(Value, SizeOf(Value));
    Value := Height;
    Stream.Write(Value, SizeOf(Value));
    Value := FogDensity;
    Stream.Write(Value, SizeOf(Value));
    Value := SpeedFactor;
    Stream.Write(Value, SizeOf(Value));
    Amount := 0;
    for I := 0 to GetCount - 1 do
      if (Get(I) is TXCloud) and TXCloud(Get(I)).Active then Inc(Amount);
    Stream.Write(Amount, SizeOf(Amount));
    for I := 0 to GetCount - 1 do
      if (Get(I) is TXCloud) and TXCloud(Get(I)).Active then TXCloud(Get(I)).SaveToBinStream(Stream);
  end;
end;
{ @end $59216C }

{ @routine $592788 TXCloudsBlock_SetFrustum }
procedure TXCloudsBlock.SetFrustum(var RCI: TRenderContextInfo);
var
  View: TRectangle;

  // @nested $5922D4 Frustum
  procedure Frustum(const View: TRectangle; Width, Height, DPI: Integer; Depth: Single); // @addr $5922D4
  var
    Left, Right, Top, Bottom, FarClip, MaxDimension, Ratio, Scale: Double;
    Matrix: TMatrix;
    LocalNearPlane, ViewportRadius: Single;
  begin
    if (Width > 0) and (Height > 0) then
    begin
      if TOSWScene(RCI.Scene).CurrentCamera.CameraStyle = csOrtho2D then
      begin
        gluOrtho2D(0, Width, 0, Height);
        LocalNearPlane := -1;
        ViewportRadius := VectorLength(Width, Height) / 2;
      end
      else if TOSWScene(RCI.Scene).CurrentCamera.CameraStyle = csCustom then
        ViewportRadius := VectorLength(Width, Height) / 2
      else
      begin
        MaxDimension := Width;
        if Height > MaxDimension then MaxDimension := Height;
        if TOSWScene(RCI.Scene).CurrentCamera.CameraStyle in [csPerspective, csInfinitePerspective] then
          Scale := TOSWScene(RCI.Scene).CurrentCamera.NearPlaneBias / (Width * TOSWScene(RCI.Scene).CurrentCamera.SceneScaleX)
        else
          Scale := 100 * TOSWScene(RCI.Scene).CurrentCamera.NearPlaneBias / (TOSWScene(RCI.Scene).CurrentCamera.FocalLength * Width * TOSWScene(RCI.Scene).CurrentCamera.SceneScaleX);
        Ratio := (2 * View.Right + 2 * View.Left - Width) * Scale;
        Right := Ratio * Width / (2 * MaxDimension);
        Ratio := (Width - 2 * View.Left) * Scale;
        Left := -Ratio * Width / (2 * MaxDimension);
        if TOSWScene(RCI.Scene).CurrentCamera.CameraStyle in [csPerspective, csInfinitePerspective] then
          Scale := TOSWScene(RCI.Scene).CurrentCamera.NearPlaneBias / (Height * TOSWScene(RCI.Scene).CurrentCamera.SceneScaleY)
        else
          Scale := 100 * TOSWScene(RCI.Scene).CurrentCamera.NearPlaneBias / (TOSWScene(RCI.Scene).CurrentCamera.FocalLength * Height * TOSWScene(RCI.Scene).CurrentCamera.SceneScaleY);
        Ratio := (2 * View.Bottom + 2 * View.Top - Height) * Scale;
        Top := Ratio * Height / (2 * MaxDimension);
        Ratio := (Height - 2 * View.Top) * Scale;
        Bottom := -Ratio * Height / (2 * MaxDimension);
        LocalNearPlane := TOSWScene(RCI.Scene).CurrentCamera.FocalLength * 2 * DPI / (25.4 * MaxDimension) * TOSWScene(RCI.Scene).CurrentCamera.NearPlaneBias;
        FarClip := LocalNearPlane + Depth;
        case TOSWScene(RCI.Scene).CurrentCamera.CameraStyle of
          csPerspective: glFrustum(Left, Right, Bottom, Top, LocalNearPlane, FarClip);
          csInfinitePerspective:
            begin
              Matrix := IdentityHmgMatrix;
              Matrix[0][0] := 2 * LocalNearPlane / (Right - Left);
              Matrix[1][1] := 2 * LocalNearPlane / (Top - Bottom);
              Matrix[2][0] := (Right + Left) / (Right - Left);
              Matrix[2][1] := (Top + Bottom) / (Top - Bottom);
              Matrix[2][2] := CloudProjectionEpsilon - 1;
              Matrix[2][3] := -1;
              Matrix[3][2] := (CloudProjectionEpsilon - 2) * LocalNearPlane;
              Matrix[3][3] := 0;
              glMultMatrixf(@Matrix);
            end;
          csOrthogonal: glOrtho(Left, Right, Bottom, Top, LocalNearPlane, FarClip);
        end;
        ViewportRadius := VectorLength(Right, Top) / LocalNearPlane;
      end;
    end;
  end;

begin
  View.Left := 0;
  View.Top := 0;
  View.Right := RCI.ViewportSize.cx;
  View.Bottom := RCI.ViewportSize.cy;
  Frustum(View, View.Right, View.Bottom, 96, Horizon);
end;
{ @end $592788 }

// @unit-initialization $5927F8
// @unit-finalization $5927C8
initialization
end.
