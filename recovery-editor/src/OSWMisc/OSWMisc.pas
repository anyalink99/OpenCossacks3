unit OSWMisc;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWGeometry, OSWSpline;

type
  TGLMinFilter = (miNearest, miLinear, miNearestMipmapNearest, miLinearMipmapNearest, miNearestMipmapLinear, miLinearMipmapLinear);
  TGLMagFilter = (maNearest, maLinear);
  TMeshMode = (mmTriangleStrip, mmTriangleFan, mmTriangles, mmQuadStrip, mmQuads, mmPolygon);
  TVertexMode = (vmV, vmVN, vmVNC, vmVNCT, vmVNT, vmVT);

const
  ctGLMinFilter: array[TGLMinFilter] of string = (
    'miNearest', 'miLinear', 'miNearestMipmapNearest', 'miLinearMipmapNearest', 'miNearestMipmapLinear',
    'miLinearMipmapLinear');
  ctGLMagFilter: array[TGLMagFilter] of string = (
    'maNearest', 'maLinear');

type
  TOSWUpdateAbleObject = class;
  TOSWCadenceAbleComponent = class;
  TOSWCadenceAbleComponentProxy = class;
  TOSWUpdateAbleComponent = class;
  TOSWCoordinates = class;
  TOSWCoordinates4 = class;
  TOSWNode = class;
  TOSWNodes = class;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TProgressTimes = record
    deltaTime: Double;
    newTime: Double;
  end;
  TProgressEvent = procedure(const ProgressTime: TProgressTimes) of object;
  TOSWCoordinatesStyle = (csPoint, csVector, csUnknown);

  { InstanceSize 24 }
  TOSWUpdateAbleObject = class(TPersistent)
  public
    FOwner: TPersistent; // +4
    FUpdating: Integer; // +8
    FOnNotifyChange: TNotifyEvent; // +10
    constructor Create(AOwner: TPersistent); virtual; // @00A12244
    procedure NotifyChange(Sender: TObject); virtual; // @00A12280
    function GetOwner: TPersistent; override; // @00A122DC
    procedure BeginUpdate; // @00A122E0
    procedure EndUpdate; // @00A122E4
    property OnNotifyChange: TNotifyEvent read FOnNotifyChange write FOnNotifyChange;
    property Owner: TPersistent read FOwner write FOwner;
    property Updating: Integer read FUpdating write FUpdating;
  end;

  { InstanceSize 48 }
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const ProgressTime: TProgressTimes); virtual; // @00A12314
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @00A122F8
    procedure RemoveFreeNotification(P0: TComponent); // @00A12308
  end;

  { InstanceSize 56 }
  TOSWCadenceAbleComponentProxy = class(TOSWCadenceAbleComponent)
  public
    FOnProgress: TProgressEvent; // +30
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @00A12C8C
  end;

  { InstanceSize 48 }
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual; // @00A12318
  end;

  { InstanceSize 48 }
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  public
    FStyle: TOSWCoordinatesStyle; // +18
    FCoords: TVector; // +1C
    FPDefaultCoords: PVector; // +2C
    procedure DefineProperties(Filer: TFiler); override; // @00A124D4
    procedure Assign(Source: TPersistent); override; // @00A12410
    procedure NotifyChange(Sender: TObject); override; // @00A12558
    destructor Destroy; override; // @00A1239C
    class procedure CreateInitialized(AOwner: TObject; const AValue: TVector; AValue2: Integer); // @00A1234C ?
    procedure Initialize(const V: TVector); // @00A123D4
    procedure WriteToFiler(Writer: TWriter); // @00A12444
    procedure ReadFromFiler(Reader: TReader); // @00A12494
    procedure ReadData(Stream: TStream); // @00A12530
    procedure WriteData(Stream: TStream); // @00A12544
    procedure Translate(const V: TVector); overload; // @00A12590
    procedure Translate(const V: TAffineVector); overload; // @00A125B8
    procedure AddScaledVector(var P0: Single; const P1: TVector); overload; // @00A125E0 ?
    procedure AddScaledVector(const Value: Single; const V: TAffineVector); overload; // @00A12608
    procedure Rotate(const V: TVector; AnAngle: Single); // @00A12630
    procedure Normalize; // @00A12650
    procedure Invert; // @00A12668
    procedure Scale(Factor: Single); // @00A12680
    function VectorLength: Single; // @00A126A0
    function MaxXYZ: Single; // @00A126B4
    function AffineEquals(const AVector: TVector): Boolean; // @00A126C8
    procedure SetVector(Value, Value2, Value3: Single); overload; // @00A126D4
    procedure SetVector(Value, Value2, Value3, Value4: Single); overload; // @00A126FC
    procedure SetDirectVector(Value, Value2, Value3, Value4: Single); // @00A12724
    procedure SetDirectAffine(const Value: TAffineVector); // @00A12740
    function GetDirectAffine: TAffineVector; // @00A1275C
    procedure SetPoint(Value, Value2, Value3: Single); // @00A12768
    function AsAddress: PSingle; // @00A12790
    procedure SetAsVector(const Value: TVector); // @00A12794
    procedure SetAsAffineVector(const Value: TAffineVector); // @00A127C4
    function GetAsAffineVector: TAffineVector; // @00A127EC
    procedure SetCoordinate(Index: Integer; Value: Single); // @00A127F8
    function GetAsString: string; // @00A12810
    property DirectAffine: TAffineVector read GetDirectAffine write SetDirectAffine;
    property AsAffineVector: TAffineVector read GetAsAffineVector write SetAsAffineVector;
    property AsString: string read GetAsString; // ?
    property AsVector: TVector read FCoords write SetAsVector;
    property Coords: TVector read FCoords write FCoords; // ?
    property DirectVector: TVector read FCoords write FCoords; // ?
    property PDefaultCoords: PVector read FPDefaultCoords write FPDefaultCoords; // ?
    property Style: TOSWCoordinatesStyle read FStyle write FStyle;
  published
    property X: Single index 0 read FCoords[0] write SetCoordinate stored False;
    property Y: Single index 1 read FCoords[1] write SetCoordinate stored False;
    property Z: Single index 2 read FCoords[2] write SetCoordinate stored False;
  end;

  { InstanceSize 48 }
  TOSWCoordinates4 = class(TOSWCoordinates)
  public
  published
    property W: Single index 3 read FCoords[3] write SetCoordinate;
  end;

  { InstanceSize 28 }
  TOSWNode = class(TCollectionItem)
  public
    FX: Single; // +C
    FY: Single; // +10
    FZ: Single; // +14
    FPad18: array[0..3] of Byte; // +18
    procedure Assign(Source: TPersistent); override; // @00A12978
    function GetDisplayName: string; override; // @00A129AC
    constructor Create(Collection: TCollection); override; // @00A12918
    destructor Destroy; override; // @00A12950
    procedure SetAsVector(const Value: TVector); // @00A12A2C
    function GetAsAffineVector: TAffineVector; // @00A12A54
    procedure SetCoordinate(Index: Integer; Value: Single); // @00A12A60
    function StoreCoordinate(Index: Integer): Boolean; // @00A12A88
    property AsAffineVector: TAffineVector read GetAsAffineVector; // ?
    property AsVector: TVector write SetAsVector; // ?
  published
    property X: Single index 0 read FX write SetCoordinate stored StoreCoordinate;
    property Y: Single index 1 read FY write SetCoordinate stored StoreCoordinate;
    property Z: Single index 2 read FZ write SetCoordinate stored StoreCoordinate;
  end;

  { InstanceSize 28 }
  TOSWNodes = class(TOwnedCollection)
  public
    procedure Update(Item: TCollectionItem); override; // @00A12B0C
    procedure EndUpdate; override; // @00A12B80
    procedure NotifyChange; virtual; // @00A12B38
    function GetItems(Index: Integer): TOSWNode; // @00A12AF8
    function Add: TOSWNode; // @00A12B20
    procedure AddNode(Value, Value2, Value3: Single); // @00A12B9C
    function CreateNewCubicSpline: TCubicSpline; // @00A12BD0
    property Items[Index: Integer]: TOSWNode read GetItems; default;
  end;

