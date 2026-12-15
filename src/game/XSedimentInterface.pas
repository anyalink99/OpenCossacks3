unit XSedimentInterface;

interface

uses XAir, OSWXOpenGL, OSWTexture, Classes, SysUtils, OSWGeometry, OSWVectorLists, OSWScene, OSWState, OSWMisc, OSWSerializer, OSWPersistentClasses, XDateTimeManager, XMaterialLibraryInterface;

type
  TXBillboardType = (btNone, btBillboard, btYOnly); // @size $01
  TXParticleCubeManager = class;
  TXParticleItem = class(TCollectionItem) // @size $84
  public
    FName: AnsiString; // @offset $0C
    FLibMaterialName: AnsiString; // @offset $10
    FHeight: Single; // @offset $14
    FWidth: Single; // @offset $18
    FAlphaChannel: Single; // @offset $1C
    FNoZWrite: Boolean; // @offset $20
    FMirrorU: Boolean; // @offset $21
    FMirrorV: Boolean; // @offset $22
    FWindInteraction: Boolean; // @offset $23
    FWeatherInteraction: Boolean; // @offset $24
    FRotation: Single; // @offset $28
    FRotationSpeed: Single; // @offset $2C
    FSpiralRotatingRadius: Single; // @offset $30
    FSpiralRotatingSpeed: Single; // @offset $34
    FCreatingCubeStart: TAffineVector; // @offset $38
    FCreatingCubeEnd: TAffineVector; // @offset $44
    FMoveDirection: TAffineVector; // @offset $50
    FBillboardType: TXBillboardType; // @offset $5C
    FWeatherStart: Word; // @offset $5E
    FWeatherEnd: Word; // @offset $60
    FMonthStart: Word; // @offset $62
    FMonthEnd: Word; // @offset $64
    FSpeed: Single; // @offset $68
    FCount: Integer; // @offset $6C
    FCameraSpeedFactor: Single; // @offset $70
    FPositions: TAffineVectorList; // @offset $74
    FCurrentDirection: TAffineVector; // @offset $78
    destructor Destroy; override; // @addr $594E2C
    procedure SetCount(Value: Integer); // @addr $595074
    procedure PrepareData; // @addr $594F7C
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $595078
    procedure Assign(Source: TPersistent); override; // @addr $594E5C @slot $08
    constructor Create(Collection: TCollection); override; // @addr $594DE8 @slot $1C
    procedure SetCreatingCubeStart(const Value: TAffineVector); // @unbound
    procedure SetCreatingCubeEnd(const Value: TAffineVector); // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property LibMaterialName: AnsiString read FLibMaterialName write FLibMaterialName;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property AlphaChannel: Single read FAlphaChannel write FAlphaChannel;
    property NoZWrite: Boolean read FNoZWrite write FNoZWrite;
    property MirrorU: Boolean read FMirrorU write FMirrorU;
    property MirrorV: Boolean read FMirrorV write FMirrorV;
    property WindInteraction: Boolean read FWindInteraction write FWindInteraction;
    property WeatherInteraction: Boolean read FWeatherInteraction write FWeatherInteraction;
    property Rotation: Single read FRotation write FRotation;
    property RotationSpeed: Single read FRotationSpeed write FRotationSpeed;
    property SpiralRotatingRadius: Single read FSpiralRotatingRadius write FSpiralRotatingRadius;
    property SpiralRotatingSpeed: Single read FSpiralRotatingSpeed write FSpiralRotatingSpeed;
    property BillboardType: TXBillboardType read FBillboardType write FBillboardType;
    property WeatherStart: Word read FWeatherStart write FWeatherStart;
    property WeatherEnd: Word read FWeatherEnd write FWeatherEnd;
    property MonthStart: Word read FMonthStart write FMonthStart;
    property MonthEnd: Word read FMonthEnd write FMonthEnd;
    property Speed: Single read FSpeed write FSpeed;
    property Count: Integer read FCount write SetCount;
    property CameraSpeedFactor: Single read FCameraSpeedFactor write FCameraSpeedFactor;
    property Positions: TAffineVectorList read FPositions;
  end;

  TXParticleCollection = class(TCollection) // @size $1C
  public
    FFileName: AnsiString; // @offset $18
    constructor Create; // @addr $595648
    function AddParticleItem: TXParticleItem; // @addr $595684
    function GetParticleItem(Index: Integer): TXParticleItem; // @addr $59569C
    property Particles[Index: Integer]: TXParticleItem read GetParticleItem;
    procedure LoadFromFile(const FileName: AnsiString); // @addr $5956C4
    procedure LoadFromStream(Stream: TStream); // @addr $595730
    procedure DeleteParticleItem(Index: Word); // @unbound
    function GetParticleItemByName(Name: AnsiString): TXParticleItem; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property FileName: AnsiString read FFileName;
  end;

  TXParticleCube = class(TOSWBaseSceneObject) // @size $E8
  public
    FName: AnsiString; // @offset $A0
    FActive: Boolean; // @offset $A4
    FWidth: Single; // @offset $A8
    FHeight: Single; // @offset $AC
    FDepth: Single; // @offset $B0
    FAutoOffsetFromCamera: Boolean; // @offset $B4
    FParticleCollection: TXParticleCollection; // @offset $B8
    FParticleCubeManager: TXParticleCubeManager; // @offset $BC
    FCameraOffsets: TAffineVectorList; // @offset $C0
    FElapsed: Double; // @offset $C8
    FPreviousCamera: TAffineVector; // @offset $D0
    FCurrentCamera: TAffineVector; // @offset $DC
    destructor Destroy; override; // @addr $5957F0
    procedure PrepareData; // @addr $595830
    function LoadFromStruct(Node: TOSWParserStruct): Boolean; // @addr $596A10
    constructor Create(AOwner: TComponent); override; // @addr $595790 @slot $2C
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $5962C4 @slot $30
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); override; // @addr $5958B0 @slot $98
    procedure Clear; // @unbound
    function SaveToStruct(Node: TOSWParserStruct): Boolean; // @unbound
  published
    property Name: AnsiString read FName write FName;
    property Visible;
    property Active: Boolean read FActive write FActive;
    property Width: Single read FWidth write FWidth;
    property Height: Single read FHeight write FHeight;
    property Depth: Single read FDepth write FDepth;
    property AutoOffsetFromCamera: Boolean read FAutoOffsetFromCamera write FAutoOffsetFromCamera;
    property ParticleCollection: TXParticleCollection read FParticleCollection write FParticleCollection;
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write FParticleCubeManager;
  end;

  TXParticleCubeManager = class(TObject) // @size $20
  public
    FAir: TXAir; // @offset $04
    FVisible: Boolean; // @offset $08
    FFileName: AnsiString; // @offset $0C
    FReserved10: Cardinal; // @offset $10
    FCubes: TPersistentObjectList; // @offset $14
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $18
    FMaterialLibraryFileName: AnsiString; // @offset $1C
    constructor Create; // @addr $596C44
    function IndexOf(Name: AnsiString): Integer; overload; // @addr $596DC4
    function GetParticleCubeCount: Integer; // @addr $596ED4
    destructor Destroy; override; // @addr $596C94
    procedure DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean); // @addr $596CCC
    procedure DoProgress(const Times: TProgressTimes); // @addr $596D24
    procedure Clear; // @addr $596D54
    function AddParticleCube: TXParticleCube; overload; // @addr $596D6C
    function GetParticleCube(Index: Integer): TXParticleCube; overload; // @addr $596D9C
    function GetParticleCubeProp(Index: Integer): TXParticleCube; // @addr $596DB0
    function GetParticleCube(Name: AnsiString): TXParticleCube; overload; // @addr $596E48 @identity FindParticleCube
    procedure LoadFromFile(const FileName: AnsiString); // @addr $596EDC
    procedure LoadFromStream(Stream: TStream); // @addr $596F48
    procedure Assign(Source: TXParticleCubeManager); // @unbound
    function AddParticleCube(Parent: TOSWBaseSceneObject): TXParticleCube; overload; // @unbound
    procedure DeleteParticleCube(Cube: TXParticleCube); overload; // @unbound
    procedure DeleteParticleCube(Index: Integer); overload; // @unbound
    function IndexOf(Cube: TXParticleCube): Integer; overload; // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
  published
    property Air: TXAir read FAir write FAir;
    property FileName: AnsiString read FFileName;
    property Count: Integer read GetParticleCubeCount;
    property Visible: Boolean read FVisible write FVisible;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface;
    property MaterialLibraryFileName: AnsiString read FMaterialLibraryFileName write FMaterialLibraryFileName;
  end;

