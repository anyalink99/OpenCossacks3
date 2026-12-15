unit OSWMisc;

interface

uses Classes, OSWGeometry, OSWSpline, OSWVectorTypes;

type
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear); // @size $01
  TGLMagFilter = (maNearest, maLinear); // @size $01
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip,
    mmQuads, mmPolygon); // @size $01
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT); // @size $01

const
  cMeshModeToGLEnum: array[TMeshMode] of Cardinal =
    ($0005, $0006, $0004, $0008, $0007, $0009); // @unbound
  cVertexModeToGLEnum: array[TVertexMode] of Cardinal =
    ($2A21, $2A25, $2A26, $2A2C, $2A2B, $2A27); // @unbound
  cTGLMinFilter: array[TGLMinFilter] of AnsiString = ('miNearest', 'miLinear', 'miNearestMipmapNearest', 'miLinearMipmapNearest', 'miNearestMipmapLinear', 'miLinearMipmapLinear'); // @addr $8FB234 @indirect $8FBB94
  cTGLMagFilter: array[TGLMagFilter] of AnsiString = ('maNearest', 'maLinear'); // @addr $8FB24C @indirect $8FCA24

type
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst); // @size $01
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical); // @size $01
  TProgressTimes = record // @size $10
    DeltaTime: Double; // @offset $00
    NewTime: Double; // @offset $08
  end;
  TOSWUpdateAbleObject = class(TPersistent) // @size $18
  protected
    FOwner: TPersistent; // @offset $04
    FUpdateCount: Integer; // @offset $08
    FOnNotifyChange: TNotifyEvent; // @offset $10
  public
    constructor Create(AOwner: TPersistent); virtual; // @addr $890780 @slot $0C
    procedure NotifyChange(Sender: TObject); virtual; // @addr $8907BC @slot $10
    property OnNotifyChange: TNotifyEvent read FOnNotifyChange write FOnNotifyChange;
    function GetOwner: TPersistent; override; // @addr $890818 @dmt -1
    procedure BeginUpdate; // @addr $89081C
    procedure EndUpdate; // @addr $890820
  end;

  TProgressEvent = procedure(const ProgressTime: TProgressTimes) of object;

  TOSWCadenceAbleComponent = class(TComponent) // @size $30
  public
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $890834 @slot $10 @ida "void __usercall $name(void *Self@<eax>, void *AComponent@<edx>, unsigned __int8 Operation@<cl>);"
    procedure RemoveFreeNotification(AComponent: TComponent); // @addr $890844
    procedure DoProgress(const Times: TProgressTimes); virtual; // @addr $890850 @slot $30
  end;

  TOSWCadenceAbleComponentProxy = class(TOSWCadenceAbleComponent) // @size $38
  public
    FOnProgress: TProgressEvent; // @offset $30
    procedure DoProgress(const Times: TProgressTimes); override; // @unbound @slot $30
    property OnProgress: TProgressEvent read FOnProgress write FOnProgress;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent) // @size $30
  public
    procedure NotifyChange(Sender: TObject); virtual; // @addr $890854 @slot $34
  end;

  TOSWCoordinatesStyle = (csPoint, csVector, csUnknown); // @size $01
  TOSWCoordinates = class(TOSWUpdateAbleObject) // @size $30
  public
    FStyle: TOSWCoordinatesStyle; // @offset $18
    FCoords: TVector; // @offset $1C
    FPDefaultCoords: PVector4f; // @offset $2C
    procedure SetAsVector(const Value: TVector4f); // @addr $890CD0
    procedure SetAsAffineVector(const Value: TAffineVector); // @addr $890D00
    function GetAsAffineVector: TAffineVector; // @addr $890D28 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure SetCoordinate(Index: Integer; Value: Single); // @addr $890D34
    function GetAsString: AnsiString; // @unbound
    procedure DefineProperties(Filer: TFiler); override; // @addr $890A10 @slot $04
    procedure ReadData(Stream: TStream); // @addr $890A6C
    procedure WriteData(Stream: TStream); // @addr $890A80
    constructor CreateInitialized(AOwner: TPersistent; const Value: TVector; AStyle: TOSWCoordinatesStyle = csUnknown); // @addr $890888
    destructor Destroy; override; // @addr $8908D8
    procedure WriteToFiler(Writer: TWriter); // @addr $890980
    procedure ReadFromFiler(Reader: TReader); // @addr $8909D0
    procedure Initialize(const Value: TVector4f); // @addr $890910
    procedure Assign(Source: TPersistent); override; // @addr $89094C @slot $08
    procedure NotifyChange(Sender: TObject); override; // @addr $890A94 @slot $10
    function VectorNorm: Single; // @unbound
    function Equals(const Value: TVector): Boolean; // @unbound
    procedure SetVector(const Value: TAffineVector); overload; // @unbound @identity SetVectorAffine
    procedure SetVector(const Value: TVector); overload; // @unbound @identity SetVectorHmg
    procedure SetToZero; // @unbound
    procedure SetPoint(const Value: TAffineVector); overload; // @unbound @identity SetPointAffine
    procedure SetPoint(const Value: TVector); overload; // @unbound @identity SetPointHmg
    property Style: TOSWCoordinatesStyle read FStyle write FStyle;
    procedure Translate(const Delta: TVector); overload; // @addr $890ACC @identity TranslateVector
    procedure Translate(const Delta: TAffineVector); overload; // @addr $890AF4
    procedure AddScaledVector(const Factor: Single; const V: TVector); overload; // @addr $890B1C
    procedure AddScaledVector(const Factor: Single; const V: TAffineVector); overload; // @addr $890B44 @identity AddScaledAffineVector
    procedure Rotate(const Axis: TAffineVector; Angle: Single); overload; // @unbound @identity RotateAffine
    procedure Rotate(const Axis: TVector; Angle: Single); overload; // @addr $890B6C
    procedure Normalize; // @addr $890B8C
    procedure Invert; // @addr $890BA4
    procedure Scale(Factor: Single); // @addr $890BBC
    function VectorLength: Single; // @addr $890BDC
    function MaxXYZ: Single; // @addr $890BF0
    function AffineEquals(const Value: TVector): Boolean; // @addr $890C04
    procedure SetVector(X, Y, Z: Single); overload; // @addr $890C10
    procedure SetVector(const X, Y, Z, W: Single); overload; // @addr $890C38 @identity SetVector4
    procedure SetDirectVector(X, Y, Z, W: Single); // @addr $890C60
    procedure SetDirectAffine(const Value: TAffineVector); // @addr $890C7C
    function GetDirectAffine: TAffineVector; // @addr $890C98 @ida "void __usercall $name(void *Self@<eax>, float *Result@<edx>);"
    procedure SetPoint(X, Y, Z: Single); overload; // @addr $890CA4
    function AsAddress: PSingle; // @addr $890CCC
    property DirectAffineVector: TAffineVector read GetDirectAffine write SetDirectAffine;
    property AsVector: TVector read FCoords write SetAsVector;
    property AsAffineVector: TAffineVector read GetAsAffineVector write SetAsAffineVector;
    property W: Single index 3 read FCoords[3] write SetCoordinate;
    property AsString: AnsiString read GetAsString;
    property DirectVector: TVector read FCoords write FCoords;
    property DirectX: Single read FCoords[0] write FCoords[0];
    property DirectY: Single read FCoords[1] write FCoords[1];
    property DirectZ: Single read FCoords[2] write FCoords[2];
    property DirectW: Single read FCoords[3] write FCoords[3];
  published
    property X: Single index 0 read FCoords[0] write SetCoordinate stored False;
    property Y: Single index 1 read FCoords[1] write SetCoordinate stored False;
    property Z: Single index 2 read FCoords[2] write SetCoordinate stored False;
  end;

  TOSWCoordinates4 = class(TOSWCoordinates) // @size $30
  published
    property W;
  end;

  TOSWNode = class(TCollectionItem) // @size $1C
  public
    Coordinates: TVector4f; // @offset $0C
    constructor Create(Collection: TCollection); override; // @addr $890D4C @slot $1C
    destructor Destroy; override; // @addr $890D84
    procedure Assign(Source: TPersistent); override; // @addr $890DAC @slot $08
    function GetDisplayName: AnsiString; override; // @addr $890DE0 @slot $0C
    function GetAsAffineVector: TAffineVector; // @addr $890E88 @ida "void __usercall $name(void *Self@<eax>, TAffineVector *Result@<edx>);"
    function AsAddress: PSingle; // @unbound
    procedure SetAsAffineVector(const Value: TAffineVector); // @unbound
    function StoreCoordinate(Index: Integer): Boolean; // @addr $890EBC
    procedure SetAsVector(const Value: TVector4f); // @addr $890E60
    procedure SetCoordinate(Index: Integer; Value: Single); // @addr $890E94
    property AsVector: TVector read Coordinates write SetAsVector;
    property AsAffineVector: TAffineVector read GetAsAffineVector write SetAsAffineVector;
  published
    property X: Single index 0 read Coordinates[0] write SetCoordinate stored StoreCoordinate;
    property Y: Single index 1 read Coordinates[1] write SetCoordinate stored StoreCoordinate;
    property Z: Single index 2 read Coordinates[2] write SetCoordinate stored StoreCoordinate;
  end;

  TOSWNodes = class(TOwnedCollection) // @size $1C
  public
    constructor Create(AOwner: TPersistent; ItemClass: TCollectionItemClass = nil); // @addr $890ED4
    function GetItems(Index: Integer): TOSWNode; // @addr $890F2C
    procedure Update(Item: TCollectionItem); override; // @addr $890F40 @slot $1C
    procedure EndUpdate; override; // @addr $890FB4 @slot $24
    procedure NotifyChange; virtual; // @addr $890F6C @slot $28
    function CreateCopy(AOwner: TPersistent): TOSWNodes; // @unbound
    procedure SetItems(Index: Integer; const Val: TOSWNode); // @unbound
    function First: TOSWNode; // @unbound
    function Last: TOSWNode; // @unbound
    function FindItemID(ID: Integer): TOSWNode; // @unbound
    procedure AddNode(const Coords: TOSWCoordinates); overload; // @unbound @identity AddNodeCoordinates
    procedure AddNode(const Value: TVector); overload; // @unbound @identity AddNodeVector
    procedure AddNode(const Value: TAffineVector); overload; // @unbound @identity AddNodeAffine
    procedure AddXYArc(XRadius, YRadius, StartAngle, StopAngle: Single; NBSegments: Integer; const Center: TAffineVector); // @unbound
    function Barycenter: TAffineVector; // @unbound
    function Normal: TAffineVector; // @unbound
    function Vector(I: Integer): TAffineVector; // @unbound
    procedure GetExtents(var Min, Max: TAffineVector); // @unbound
    procedure Translate(const TV: TAffineVector); // @unbound
    procedure Scale(const FV: TAffineVector); overload; // @unbound
    procedure Scale(F: Single); overload; // @unbound @identity ScaleByFactor
    procedure RotateAroundX(Angle: Single); // @unbound
    procedure RotateAroundY(Angle: Single); // @unbound
    procedure RotateAroundZ(Angle: Single); // @unbound
    procedure RenderTesselatedPolygon(Textured: Boolean; Normal: PAffineVector = nil;
      SplineDivisions: Integer = 1; InvertNormals: Boolean = False); // @unbound
    property Items[Index: Integer]: TOSWNode read GetItems write SetItems; default;
    function CreateNewCubicSpline: TCubicSpline; // @addr $891004
    function Add: TOSWNode; // @addr $890F54
    procedure AddNode(X, Y, Z: Single); overload; // @addr $890FD0
  end;

  TOSWNodesClass = class of TOSWNodes;
  TNotifyCollection = class(TOwnedCollection) // @size $28
  public
    FOnNotifyChange: TNotifyEvent; // @offset $20
    constructor Create(AOwner: TPersistent; ItemClass: TCollectionItemClass); // @unbound
    procedure Update(Item: TCollectionItem); override; // @unbound @slot $1C
    property OnNotifyChange: TNotifyEvent read FOnNotifyChange write FOnNotifyChange;
  end;