const
  ctOSWVisibilityCulling: array[TOSWVisibilityCulling] of string = (
    'vcInherited', 'vcNone', 'vcObjectBased', 'vcHierarchical');
  ctOSWObjectsSorting: array[TOSWObjectsSorting] of string = (
    'osInherited', 'osNone', 'osRenderFarthestFirst', 'osRenderBlendedLast', 'osRenderNearestFirst');
var
  vUseDefaultSets: Boolean; // @00A2F918

procedure RegisterManager(AManager: TComponent); // @00A121F0
procedure UnRegisterManager(AManager: TComponent); // @00A1222C

implementation


procedure RegisterManager(AManager: TComponent); {@00A121F0}
begin
end;

procedure UnRegisterManager(AManager: TComponent); {@00A1222C}
begin
end;

constructor TOSWUpdateAbleObject.Create(AOwner: TPersistent); {@00A12244}
begin
end;

procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); {@00A12280}
begin
end;

function TOSWUpdateAbleObject.GetOwner: TPersistent; {@00A122DC}
begin
end;

procedure TOSWUpdateAbleObject.BeginUpdate; {@00A122E0}
begin
end;

procedure TOSWUpdateAbleObject.EndUpdate; {@00A122E4}
begin
end;

procedure TOSWCadenceAbleComponent.Notification(AComponent: TComponent; Operation: TOperation); {@00A122F8}
begin
end;

