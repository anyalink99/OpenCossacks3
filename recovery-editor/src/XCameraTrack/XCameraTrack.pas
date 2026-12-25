unit XCameraTrack;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWVectorTypes, OSWSpline, OSWMisc, OSWScene, OSWCadencer, XTypes, XCamera, XDateTimeManager;

type
  TXCameraTrackPoint = class;
  TXCameraTrack = class;
  TXCameraTrackList = class;

  { InstanceSize 40 }
  TXCameraTrackPoint = class(TObject)
  public
    FOwner: TXCameraTrack; // +4
    FKind: TXRotationMode; // +8
    FMoveSpline: TXLerpMode; // +9
    FLocalMoveSpline: TXLerpMode; // +A
    FMoveInterpolation: TXAccelerationMode; // +B
    FLocalMoveInterpolation: TXAccelerationMode; // +C
    FTarget: TOSWCoordinates; // +10
    FEye: TOSWCoordinates; // +14
    FMoveTime: Integer; // +18
    FMoveSpeed: Single; // +1C
    FLocalMoveTime: Integer; // +20
    FLocalMoveSpeed: Single; // +24
    constructor Create(AOwner: TXCameraTrack); // @005AEECC
    procedure LoadFromBinStream(Stream: TStream); // @005AEF50
    procedure SaveToBinStream(Stream: TStream); // @005AF09C
    property Eye: TOSWCoordinates read FEye write FEye; // ?
    property Kind: TXRotationMode read FKind write FKind; // ?
    property LocalMoveInterpolation: TXAccelerationMode read FLocalMoveInterpolation write FLocalMoveInterpolation; // ?
    property LocalMoveSpeed: Single read FLocalMoveSpeed write FLocalMoveSpeed; // ?
    property LocalMoveSpline: TXLerpMode read FLocalMoveSpline write FLocalMoveSpline; // ?
    property LocalMoveTime: Integer read FLocalMoveTime write FLocalMoveTime; // ?
    property MoveInterpolation: TXAccelerationMode read FMoveInterpolation write FMoveInterpolation; // ?
    property MoveSpeed: Single read FMoveSpeed write FMoveSpeed; // ?
    property MoveSpline: TXLerpMode read FMoveSpline write FMoveSpline; // ?
    property MoveTime: Integer read FMoveTime write FMoveTime; // ?
    property Target: TOSWCoordinates read FTarget write FTarget; // ?
  published
    property Owner: TXCameraTrack read FOwner;
    property RotationMode: TXRotationMode read FKind write FKind;
    property LerpModeMove: TXLerpMode read FMoveSpline write FMoveSpline;
    property LerpModeLocalMove: TXLerpMode read FLocalMoveSpline write FLocalMoveSpline;
    property AccelerationModeMove: TXAccelerationMode read FMoveInterpolation write FMoveInterpolation;
    property AccelerationModeLocalMove: TXAccelerationMode read FLocalMoveInterpolation write FLocalMoveInterpolation;
    property TargetCoord: TOSWCoordinates read FTarget write FTarget;
    property LocalEyeCoord: TOSWCoordinates read FEye write FEye;
    property MoveStepInterval: Integer read FMoveTime write FMoveTime;
    property MoveStep: Single read FMoveSpeed write FMoveSpeed;
    property LocalMoveStepInterval: Integer read FLocalMoveTime write FLocalMoveTime;
    property LocalMoveStep: Single read FLocalMoveSpeed write FLocalMoveSpeed;
  end;

  { InstanceSize 192 }
  TXCameraTrack = class(TObject)
  public
    FName: string; // +4
    FOwner: TXCameraTrackList; // +8
    FPoints: TList; // +C
    FMovementMode: Byte; // +10
    FPositionSpline: TCubicSpline; // +14
    FLocalSpline: TCubicSpline; // +18
    FCurrentIndex: Integer; // +1C
    FSmooth: Boolean; // +20
    FSmoothMoveStepInterval: Integer; // +24
    FSmoothMoveStep: Single; // +28
    FSmoothLocalMoveStepInterval: Integer; // +2C
    FSmoothLocalMoveStep: Single; // +30
    FFirstIndex: Integer; // +34
    FLastIndex: Integer; // +38
    FAccelerationFactor: Single; // +3C
    FSegmentLengths: array of Single; // +40
    FLocalSegmentLengths: array of Single; // +44
    FSegmentShares: array of Single; // +48
    FLocalSegmentShares: array of Single; // +4C
    FLength: Single; // +50
    FLocalLength: Single; // +54
    FDistance: Single; // +58
    FLocalDistance: Single; // +5C
    FSmoothDuration: Single; // +60
    FSmoothLocalDuration: Single; // +64
    FTime: Single; // +68
    FLocalTime: Single; // +6C
    StartPosition: TAffineVector; // +70
    StartLocalPosition: TAffineVector; // +7C
    EndPosition: TAffineVector; // +88
    EndLocalPosition: TAffineVector; // +94
    FDirectDuration: Double; // +A0
    FDirectLocalDuration: Double; // +A8
    FDirectTime: Double; // +B0
    FDirectLocalTime: Double; // +B8
    constructor Create(P0: TXCameraTrackList); // @005AF1C4
    destructor Destroy; // @005AF254
    function GetCurrentTrackPointIndex: Integer; // @005AF29C
    function GetNextTrackPointIndex: Integer; // @005AF2A0
    function GetCurrentTrackPoint: TXCameraTrackPoint; // @005AF3A4
    function GetNextTrackPoint: TXCameraTrackPoint; // @005AF3BC
    function GetStartPointIndex: Integer; // @005AF3D4
    function GetFinishPointIndex: Integer; // @005AF3EC
    procedure SetCurrentTrackPointIndex(Value: Integer); // @005AF3FC
    function GetMovementMode: TXMovementMode; // @005AF430
    procedure SetMovementMode(Mode: TXMovementMode); // @005AF434
    procedure SetSmooth(Value: Boolean); // @005AF44C
    function GetCount: Integer; // @005AF464
    procedure RefreshSplines; // @005AF474
    procedure RefreshMoveParameters; // @005AF5E0
    function GetSmoothStartPoint: Integer; // @005AFB40
    function GetSmoothEndPoint: Integer; // @005AFB50
    procedure SetSmoothMoveTime(Time: Single); // @005AFB80
    function GetSmoothMoveTime: Single; // @005AFBE8
    procedure SetSmoothLocalMoveTime(Time: Single); // @005AFC44
    function GetSmoothLocalMoveTime: Single; // @005AFCAC
    function GetPosition(Value: Single): TAffineVector; // @005AFD08
    function GetLocalPosition(Value: Single): TAffineVector; // @005AFDAC
    procedure DoMove(const DeltaTime: Double); // @005AFE50
    procedure DoLocalMove(const DeltaTime: Double); // @005B0224
    procedure Move(const DeltaTime: Double); // @005B05C4
    procedure JumpCameraToTrackPoint(Index: Integer); // @005B093C
    function Add: TXCameraTrackPoint; // @005B09A4
    function GetTrackPoint(Index: Integer): TXCameraTrackPoint; // @005B09C8
    procedure Delete(Index: Integer); // @005B09F0
    procedure Clear; // @005B0A24
    function Insert(Index: Integer): TXCameraTrackPoint; // @005B0A5C
    procedure LoadFromBinStream(Stream: TStream); // @005B0A98
    procedure SaveToBinStream(Stream: TStream); // @005B0BF8
    property Position[Value: Single]: TAffineVector read GetPosition; // ?
    property LocalPosition[Value: Single]: TAffineVector read GetLocalPosition; // ?
    property TrackPoint[Index: Integer]: TXCameraTrackPoint read GetTrackPoint; // ?
    property CurrentIndex: Integer read FCurrentIndex write FCurrentIndex; // ?
    property DirectDuration: Double read FDirectDuration write FDirectDuration; // ?
    property DirectLocalDuration: Double read FDirectLocalDuration write FDirectLocalDuration; // ?
    property DirectLocalTime: Double read FDirectLocalTime write FDirectLocalTime; // ?
    property DirectTime: Double read FDirectTime write FDirectTime; // ?
    property Distance: Single read FDistance write FDistance; // ?
    property FirstIndex: Integer read FFirstIndex write FFirstIndex; // ?
    property LastIndex: Integer read FLastIndex write FLastIndex; // ?
    property Length: Single read FLength write FLength; // ?
    property LocalDistance: Single read FLocalDistance write FLocalDistance; // ?
    property LocalLength: Single read FLocalLength write FLocalLength; // ?
    property LocalSpline: TCubicSpline read FLocalSpline write FLocalSpline; // ?
    property LocalTime: Single read FLocalTime write FLocalTime; // ?
    property Points: TList read FPoints write FPoints; // ?
    property PositionSpline: TCubicSpline read FPositionSpline write FPositionSpline; // ?
    property SmoothDuration: Single read FSmoothDuration write FSmoothDuration; // ?
    property SmoothLocalDuration: Single read FSmoothLocalDuration write FSmoothLocalDuration; // ?
    property Time: Single read FTime write FTime; // ?
  published
    property Name: string read FName write FName;
    property Owner: TXCameraTrackList read FOwner;
    property MovementMode: TXMovementMode read GetMovementMode write SetMovementMode;
    property CurrentTrackPointIndex: Integer read GetCurrentTrackPointIndex write SetCurrentTrackPointIndex;
    property CurrentTrackPoint: TXCameraTrackPoint read GetCurrentTrackPoint;
    property NextTrackPointIndex: Integer read GetNextTrackPointIndex;
    property NextTrackPoint: TXCameraTrackPoint read GetNextTrackPoint;
    property StartPointIndex: Integer read GetStartPointIndex;
    property FinishPointIndex: Integer read GetFinishPointIndex;
    property Smooth: Boolean read FSmooth write SetSmooth;
    property AccelerationFactor: Single read FAccelerationFactor write FAccelerationFactor;
    property SmoothMoveStepInterval: Integer read FSmoothMoveStepInterval write FSmoothMoveStepInterval;
    property SmoothMoveStep: Single read FSmoothMoveStep write FSmoothMoveStep;
    property SmoothLocalMoveStepInterval: Integer read FSmoothLocalMoveStepInterval write FSmoothLocalMoveStepInterval;
    property SmoothLocalMoveStep: Single read FSmoothLocalMoveStep write FSmoothLocalMoveStep;
    property SmoothStartPoint: Integer read GetSmoothStartPoint write FFirstIndex;
    property SmoothEndPoint: Integer read GetSmoothEndPoint write FLastIndex;
    property SmoothMoveTime: Single read GetSmoothMoveTime write SetSmoothMoveTime;
    property SmoothLocalMoveTime: Single read GetSmoothLocalMoveTime write SetSmoothLocalMoveTime;
    property Count: Integer read GetCount;
  end;

  { InstanceSize 72 }
  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  public
    FTracks: TList; // +30
    FCurrentTrackIndex: Integer; // +34
    FEnable: Boolean; // +38
    FCamera: TOSWCamera; // +3C
    FDateTimeManager: TXDateTimeManager; // +40
    FCadencer: TOSWCadencer; // +44
    procedure DoProgress(const ProgressTime: TProgressTimes); override; // @005B101C
    constructor Create; // @005B0D1C
    destructor Destroy; // @005B0D64
    procedure SetCamera(Value: TOSWCamera); // @005B0D98
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @005B0D9C
    procedure SetCurrentTrackIndex(Value: Integer); // @005B0DA0
    function GetCurrentTrackName: string; // @005B0DBC
    procedure SetCurrentTrackName(const Value: string); // @005B0DF4
    procedure SetEnable(Value: Boolean); // @005B0E10
    procedure SetCadencer(Value: TOSWCadencer); // @005B0E14
    function Add: TXCameraTrack; // @005B0E40
    procedure Delete(Index: Integer); // @005B0E64
    function Get(Index: Integer): TXCameraTrack; overload; // @005B0E98
    function Get(Name: string): TXCameraTrack; overload; // @005B0EC0
    function IndexOf(Name: string): Integer; overload; // @005B0F48
    function IndexOf(Track: TXCameraTrack): Integer; overload; // @005B0FD0
    procedure Clear; // @005B0FDC
    function Count: Integer; // @005B1014
    procedure LoadFromBinFile(const S: string); // @005B104C
    procedure LoadFromBinStream(Stream: TStream); // @005B109C
    procedure SaveToBinFile(const S: string); // @005B10F4
    procedure SaveToBinStream(Stream: TStream); // @005B1144
    property Tracks: TList read FTracks write FTracks; // ?
  published
    property Camera: TOSWCamera read FCamera write SetCamera;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
    property CurrentTrackIndex: Integer read FCurrentTrackIndex write SetCurrentTrackIndex;
    property CurrentTrackName: string read GetCurrentTrackName write SetCurrentTrackName;
    property Enable: Boolean read FEnable write SetEnable;
    property Cadencer: TOSWCadencer read FCadencer write SetCadencer;
  end;


