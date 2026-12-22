unit OSWMisc;
{$I oc3.inc}

{ Ported from this repository's decomp/ recovery and the game binary (0x89072C..0x891158).
  Class layouts from port/decl/OSWMisc.pas. Routines without a name in the image keep Sub_<VA8>. }

interface

uses Classes, SysUtils, OSWVectorTypes;

type
  { the progress parameter record of DoProgress (two Doubles, as in the original) }
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  TOSWCoordinates = class;

  TOSWCadenceAbleComponent = class(TComponent)
  protected
    { 0x890834 }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    { slot 12 (+$30) 0x890850 (empty). Both names are used by the ported units: the base Sub_00890850 forwards
      to DoProgress, so overrides of either name run when Sub_00890850 is called. }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); virtual;
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    { slot 13 (+$34) 0x890854 NotifyChange }
    procedure Sub_00890854(Sender: TObject); virtual;
  end;

  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    FOnNotifyChange: TNotifyEvent;
  protected
    function GetOwner: TPersistent; override;                          { 0x890818 }
  public
    constructor Create(AOwner: TPersistent); virtual; overload;        { slot 3, 0x890780 }
    procedure Sub_008907BC(Sender: TObject); virtual;                  { slot 4, 0x8907BC NotifyChange }
    function Sub_00890818: TPersistent;                                { 0x890818 GetOwner }
    procedure Sub_0089081C;                                            { 0x89081C BeginUpdate }
    procedure Sub_00890820;                                            { 0x890820 EndUpdate }
    procedure NotifyChange(Sender: TObject);
    procedure BeginUpdate;
    procedure EndUpdate;
    property Owner: TPersistent read FOwner;
    property Updating: Integer read FUpdating;
    property OnNotifyChange: TNotifyEvent read FOnNotifyChange write FOnNotifyChange;
  end;

  { the coordinate style; the game code tests the ordinal values 0 and 1 (see Sub_00890CD0/Sub_00890D00) }
  TOSWCoordinatesStyle = (csUnknown, csPoint2D, csPoint, csVector);

  TOSWCoordinates = class(TOSWUpdateAbleObject)
  public
    FStyle: TOSWCoordinatesStyle;
    FCoords: TVector;
    FPDefaultCoords: PVector;
  protected
    procedure DefineProperties(Filer: TFiler); override;               { 0x890A10 }
    procedure ReadData(Stream: TStream);                               { 0x890A6C }
    procedure WriteData(Stream: TStream);                              { 0x890A80 }
    function GetCoordinate(Index: Integer): Single;
    procedure SetDirectCoordinate(Index: Integer; Value: Single);
    procedure SetDirectVector(const V: TVector);
  public
    { 0x890888 CreateInitialized }
    constructor Create(AOwner: TPersistent; const AValue: TVector; const AStyle: TOSWCoordinatesStyle); overload;
    destructor Destroy; override;                                      { 0x8908D8 }
    procedure Assign(Source: TPersistent); override;                   { 0x89094C }
    procedure Sub_008907BC(Sender: TObject); override;                 { 0x890A94 NotifyChange }
    procedure Sub_00890910(const V: TVector);                          { Initialize }
    procedure Sub_00890980(Writer: TWriter);                           { WriteToFiler }
    procedure Sub_008909D0(Reader: TReader);                           { ReadFromFiler }
    procedure Sub_00890ACC(const V: TVector);                          { Translate }
    procedure Sub_00890AF4(const V: TAffineVector);                    { Translate (affine) }
    procedure Sub_00890B1C(const V: TVector; F: Single);               { AddScaledVector }
    procedure Sub_00890B44(const V: TAffineVector; F: Single);         { AddScaledVector (affine) }
    procedure Sub_00890B6C(const AnAxis: TAffineVector; AnAngle: Single); { Rotate }
    procedure Sub_00890B8C;                                            { Normalize }
    procedure Sub_00890BA4;                                            { Invert }
    procedure Sub_00890BBC(Factor: Single);                            { Scale (x, y, z) }
    function Sub_00890BDC: Single;                                     { VectorLength }
    function Sub_00890BF0: Single;                                     { MaxXYZ }
    function Sub_00890C04(const AVector: TVector): Boolean;            { Equals (x, y, z) }
    procedure Sub_00890C10(X, Y, Z: Single);                           { SetVector (W = 0) }
    procedure Sub_00890C38(X, Y, Z, W: Single);                        { SetVector }
    procedure Sub_00890C60(X, Y, Z, W: Single);                        { SetVector without notification }
    procedure Sub_00890C7C(const V: TAffineVector);                    { SetAsAffineVector without notification }
    function Sub_00890C98: TAffineVector;                              { AsAffineVector }
    procedure Sub_00890CA4(X, Y, Z: Single);                           { SetPoint }
    function Sub_00890CCC: PSingle;                                    { AsAddress }
    procedure Sub_00890CD0(const V: TVector);                          { SetAsVector }
    procedure Sub_00890D00(const V: TAffineVector);                    { SetAsAffineVector }
    function Sub_00890D28: TAffineVector;                              { GetAsAffineVector }
    procedure Sub_00890D34(Index: Integer; Value: Single);             { SetCoordinate }
    procedure SetX(Index: Integer; Value: Single);
    property Style: TOSWCoordinatesStyle read FStyle write FStyle;
    property DirectVector: TVector read FCoords write SetDirectVector;
    property AsVector: TVector read FCoords write Sub_00890CD0;
    property AsAffineVector: TAffineVector read Sub_00890D28 write Sub_00890D00;
    property DirectX: Single index 0 read GetCoordinate write SetDirectCoordinate;
    property DirectY: Single index 1 read GetCoordinate write SetDirectCoordinate;
    property DirectZ: Single index 2 read GetCoordinate write SetDirectCoordinate;
    property DirectW: Single index 3 read GetCoordinate write SetDirectCoordinate;
  published
    property X: Single index 0 read GetCoordinate write Sub_00890D34 stored False;
    property Y: Single index 1 read GetCoordinate write Sub_00890D34 stored False;
    property Z: Single index 2 read GetCoordinate write Sub_00890D34 stored False;
  end;

  TOSWCoordinates4 = class(TOSWCoordinates)
  published
    property W: Single index 3 read GetCoordinate write Sub_00890D34;
  end;

  TOSWNode = class(TCollectionItem)
  public
    FCoords: TVector;
  protected
    function GetDisplayName: string; override;                         { 0x890DE0 }
    function GetCoordinate(Index: Integer): Single;
  public
    constructor Create(ACollection: TCollection); override;            { 0x890D4C }
    destructor Destroy; override;                                      { 0x890D84 }
    procedure Assign(Source: TPersistent); override;                   { 0x890DAC }
    procedure Sub_00890E60(const V: TVector);                          { SetAsVector }
    function Sub_00890E88: TAffineVector;                              { AsAffineVector }
    procedure Sub_00890E94(Index: Integer; Value: Single);             { SetCoordinate }
    function Sub_00890EBC(Index: Integer): Boolean;                    { StoreCoordinate }
    property AsVector: TVector read FCoords write Sub_00890E60;
  published
    property X: Single index 0 read GetCoordinate write Sub_00890E94 stored Sub_00890EBC;
    property Y: Single index 1 read GetCoordinate write Sub_00890E94 stored Sub_00890EBC;
    property Z: Single index 2 read GetCoordinate write Sub_00890E94 stored Sub_00890EBC;
  end;

  TOSWNodes = class(TOwnedCollection)
  public
    { 0x890ED4 (AItemClass = nil -> TOSWNode) }
    constructor Create(AOwner: TPersistent; AItemClass: TCollectionItemClass = nil); reintroduce;
    function Sub_00890F2C(Index: Integer): TOSWNode;                   { GetItems }
    procedure Update(Item: TCollectionItem); override;                 { 0x890F40 }
    function Sub_00890F54: TOSWNode;                                   { Add }
    procedure Sub_00890F6C; virtual;                                   { NotifyChange (slot 10) }
    procedure EndUpdate; override;                                     { 0x890FB4 }
    procedure Sub_00890FD0(X, Y, Z: Single);                           { AddNode }
    function Sub_00891004: TObject;                                    { CreateNewCubicSpline: TCubicSpline }
    property Items[Index: Integer]: TOSWNode read Sub_00890F2C; default;
  end;

  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);

  { the minification filter (native TypeInfo 0x88FD94) }
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear);

  { the magnification filter (native TypeInfo 0x88FE28) }
  TGLMagFilter = (maNearest, maLinear);

  { Hook for 0x890A94: when the owner of a TOSWCoordinates is a scene object (native class 0x4C6550), its
    virtual slot 41 (CoordinateChanged, +$A4) is called. OSWScene sets these in its initialization
    (OSWMisc cannot use OSWScene in its interface). }
  TOSWCoordinatesOwnerChanged = procedure(AOwner: TPersistent; Sender: TOSWCoordinates);