implementation

uses OSWApplicationFileIO, OSWProcTextures, OSWOpenGL;

{ @routine $594DE8 TXParticleItem_Create }
constructor TXParticleItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FPositions := TAffineVectorList.Create;
end;
{ @end $594DE8 }

{ @routine $594E2C TXParticleItem_Destroy }
destructor TXParticleItem.Destroy;
begin
  FPositions.Destroy;
  inherited Destroy;
end;
{ @end $594E2C }

{ @routine $594E5C TXParticleItem_Assign }
procedure TXParticleItem.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXParticleItem then
  begin
    FName := TXParticleItem(Source).FName;
    FLibMaterialName := TXParticleItem(Source).FLibMaterialName;
    FHeight := TXParticleItem(Source).FHeight;
    FWidth := TXParticleItem(Source).FWidth;
    FAlphaChannel := TXParticleItem(Source).FAlphaChannel;
    FNoZWrite := TXParticleItem(Source).FNoZWrite;
    FMirrorU := TXParticleItem(Source).FMirrorU;
    FMirrorV := TXParticleItem(Source).FMirrorV;
    FWindInteraction := TXParticleItem(Source).FWindInteraction;
    FWeatherInteraction := TXParticleItem(Source).FWeatherInteraction;
    FRotation := TXParticleItem(Source).FRotation;
    FRotationSpeed := TXParticleItem(Source).FRotationSpeed;
    FSpiralRotatingRadius := TXParticleItem(Source).FSpiralRotatingRadius;
    FSpiralRotatingSpeed := TXParticleItem(Source).FSpiralRotatingSpeed;
    FCreatingCubeStart := TXParticleItem(Source).FCreatingCubeStart;
    FCreatingCubeEnd := TXParticleItem(Source).FCreatingCubeEnd;
    FMoveDirection := TXParticleItem(Source).FMoveDirection;
    FBillboardType := TXParticleItem(Source).FBillboardType;
    FWeatherStart := TXParticleItem(Source).FWeatherStart;
    FWeatherEnd := TXParticleItem(Source).FWeatherEnd;
    FMonthStart := TXParticleItem(Source).FMonthStart;
    FMonthEnd := TXParticleItem(Source).FMonthEnd;
    FSpeed := TXParticleItem(Source).FSpeed;
    SetCount(TXParticleItem(Source).FCount);
    FCurrentDirection := TXParticleItem(Source).FCurrentDirection;
    FCameraSpeedFactor := TXParticleItem(Source).FCameraSpeedFactor;
    FPositions.Assign(Source);
  end;