implementation

uses
  OSWApplicationFileIO;


constructor TXCameraTrackPoint.Create(AOwner: TXCameraTrack); {@005AEECC}
begin
end;

procedure TXCameraTrackPoint.LoadFromBinStream(Stream: TStream); {@005AEF50}
begin
end;

procedure TXCameraTrackPoint.SaveToBinStream(Stream: TStream); {@005AF09C}
begin
end;

constructor TXCameraTrack.Create(P0: TXCameraTrackList); {@005AF1C4}
begin
end;

destructor TXCameraTrack.Destroy; {@005AF254}
begin
end;

function TXCameraTrack.GetCurrentTrackPointIndex: Integer; {@005AF29C}
begin
end;

function TXCameraTrack.GetNextTrackPointIndex: Integer; {@005AF2A0}
begin
end;

function TXCameraTrack.GetCurrentTrackPoint: TXCameraTrackPoint; {@005AF3A4}
begin
end;

function TXCameraTrack.GetNextTrackPoint: TXCameraTrackPoint;
begin
  Result := GetTrackPoint(GetNextTrackPointIndex);
end;

function TXCameraTrack.GetStartPointIndex: Integer; {@005AF3D4}
begin
end;

function TXCameraTrack.GetFinishPointIndex: Integer; {@005AF3EC}
begin
end;