const
  cTOSWVisibilityCulling: array[TOSWVisibilityCulling] of AnsiString = ('vcInherited', 'vcNone', 'vcObjectBased', 'vcHierarchical'); // @addr $8FB254 @indirect $8FBC2C
  cTOSWObjectsSorting: array[TOSWObjectsSorting] of AnsiString = ('osInherited', 'osNone', 'osRenderFarthestFirst', 'osRenderBlendedLast', 'osRenderNearestFirst'); // @addr $8FB264 @indirect $8FCC48

var
  vUseDefaultSets: Boolean = False; // @addr $8FB278

function FindManager(ClassType: TComponentClass; const ManagerName: AnsiString): TComponent; // @unbound
procedure RegisterManager(Manager: TComponent); // @addr $89072C
procedure UnregisterManager(Manager: TComponent); // @addr $890768

implementation

uses SysUtils, Math, OSWOpenGL, OSWXOpenGL, OSWScene;

var
  Managers: TList; // @addr $9052EC

{ @routine $89072C RegisterManager }
procedure RegisterManager(Manager: TComponent);
begin
  if not Assigned(Managers) then
    Managers := TList.Create;
  if Managers.IndexOf(Manager) < 0 then
    Managers.Add(Manager);
end;
{ @end $89072C }

{ @routine $890768 UnregisterManager }
procedure UnregisterManager(Manager: TComponent);
begin
  if Assigned(Managers) then
    Managers.Remove(Manager);