end;
{ @end $594E5C }

{ @routine $594F7C TXParticleItem_PrepareData }
procedure TXParticleItem.PrepareData;
begin
  FName := 'ParticleDef';
  FLibMaterialName := '';
  FHeight := 1;
  FWidth := 1;
  FAlphaChannel := 1;
  FNoZWrite := False;
  FMirrorU := False;
  FMirrorV := False;
  FWindInteraction := False;
  FWeatherInteraction := False;
  FRotation := 0;
  FRotationSpeed := 0;
  FSpiralRotatingRadius := 0;
  FSpiralRotatingSpeed := 2;
  MakeVector(FCreatingCubeStart, -15, -15, -15);
  MakeVector(FCreatingCubeEnd, -10, -10, -10);
  MakeVector(FMoveDirection, 0, -1, 0);
  FCurrentDirection := FMoveDirection;
  FBillboardType := btBillboard;
  FWeatherStart := 50;
  FWeatherEnd := 100;
  FMonthStart := 4;
  FMonthEnd := 9;
  FSpeed := 10;
  SetCount(1000);
  FCameraSpeedFactor := 1 / 15;
end;
{ @end $594F7C }

{ @routine $595074 TXParticleItem_SetCount }
procedure TXParticleItem.SetCount(Value: Integer);
begin
  FCount := Value;
end;
{ @end $595074 }

procedure TXParticleItem.SetCreatingCubeStart(const Value: TAffineVector);
begin
  FCreatingCubeStart := Value;
end;

procedure TXParticleItem.SetCreatingCubeEnd(const Value: TAffineVector);
begin
  FCreatingCubeEnd := Value;
end;

{ @routine $595078 TXParticleItem_LoadFromStruct }
function TXParticleItem.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Season: Word;
  N: Integer;
  Text: AnsiString;
  Value: Single;
  Flag: Boolean;
  V: TVector;
begin
  Result := False;
  if not (Assigned(Node)) then Exit;
  Text := '';
  Node.DoAsString(Text, 'Name');
  FName := Text;
  Text := '';
  Node.DoAsString(Text, 'LibMaterialName');
  FLibMaterialName := Text;
  Value := 1;
  Node.DoAsSingle(Value, 'Width');
  FWidth := Value;
  Value := 1;
  Node.DoAsSingle(Value, 'Height');
  FHeight := Value;
  Value := 1;
  Node.DoAsSingle(Value, 'AlphaChannel');
  FAlphaChannel := Value;
  Flag := False;
  Node.DoAsBoolean(Flag, 'NoZWrite');
  FNoZWrite := Flag;
  Flag := False;
  Node.DoAsBoolean(Flag, 'MirrorV');
  FMirrorV := Flag;
  Flag := False;
  Node.DoAsBoolean(Flag, 'MirrorU');
  FMirrorU := Flag;
  Flag := True;
  Node.DoAsBoolean(Flag, 'WindInteraction');
  FWindInteraction := Flag;
  Flag := True;
  Node.DoAsBoolean(Flag, 'WeatherInteraction');
  FWeatherInteraction := Flag;
  Value := 0;
  Node.DoAsSingle(Value, 'Rotation');
  FRotation := Value;
  Value := 0;
  Node.DoAsSingle(Value, 'RotationSpeed');
  FRotationSpeed := Value;
  Value := 0;
  Node.DoAsSingle(Value, 'SpiralRotatingRadius');
  FSpiralRotatingRadius := Value;
  Value := 0;
  Node.DoAsSingle(Value, 'SpiralRotatingSpeed');
  FSpiralRotatingSpeed := Value;
  Text := '';
  Node.DoAsString(Text, 'BillboardType');
  Text := LowerCase(Text);
  if Text = 'btyonly' then FBillboardType := btYOnly
  else if Text = 'btbillboard' then FBillboardType := btBillboard
  else FBillboardType := btNone;
  SetVector(V, -10, -10, -10, 0);
  Node.DoAsVector(V, 'CreatingCubeStart', 3);
  SetVector(FCreatingCubeStart, V);
  SetVector(V, -10, -10, -10, 0);
  Node.DoAsVector(V, 'CreatingCubeEnd', 3);
  SetVector(FCreatingCubeEnd, V);
  SetVector(V, 0, -1, 0, 0);
  Node.DoAsVector(V, 'MoveDirection', 3);
  SetVector(FMoveDirection, V);
  Season := 50;
  Node.DoAsWord(Season, 'WeatherStart');
  FWeatherStart := Season;
  Season := 100;
  Node.DoAsWord(Season, 'WeatherEnd');
  FWeatherEnd := Season;
  Season := 4;
  Node.DoAsWord(Season, 'MonthStart');
  FMonthStart := Season;
  Season := 9;
  Node.DoAsWord(Season, 'MonthEnd');
  FMonthEnd := Season;
  Value := 10;
  Node.DoAsSingle(Value, 'Speed');
  FSpeed := Value;
  N := 1000;
  Node.DoAsInteger(N, 'Count');
  SetCount(N);
  Value := 1 / 15;
  Node.DoAsSingle(Value, 'CameraSpeedFactor');
  FCameraSpeedFactor := Value;
  Result := True;
