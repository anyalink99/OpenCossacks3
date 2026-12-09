unit XCameraTrack;

{ Source revision of GB00598138 (game-template-bodies-117-20261123): the track's move preparation 0x598138 as
  TXCameraTrack.PrepareMove in the real unit XCameraTrack (IDR unit name; the unit's TypeInfo records 0x597764..
  0x5977DC and 0x597928 name it). The unit's types in their native order: the track point TXCameraTrackPoint (VMT
  0x59774C, size 0x28, parent TObject), the track TXCameraTrack (VMT 0x59784C, size 0xC0, parent TObject; InitTable
  0x59784C: string at 4, `.3`..`.6` at 40..4C) and the track list TXCameraTrackList (VMT 0x5978D8, size 0x48, parent
  TOSWUpdateAbleComponent; TypeInfo 0x597928). Delphi 7 numbers a unit's anonymous types in declaration order, every
  class declaration takes one number before its fields (a forward declaration takes none): TXCameraTrackPoint `.1`,
  TXCameraTrack `.2`, then the track's four `array of Single` fields `.3` (0x597764), `.4` (0x59778C), `.5`
  (0x5977B4) and `.6` (0x5977DC), each declared on its own (fields sharing one declaration would share one type).

  Layout of TXCameraTrackPoint (the constructor 0x597A3C, round 19, and the stream reader/writer 0x597AC0/0x597C0C,
  pascal-fast-track-101): FOwner 4 (the constructor's argument; the track's point factory 0x599494 passes the
  track), the five byte fields 8..C (the constructor sets 3, 1, 0, 0, 0; the stream routines read and write one byte
  each; the updates 0x5989A8/0x598D7C test 9/A for 1 and branch on B/C, PrepareMove tests 8 for 3), FPosition 10 and
  FTarget 14 (TOSWCoordinates created by the constructor), the move time 18 (Integer, milliseconds: PrepareMove
  divides it by 1000) and speed 1C (Single), the local move time 20 and speed 24.
  Layout of TXCameraTrack (the constructor 0x597D34, round 19, the destructor 0x597DC4, the setters 0x597F8C/
  0x597FA4, the spline builder 0x597FCC, the step setters 0x5986D8/0x59879C, the updates 0x5989A8/0x598D7C/
  0x59911C, fast-track-101's GetCount/SetCurrentIndex/GetFirstIndex/GetLastIndex and PrepareMove): FName 4 (string,
  'defname'), FOwner 8 (the constructor's track list), FPoints C (TList), FMode 10 (Byte; its setter rebuilds,
  0x59911C branches on it), the position and local splines 14/18 (TCubicSpline, built by 0x597FCC from the points'
  FPosition and FTarget), FCurrentIndex 1C, FSmooth 20 (Boolean; its setter rebuilds, the constructor sets it), the
  smooth move step interval/step 24/28 and local ones 2C/30, FFirstIndex/FLastIndex 34/38, FAccelerationFactor 3C, the
  segment lengths and shares 40..4C (`.3`..`.6`), the path lengths 50/54, the distances 58/5C, the smooth durations
  60/64, the times 68/6C (Single each: the updates compute them in floating point), the start and end positions
  70..94 (TAffineVector), the direct durations A0/A8 and times B0/B8 (Double). The step and acceleration names are
  those of the camera module's script API (pascal-camera-track-smoothing-20261116); the other names of fields
  without RTTI are invented (they do not reach the image).
  Layout of TXCameraTrackList (published properties of TypeInfo 0x597928: CurrentTrackIndex 34, Enable 38, Camera
  3C, DateTimeManager 40, Cadencer 44; the constructor 0x59980C creates the track list 30, a TList, and the destructor
  0x599854 frees it). Source revision v2 (FREE20, wave 14; COORDINATOR 2026-12-08): the published section of
  TypeInfo 0x597928 in its native order (Camera, DateTimeManager, CurrentTrackIndex, CurrentTrackName, Enable,
  Cadencer); the accessors are boundaries of the installed bodies (dep_<VA>, IDR XCameraTrack.TXCameraTrackList:
  SetCamera 0x599888, SetDateTimeManager 0x59988C, SetCurrentTrackIndex 0x599890, GetCurrentTrackName 0x5998AC,
  SetCurrentTrackName 0x5998E4, SetEnable 0x599900, SetCadencer 0x599904); the date-time manager and the cadencer
  have their real classes, declared as type stubs (owner decision Q-META6-1 A) in their native units XDateTimeManager
  (the unit of the detached TypeInfo 0x872AE0) and OSWCadencer (TypeInfo 0x50A294). The other methods are outside
  this description.

  Boundaries (placeholders bound to the native bodies, owner decision V1; targets.json): the track's current point
  0x597F14, GetCount 0x597FBC, GetFirstIndex 0x598698 and GetLastIndex 0x5986A8; the companions' spline
  SplineAffineVector 0x4AFA90 (OSWSpline), GetAsAffineVector 0x890D28 (OSWMisc), VectorDistance 0x4A3910 and
  SetVector 0x4A22F4 (OSWGeometry). }