end;
{ @end $890768 }

function FindManager(ClassType: TComponentClass; const ManagerName: AnsiString): TComponent;
var
  I: Integer;
begin
  Result := nil;
  if Managers <> nil then
    for I := 0 to Managers.Count - 1 do
      with TComponent(Managers[I]) do
        if InheritsFrom(ClassType) and (Name = ManagerName) then
        begin
          Result := TComponent(Managers[I]);
          Break;
        end;
end;

{ @routine $890780 TOSWUpdateAbleObject_Create }
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
end;
{ @end $890780 }

{ @routine $8907BC TOSWUpdateAbleObject_NotifyChange }
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject);
begin
  if (FUpdateCount = 0) and Assigned(FOwner) then
  begin
    if FOwner is TOSWUpdateAbleObject then
      TOSWUpdateAbleObject(FOwner).NotifyChange(Self)
    else if FOwner is TOSWUpdateAbleComponent then
      TOSWUpdateAbleComponent(FOwner).NotifyChange(Self);
    if Assigned(FOnNotifyChange) then
      FOnNotifyChange(Self);
  end;
end;
{ @end $8907BC }

{ @routine $890818 TOSWUpdateAbleObject_GetOwner }
function TOSWUpdateAbleObject.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $890818 }

{ @routine $89081C TOSWUpdateAbleObject_BeginUpdate }
procedure TOSWUpdateAbleObject.BeginUpdate;
begin
  Inc(FUpdateCount);
end;
{ @end $89081C }

{ @routine $890820 TOSWUpdateAbleObject_EndUpdate }
procedure TOSWUpdateAbleObject.EndUpdate;
begin
  Dec(FUpdateCount);
  if FUpdateCount <= 0 then NotifyChange(Self);
end;
{ @end $890820 }

{ @routine $890834 TOSWCadenceAbleComponent_Notification }
procedure TOSWCadenceAbleComponent.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and Assigned(AComponent) then
    inherited RemoveFreeNotification(AComponent);
end;
{ @end $890834 }

{ @routine $890844 TOSWCadenceAbleComponent_RemoveFreeNotification }
procedure TOSWCadenceAbleComponent.RemoveFreeNotification(AComponent: TComponent);
begin
  Notification(AComponent, opRemove);
end;
{ @end $890844 }

{ @routine $890850 TOSWCadenceAbleComponent_DoProgress }
procedure TOSWCadenceAbleComponent.DoProgress(const Times: TProgressTimes);
begin
end;
{ @end $890850 }

{ @routine $890854 TOSWUpdateAbleComponent_NotifyChange }
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject);
begin
  if Owner <> nil then
    if Owner is TOSWUpdateAbleComponent then
      (Owner as TOSWUpdateAbleComponent).NotifyChange(Self);
end;
{ @end $890854 }

{ @routine $890888 TOSWCoordinates_CreateInitialized }
constructor TOSWCoordinates.CreateInitialized(AOwner: TPersistent; const Value: TVector; AStyle: TOSWCoordinatesStyle);
begin
  Create(AOwner);
  Initialize(Value);
  FStyle := AStyle;