end;
{ @end $595078 }

function TXParticleItem.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  V: TVector;
  N: Integer;
  ModeName: AnsiString;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.DoAsString(FName, 'Name');
    Node.DoAsString(FLibMaterialName, 'LibMaterialName');
    Node.DoAsSingle(FHeight, 'Height');
    Node.DoAsSingle(FWidth, 'Width');
    Node.DoAsSingle(FAlphaChannel, 'AlphaChannel');
    Node.DoAsBoolean(FNoZWrite, 'NoZWrite');
    Node.DoAsBoolean(FMirrorU, 'Mirroru');
    Node.DoAsBoolean(FMirrorV, 'Mirrorv');
    Node.DoAsBoolean(FWindInteraction, 'WindInteraction');
    Node.DoAsBoolean(FWeatherInteraction, 'WeatherInteraction');
    Node.DoAsSingle(FRotation, 'Rotation');
    Node.DoAsSingle(FRotationSpeed, 'RotationSpeed');
    Node.DoAsSingle(FSpiralRotatingRadius, 'SpiralRotatingRadius');
    Node.DoAsSingle(FSpiralRotatingSpeed, 'SpiralRotatingSpeed');
    if FBillboardType = btNone then ModeName := 'btNone'
    else if FBillboardType = btYOnly then ModeName := 'btYOnly'
    else if FBillboardType = btBillboard then ModeName := 'btBillboard';
    Node.DoAsString(ModeName, 'BillboardType');
    V := VectorMake(FCreatingCubeStart, 0);
    Node.DoAsVector(V, 'CreatingCubeStart', 3);
    V := VectorMake(FCreatingCubeEnd, 0);
    Node.DoAsVector(V, 'CreatingCubeEnd', 3);
    V := VectorMake(FMoveDirection, 0);
    Node.DoAsVector(V, 'MoveDirection', 3);
    Node.DoAsWord(FWeatherStart, 'WeatherStart');
    Node.DoAsWord(FWeatherEnd, 'WeatherEnd');
    Node.DoAsWord(FMonthStart, 'MonthStart');
    Node.DoAsWord(FMonthEnd, 'MonthEnd');
    Node.DoAsSingle(FSpeed, 'Speed');
    N := FCount;
    Node.DoAsInteger(N, 'Count');
    Node.DoAsSingle(FCameraSpeedFactor, 'CameraSpeedFactor');
    Result := True;
  end;
end;

{ @routine $595648 TXParticleCollection_Create }
constructor TXParticleCollection.Create;
begin
  inherited Create(TXParticleItem);
end;
{ @end $595648 }

{ @routine $595684 TXParticleCollection_AddParticleItem }
function TXParticleCollection.AddParticleItem: TXParticleItem;
begin
  Result := TXParticleItem(Add);
  Result.PrepareData;
end;
{ @end $595684 }

procedure TXParticleCollection.DeleteParticleItem(Index: Word);
begin
  Delete(Index);
end;

{ @routine $59569C TXParticleCollection_GetParticleItem }
function TXParticleCollection.GetParticleItem(Index: Integer): TXParticleItem;
begin
  if (Index >= 0) and (Index < Count) then Result := TXParticleItem(Items[Index])
  else Result := nil;
end;
{ @end $59569C }

function TXParticleCollection.GetParticleItemByName(Name: AnsiString): TXParticleItem;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Name, GetParticleItem(I).FName) then
    begin
      Result := GetParticleItem(I);
      Break;
    end;
end;

{ @routine $5956C4 TXParticleCollection_LoadFromFile }
procedure TXParticleCollection.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $5956C4 }

{ @routine $595730 TXParticleCollection_LoadFromStream }
procedure TXParticleCollection.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do AddParticleItem.LoadFromStruct(Parser.GetSection(I));
  Parser.Free;
end;
{ @end $595730 }

procedure TXParticleCollection.SaveToFile(const FileName: AnsiString);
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