procedure TXCameraTrack.SetCurrentTrackPointIndex(Value: Integer); {@005AF3FC}
begin
end;

function TXCameraTrack.GetMovementMode: TXMovementMode; {@005AF430}
begin
end;

procedure TXCameraTrack.SetMovementMode(Mode: TXMovementMode); {@005AF434}
begin
end;

procedure TXCameraTrack.SetSmooth(Value: Boolean); {@005AF44C}
begin
end;

function TXCameraTrack.GetCount: Integer; {@005AF464}
begin
end;

procedure TXCameraTrack.RefreshSplines; {@005AF474}
begin
end;

procedure TXCameraTrack.RefreshMoveParameters; {@005AF5E0}
begin
end;

function TXCameraTrack.GetSmoothStartPoint: Integer; {@005AFB40}
begin
end;

function TXCameraTrack.GetSmoothEndPoint: Integer; {@005AFB50}
begin
end;

procedure TXCameraTrack.SetSmoothMoveTime(Time: Single); {@005AFB80}
begin
end;

function TXCameraTrack.GetSmoothMoveTime: Single; {@005AFBE8}
begin
end;

procedure TXCameraTrack.SetSmoothLocalMoveTime(Time: Single); {@005AFC44}
begin
end;

function TXCameraTrack.GetSmoothLocalMoveTime: Single; {@005AFCAC}
begin
end;