end;
{ @end $890888 }

{ @routine $8908D8 TOSWCoordinates_Destroy }
destructor TOSWCoordinates.Destroy;
begin
  if Assigned(FPDefaultCoords) then Dispose(FPDefaultCoords);
  inherited;
end;
{ @end $8908D8 }

{ @routine $890910 TOSWCoordinates_Initialize }
procedure TOSWCoordinates.Initialize(const Value: TVector4f);
begin
  FCoords := Value;
  if vUseDefaultSets then
  begin
    if not Assigned(FPDefaultCoords) then
      New(FPDefaultCoords);
    FPDefaultCoords^ := Value;
  end;
end;
{ @end $890910 }

{ @routine $89094C TOSWCoordinates_Assign }
procedure TOSWCoordinates.Assign(Source: TPersistent);
begin
  if Source is TOSWCoordinates then
    FCoords := TOSWCoordinates(Source).FCoords
  else
    inherited Assign(Source);
end;
{ @end $89094C }

{ @routine $890980 TOSWCoordinates_WriteToFiler }
procedure TOSWCoordinates.WriteToFiler(Writer: TWriter);
var
  WriteCoords: Boolean;
begin
  Writer.WriteInteger(0);
  if vUseDefaultSets then
    WriteCoords := not VectorEquals(FPDefaultCoords^, FCoords)
  else
    WriteCoords := True;
  Writer.WriteBoolean(WriteCoords);
  if WriteCoords then
    Writer.Write(FCoords, SizeOf(FCoords));
end;
{ @end $890980 }

{ @routine $8909D0 TOSWCoordinates_ReadFromFiler }
procedure TOSWCoordinates.ReadFromFiler(Reader: TReader);
var
  N: Integer;
begin
  Reader.ReadInteger;
  if Reader.ReadBoolean then
  begin
    N := SizeOf(FCoords);
    Reader.Read(FCoords, N);
  end
  else if Assigned(FPDefaultCoords) then
    FCoords := FPDefaultCoords^;
end;
{ @end $8909D0 }

{ @routine $890A10 TOSWCoordinates_DefineProperties }
procedure TOSWCoordinates.DefineProperties(Filer: TFiler);
begin
  inherited;
  Filer.DefineBinaryProperty('Coordinates', ReadData, WriteData,
    (FPDefaultCoords = nil) or not VectorEquals(FPDefaultCoords^, FCoords));
end;
{ @end $890A10 }

{ @routine $890A6C TOSWCoordinates_ReadData }
procedure TOSWCoordinates.ReadData(Stream: TStream);
begin
  Stream.Read(FCoords, SizeOf(FCoords));
end;
{ @end $890A6C }

{ @routine $890A80 TOSWCoordinates_WriteData }
procedure TOSWCoordinates.WriteData(Stream: TStream);
begin
  Stream.Write(FCoords, SizeOf(FCoords));
end;
{ @end $890A80 }

{ @routine $890A94 TOSWCoordinates_NotifyChange }
procedure TOSWCoordinates.NotifyChange(Sender: TObject);
begin
  if FOwner is TOSWBaseSceneObject then
    TOSWBaseSceneObject(FOwner).CoordinateChanged(Self)
  else
    inherited NotifyChange(Sender);
end;
{ @end $890A94 }

{ @routine $890ACC TOSWCoordinates_TranslateVector }
procedure TOSWCoordinates.Translate(const Delta: TVector); // @identity TranslateVector
begin
  FCoords[0] := FCoords[0] + Delta[0];
  FCoords[1] := FCoords[1] + Delta[1];
  FCoords[2] := FCoords[2] + Delta[2];
  NotifyChange(Self);
end;
{ @end $890ACC }

{ @routine $890AF4 TOSWCoordinates_Translate }
procedure TOSWCoordinates.Translate(const Delta: TAffineVector);
begin
  FCoords[0] := FCoords[0] + Delta[0];
  FCoords[1] := FCoords[1] + Delta[1];
  FCoords[2] := FCoords[2] + Delta[2];
  NotifyChange(Self);
end;
{ @end $890AF4 }

{ @routine $890B1C TOSWCoordinates_AddScaledVector }
procedure TOSWCoordinates.AddScaledVector(const Factor: Single; const V: TVector);
var
  Scale: Single;
begin
  Scale := Factor;
  CombineVector(FCoords, V, Scale);
  NotifyChange(Self);
end;
{ @end $890B1C }

{ @routine $890B44 TOSWCoordinates_AddScaledAffineVector }
procedure TOSWCoordinates.AddScaledVector(const Factor: Single; const V: TAffineVector); // @identity AddScaledAffineVector
var
  Scale: Single;
begin
  Scale := Factor;
  CombineVector(FCoords, V, Scale);
  NotifyChange(Self);
end;
{ @end $890B44 }

procedure TOSWCoordinates.Rotate(const Axis: TAffineVector; Angle: Single); // @identity RotateAffine
begin
  RotateVector(FCoords, Axis, Angle);
  NotifyChange(Self);
end;

{ @routine $890B6C TOSWCoordinates_Rotate }
procedure TOSWCoordinates.Rotate(const Axis: TVector; Angle: Single);
begin
  RotateVector(FCoords, Axis, Angle);
  NotifyChange(Self);
end;
{ @end $890B6C }

{ @routine $890B8C TOSWCoordinates_Normalize }
procedure TOSWCoordinates.Normalize;
begin
  NormalizeVector(FCoords);
  NotifyChange(Self);
end;
{ @end $890B8C }