const
  { 0x8FB234 .. 0x8FB274 (initialized AnsiString arrays, finalized in 0x8910C0) }
  cGLMinFilterNames: array[TGLMinFilter] of AnsiString = ('miNearest', 'miLinear', 'miNearestMipmapNearest',
    'miLinearMipmapNearest', 'miNearestMipmapLinear', 'miLinearMipmapLinear');
  cGLMagFilterNames: array[TGLMagFilter] of AnsiString = ('maNearest', 'maLinear');
  cOSWVisibilityCullingNames: array[TOSWVisibilityCulling] of AnsiString = ('vcInherited', 'vcNone',
    'vcObjectBased', 'vcHierarchical');
  cOSWObjectsSortingNames: array[TOSWObjectsSorting] of AnsiString = ('osInherited', 'osNone',
    'osRenderFarthestFirst', 'osRenderBlendedLast', 'osRenderNearestFirst');

var
  vUseDefaultSets: Boolean = False;                       { 0x8FB278 }
  vManagerList: TList = nil;                              { 0x9052EC }
  vCoordinatesOwnerClass: TClass = nil;                   { set by OSWScene: TOSWBaseSceneObject }
  vCoordinatesOwnerChanged: TOSWCoordinatesOwnerChanged = nil;

procedure Sub_0089072C(AManager: TObject);                { RegisterManager }
procedure Sub_00890768(AManager: TObject);                { DeRegisterManager }
procedure Sub_00890844(AComponent, ACadencer: TComponent); { cadence removal notice }
procedure RegisterManager(AManager: TObject);
procedure DeRegisterManager(AManager: TObject);