procedure TXParticleCollection.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to Count - 1 do
    GetParticleItem(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

{ @routine $595790 TXParticleCube_Create }
constructor TXParticleCube.Create(AOwner: TComponent);
begin
  FCameraOffsets := TAffineVectorList.Create;
  FParticleCollection := TXParticleCollection.Create;
  inherited Create(AOwner);
end;
{ @end $595790 }

{ @routine $5957F0 TXParticleCube_Destroy }
destructor TXParticleCube.Destroy;
begin
  FCameraOffsets.Destroy;
  FParticleCollection.Destroy;
  inherited Destroy;
end;
{ @end $5957F0 }

procedure TXParticleCube.Clear;
begin
  FCameraOffsets.Clear;
end;

{ @routine $595830 TXParticleCube_PrepareData }
procedure TXParticleCube.PrepareData;
begin
  SetVisible(True);
  FActive := True;
  FName := 'Particles';
  FWidth := 50;
  FHeight := 50;
  FDepth := 50;
  FAutoOffsetFromCamera := True;
  FElapsed := 0;
  ObjectStyle := ObjectStyle - [osNoVisibilityCulling];
end;
{ @end $595830 }

{ @routine $5958B0 TXParticleCube_DoRender }
procedure TXParticleCube.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  I, J: Integer;
  Rotated: TVector;
  V1, V0, U1, U0: Single;
  InWeather, InSeason: Boolean;
  ModelView: TMatrix;
  Point, Right, Up, Forward, Axis, Horizontal, Vertical, Spiral: TAffineVector;
  TimeScale: Single;
  Material: TOSWLibMaterial;
  CullFace, DepthWrite, Blend: Boolean;
  Color: TVector;
begin
  if FVisible then
  begin
    if (ActiveManager <> nil) then TimeScale := ActiveManager.GetCurrentIntervalFactor
    else TimeScale := 1;
    CullFace := stCullFace in RCI.States.EnabledStates;
    DepthWrite := RCI.States.DepthWriteMask;
    Blend := stBlend in RCI.States.EnabledStates;
    glGetFloatv($0B00, @Color);
    RCI.States.Disable(stCullFace);
    glMatrixMode($1700);
    glPushMatrix;
    if FAutoOffsetFromCamera then
    begin
      glTranslatef(RCI.CameraPosition[0], RCI.CameraPosition[1], RCI.CameraPosition[2]);
      FPreviousCamera := FCurrentCamera;
      FCurrentCamera[0] := RCI.CameraPosition[0];
      FCurrentCamera[1] := RCI.CameraPosition[1];
      FCurrentCamera[2] := RCI.CameraPosition[2];
    end
    else glTranslatef(FPosition.GetAsAffineVector[0], FPosition.GetAsAffineVector[1], FPosition.GetAsAffineVector[2]);
    glGetFloatv($0BA6, @ModelView);
    SetVector(Right, ModelView[0][0], ModelView[1][0], ModelView[2][0]);
    SetVector(Up, ModelView[0][1], ModelView[1][1], ModelView[2][1]);
    Right := VectorNormalize(Right);
    Up := VectorNormalize(Up);
    Forward := VectorCrossProduct(Right, Up);
    if FAutoOffsetFromCamera then
    begin
      Axis := VectorScale(Forward, -MinFloat(FDepth, FWidth) / 2);
      glTranslatef(Axis[0], Axis[1], Axis[2]);
    end;
    for I := 0 to FParticleCollection.Count - 1 do
    begin
      InWeather := False;
      if FParticleCubeManager.FAir = nil then InWeather := True
      else if (FParticleCollection.Particles[I].FWeatherStart <= FParticleCubeManager.FAir.Weather) and (FParticleCollection.Particles[I].FWeatherEnd >= FParticleCubeManager.FAir.Weather) then
      begin
        InWeather := True;
      end;
      InSeason := False;
      if ActiveManager = nil then InSeason := True
      else if FParticleCollection.Particles[I].FWeatherStart <= FParticleCollection.Particles[I].FMonthEnd then
      begin
        if (FParticleCollection.Particles[I].FMonthStart <= ActiveManager.GetMonth) and
           (FParticleCollection.Particles[I].FMonthEnd >= ActiveManager.GetMonth) then InSeason := True;
      end
      else if (FParticleCollection.Particles[I].FMonthStart <= ActiveManager.GetMonth) or
              (FParticleCollection.Particles[I].FMonthEnd >= ActiveManager.GetMonth) then InSeason := True;
      if InSeason and InWeather then
      begin
        case FParticleCollection.Particles[I].FBillboardType of
          btNone:
            begin
              MakeVector(Horizontal, 1, 0, 0);
              NormalizeVector(Horizontal);
              Vertical := VectorNormalize(FParticleCollection.Particles[I].FMoveDirection);
            end;
          btBillboard:
            begin
              Horizontal := Right;
              Vertical := Up;
            end;
          btYOnly:
            begin
              Horizontal := Right;
              Vertical := VectorNormalize(FParticleCollection.Particles[I].FMoveDirection);
            end;
        end;
        Horizontal := VectorScale(Horizontal, FParticleCollection.Particles[I].FHeight);
        Vertical := VectorScale(Vertical, FParticleCollection.Particles[I].FWidth);
        Axis := VectorCrossProduct(Horizontal, Vertical);
        SetVector(Rotated, Horizontal, 0);
        RotateVector(Rotated, Axis, DegToRad(FParticleCollection.Particles[I].FRotation));
        SetVector(Horizontal, Rotated);
        SetVector(Rotated, Vertical, 0);
        RotateVector(Rotated, Axis, DegToRad(FParticleCollection.Particles[I].FRotation));
        SetVector(Vertical, Rotated);
        if FParticleCollection.Particles[I].FMirrorU then
        begin
          U1 := 0;
          U0 := 1;
        end
        else
        begin
          U1 := 1;
          U0 := 0;
        end;
        if FParticleCollection.Particles[I].FMirrorV then
        begin
          V1 := 0;
          V0 := 1;
        end
        else
        begin
          V1 := 1;
          V0 := 0;
        end;
        Material := FParticleCubeManager.MaterialLibraryInterface.GetMaterialLib(FParticleCollection.Particles[I].FLibMaterialName);
        if Assigned(Material) then Material.Apply(RCI);
        RCI.States.SetDepthWriteMask(not FParticleCollection.Particles[I].FNoZWrite);
        RCI.States.Enable(stBlend);
        glBegin(7);
        glColor4f(1, 1, 1, FParticleCollection.Particles[I].FAlphaChannel);
        MakeVector(Axis, 1, 0, 0);
        for J := 0 to FParticleCollection.Particles[I].FPositions.Count - 1 do
        begin
          if FParticleCollection.Particles[I].FBillboardType = btNone then
            Horizontal := VectorRotateAroundY(Horizontal, J / (FParticleCollection.Particles[I].FPositions.Count - 1) * Pi / 2);
          Spiral := VectorRotateAroundY(Axis, (J + FElapsed) * DegToRad(FParticleCollection.Particles[I].FSpiralRotatingSpeed) * TimeScale);
          Spiral := VectorScale(Spiral, FParticleCollection.Particles[I].FSpiralRotatingRadius);
          Point := VectorAdd(FParticleCollection.Particles[I].FPositions[J], Spiral);
          glTexCoord2f(V0, U0);
          glVertex3d(Point[0] - Horizontal[0] - Vertical[0], Point[1] - Horizontal[1] - Vertical[1], Point[2] - Horizontal[2] - Vertical[2]);
          glTexCoord2f(V1, U0);
          glVertex3d(Point[0] + Horizontal[0] - Vertical[0], Point[1] + Horizontal[1] - Vertical[1], Point[2] + Horizontal[2] - Vertical[2]);
          glTexCoord2f(V1, U1);
          glVertex3d(Point[0] + Horizontal[0] + Vertical[0], Point[1] + Horizontal[1] + Vertical[1], Point[2] + Horizontal[2] + Vertical[2]);
          glTexCoord2f(V0, U1);
          glVertex3d(Point[0] - Horizontal[0] + Vertical[0], Point[1] - Horizontal[1] + Vertical[1], Point[2] - Horizontal[2] + Vertical[2]);
        end;
        glEnd;
        RCI.States.SetDepthWriteMask(DepthWrite);
        Material.UnApply(RCI);
      end;
    end;
    inherited DoRender(RCI, RenderSelf, RenderChildren);
    glMatrixMode($1700);
    glPopMatrix;
    glColor4fv(@Color);
    RCI.States.SetGLState(stBlend, Blend);
    RCI.States.SetGLState(stCullFace, CullFace);
  end;
end;
{ @end $5958B0 }

{ @routine $5962C4 TXParticleCube_DoProgress }
procedure TXParticleCube.DoProgress(const Times: TProgressTimes);
var
  I, J: Integer;
  Offset: TAffineVector;
  Density, TimeScale: Single;
  InWeather, InSeason: Boolean;
begin
  if FActive then
  begin
    FElapsed := FElapsed + Times.DeltaTime;
    if (ActiveManager <> nil) then TimeScale := ActiveManager.GetCurrentIntervalFactor
    else TimeScale := 1;
    for I := 0 to FParticleCollection.Count - 1 do
    begin
      InWeather := False;
      Density := 1;
      if FParticleCubeManager.FAir = nil then InWeather := True
      else if (FParticleCollection.Particles[I].FWeatherStart <= FParticleCubeManager.FAir.Weather) and (FParticleCollection.Particles[I].FWeatherEnd >= FParticleCubeManager.FAir.Weather) then
      begin
        InWeather := True;
        if FParticleCollection.Particles[I].FWeatherInteraction then
          Density := OSWGeometry.Lerp(0, 1, (FParticleCubeManager.FAir.Weather - FParticleCollection.Particles[I].FWeatherStart) /
            (FParticleCollection.Particles[I].FWeatherEnd - FParticleCollection.Particles[I].FWeatherStart));
      end;
      InSeason := False;
      if ActiveManager = nil then InSeason := True
      else if FParticleCollection.Particles[I].FMonthStart <= FParticleCollection.Particles[I].FMonthEnd then
      begin
        if (FParticleCollection.Particles[I].FMonthStart <= ActiveManager.GetMonth) and
           (FParticleCollection.Particles[I].FMonthEnd >= ActiveManager.GetMonth) then InSeason := True;
      end
      else if (FParticleCollection.Particles[I].FMonthStart <= ActiveManager.GetMonth) or
              (FParticleCollection.Particles[I].FMonthEnd >= ActiveManager.GetMonth) then InSeason := True;
      if InSeason and InWeather then
      begin
        while FParticleCollection.Particles[I].FCount * Density > FParticleCollection.Particles[I].FPositions.Count do
        begin
          Offset[0] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[0], FParticleCollection.Particles[I].FCreatingCubeEnd[0], Random);
          Offset[1] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[1], FParticleCollection.Particles[I].FCreatingCubeEnd[1], Random);
          Offset[2] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[2], FParticleCollection.Particles[I].FCreatingCubeEnd[2], Random);
          FParticleCollection.Particles[I].FPositions.Add(Offset);
        end;
        while FParticleCollection.Particles[I].FCount * Density < FParticleCollection.Particles[I].FPositions.Count do
          FParticleCollection.Particles[I].FPositions.Delete(FParticleCollection.Particles[I].FPositions.Count - 1);
        FParticleCollection.Particles[I].FRotation := FParticleCollection.Particles[I].FRotation + FParticleCollection.Particles[I].FRotationSpeed * Times.DeltaTime * TimeScale;
        for J := 0 to FParticleCollection.Particles[I].FPositions.Count - 1 do
        begin
          if Assigned(FParticleCubeManager.FAir) then
          begin
            if FParticleCollection.Particles[I].FWindInteraction then
              SetVector(Offset, VectorScale(FParticleCubeManager.FAir.WindVector, Times.DeltaTime * TimeScale))
            else Offset := NullVector;
          end;
          Offset := VectorAdd(Offset, VectorScale(FParticleCollection.Particles[I].FMoveDirection, FParticleCollection.Particles[I].FSpeed * Times.DeltaTime * TimeScale));
          FParticleCollection.Particles[I].FCurrentDirection := VectorNormalize(Offset);
          FParticleCollection.Particles[I].FPositions.Put(J, VectorAdd(FParticleCollection.Particles[I].FPositions[J], Offset));
          if FAutoOffsetFromCamera then
            FParticleCollection.Particles[I].FPositions.Put(J, VectorAdd(FParticleCollection.Particles[I].FPositions[J],
              VectorScale(VectorSubtract(FPreviousCamera, FCurrentCamera), FParticleCollection.Particles[I].FCameraSpeedFactor)));
          if (Abs(FParticleCollection.Particles[I].FPositions[J][0]) > FWidth / 2) or
             (Abs(FParticleCollection.Particles[I].FPositions[J][1]) > FHeight / 2) or
             (Abs(FParticleCollection.Particles[I].FPositions[J][2]) > FDepth / 2) then
          begin
            Offset[0] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[0], FParticleCollection.Particles[I].FCreatingCubeEnd[0], Random);
            Offset[1] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[1], FParticleCollection.Particles[I].FCreatingCubeEnd[1], Random);
            Offset[2] := OSWGeometry.Lerp(FParticleCollection.Particles[I].FCreatingCubeStart[2], FParticleCollection.Particles[I].FCreatingCubeEnd[2], Random);
            FParticleCollection.Particles[I].FPositions.Put(J, Offset);
          end;
        end;
      end;
    end;
  end;