{ @routine $890BA4 TOSWCoordinates_Invert }
procedure TOSWCoordinates.Invert;
begin
  NegateVector(FCoords);
  NotifyChange(Self);
end;
{ @end $890BA4 }

{ @routine $890BBC TOSWCoordinates_Scale }
procedure TOSWCoordinates.Scale(Factor: Single);
begin
  ScaleVector(PAffineVector(@FCoords)^, Factor);
  NotifyChange(Self);
end;
{ @end $890BBC }

{ @routine $890BDC TOSWCoordinates_VectorLength }
function TOSWCoordinates.VectorLength: Single;
begin
  Result := OSWGeometry.VectorLength(FCoords);
end;
{ @end $890BDC }

function TOSWCoordinates.VectorNorm: Single;
begin
  Result := OSWGeometry.VectorNorm(FCoords);
end;

{ @routine $890BF0 TOSWCoordinates_MaxXYZ }
function TOSWCoordinates.MaxXYZ: Single;
begin
  Result := MaxXYZComponent(FCoords);
end;
{ @end $890BF0 }

function TOSWCoordinates.Equals(const Value: TVector): Boolean;
begin
  Result := VectorEquals(FCoords, Value);
end;

{ @routine $890C04 TOSWCoordinates_AffineEquals }
function TOSWCoordinates.AffineEquals(const Value: TVector): Boolean;
begin
  Result := AffineVectorEquals(FCoords, Value);
end;
{ @end $890C04 }

{ @routine $890C10 TOSWCoordinates_SetVector }
procedure TOSWCoordinates.SetVector(X, Y, Z: Single);
begin
  OSWGeometry.SetVector(FCoords, X, Y, Z, 0);
  NotifyChange(Self);
end;
{ @end $890C10 }

procedure TOSWCoordinates.SetVector(const Value: TAffineVector); // @identity SetVectorAffine
begin
  OSWGeometry.SetVector(FCoords, Value, 0);
  NotifyChange(Self);
end;

procedure TOSWCoordinates.SetVector(const Value: TVector); // @identity SetVectorHmg
begin
  OSWGeometry.SetVector(FCoords, Value);
  NotifyChange(Self);
end;

{ @routine $890C38 TOSWCoordinates_SetVector4 }
procedure TOSWCoordinates.SetVector(const X, Y, Z, W: Single); // @identity SetVector4
begin
  OSWGeometry.SetVector(FCoords, X, Y, Z, W);
  NotifyChange(Self);
end;
{ @end $890C38 }

{ @routine $890C60 TOSWCoordinates_SetDirectVector }
procedure TOSWCoordinates.SetDirectVector(X: Single; Y: Single; Z: Single; W: Single);
begin
  OSWGeometry.SetVector(FCoords, X, Y, Z, W);
end;
{ @end $890C60 }

{ @routine $890C7C TOSWCoordinates_SetDirectAffine }
procedure TOSWCoordinates.SetDirectAffine(const Value: TAffineVector);
begin
  case FStyle of
    csPoint: MakePoint(FCoords, Value);
  else
    MakeVector(FCoords, Value);
  end;
end;
{ @end $890C7C }

{ @routine $890C98 TOSWCoordinates_GetDirectAffine }
function TOSWCoordinates.GetDirectAffine: TAffineVector;
begin
  OSWGeometry.SetVector(Result, FCoords);
end;
{ @end $890C98 }

procedure TOSWCoordinates.SetToZero;
begin
  FCoords[0] := 0;
  FCoords[1] := 0;
  FCoords[2] := 0;
  if FStyle = csPoint then
    FCoords[3] := 1
  else FCoords[3] := 0;
  NotifyChange(Self);
end;

{ @routine $890CA4 TOSWCoordinates_SetPoint }
procedure TOSWCoordinates.SetPoint(X, Y, Z: Single);
begin
  MakePoint(FCoords, X, Y, Z);
  NotifyChange(Self);
end;
{ @end $890CA4 }

procedure TOSWCoordinates.SetPoint(const Value: TAffineVector); // @identity SetPointAffine
begin
  MakePoint(FCoords, Value);
  NotifyChange(Self);
end;

procedure TOSWCoordinates.SetPoint(const Value: TVector); // @identity SetPointHmg
begin
  MakePoint(FCoords, Value);
  NotifyChange(Self);
end;

{ @routine $890CCC TOSWCoordinates_AsAddress }
function TOSWCoordinates.AsAddress: PSingle;
begin
  Result := @FCoords;
end;
{ @end $890CCC }

{ @routine $890CD0 TOSWCoordinates_SetAsVector }
procedure TOSWCoordinates.SetAsVector(const Value: TVector4f);
begin
  FCoords := Value;
  case FStyle of
    csPoint: FCoords[3] := 1;
    csVector: FCoords[3] := 0;
  end;
  NotifyChange(Self);
end;
{ @end $890CD0 }

{ @routine $890D00 TOSWCoordinates_SetAsAffineVector }
procedure TOSWCoordinates.SetAsAffineVector(const Value: TAffineVector);
begin
  case FStyle of
    csPoint: MakePoint(FCoords, Value);
  else
    MakeVector(FCoords, Value);
  end;
  NotifyChange(Self);
end;
{ @end $890D00 }

{ @routine $890D28 TOSWCoordinates_GetAsAffineVector }
function TOSWCoordinates.GetAsAffineVector: TAffineVector;
begin
  OSWGeometry.SetVector(Result, FCoords);
end;
{ @end $890D28 }

{ @routine $890D34 TOSWCoordinates_SetCoordinate }
procedure TOSWCoordinates.SetCoordinate(Index: Integer; Value: Single);
begin
  FCoords[Index] := Value;
  NotifyChange(Self);