procedure TOSWCadenceAbleComponent.RemoveFreeNotification(P0: TComponent); {@00A12308}
begin
end;

procedure TOSWCadenceAbleComponent.DoProgress(const ProgressTime: TProgressTimes); {@00A12314}
begin
end;

procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); {@00A12318}
begin
end;

class procedure TOSWCoordinates.CreateInitialized(AOwner: TObject; const AValue: TVector; AValue2: Integer); {@00A1234C}
begin
end;

destructor TOSWCoordinates.Destroy; {@00A1239C}
begin
end;

procedure TOSWCoordinates.Initialize(const V: TVector); {@00A123D4}
begin
end;

procedure TOSWCoordinates.Assign(Source: TPersistent); {@00A12410}
begin
end;

procedure TOSWCoordinates.WriteToFiler(Writer: TWriter); {@00A12444}
begin
end;

procedure TOSWCoordinates.ReadFromFiler(Reader: TReader); {@00A12494}
begin
end;

procedure TOSWCoordinates.DefineProperties(Filer: TFiler); {@00A124D4}
begin
end;

procedure TOSWCoordinates.ReadData(Stream: TStream); {@00A12530}
begin
end;

procedure TOSWCoordinates.WriteData(Stream: TStream); {@00A12544}
begin
end;

procedure TOSWCoordinates.NotifyChange(Sender: TObject); {@00A12558}
begin
end;

procedure TOSWCoordinates.Translate(const V: TVector); {@00A12590}
begin
end;

procedure TOSWCoordinates.Translate(const V: TAffineVector); {@00A125B8}
begin
end;

procedure TOSWCoordinates.AddScaledVector(var P0: Single; const P1: TVector); {@00A125E0}
begin
end;

procedure TOSWCoordinates.AddScaledVector(const Value: Single; const V: TAffineVector); {@00A12608}
begin
end;

procedure TOSWCoordinates.Rotate(const V: TVector; AnAngle: Single); {@00A12630}
begin
end;