function TXCameraTrack.GetPosition(Value: Single): TAffineVector; {@005AFD08}
begin
end;

function TXCameraTrack.GetLocalPosition(Value: Single): TAffineVector; {@005AFDAC}
begin
end;

procedure TXCameraTrack.DoMove(const DeltaTime: Double); {@005AFE50}
begin
end;

procedure TXCameraTrack.DoLocalMove(const DeltaTime: Double); {@005B0224}
begin
end;

procedure TXCameraTrack.Move(const DeltaTime: Double); {@005B05C4}
begin
end;

procedure TXCameraTrack.JumpCameraToTrackPoint(Index: Integer);
var
  Point: TXCameraTrackPoint;
begin
  if (FOwner <> nil) and (FOwner.FCamera <> nil) then
  begin
    Point := GetTrackPoint(Index);
    if Point <> nil then
    begin
      if FOwner.FCamera.TargetObject <> nil then
        FOwner.FCamera.TargetObject.Position.AsAffineVector := Point.FTarget.AsAffineVector;
      FOwner.FCamera.Position.AsAffineVector := Point.FEye.AsAffineVector;
    end;
  end;
end;

function TXCameraTrack.Add: TXCameraTrackPoint; {@005B09A4}
begin
end;

function TXCameraTrack.GetTrackPoint(Index: Integer): TXCameraTrackPoint; {@005B09C8}
begin
end;