end;
{ @end $890D34 }

{ @scaffold TOSWCoordinates_GetAsString }
function TOSWCoordinates.GetAsString: AnsiString;
begin
  if Style in [csPoint, csVector] then
    Result := Format('(%g; %g; %g)', [FCoords[0], FCoords[1], FCoords[2]])
  else
    Result := Format('(%g; %g; %g; %g)', [FCoords[0], FCoords[1], FCoords[2], FCoords[3]]);
end;
{ @endscaffold TOSWCoordinates_GetAsString }

{ @routine $890D4C TOSWNode_Create }
constructor TOSWNode.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;
{ @end $890D4C }

{ @routine $890D84 TOSWNode_Destroy }
destructor TOSWNode.Destroy;
begin
  inherited;
end;
{ @end $890D84 }

{ @routine $890DAC TOSWNode_Assign }
procedure TOSWNode.Assign(Source: TPersistent);
begin
  if Source is TOSWNode then
    Coordinates := TOSWNode(Source).Coordinates
  else
    inherited Assign(Source);
end;
{ @end $890DAC }

{ @routine $890DE0 TOSWNode_GetDisplayName }
function TOSWNode.GetDisplayName: AnsiString;
begin
  Result := Format('%.4f; %.4f; %.4f', [Coordinates[0], Coordinates[1], Coordinates[2]]);
end;
{ @end $890DE0 }

function TOSWNode.AsAddress: PSingle;
begin
  Result := @Coordinates;
end;

{ @routine $890E60 TOSWNode_SetAsVector }
procedure TOSWNode.SetAsVector(const Value: TVector4f);
begin
  Coordinates := Value;
  (Collection as TOSWNodes).NotifyChange;
end;
{ @end $890E60 }

procedure TOSWNode.SetAsAffineVector(const Value: TAffineVector);
begin
  OSWGeometry.SetVector(Coordinates, Value, 0);
  (Collection as TOSWNodes).NotifyChange;
end;

{ @routine $890E88 TOSWNode_GetAsAffineVector }
function TOSWNode.GetAsAffineVector: TAffineVector;
begin
  OSWGeometry.SetVector(Result, Coordinates);
end;
{ @end $890E88 }

{ @routine $890E94 TOSWNode_SetCoordinate }
procedure TOSWNode.SetCoordinate(Index: Integer; Value: Single);
begin
  Coordinates[Index] := Value;
  (Collection as TOSWNodes).NotifyChange;
end;
{ @end $890E94 }

{ @routine $890EBC TOSWNode_StoreCoordinate }
function TOSWNode.StoreCoordinate(Index: Integer): Boolean;
begin
  Result := Coordinates[Index] <> 0;
end;
{ @end $890EBC }

{ @routine $890ED4 TOSWNodes_Create }
constructor TOSWNodes.Create(AOwner: TPersistent; ItemClass: TCollectionItemClass);
begin
  if ItemClass = nil then inherited Create(AOwner, TOSWNode)
  else inherited Create(AOwner, ItemClass);
end;
{ @end $890ED4 }

function TOSWNodes.CreateCopy(AOwner: TPersistent) : TOSWNodes;
begin
  if Self <> nil then begin
    Result := TOSWNodesClass(Self.ClassType).Create(AOwner);
    Result.Assign(Self);
  end else Result := nil;
end;

procedure TOSWNodes.SetItems(index: Integer; const val: TOSWNode);
begin
  inherited Items[index] := val;
end;

{ @routine $890F2C TOSWNodes_GetItems }
function TOSWNodes.GetItems(Index: Integer): TOSWNode;
begin
  Result := TOSWNode(inherited Items[Index]);
end;
{ @end $890F2C }

function TOSWNodes.First: TOSWNode;
begin
  if Count > 0 then
    Result := TOSWNode(inherited Items[0])
  else Result := nil;
end;

function TOSWNodes.Last: TOSWNode;
var
  n: Integer;
begin
  n := Count - 1;
  if n>=0 then
    Result := TOSWNode(inherited Items[n])
  else Result := nil;
end;

{ @routine $890F40 TOSWNodes_Update }
procedure TOSWNodes.Update(Item: TCollectionItem);
begin
  inherited Update(Item);
  NotifyChange;
end;
{ @end $890F40 }

{ @routine $890F54 TOSWNodes_Add }
function TOSWNodes.Add: TOSWNode;
begin
  Result := inherited Add as TOSWNode;
end;
{ @end $890F54 }

function TOSWNodes.FindItemID(ID: Integer): TOSWNode;
begin
  Result := (inherited FindItemID(ID)) as TOSWNode;
end;

{ @routine $890F6C TOSWNodes_NotifyChange }
procedure TOSWNodes.NotifyChange;
begin
  if (UpdateCount = 0) and (GetOwner <> nil) and (GetOwner is TOSWUpdateAbleComponent) then
    TOSWUpdateAbleComponent(GetOwner).NotifyChange(Self);
end;
{ @end $890F6C }

{ @routine $890FB4 TOSWNodes_EndUpdate }
procedure TOSWNodes.EndUpdate;
begin
  inherited;
  if UpdateCount = 0 then NotifyChange;
end;
{ @end $890FB4 }

procedure TOSWNodes.AddNode(const coords: TOSWCoordinates); // @identity AddNodeCoordinates
begin
  Add.AsVector := coords.AsVector;
end;

{ @routine $890FD0 TOSWNodes_AddNode }
procedure TOSWNodes.AddNode(X, Y, Z: Single);
begin
  Add.SetAsVector(PointMake(X, Y, Z));