implementation

uses OSWGeometry, OSWSpline, D7FloatStr;

type
  TComponentAccess = class(TComponent);
  PAffineVectorM = ^TAffineVector;

{ 0x89072C }
procedure Sub_0089072C(AManager: TObject);
begin
  if vManagerList = nil then
    vManagerList := TList.Create;
  if vManagerList.IndexOf(AManager) >= 0 then Exit;
  vManagerList.Add(AManager);
end;

{ 0x890768 }
procedure Sub_00890768(AManager: TObject);
begin
  if vManagerList = nil then Exit;
  vManagerList.Remove(AManager);
end;

procedure RegisterManager(AManager: TObject);
begin
  Sub_0089072C(AManager);
end;

procedure DeRegisterManager(AManager: TObject);
begin
  Sub_00890768(AManager);
end;

{ 0x890844: AComponent.Notification(ACadencer, opRemove) through VMT+$10 }
procedure Sub_00890844(AComponent, ACadencer: TComponent);
begin
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  TComponentAccess(AComponent).Notification(ACadencer, opRemove);
  {$POP}
end;

{ TOSWCadenceAbleComponent }

{ 0x890834: no inherited call in the original }
procedure TOSWCadenceAbleComponent.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation <> opRemove then Exit;
  if AComponent = nil then Exit;
  RemoveFreeNotification(AComponent);
end;

{ 0x890850 }
procedure TOSWCadenceAbleComponent.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  DoProgress(ProgressTime);
end;

procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes);
begin
end;

{ TOSWUpdateAbleComponent }

{ 0x890854 }
procedure TOSWUpdateAbleComponent.Sub_00890854(Sender: TObject);
begin
  if (Owner <> nil) and (Owner is TOSWUpdateAbleComponent) then
    (Owner as TOSWUpdateAbleComponent).Sub_00890854(Self);
end;

{ TOSWUpdateAbleObject }

{ 0x890780 }
constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
end;

{ 0x8907BC }
procedure TOSWUpdateAbleObject.Sub_008907BC(Sender: TObject);
begin
  if (FUpdating = 0) and (FOwner <> nil) then
  begin
    if FOwner is TOSWUpdateAbleObject then
      TOSWUpdateAbleObject(FOwner).Sub_008907BC(Self)
    else if FOwner is TOSWUpdateAbleComponent then
      TOSWUpdateAbleComponent(FOwner).Sub_00890854(Self);
  end;
  if Assigned(FOnNotifyChange) then
    FOnNotifyChange(Self);
end;

{ 0x890818 }
function TOSWUpdateAbleObject.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TOSWUpdateAbleObject.Sub_00890818: TPersistent;
begin
  Result := FOwner;
end;

{ 0x89081C }
procedure TOSWUpdateAbleObject.Sub_0089081C;
begin
  Inc(FUpdating);