procedure TXCameraTrack.Delete(Index: Integer); {@005B09F0}
begin
end;

procedure TXCameraTrack.Clear; {@005B0A24}
begin
end;

function TXCameraTrack.Insert(Index: Integer): TXCameraTrackPoint; {@005B0A5C}
begin
end;

procedure TXCameraTrack.LoadFromBinStream(Stream: TStream); {@005B0A98}
begin
end;

procedure TXCameraTrack.SaveToBinStream(Stream: TStream); {@005B0BF8}
begin
end;

constructor TXCameraTrackList.Create; {@005B0D1C}
begin
end;

destructor TXCameraTrackList.Destroy; {@005B0D64}
begin
end;

procedure TXCameraTrackList.SetCamera(Value: TOSWCamera); {@005B0D98}
begin
end;

procedure TXCameraTrackList.SetDateTimeManager(Value: TXDateTimeManager); {@005B0D9C}
begin
end;

procedure TXCameraTrackList.SetCurrentTrackIndex(Value: Integer); {@005B0DA0}
begin
end;

function TXCameraTrackList.GetCurrentTrackName: string; {@005B0DBC}
begin
end;

procedure TXCameraTrackList.SetCurrentTrackName(const Value: string); {@005B0DF4}
begin
end;

procedure TXCameraTrackList.SetEnable(Value: Boolean); {@005B0E10}
begin
end;

procedure TXCameraTrackList.SetCadencer(Value: TOSWCadencer); {@005B0E14}
begin
end;

function TXCameraTrackList.Add: TXCameraTrack; {@005B0E40}
begin
end;

procedure TXCameraTrackList.Delete(Index: Integer); {@005B0E64}
begin
end;

function TXCameraTrackList.Get(Index: Integer): TXCameraTrack; {@005B0E98}
begin
end;

function TXCameraTrackList.Get(Name: string): TXCameraTrack; {@005B0EC0}
begin
end;

function TXCameraTrackList.IndexOf(Name: string): Integer; {@005B0F48}
begin
end;

function TXCameraTrackList.IndexOf(Track: TXCameraTrack): Integer; {@005B0FD0}
begin
end;

procedure TXCameraTrackList.Clear; {@005B0FDC}
begin
end;

function TXCameraTrackList.Count: Integer; {@005B1014}
begin
end;

procedure TXCameraTrackList.DoProgress(const ProgressTime: TProgressTimes); {@005B101C}
begin
end;

procedure TXCameraTrackList.LoadFromBinFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmOpenRead or fmShareDenyWrite);
  try
    LoadFromBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCameraTrackList.LoadFromBinStream(Stream: TStream); {@005B109C}
begin
end;

procedure TXCameraTrackList.SaveToBinFile(const S: string);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(S, fmCreate);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXCameraTrackList.SaveToBinStream(Stream: TStream); {@005B1144}
begin
end;

end.