end;
{ @end $890FD0 }

procedure TOSWNodes.AddNode(const value: TVector); // @identity AddNodeVector
begin
  Add.AsVector := value;
end;

procedure TOSWNodes.AddNode(const value: TAffineVector); // @identity AddNodeAffine
begin
  Add.AsAffineVector := value;
end;

procedure TOSWNodes.AddXYArc(xRadius, yRadius: Single;
                   startAngle, stopAngle: Single;
                   nbSegments: Integer;
                   const center: TAffineVector);
var
  i: Integer;
  f: Single;
  s, c: Single;
begin
  BeginUpdate;
  try
    startAngle := OSWGeometry.DegToRad(startAngle);
    stopAngle := OSWGeometry.DegToRad(stopAngle);
    f := (stopAngle - startAngle) / nbSegments;
    for i := 0 to nbSegments do begin
      OSWGeometry.SinCos(i * f + startAngle, s, c);
      OSWGeometry.SetVector(Add.Coordinates, center[0] + xRadius * c, center[1] + yRadius * s, center[2], 1);
    end;
  finally
    EndUpdate;
  end;
end;

function TOSWNodes.Barycenter: TAffineVector;
var
  I: Integer;
begin
  Result := NullVector;
  if Count > 0 then
  begin
    for I := 0 to Count - 1 do
      AddVector(Result, PAffineVector(Items[I].AsAddress)^);
    ScaleVector(Result, 1 / Count);
  end;
end;

function TOSWNodes.Normal: TAffineVector;
begin
  if Count>=3 then
    CalcPlaneNormal(Items[0].Coordinates, Items[1].Coordinates, Items[2].Coordinates, Result)
  else Result := NullVector;
end;

function TOSWNodes.Vector(i: Integer) : TAffineVector;

  procedure CalcUsingPrev; forward;

  procedure CalcUsingNext;
  begin
    if i < Count - 1 then
      VectorSubtract(Items[i].AsVector, Items[i + 1].AsVector, Result)
    else CalcUsingPrev;
  end;

  procedure CalcUsingPrev;
  begin
    if i > 0 then
      VectorSubtract(Items[i - 1].AsVector, Items[i].AsVector, Result)
    else CalcUsingNext;
  end;

begin
  Assert((i>=0) and (i < Count));
  if i = 0 then
    if i = Count - 1 then
      SetVector(Result, NullVector)
    else VectorSubtract(Items[i + 1].AsVector, Items[i].AsVector, Result)
  else if i = Count - 1 then
    VectorSubtract(Items[i].AsVector, Items[i - 1].AsVector, Result)
  else VectorSubtract(Items[i + 1].AsVector, Items[i - 1].AsVector, Result);
  if VectorNorm(Result) < 1e-5 then
    SetVector(Result, NullVector)
  else NormalizeVector(Result);
end;

procedure TOSWNodes.GetExtents(var min, max: TAffineVector);
var
  i, k: Integer;
  f: Single;
const
  cBigValue: Single = 1.0 / 0.0;
  cSmallValue: Single = -1.0 / 0.0;
begin
  SetVector(min, cBigValue, cBigValue, cBigValue);
  SetVector(max, cSmallValue, cSmallValue, cSmallValue);
  for i := 0 to Count - 1 do begin
    for k := 0 to 2 do begin
      f := PAffineVector(Items[i].AsAddress)^[k];
      if f < min[k] then min[k] := f;
      if f > max[k] then max[k] := f;
    end;
  end;
end;

procedure TOSWNodes.Translate(const tv: TAffineVector);
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    AddVector(PAffineVector(Items[i].AsAddress)^, tv);
  NotifyChange;
end;

procedure TOSWNodes.Scale(const fv: TAffineVector);
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    ScaleVector(PAffineVector(Items[i].AsAddress)^, fv);
  NotifyChange;
end;

procedure TOSWNodes.Scale(f: Single); // @identity ScaleByFactor
var
  i: Integer;
begin
  for i := 0 to Count - 1 do
    ScaleVector(PAffineVector(Items[i].AsAddress)^, f);
  NotifyChange;
end;

procedure TOSWNodes.RotateAroundX(angle: Single);
var
  i: Integer;
  c, s, v2: Single;
  v: PAffineVector;
begin
  OSWGeometry.SinCos(cPiDiv180 * angle, s, c);
  for i := 0 to Count - 1 do begin
    v := PAffineVector(Items[i].AsAddress);
    v2 := v^[2];
    v^[2] := c * v^[1] + s * v2;
    v^[1] := c * v2 - s * v^[1];
  end;
  NotifyChange;
end;

procedure TOSWNodes.RotateAroundY(angle: Single);
var
  i: Integer;
  c, s, v0: Single;
  v: PAffineVector;
begin
  OSWGeometry.SinCos(cPiDiv180 * angle, s, c);
  for i := 0 to Count - 1 do begin
    v := PAffineVector(Items[i].AsAddress);
    v0 := v^[0];
    v^[0] := c * v0 + s * v^[2];
    v^[2] := c * v^[2] - s * v0;
  end;
  NotifyChange;
end;

procedure TOSWNodes.RotateAroundZ(angle: Single);
var
  i: Integer;
  c, s, v1: Single;
  v: PAffineVector;
begin
  OSWGeometry.SinCos(cPiDiv180 * angle, s, c);
  for i := 0 to Count - 1 do begin
    v := PAffineVector(Items[i].AsAddress);
    v1 := v^[1];
    v^[1] := c * v1 + s * v^[0];
    v^[0] := c * v^[0] - s * v1;
  end;
  NotifyChange;
end;