interface

uses
  Classes, OSWVectorTypes, OSWMisc, OSWScene, OSWSpline, OSWGeometry, OSWCadencer, XDateTimeManager;

type
  TXCameraTrack = class;
  TXCameraTrackList = class;

  TXCameraTrackPoint = class(TObject)
  private
    FOwner: TXCameraTrack;                   { 04 }
    FKind: Byte;                             { 08 }
    FMoveFlag: Byte;                         { 09 }
    FLocalMoveFlag: Byte;                    { 0A }
    FMoveMode: Byte;                         { 0B }
    FLocalMoveMode: Byte;                    { 0C }
    FPosition: TOSWCoordinates;              { 10 }
    FTarget: TOSWCoordinates;                { 14 }
    FMoveTime: Integer;                      { 18 }
    FMoveSpeed: Single;                      { 1C }
    FLocalMoveTime: Integer;                 { 20 }
    FLocalMoveSpeed: Single;                 { 24 }
  end;

  TXCameraTrack = class(TObject)
  private
    FName: string;                           { 04 }
    FOwner: TXCameraTrackList;               { 08 }
    FPoints: TList;                          { 0C }
    FMode: Byte;                             { 10 }
    FPositionSpline: TCubicSpline;           { 14 }
    FLocalSpline: TCubicSpline;              { 18 }
    FCurrentIndex: Integer;                  { 1C }
    FSmooth: Boolean;                        { 20 }
    FSmoothMoveStepInterval: Integer;        { 24 }
    FSmoothMoveStep: Single;                 { 28 }
    FSmoothLocalMoveStepInterval: Integer;   { 2C }
    FSmoothLocalMoveStep: Single;            { 30 }
    FFirstIndex: Integer;                    { 34 }
    FLastIndex: Integer;                     { 38 }
    FAccelerationFactor: Single;             { 3C }
    FSegmentLengths: array of Single;        { 40 }
    FLocalSegmentLengths: array of Single;   { 44 }
    FSegmentShares: array of Single;         { 48 }
    FLocalSegmentShares: array of Single;    { 4C }
    FLength: Single;                         { 50 }
    FLocalLength: Single;                    { 54 }
    FDistance: Single;                       { 58 }
    FLocalDistance: Single;                  { 5C }
    FSmoothDuration: Single;                 { 60 }
    FSmoothLocalDuration: Single;            { 64 }
    FTime: Single;                           { 68 }
    FLocalTime: Single;                      { 6C }
    FStartPosition: TAffineVector;           { 70 }
    FStartLocalPosition: TAffineVector;      { 7C }
    FEndPosition: TAffineVector;             { 88 }
    FEndLocalPosition: TAffineVector;        { 94 }
    FDirectDuration: Double;                 { A0 }
    FDirectLocalDuration: Double;            { A8 }
    FDirectTime: Double;                     { B0 }
    FDirectLocalTime: Double;                { B8 }
  public
    function dep_00597FBC: Integer;              { GetCount }
    function dep_005986A8: Integer;              { GetLastIndex }
    function dep_00598698: Integer;              { GetFirstIndex }
    function dep_00597F14: TXCameraTrackPoint;   { the current point }
    procedure PrepareMove;
  end;

  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  private
    FTracks: TList;                          { 30 }
    FCurrentTrackIndex: Integer;             { 34 }
    FEnable: Boolean;                        { 38 }
    FCamera: TOSWCamera;                     { 3C }
    FDateTimeManager: TXDateTimeManager;     { 40 }
    FCadencer: TOSWCadencer;                 { 44 }
    procedure dep_00599888(Value: TOSWCamera);           { SetCamera }
    procedure dep_0059988C(Value: TXDateTimeManager);    { SetDateTimeManager }
    procedure dep_00599890(Value: Integer);              { SetCurrentTrackIndex }
    function dep_005998AC: String;                       { GetCurrentTrackName }
    procedure dep_005998E4(Value: String);               { SetCurrentTrackName }
    procedure dep_00599900(Value: Boolean);              { SetEnable }
    procedure dep_00599904(Value: TOSWCadencer);         { SetCadencer }
  published
    property Camera: TOSWCamera read FCamera write dep_00599888;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write dep_0059988C;
    property CurrentTrackIndex: Integer read FCurrentTrackIndex write dep_00599890;
    property CurrentTrackName: String read dep_005998AC write dep_005998E4;
    property Enable: Boolean read FEnable write dep_00599900;
    property Cadencer: TOSWCadencer read FCadencer write dep_00599904;
  end;

implementation

function TXCameraTrack.dep_00597FBC: Integer; begin Result := 0; end;
function TXCameraTrack.dep_005986A8: Integer; begin Result := 0; end;
function TXCameraTrack.dep_00598698: Integer; begin Result := 0; end;
function TXCameraTrack.dep_00597F14: TXCameraTrackPoint; begin Result := nil; end;

