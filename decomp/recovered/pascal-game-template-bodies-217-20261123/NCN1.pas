unit NCN1;
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TOSWCoordinatesStyle = (csUnknown, csPoint2D, csPoint, csVector);
  TOSWUpdateAbleObject = class(TPersistent)
  private
    FOwner: TPersistent;
    FUpdating: Integer;
    F0C: Integer;
    FOnNotifyChange: TNotifyEvent;
  public
    constructor dep_00890780(AOwner: TPersistent); virtual;
    procedure NotifyChange(Sender: TObject); virtual;
  end;
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  private
    FStyle: TOSWCoordinatesStyle;
    FCoords: TVector;
    FPDefaultCoords: PVector;
    procedure dep_00890CD0(const Value: TVector);
    function dep_00890D28: TAffineVector;
    procedure dep_00890D34(Index: Integer; const AValue: Single);
  protected
    procedure DefineProperties(Filer: TFiler); override;
    procedure dep_00890A6C(Stream: TStream);
    procedure dep_00890A80(Stream: TStream);
  public
    constructor dep_00890888(AOwner: TPersistent; const AValue: TVector; const AStyle: TOSWCoordinatesStyle);
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    procedure dep_00890980(Writer: TWriter);
    procedure dep_008909D0(Reader: TReader);
    procedure dep_00890910(const Value: TVector);
    procedure NotifyChange(Sender: TObject); override;
    procedure Rotate(const AnAxis: TAffineVector; AnAngle: Single);
  end;
procedure dep_004A3AC4(var V: TVector; const Axis: TAffineVector; Angle: Single);
implementation
procedure dep_004A3AC4(var V: TVector; const Axis: TAffineVector; Angle: Single); begin end;
constructor TOSWUpdateAbleObject.dep_00890780(AOwner: TPersistent); begin end;
procedure TOSWUpdateAbleObject.NotifyChange(Sender: TObject); begin end;
procedure TOSWCoordinates.dep_00890CD0(const Value: TVector); begin end;
function TOSWCoordinates.dep_00890D28: TAffineVector; begin end;
procedure TOSWCoordinates.dep_00890D34(Index: Integer; const AValue: Single); begin end;
procedure TOSWCoordinates.DefineProperties(Filer: TFiler); begin end;
procedure TOSWCoordinates.dep_00890A6C(Stream: TStream); begin end;
procedure TOSWCoordinates.dep_00890A80(Stream: TStream); begin end;
constructor TOSWCoordinates.dep_00890888(AOwner: TPersistent; const AValue: TVector; const AStyle: TOSWCoordinatesStyle); begin end;
destructor TOSWCoordinates.Destroy; begin end;
procedure TOSWCoordinates.Assign(Source: TPersistent); begin end;
procedure TOSWCoordinates.dep_00890980(Writer: TWriter); begin end;
procedure TOSWCoordinates.dep_008909D0(Reader: TReader); begin end;
procedure TOSWCoordinates.dep_00890910(const Value: TVector); begin end;
procedure TOSWCoordinates.NotifyChange(Sender: TObject); begin end;
procedure TOSWCoordinates.Rotate(const AnAxis: TAffineVector; AnAngle: Single);
begin
  dep_004A3AC4(FCoords, AnAxis, AnAngle);
  NotifyChange(Self);
end;
end.