end;

{ 0x890820 }
procedure TOSWUpdateAbleObject.Sub_00890820;
begin
  Dec(FUpdating);
  if FUpdating <= 0 then
    Sub_008907BC(Self);
end;

procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject);
begin
  Sub_008907BC(Sender);
end;

procedure TOSWUpdateAbleObject.BeginUpdate;
begin
  Sub_0089081C;
end;

procedure TOSWUpdateAbleObject.EndUpdate;
begin
  Sub_00890820;
end;

{ TOSWCoordinates }

{ 0x890888 }
constructor TOSWCoordinates.Create(AOwner: TPersistent; const AValue: TVector; const AStyle: TOSWCoordinatesStyle);
begin
  Create(AOwner);
  Sub_00890910(AValue);
  FStyle := AStyle;
end;

{ 0x8908D8 }
destructor TOSWCoordinates.Destroy;
begin
  if Assigned(FPDefaultCoords) then
    Dispose(FPDefaultCoords);
  inherited;
end;

{ 0x890910 Initialize }
procedure TOSWCoordinates.Sub_00890910(const V: TVector);
begin
  FCoords := V;
  if vUseDefaultSets then
  begin
    if not Assigned(FPDefaultCoords) then
      New(FPDefaultCoords);
    FPDefaultCoords^ := V;
  end;
end;

{ 0x89094C }
procedure TOSWCoordinates.Assign(Source: TPersistent);
begin
  if Source is TOSWCoordinates then
    FCoords := TOSWCoordinates(Source).FCoords
  else
    inherited;
end;

{ 0x890980 WriteToFiler }
procedure TOSWCoordinates.Sub_00890980(Writer: TWriter);
var
  WriteCoords: Boolean;
begin
  Writer.WriteInteger(0);
  if vUseDefaultSets then
    WriteCoords := not Sub_004A3830(FPDefaultCoords^, FCoords)
  else
    WriteCoords := True;
  Writer.WriteBoolean(WriteCoords);
  if WriteCoords then
    Writer.Write(FCoords[0], SizeOf(FCoords));
end;

{ 0x8909D0 ReadFromFiler }
procedure TOSWCoordinates.Sub_008909D0(Reader: TReader);
begin
  Reader.ReadInteger;
  if Reader.ReadBoolean then
    Reader.Read(FCoords[0], SizeOf(FCoords))
  else if Assigned(FPDefaultCoords) then
    FCoords := FPDefaultCoords^;
end;

{ 0x890A10 }
procedure TOSWCoordinates.DefineProperties(Filer: TFiler);
var
  HasData: Boolean;
begin
  inherited DefineProperties(Filer);
  if (FPDefaultCoords <> nil) and Sub_004A3830(FPDefaultCoords^, FCoords) then
    HasData := False
  else
    HasData := True;
  Filer.DefineBinaryProperty('Coordinates', ReadData, WriteData, HasData);
end;

{ 0x890A6C }
procedure TOSWCoordinates.ReadData(Stream: TStream);
begin
  Stream.Read(FCoords, SizeOf(FCoords));
end;

{ 0x890A80 }
procedure TOSWCoordinates.WriteData(Stream: TStream);
begin
  Stream.Write(FCoords, SizeOf(FCoords));
end;

{ 0x890A94 NotifyChange: a scene-object owner gets CoordinateChanged(Self) instead of the inherited notice }
procedure TOSWCoordinates.Sub_008907BC(Sender: TObject);
var
  O: TPersistent;
begin
  O := FOwner;
  if (vCoordinatesOwnerClass <> nil) and (O <> nil) and O.InheritsFrom(vCoordinatesOwnerClass) then
    vCoordinatesOwnerChanged(O, Self)
  else
    inherited Sub_008907BC(Sender);
end;

{ 0x890ACC }
procedure TOSWCoordinates.Sub_00890ACC(const V: TVector);
begin
  FCoords[0] := FCoords[0] + V[0];
  FCoords[1] := FCoords[1] + V[1];
  FCoords[2] := FCoords[2] + V[2];
  Sub_008907BC(Self);
end;

{ 0x890AF4 }
procedure TOSWCoordinates.Sub_00890AF4(const V: TAffineVector);
begin
  FCoords[0] := FCoords[0] + V[0];
  FCoords[1] := FCoords[1] + V[1];
  FCoords[2] := FCoords[2] + V[2];
  Sub_008907BC(Self);
end;