{ @routine $891004 TOSWNodes_CreateNewCubicSpline }
function TOSWNodes.CreateNewCubicSpline: TCubicSpline;
var
  I: Integer;
  XA, YA, ZA: PFloatVector;
begin
  GetMem(XA, SizeOf(Single) * Count);
  GetMem(YA, SizeOf(Single) * Count);
  GetMem(ZA, SizeOf(Single) * Count);
  for I := 0 to Count - 1 do
    with Items[I] do
    begin
      XA^[I] := X;
      YA^[I] := Y;
      ZA^[I] := Z;
    end;
  Result := TCubicSpline.Create(XA, YA, ZA, nil, Count);
  FreeMem(XA);
  FreeMem(YA);
  FreeMem(ZA);
end;
{ @end $891004 }

const
  GLU_TESS_BEGIN = 100100;
  GLU_TESS_VERTEX = 100101;
  GLU_TESS_END = 100102;
  GLU_TESS_ERROR = 100103;
  GLU_TESS_COMBINE = 100105;
var
  nbExtraVertices: Integer;
  newVertices: PAffineVectorArray;

procedure TOSWNodes.RenderTesselatedPolygon(textured: Boolean;
                             normal: PAffineVector;
                             splineDivisions: Integer;
                             invertNormals: Boolean);
var
  i: Integer;
  tess: Pointer;
  spline: TCubicSpline;
  splinePos: PAffineVector;
  f: Single;
  dblVector: TAffineDblVector;

  function AllocNewVertex: PAffineVector;
  begin
    Inc(nbExtraVertices);
    Result := @newVertices^[nbExtraVertices - 1];
  end;

  procedure tessError(errno: Cardinal); stdcall;
  begin
    Assert(False, IntToStr(errno)+': '+string(gluErrorString(errno)));
  end;

  procedure tessIssueVertex(vertexData: Pointer); stdcall;
  begin
    xglTexCoord2fv(vertexData);
    glVertex3fv(vertexData);
  end;

  procedure tessCombine(coords: PDoubleVector; vertex_data: Pointer;
                 weight: PSingle; var outData: Pointer); stdcall;
  begin
    outData := AllocNewVertex;
    SetVector(PAffineVector(outData)^, coords^[0], coords^[1], coords^[2]);
  end;

begin
  if Count > 2 then begin

    tess := gluNewTess;
    gluTessCallback(tess, GLU_TESS_BEGIN, @glBegin);
    if textured then
      gluTessCallback(tess, GLU_TESS_VERTEX, @tessIssueVertex)
    else gluTessCallback(tess, GLU_TESS_VERTEX, @glVertex3fv);
    gluTessCallback(tess, GLU_TESS_END, @glEnd);
    gluTessCallback(tess, GLU_TESS_ERROR, @tessError);
    gluTessCallback(tess, GLU_TESS_COMBINE, @tessCombine);
    nbExtraVertices := 0;

    if Assigned(normal) then begin
      glNormal3fv(PSingle(normal));
      gluTessNormal(tess, normal^[0], normal^[1], normal^[2]);
    end;

    gluTessBeginPolygon(tess, nil);
    gluTessBeginContour(tess);
    if splineDivisions <= 1 then begin

      GetMem(newVertices, Count * SizeOf(TAffineVector));
      if invertNormals then begin
        for i := Count - 1 downto 0 do begin
          SetVector(dblVector, PAffineVector(Items[i].AsAddress)^);
          gluTessVertex(tess, @dblVector, Items[i].AsAddress);
        end;
      end else begin
        for i := 0 to Count - 1 do begin
          SetVector(dblVector, PAffineVector(Items[i].AsAddress)^);
          gluTessVertex(tess, @dblVector, Items[i].AsAddress);
        end;
      end;
    end else begin

      GetMem(newVertices, 2 * splineDivisions * Count * SizeOf(TAffineVector));
      spline := CreateNewCubicSpline;
      f := 1.0 / splineDivisions;
      if invertNormals then begin
        for i := splineDivisions * (Count - 1) downto 0 do begin
          splinePos := AllocNewVertex;
          spline.SplineAffineVector(i * f, splinePos^);
          SetVector(dblVector, splinePos^);
          gluTessVertex(tess, @dblVector, splinePos);
        end;
      end else begin
        for i := 0 to splineDivisions * (Count - 1) do begin
          splinePos := AllocNewVertex;
          spline.SplineAffineVector(i * f, splinePos^);
          SetVector(dblVector, splinePos^);
          gluTessVertex(tess, @dblVector, splinePos);
        end;
      end;
      spline.Free;
    end;
    gluTessEndContour(tess);
    gluTessEndPolygon(tess);

    if Assigned(newVertices) then
      FreeMem(newVertices);
    gluDeleteTess(tess);
  end;
end;

constructor TNotifyCollection.Create(AOwner: TPersistent; ItemClass: TCollectionItemClass);
begin
  inherited Create(AOwner,ItemClass);
  if Assigned(AOwner) and (AOwner is TOSWUpdateAbleComponent) then
    OnNotifyChange := TOSWUpdateAbleComponent(AOwner).NotifyChange;
end;

procedure TNotifyCollection.Update(Item: TCollectionItem);
begin
  inherited;
  if Assigned(FOnNotifyChange) then
    FOnNotifyChange(Self);
end;

// @unit-initialization $891158
procedure TOSWCadenceAbleComponentProxy.DoProgress(const Times: TProgressTimes);
begin
  if Assigned(FOnProgress) then FOnProgress(Times);
end;

initialization
// @unit-finalization $8910C0
finalization
  Managers.Free;
  Managers := nil;
end.