procedure TOSWCoordinates.Normalize; {@00A12650}
begin
end;

procedure TOSWCoordinates.Invert; {@00A12668}
begin
end;

procedure TOSWCoordinates.Scale(Factor: Single); {@00A12680}
begin
end;

function TOSWCoordinates.VectorLength: Single; {@00A126A0}
begin
end;

function TOSWCoordinates.MaxXYZ: Single; {@00A126B4}
begin
end;

function TOSWCoordinates.AffineEquals(const AVector: TVector): Boolean; {@00A126C8}
begin
end;

procedure TOSWCoordinates.SetVector(Value, Value2, Value3: Single); {@00A126D4}
begin
end;

procedure TOSWCoordinates.SetVector(Value, Value2, Value3, Value4: Single); {@00A126FC}
begin
end;

procedure TOSWCoordinates.SetDirectVector(Value, Value2, Value3, Value4: Single); {@00A12724}
begin
end;

procedure TOSWCoordinates.SetDirectAffine(const Value: TAffineVector); {@00A12740}
begin
end;

function TOSWCoordinates.GetDirectAffine: TAffineVector; {@00A1275C}
begin
end;

procedure TOSWCoordinates.SetPoint(Value, Value2, Value3: Single); {@00A12768}
begin
end;

function TOSWCoordinates.AsAddress: PSingle; {@00A12790}
begin
end;

procedure TOSWCoordinates.SetAsVector(const Value: TVector); {@00A12794}
begin
end;

procedure TOSWCoordinates.SetAsAffineVector(const Value: TAffineVector); {@00A127C4}
begin
end;

function TOSWCoordinates.GetAsAffineVector: TAffineVector; {@00A127EC}
begin
end;

procedure TOSWCoordinates.SetCoordinate(Index: Integer; Value: Single); {@00A127F8}
begin
end;

function TOSWCoordinates.GetAsString: string;
begin
  case FStyle of
    csPoint, csVector:
      Result := Format('(%g; %g; %g)', [FCoords[0], FCoords[1], FCoords[2]]);
  else
    Result := Format('(%g; %g; %g; %g)', [FCoords[0], FCoords[1], FCoords[2], FCoords[3]]);
  end;
end;

constructor TOSWNode.Create(Collection: TCollection); {@00A12918}
begin
end;

destructor TOSWNode.Destroy; {@00A12950}
begin
end;

procedure TOSWNode.Assign(Source: TPersistent); {@00A12978}
begin
end;

function TOSWNode.GetDisplayName: string; {@00A129AC}
begin
end;

procedure TOSWNode.SetAsVector(const Value: TVector); {@00A12A2C}
begin
end;

function TOSWNode.GetAsAffineVector: TAffineVector; {@00A12A54}
begin
end;

procedure TOSWNode.SetCoordinate(Index: Integer; Value: Single); {@00A12A60}
begin
end;

function TOSWNode.StoreCoordinate(Index: Integer): Boolean; {@00A12A88}
begin
end;

function TOSWNodes.GetItems(Index: Integer): TOSWNode; {@00A12AF8}
begin
end;

procedure TOSWNodes.Update(Item: TCollectionItem); {@00A12B0C}
begin
end;

function TOSWNodes.Add: TOSWNode; {@00A12B20}
begin
end;

procedure TOSWNodes.NotifyChange; {@00A12B38}
begin
end;

procedure TOSWNodes.EndUpdate; {@00A12B80}
begin
end;

procedure TOSWNodes.AddNode(Value, Value2, Value3: Single); {@00A12B9C}
begin
end;

function TOSWNodes.CreateNewCubicSpline: TCubicSpline; {@00A12BD0}
begin
end;

procedure TOSWCadenceAbleComponentProxy.DoProgress(const ProgressTime: TProgressTimes);
begin
  if Assigned(FOnProgress) then
    FOnProgress(ProgressTime);
end;

end.