{ 0x890B1C: CombineVector(FCoords, V, F) over four components }
procedure TOSWCoordinates.Sub_00890B1C(const V: TVector; F: Single);
var
  Factor: Single;
begin
  Factor := F;
  Sub_004A280C(FCoords, V, Factor);
  Sub_008907BC(Self);
end;

{ 0x890B44: CombineVector over x, y, z (adds, like 0x890B1C) }
procedure TOSWCoordinates.Sub_00890B44(const V: TAffineVector; F: Single);
var
  Factor: Single;
begin
  Factor := F;
  Sub_004A2868(PAffineVectorM(@FCoords)^, V, Factor);
  Sub_008907BC(Self);
end;

{ 0x890B6C }
procedure TOSWCoordinates.Sub_00890B6C(const AnAxis: TAffineVector; AnAngle: Single);
begin
  Sub_004A3AC4(FCoords, AnAxis, AnAngle);
  Sub_008907BC(Self);
end;

{ 0x890B8C }
procedure TOSWCoordinates.Sub_00890B8C;
begin
  Sub_004A3418(FCoords);
  Sub_008907BC(Self);
end;

{ 0x890BA4 }
procedure TOSWCoordinates.Sub_00890BA4;
begin
  Sub_004A35B4(FCoords);
  Sub_008907BC(Self);
end;

{ 0x890BBC }
procedure TOSWCoordinates.Sub_00890BBC(Factor: Single);
begin
  Sub_004A35D4(PAffineVectorM(@FCoords)^, Factor);
  Sub_008907BC(Self);
end;

{ 0x890BDC }
function TOSWCoordinates.Sub_00890BDC: Single;
begin
  Result := Sub_004A3224(FCoords);
end;

{ 0x890BF0 }
function TOSWCoordinates.Sub_00890BF0: Single;
begin
  Result := Sub_004A6D7C(FCoords);
end;

{ 0x890C04 }
function TOSWCoordinates.Sub_00890C04(const AVector: TVector): Boolean;
begin
  Result := Sub_004A389C(PAffineVectorM(@FCoords)^, PAffineVectorM(@AVector)^);
end;

{ 0x890C10 }
procedure TOSWCoordinates.Sub_00890C10(X, Y, Z: Single);
begin
  Sub_004A225C(FCoords, X, Y, Z, 0);
  Sub_008907BC(Self);
end;

{ 0x890C38 }
procedure TOSWCoordinates.Sub_00890C38(X, Y, Z, W: Single);
begin
  Sub_004A225C(FCoords, X, Y, Z, W);
  Sub_008907BC(Self);
end;

{ 0x890C60 }
procedure TOSWCoordinates.Sub_00890C60(X, Y, Z, W: Single);
begin
  Sub_004A225C(FCoords, X, Y, Z, W);
end;

{ 0x890C7C: style 0 -> MakePoint (W = 1), else MakeVector (W = 0) }
procedure TOSWCoordinates.Sub_00890C7C(const V: TAffineVector);
begin
  if Ord(FStyle) = 0 then
    Sub_004A22D8(FCoords, V)
  else
    Sub_004A230C(FCoords, V);
end;

{ 0x890C98 }
function TOSWCoordinates.Sub_00890C98: TAffineVector;
begin
  Sub_004A21A0(Result, FCoords);
end;

{ 0x890CA4 }
procedure TOSWCoordinates.Sub_00890CA4(X, Y, Z: Single);
begin
  Sub_004A22B4(FCoords, X, Y, Z);
  Sub_008907BC(Self);
end;

{ 0x890CCC }
function TOSWCoordinates.Sub_00890CCC: PSingle;
begin
  Result := @FCoords[0];
end;

{ 0x890CD0 }
procedure TOSWCoordinates.Sub_00890CD0(const V: TVector);
begin
  FCoords := V;
  case Ord(FStyle) of
    0: FCoords[3] := 1;
    1: FCoords[3] := 0;
  end;
  Sub_008907BC(Self);
end;

{ 0x890D00 }
procedure TOSWCoordinates.Sub_00890D00(const V: TAffineVector);
begin
  if Ord(FStyle) = 0 then
    Sub_004A22D8(FCoords, V)
  else
    Sub_004A230C(FCoords, V);
  Sub_008907BC(Self);
end;

{ 0x890D28 }
function TOSWCoordinates.Sub_00890D28: TAffineVector;
begin
  Sub_004A21A0(Result, FCoords);
end;

{ 0x890D34 }
procedure TOSWCoordinates.Sub_00890D34(Index: Integer; Value: Single);
begin
  FCoords[Index] := Value;
  Sub_008907BC(Self);