end;
{ @end $5962C4 }

{ @routine $596A10 TXParticleCube_LoadFromStruct }
function TXParticleCube.LoadFromStruct(Node: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Value: Single;
  Flag: Boolean;
  V: TVector;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Text := '';
    Node.DoAsString(Text, 'name');
    FName := Text;
    Flag := True;
    Node.DoAsBoolean(Flag, 'visible');
    SetVisible(Flag);
    Flag := True;
    Node.DoAsBoolean(Flag, 'active');
    FActive := Flag;
    Value := 50;
    Node.DoAsSingle(Value, 'width');
    FWidth := Value;
    Value := 50;
    Node.DoAsSingle(Value, 'height');
    FHeight := Value;
    Value := 50;
    Node.DoAsSingle(Value, 'depth');
    FDepth := Value;
    SetVector(V, 0, 0, 0, 0);
    Node.DoAsVector(V, 'position', 3);
    FPosition.SetAsVector(V);
    Flag := True;
    Node.DoAsBoolean(Flag, 'autooffsetfromcamera');
    FAutoOffsetFromCamera := Flag;
    Text := '';
    Node.DoAsString(Text, 'particlecollectionfilename');
    FParticleCollection.LoadFromFile(Text);
    Result := True;
  end;
end;
{ @end $596A10 }

function TXParticleCube.SaveToStruct(Node: TOSWParserStruct): Boolean;
var
  Flag: Boolean;
  Value: Single;
  Position: TVector;
  Path: AnsiString;
begin
  Result := False;
  if Assigned(Node) then
  begin
    Node.DoAsString(FName, 'Name');
    Flag := Visible;
    Node.DoAsBoolean(Flag, 'Visible');
    Flag := FActive;
    Node.DoAsBoolean(Flag, 'Active');
    Value := FWidth;
    Node.DoAsSingle(Value, 'Width');
    Value := FHeight;
    Node.DoAsSingle(FHeight, 'Height');
    Value := FDepth;
    Node.DoAsSingle(FDepth, 'Depth');
    SetVector(Position, FPosition.FCoords);
    Node.DoAsVector(Position, 'Position', 3);
    Flag := FAutoOffsetFromCamera;
    Node.DoAsBoolean(Flag, 'AutoOffsetFromCamera');
    Path := FParticleCollection.FileName;
    Node.DoAsString(Path, 'ParticleCollectionFileName');
    Result := True;
  end;
end;

{ @routine $596C44 TXParticleCubeManager_Create }
constructor TXParticleCubeManager.Create;
begin
  FCubes := TPersistentObjectList.Create;
  FMaterialLibraryInterface := TXMaterialLibraryInterface.Create(nil);
  FVisible := True;
end;
{ @end $596C44 }

{ @routine $596C94 TXParticleCubeManager_Destroy }
destructor TXParticleCubeManager.Destroy;
begin
  FCubes.CleanFree;
  MaterialLibraryInterface.Destroy;
  inherited Destroy;
end;
{ @end $596C94 }

{ @routine $596CCC TXParticleCubeManager_DoRender }
procedure TXParticleCubeManager.DoRender(var RCI: TRenderContextInfo; RenderSelf, RenderChildren: Boolean);
var
  I: Integer;
begin
  if FVisible then
    for I := 0 to FCubes.Count - 1 do
      TXParticleCube(FCubes.Get(I)).DoRender(RCI, RenderSelf, RenderChildren);
end;
{ @end $596CCC }

{ @routine $596D24 TXParticleCubeManager_DoProgress }
procedure TXParticleCubeManager.DoProgress(const Times: TProgressTimes);
var
  I: Integer;
begin
  for I := 0 to FCubes.Count - 1 do TXParticleCube(FCubes.Get(I)).DoProgress(Times);
end;
{ @end $596D24 }

{ @routine $596D54 TXParticleCubeManager_Clear }
procedure TXParticleCubeManager.Clear;
begin
  FCubes.Clean;
  MaterialLibraryInterface.Clear;
end;
{ @end $596D54 }

function TXParticleCubeManager.AddParticleCube(Parent: TOSWBaseSceneObject): TXParticleCube;
begin
  Result := TXParticleCube(Parent.AddNewChild(TXParticleCube));
  Result.PrepareData;
  Result.FParticleCubeManager := Self;
  FCubes.Add(Result);
end;

{ @routine $596D6C TXParticleCubeManager_AddParticleCube }
function TXParticleCubeManager.AddParticleCube: TXParticleCube;
begin
  Result := TXParticleCube.Create(nil);
  Result.PrepareData;
  Result.FParticleCubeManager := Self;
  FCubes.Add(Result);
end;
{ @end $596D6C }

procedure TXParticleCubeManager.DeleteParticleCube(Cube: TXParticleCube);
begin
  FCubes.Delete(FCubes.IndexOf(Cube));
end;

procedure TXParticleCubeManager.DeleteParticleCube(Index: Integer);
begin
  FCubes.Delete(Index);
end;

{ @routine $596D9C TXParticleCubeManager_GetParticleCube }
function TXParticleCubeManager.GetParticleCube(Index: Integer): TXParticleCube;
begin
  Result := TXParticleCube(FCubes.Get(Index));
end;
{ @end $596D9C }

{ @routine $596DB0 TXParticleCubeManager_GetParticleCubeProp }
function TXParticleCubeManager.GetParticleCubeProp(Index: Integer): TXParticleCube;
begin
  Result := TXParticleCube(FCubes.Get(Index));
end;
{ @end $596DB0 }

{ @routine $596DC4 TXParticleCubeManager_IndexOf }
function TXParticleCubeManager.IndexOf(Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FCubes.Count - 1 do
    if SameText(GetParticleCube(I).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $596DC4 }

function TXParticleCubeManager.IndexOf(Cube: TXParticleCube): Integer;
begin
  Result := FCubes.IndexOf(Cube);
end;

{ @routine $596E48 TXParticleCubeManager_FindParticleCube }
function TXParticleCubeManager.GetParticleCube(Name: AnsiString): TXParticleCube; // @identity FindParticleCube
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to FCubes.Count - 1 do
    if SameText(GetParticleCube(I).FName, Name) then
    begin
      Result := GetParticleCube(I);
      Break;
    end;
end;
{ @end $596E48 }

{ @routine $596ED4 TXParticleCubeManager_GetParticleCubeCount }
function TXParticleCubeManager.GetParticleCubeCount: Integer;
begin
  Result := FCubes.Count;
end;
{ @end $596ED4 }

procedure TXParticleCubeManager.Assign(Source: TXParticleCubeManager);
begin
  FCubes.Assign(Source.FCubes);
  FMaterialLibraryInterface.Assign(Source.FMaterialLibraryInterface);
  FVisible := Source.FVisible;
end;

{ @routine $596EDC TXParticleCubeManager_LoadFromFile }
procedure TXParticleCubeManager.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, $20, False);
    try
      LoadFromStream(Stream);
      FFileName := FileName;
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $596EDC }

{ @routine $596F48 TXParticleCubeManager_LoadFromStream }
procedure TXParticleCubeManager.LoadFromStream(Stream: TStream);
var
  I: Integer;
  Parser: TOSWParserEx;
begin
  Clear;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  for I := 0 to Parser.GetCount - 1 do AddParticleCube.LoadFromStruct(Parser.GetSection(I));
  Parser.Free;
end;
{ @end $596F48 }

procedure TXParticleCubeManager.SaveToFile(const FileName: AnsiString);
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

procedure TXParticleCubeManager.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  for I := 0 to GetParticleCubeCount - 1 do
    GetParticleCubeProp(I).SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Free;
end;

// @unit-initialization $596FD8
// @unit-finalization $596FA8
initialization
end.