procedure TXCameraTrackList.dep_00599888(Value: TOSWCamera); begin end;
procedure TXCameraTrackList.dep_0059988C(Value: TXDateTimeManager); begin end;
procedure TXCameraTrackList.dep_00599890(Value: Integer); begin end;
function TXCameraTrackList.dep_005998AC: String; begin Result := ''; end;
procedure TXCameraTrackList.dep_005998E4(Value: String); begin end;
procedure TXCameraTrackList.dep_00599900(Value: Boolean); begin end;
procedure TXCameraTrackList.dep_00599904(Value: TOSWCadencer); begin end;

{ Smooth tracks: the lengths of the position and local spline segments (16 chords each), their shares of the
  path between the first and last point, the path lengths and the durations of the smooth move; direct tracks: the
  start positions (the camera's target object and the camera), the current point's positions and the durations of
  the direct move. }
procedure TXCameraTrack.PrepareMove;
var
  I, J: Integer;
  Point: TXCameraTrackPoint;
  Camera: TOSWCamera;
begin
  if FSmooth then
  begin
    if dep_00597FBC > 0 then
    begin
      SetLength(FSegmentLengths, dep_00597FBC - 1);
      SetLength(FLocalSegmentLengths, dep_00597FBC - 1);
    end;
    if dep_005986A8 - dep_00598698 > 0 then
    begin
      SetLength(FSegmentShares, dep_005986A8 - dep_00598698);
      SetLength(FLocalSegmentShares, dep_005986A8 - dep_00598698);
    end;
    for I := 0 to dep_00597FBC - 2 do
    begin
      FSegmentLengths[I] := 0;
      for J := 0 to 15 do
        FSegmentLengths[I] := FSegmentLengths[I] + dep_004A3910(FPositionSpline.dep_004AFA90(I + J / 16),
          FPositionSpline.dep_004AFA90(I + (J + 1) / 16));
    end;
    FLength := 0;
    for I := dep_00598698 to dep_005986A8 - 1 do
      FLength := FLength + FSegmentLengths[I];
    if FLength <> 0 then
    begin
      for I := dep_00598698 to dep_005986A8 - 1 do
        FSegmentShares[I - dep_00598698] := FSegmentLengths[I] / FLength;
    end
    else
      for I := 0 to dep_005986A8 - dep_00598698 - 1 do
        FSegmentShares[I] := 0;
    for I := 0 to dep_00597FBC - 2 do
    begin
      FLocalSegmentLengths[I] := 0;
      for J := 0 to 15 do
        FLocalSegmentLengths[I] := FLocalSegmentLengths[I] + dep_004A3910(FLocalSpline.dep_004AFA90(I + J / 16),
          FLocalSpline.dep_004AFA90(I + (J + 1) / 16));
    end;
    FLocalLength := 0;
    for I := dep_00598698 to dep_005986A8 - 1 do
      FLocalLength := FLocalLength + FLocalSegmentLengths[I];
    if FLocalLength <> 0 then
    begin
      for I := dep_00598698 to dep_005986A8 - 1 do
        FLocalSegmentShares[I - dep_00598698] := FLocalSegmentLengths[I] / FLocalLength;
    end
    else
      for I := 0 to dep_005986A8 - dep_00598698 - 1 do
        FLocalSegmentShares[I] := 0;
    FSmoothDuration := (2 * FAccelerationFactor + 1) * FLength /
      (FSmoothMoveStep / (FSmoothMoveStepInterval / 1000));
    FSmoothLocalDuration := (2 * FAccelerationFactor + 1) * FLocalLength /
      (FSmoothLocalMoveStep / (FSmoothLocalMoveStepInterval / 1000));
    FDistance := 0;
    FLocalDistance := 0;
    FTime := 0;
    FLocalTime := 0;
  end
  else
  begin
    FDirectDuration := 0;
    FDirectLocalDuration := 0;
    FDirectTime := 0;
    FDirectLocalTime := 0;
    dep_004A22F4(FStartPosition, 0, 0, 0);
    dep_004A22F4(FStartLocalPosition, 0, 0, 0);
    dep_004A22F4(FEndPosition, 0, 0, 0);
    dep_004A22F4(FEndLocalPosition, 0, 0, 0);
    if FOwner <> nil then
    begin
      Camera := FOwner.FCamera;
      if Camera <> nil then
      begin
        FStartPosition := Camera.TargetObject.Position.dep_00890D28;
        FStartLocalPosition := FOwner.FCamera.Position.dep_00890D28;
      end;
    end;
    Point := dep_00597F14;
    if Point <> nil then
    begin
      FEndPosition := Point.FPosition.dep_00890D28;
      FEndLocalPosition := Point.FTarget.dep_00890D28;
      FDirectDuration := dep_004A3910(FStartPosition, FEndPosition) * (Point.FMoveTime / 1000) / Point.FMoveSpeed;
      if (Point.FKind = 3) and (FDirectDuration > 0) then
        FDirectLocalDuration := FDirectDuration
      else
        FDirectLocalDuration := dep_004A3910(FStartLocalPosition, FEndLocalPosition) *
          (Point.FLocalMoveTime / 1000) / Point.FLocalMoveSpeed;
    end;
  end;
end;

end.