end;

procedure TOSWCoordinates.SetX(Index: Integer; Value: Single);
begin
  Sub_00890D34(Index, Value);
end;

function TOSWCoordinates.GetCoordinate(Index: Integer): Single;
begin
  Result := FCoords[Index];
end;

procedure TOSWCoordinates.SetDirectCoordinate(Index: Integer; Value: Single);
begin
  FCoords[Index] := Value;
end;

procedure TOSWCoordinates.SetDirectVector(const V: TVector);
begin
  FCoords := V;
end;

{ TOSWNode }

{ 0x890D4C }
constructor TOSWNode.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
end;

{ 0x890D84 }
destructor TOSWNode.Destroy;
begin
  inherited Destroy;
end;

{ 0x890DAC }
procedure TOSWNode.Assign(Source: TPersistent);
begin
  if Source is TOSWNode then
    FCoords := TOSWNode(Source).FCoords
  else
    inherited;
end;

{ 0x890DE0 }
function TOSWNode.GetDisplayName: string;
begin
  Result := D7Format('%.4f; %.4f; %.4f', [FCoords[0], FCoords[1], FCoords[2]]);
end;

function TOSWNode.GetCoordinate(Index: Integer): Single;
begin
  Result := FCoords[Index];
end;

{ 0x890E60 }
procedure TOSWNode.Sub_00890E60(const V: TVector);
begin
  FCoords := V;
  (Collection as TOSWNodes).Sub_00890F6C;
end;

{ 0x890E88 }
function TOSWNode.Sub_00890E88: TAffineVector;
begin
  Sub_004A21A0(Result, FCoords);
end;

{ 0x890E94 }
procedure TOSWNode.Sub_00890E94(Index: Integer; Value: Single);
begin
  FCoords[Index] := Value;
  (Collection as TOSWNodes).Sub_00890F6C;
end;

{ 0x890EBC }
function TOSWNode.Sub_00890EBC(Index: Integer): Boolean;
begin
  Result := FCoords[Index] <> 0;
end;

{ TOSWNodes }

{ 0x890ED4 }
constructor TOSWNodes.Create(AOwner: TPersistent; AItemClass: TCollectionItemClass);
begin
  if AItemClass = nil then
    inherited Create(AOwner, TOSWNode)
  else
    inherited Create(AOwner, AItemClass);
end;

{ 0x890F2C }
function TOSWNodes.Sub_00890F2C(Index: Integer): TOSWNode;
begin
  Result := TOSWNode(inherited GetItem(Index));
end;

{ 0x890F40 }
procedure TOSWNodes.Update(Item: TCollectionItem);
begin
  inherited Update(Item);
  Sub_00890F6C;
end;

{ 0x890F54 }
function TOSWNodes.Sub_00890F54: TOSWNode;
begin
  Result := (inherited Add) as TOSWNode;
end;

{ 0x890F6C }
procedure TOSWNodes.Sub_00890F6C;
begin
  if (UpdateCount = 0) and (GetOwner <> nil) and (GetOwner is TOSWUpdateAbleComponent) then
    TOSWUpdateAbleComponent(GetOwner).Sub_00890854(Self);
end;

{ 0x890FB4 }
procedure TOSWNodes.EndUpdate;
begin
  inherited EndUpdate;
  if UpdateCount = 0 then
    Sub_00890F6C;
end;

{ 0x890FD0 }
procedure TOSWNodes.Sub_00890FD0(X, Y, Z: Single);
begin
  Sub_00890F54.Sub_00890E60(Sub_004A2224(X, Y, Z));
end;

{ 0x891004 }
function TOSWNodes.Sub_00891004: TObject;
var
  I: Integer;
  XA, YA, ZA: PSplineFloatArray;
begin
  GetMem(XA, Count * SizeOf(Single));
  GetMem(YA, Count * SizeOf(Single));
  GetMem(ZA, Count * SizeOf(Single));
  for I := 0 to Count - 1 do
    with Sub_00890F2C(I) do
    begin
      XA^[I] := FCoords[0];
      YA^[I] := FCoords[1];
      ZA^[I] := FCoords[2];
    end;
  Result := TCubicSpline.Create(XA, YA, ZA, nil, Count);
  FreeMem(XA);
  FreeMem(YA);
  FreeMem(ZA);
end;

initialization

finalization
  { 0x8910C0 }
  vManagerList.Free;
  vManagerList := nil;

end.
