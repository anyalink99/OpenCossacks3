unit XCameraTrack;
{$I oc3.inc}

{ Camera tracks (native unit XCameraTrack, 0x597A3C..0x599C2B). Every routine was checked against the
  disassembly of the game executable; the bodies of this repository's decomp/ recovery were used as hints only.
  Layouts: TXCameraTrackPoint 0x28, TXCameraTrack 0xC0 (instance sizes of the native VMTs 0x59774C/0x59784C),
  TXCameraTrackList fields from port/decl. Streamed data (map files) keep the original order and sizes. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWGeometry, OSWMisc, OSWSpline, OSWScene, OSWCadencer, XDateTimeManager;

type
  TXCameraTrack = class;
  TXCameraTrackList = class;

  TXCameraSingleArray = array of Single;

  { 0x28 bytes }
  TXCameraTrackPoint = class(TObject)
  public
    FOwner: TXCameraTrack;                       { 04 }
    FKind: Byte;                                 { 08 0..3: which of target/eye move first (default 3) }
    FMoveSpline: Byte;                           { 09 target follows the spline (1) }
    FLocalMoveSpline: Byte;                      { 0A eye follows the spline (1) }
    FMoveInterpolation: Byte;                    { 0B 1 cosine, 2 square, 3 square root }
    FLocalMoveInterpolation: Byte;               { 0C }
    FTarget: TOSWCoordinates;                    { 10 }
    FEye: TOSWCoordinates;                       { 14 }
    FMoveTime: Integer;                          { 18 }
    FMoveSpeed: Single;                          { 1C }
    FLocalMoveTime: Integer;                     { 20 }
    FLocalMoveSpeed: Single;                     { 24 }
    constructor Create(AOwner: TXCameraTrack);                                  { 0x597A3C }
    procedure Sub_00597AC0(Stream: TStream);                                    { load }
    procedure Sub_00597C0C(Stream: TStream);                                    { save }
  end;

  { 0xC0 bytes }
  TXCameraTrack = class(TObject)
  public
    FName: AnsiString;                           { 04 }
    FOwner: TXCameraTrackList;                   { 08 }
    FPoints: TList;                              { 0C }
    FMovementMode: Byte;                         { 10 0 stop, 1 once, 2 loop, 3 forward, 4 backward }
    FPositionSpline: TCubicSpline;               { 14 targets }
    FLocalSpline: TCubicSpline;                  { 18 eyes }
    FCurrentIndex: Integer;                      { 1C }
    FSmooth: Boolean;                            { 20 }
    FSmoothMoveStepInterval: Integer;            { 24 }
    FSmoothMoveStep: Single;                     { 28 }
    FSmoothLocalMoveStepInterval: Integer;       { 2C }
    FSmoothLocalMoveStep: Single;                { 30 }
    FFirstIndex: Integer;                        { 34 }
    FLastIndex: Integer;                         { 38 }
    FAccelerationFactor: Single;                 { 3C }
    FSegmentLengths: TXCameraSingleArray;        { 40 }
    FLocalSegmentLengths: TXCameraSingleArray;   { 44 }
    FSegmentShares: TXCameraSingleArray;         { 48 }
    FLocalSegmentShares: TXCameraSingleArray;    { 4C }
    FLength: Single;                             { 50 }
    FLocalLength: Single;                        { 54 }
    FDistance: Single;                           { 58 }
    FLocalDistance: Single;                      { 5C }
    FSmoothDuration: Single;                     { 60 }
    FSmoothLocalDuration: Single;                { 64 }
    FTime: Single;                               { 68 }
    FLocalTime: Single;                          { 6C }
    FStartPosition: TAffineVector;               { 70 }
    FStartLocalPosition: TAffineVector;          { 7C }
    FEndPosition: TAffineVector;                 { 88 }
    FEndLocalPosition: TAffineVector;            { 94 }
    FDirectDuration: Double;                     { A0 }
    FDirectLocalDuration: Double;                { A8 }
    FDirectTime: Double;                         { B0 }
    FDirectLocalTime: Double;                    { B8 }
    constructor Create(AOwner: TXCameraTrackList);                              { 0x597D34 }
    destructor Destroy; override;                                               { 0x597DC4 }
    function Sub_00597E0C: Integer;                                             { current index }
    function Sub_00597E10: Integer;                                             { next index }
    function Sub_00597F14: TXCameraTrackPoint;                                  { current point }
    function Sub_00597F2C: Integer;                                             { first point index }
    function Sub_00597F44: Integer;                                             { last point index }
    procedure Sub_00597F54(Value: Integer);                                     { set current index }
    function Sub_00597F88: Byte;                                                { movement mode }
    procedure Sub_00597F8C(Mode: Byte);                                         { set movement mode }
    procedure Sub_00597FA4(Value: Boolean);                                     { set smooth }
    function Sub_00597FBC: Integer;                                             { point count }
    procedure Sub_00597FCC;                                                     { rebuild splines }
    procedure Sub_00598138;                                                     { prepare move }
    function Sub_00598698: Integer;                                             { first index }
    function Sub_005986A8: Integer;                                             { last index }
    procedure Sub_005986D8(Time: Single);                                       { set smooth move time }
    function Sub_00598740: Single;                                              { smooth move time }
    procedure Sub_0059879C(Time: Single);                                       { set smooth local move time }
    function Sub_00598804: Single;                                              { smooth local move time }
    function Sub_00598860(T: Single): TAffineVector;                            { target at share T }
    function Sub_00598904(T: Single): TAffineVector;                            { eye at share T }
    procedure Sub_005989A8(const DeltaTime: Double);                            { move target }
    procedure Sub_00598D7C(const DeltaTime: Double);                            { move eye }
    procedure Sub_0059911C(const DeltaTime: Double);                            { progress }
    function Sub_00599494: TXCameraTrackPoint;                                  { add point }
    function Sub_005994B8(Index: Integer): TXCameraTrackPoint;                  { point by index }
    procedure Sub_005994E0(Index: Integer);                                     { delete point }
    procedure Sub_00599514;                                                     { clear points }
    function Sub_0059954C(Index: Integer): TXCameraTrackPoint;                  { insert point }
    procedure Sub_00599588(Stream: TStream);                                    { load }
    procedure Sub_005996E8(Stream: TStream);                                    { save }
  end;

  TXCameraTrackList = class(TOSWUpdateAbleComponent)
  private
    FTracks: TList;                              { 30 }
    FCurrentTrackIndex: Integer;                 { 34 }
    FEnable: Boolean;                            { 38 }
    FCamera: TOSWCamera;                         { 3C }
    FDateTimeManager: TXDateTimeManager;         { 40 }
    FCadencer: TOSWCadencer;                     { 44 }
    procedure Sub_00599888(Value: TOSWCamera);
    procedure Sub_0059988C(Value: TXDateTimeManager);
    procedure Sub_00599890(Value: Integer);
    function Sub_005998AC: String;
    procedure Sub_005998E4(Value: String);
    procedure Sub_00599900(Value: Boolean);
    procedure Sub_00599904(Value: TOSWCadencer);
  public
    constructor Create; reintroduce;                                            { 0x59980C }
    destructor Destroy; override;                                               { 0x599854 }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;       { 0x599B0C }
    { typed-loosely setters used by XMap }
    procedure SetCamera(Value: TObject);
    procedure SetDateTimeManager(Value: TObject);
    procedure SetEnable(Value: Boolean);
    procedure SetCadencer(Value: TObject);
    function Sub_00599930: TXCameraTrack;                                       { add track }
    procedure Sub_00599954(Index: Integer);                                     { delete track }
    function Sub_00599988(Index: Integer): TXCameraTrack;                       { track by index }
    function Sub_005999B0(const Name: AnsiString): TXCameraTrack;               { track by name }
    function Sub_00599A38(const Name: AnsiString): Integer;                     { index by name }
    function Sub_00599AC0(Track: TXCameraTrack): Integer;                       { index of }
    procedure Sub_00599ACC;                                                     { clear }
    function Sub_00599B04: Integer;                                             { count }
    procedure Sub_00599B3C(Stream: TStream);                                    { load }
    procedure Sub_00599B94(Stream: TStream);                                    { save }
  published
    property Camera: TOSWCamera read FCamera write Sub_00599888;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write Sub_0059988C;
    property CurrentTrackIndex: Integer read FCurrentTrackIndex write Sub_00599890;
    property CurrentTrackName: String read Sub_005998AC write Sub_005998E4;
    property Enable: Boolean read FEnable write Sub_00599900;
    property Cadencer: TOSWCadencer read FCadencer write Sub_00599904;
  end;

implementation

uses
  ValueReader;

{ TXCameraTrackPoint }

constructor TXCameraTrackPoint.Create(AOwner: TXCameraTrack);
begin
  FOwner := AOwner;
  FKind := 3;
  FMoveSpline := 1;
  FLocalMoveSpline := 0;
  FMoveInterpolation := 0;
  FLocalMoveInterpolation := 0;
  FTarget := TOSWCoordinates.Create(nil);
  FEye := TOSWCoordinates.Create(nil);
  FMoveTime := 100;
  FMoveSpeed := 1.0;
  FLocalMoveTime := 100;
  FLocalMoveSpeed := 1.0;
end;

procedure TXCameraTrackPoint.Sub_00597AC0(Stream: TStream);
var
  Value: Single;
begin
  if Stream <> nil then
  begin
    Stream.Read(FKind, 1);
    Stream.Read(FMoveSpline, 1);
    Stream.Read(FLocalMoveSpline, 1);
    Stream.Read(FMoveInterpolation, 1);
    Stream.Read(FLocalMoveInterpolation, 1);
    Stream.Read(Value, 4); FTarget.Sub_00890D34(0, Value);
    Stream.Read(Value, 4); FTarget.Sub_00890D34(1, Value);
    Stream.Read(Value, 4); FTarget.Sub_00890D34(2, Value);
    Stream.Read(Value, 4); FEye.Sub_00890D34(0, Value);
    Stream.Read(Value, 4); FEye.Sub_00890D34(1, Value);
    Stream.Read(Value, 4); FEye.Sub_00890D34(2, Value);
    Stream.Read(FMoveTime, 4);
    Stream.Read(FMoveSpeed, 4);
    Stream.Read(FLocalMoveTime, 4);
    Stream.Read(FLocalMoveSpeed, 4);
  end;
end;

procedure TXCameraTrackPoint.Sub_00597C0C(Stream: TStream);
var
  Value: Single;
begin
  if Stream <> nil then
  begin
    Stream.Write(FKind, 1);
    Stream.Write(FMoveSpline, 1);
    Stream.Write(FLocalMoveSpline, 1);
    Stream.Write(FMoveInterpolation, 1);
    Stream.Write(FLocalMoveInterpolation, 1);
    Value := FTarget.FCoords[0]; Stream.Write(Value, 4);
    Value := FTarget.FCoords[1]; Stream.Write(Value, 4);
    Value := FTarget.FCoords[2]; Stream.Write(Value, 4);
    Value := FEye.FCoords[0]; Stream.Write(Value, 4);
    Value := FEye.FCoords[1]; Stream.Write(Value, 4);
    Value := FEye.FCoords[2]; Stream.Write(Value, 4);
    Stream.Write(FMoveTime, 4);
    Stream.Write(FMoveSpeed, 4);
    Stream.Write(FLocalMoveTime, 4);
    Stream.Write(FLocalMoveSpeed, 4);
  end;
end;

{ TXCameraTrack }

constructor TXCameraTrack.Create(AOwner: TXCameraTrackList);
begin
  FOwner := AOwner;
  FPoints := TList.Create;
  FSmoothMoveStep := 1.0;
  FSmoothMoveStepInterval := 100;
  FSmoothLocalMoveStep := 1.0;
  FSmoothLocalMoveStepInterval := 100;
  FAccelerationFactor := 0.3;                    // $3E99999A
  Sub_00597F54(0);
  Sub_00597FA4(True);
  FName := 'defname';
end;

destructor TXCameraTrack.Destroy;
begin
  Sub_00599514;
  FPoints.Destroy;
  FPositionSpline.Free;
  FLocalSpline.Free;
  inherited Destroy;
end;

function TXCameraTrack.Sub_00597E0C: Integer;
begin
  Result := FCurrentIndex;
end;

function TXCameraTrack.Sub_00597E10: Integer;
var
  R: Integer;
begin
  if (Sub_00597E0C >= 0) and (Sub_00597E0C < Sub_00597FBC) then
  begin
    R := 0;
    case Sub_00597F88 of
      0, 1:
        begin
          R := Sub_00597E0C + 1;
          if R >= Sub_00597FBC then
            R := Sub_00597F44;
        end;
      2:
        begin
          R := Sub_00597E0C + 1;
          if R > Sub_00597F44 then
            R := Sub_00597F2C;
        end;
      3:
        begin
          R := Sub_00597E0C + 1;
          if R > Sub_00597F44 then
            R := Sub_00597F44 - 1;
          if R < Sub_00597F2C then
            R := Sub_00597F2C;
        end;
      4:
        begin
          R := Sub_00597E0C - 1;
          if R < Sub_00597F2C then
            R := Sub_00597F2C + 1;
          if R > Sub_00597F44 then
            R := Sub_00597F44;
        end;
    else
      // PORT: other modes return the uninitialised register (ESI) in the original
      R := 0;
    end;
  end
  else
    R := 0;
  Result := R;
end;

function TXCameraTrack.Sub_00597F14: TXCameraTrackPoint;
begin
  Result := Sub_005994B8(Sub_00597E0C);
end;

function TXCameraTrack.Sub_00597F2C: Integer;
begin
  if Sub_00597FBC > 0 then
    Result := 0
  else
    Result := -1;
end;

function TXCameraTrack.Sub_00597F44: Integer;
begin
  Result := Sub_00597FBC - 1;
end;

procedure TXCameraTrack.Sub_00597F54(Value: Integer);
begin
  if Value >= 0 then
  begin
    if Value >= Sub_00597FBC then
      FCurrentIndex := Sub_00597FBC - 1
    else
      FCurrentIndex := Value;
  end
  else
    FCurrentIndex := -1;
end;

function TXCameraTrack.Sub_00597F88: Byte;
begin
  Result := FMovementMode;
end;

procedure TXCameraTrack.Sub_00597F8C(Mode: Byte);
begin
  FMovementMode := Mode;
  Sub_00597FCC;
  Sub_00598138;
end;

procedure TXCameraTrack.Sub_00597FA4(Value: Boolean);
begin
  FSmooth := Value;
  Sub_00597FCC;
  Sub_00598138;
end;

function TXCameraTrack.Sub_00597FBC: Integer;
begin
  if FPoints <> nil then
    Result := FPoints.Count
  else
    Result := 0;
end;

procedure TXCameraTrack.Sub_00597FCC;
var
  X, Y, Z: PSplineFloatArray;
  I: Integer;
begin
  if Sub_00597FBC - 1 > 0 then
  begin
    FPositionSpline.Free;
    FLocalSpline.Free;
    GetMem(X, Sub_00597FBC * 4);
    GetMem(Y, Sub_00597FBC * 4);
    GetMem(Z, Sub_00597FBC * 4);
    for I := 0 to Sub_00597FBC - 1 do
    begin
      X^[I] := Sub_005994B8(I).FTarget.FCoords[0];
      Y^[I] := Sub_005994B8(I).FTarget.FCoords[1];
      Z^[I] := Sub_005994B8(I).FTarget.FCoords[2];
    end;
    FPositionSpline := TCubicSpline.Create(X, Y, Z, nil, Sub_00597FBC);
    for I := 0 to Sub_00597FBC - 1 do
    begin
      X^[I] := Sub_005994B8(I).FEye.FCoords[0];
      Y^[I] := Sub_005994B8(I).FEye.FCoords[1];
      Z^[I] := Sub_005994B8(I).FEye.FCoords[2];
    end;
    FLocalSpline := TCubicSpline.Create(X, Y, Z, nil, Sub_00597FBC);
    FreeMem(X);
    FreeMem(Y);
    FreeMem(Z);
  end;
end;

procedure TXCameraTrack.Sub_00598138;
var
  I, J, N: Integer;
  A, B: TAffineVector;
  Point: TXCameraTrackPoint;
  Camera: TOSWCamera;
begin
  if FSmooth then
  begin
    if Sub_00597FBC > 0 then
    begin
      SetLength(FSegmentLengths, Sub_00597FBC - 1);
      SetLength(FLocalSegmentLengths, Sub_00597FBC - 1);
    end;
    if Sub_005986A8 - Sub_00598698 > 0 then
    begin
      SetLength(FSegmentShares, Sub_005986A8 - Sub_00598698);
      SetLength(FLocalSegmentShares, Sub_005986A8 - Sub_00598698);
    end;
    { target spline }
    N := Sub_00597FBC - 2;
    for I := 0 to N do
    begin
      FSegmentLengths[I] := 0;
      for J := 0 to 15 do
      begin
        FPositionSpline.Sub_004AFA90(I + (J + 1) / 16, A);
        FPositionSpline.Sub_004AFA90(I + J / 16, B);
        FSegmentLengths[I] := Sub_004A3910(B, A) + FSegmentLengths[I];
      end;
    end;
    FLength := 0;
    for I := Sub_00598698 to Sub_005986A8 - 1 do
      FLength := FLength + FSegmentLengths[I];
    if FLength <> 0 then
    begin
      for I := Sub_00598698 to Sub_005986A8 - 1 do
        FSegmentShares[I - Sub_00598698] := FSegmentLengths[I] / FLength;
    end
    else
    begin
      N := Sub_005986A8 - Sub_00598698 - 1;
      for I := 0 to N do
        FSegmentShares[I] := 0;
    end;
    { eye spline }
    N := Sub_00597FBC - 2;
    for I := 0 to N do
    begin
      FLocalSegmentLengths[I] := 0;
      for J := 0 to 15 do
      begin
        FLocalSpline.Sub_004AFA90(I + (J + 1) / 16, A);
        FLocalSpline.Sub_004AFA90(I + J / 16, B);
        FLocalSegmentLengths[I] := Sub_004A3910(B, A) + FLocalSegmentLengths[I];
      end;
    end;
    FLocalLength := 0;
    for I := Sub_00598698 to Sub_005986A8 - 1 do
      FLocalLength := FLocalLength + FLocalSegmentLengths[I];
    if FLocalLength <> 0 then
    begin
      for I := Sub_00598698 to Sub_005986A8 - 1 do
        FLocalSegmentShares[I - Sub_00598698] := FLocalSegmentLengths[I] / FLocalLength;
    end
    else
    begin
      N := Sub_005986A8 - Sub_00598698 - 1;
      for I := 0 to N do
        FLocalSegmentShares[I] := 0;
    end;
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
    Sub_004A22F4(FStartPosition, 0, 0, 0);
    Sub_004A22F4(FStartLocalPosition, 0, 0, 0);
    Sub_004A22F4(FEndPosition, 0, 0, 0);
    Sub_004A22F4(FEndLocalPosition, 0, 0, 0);
    if FOwner <> nil then
    begin
      Camera := FOwner.FCamera;
      if Camera <> nil then
      begin
        FStartPosition := Camera.TargetObject.Position.Sub_00890D28;
        FStartLocalPosition := FOwner.FCamera.Position.Sub_00890D28;
      end;
    end;
    Point := Sub_00597F14;
    if Point <> nil then
    begin
      FEndPosition := Point.FTarget.Sub_00890D28;
      FEndLocalPosition := Point.FEye.Sub_00890D28;
      FDirectDuration := Sub_004A3910(FStartPosition, FEndPosition) * (Point.FMoveTime / 1000) / Point.FMoveSpeed;
      if (Point.FKind = 3) and (FDirectDuration > 0) then
        FDirectLocalDuration := FDirectDuration
      else
        FDirectLocalDuration := Sub_004A3910(FStartLocalPosition, FEndLocalPosition) *
          (Point.FLocalMoveTime / 1000) / Point.FLocalMoveSpeed;
    end;
  end;
end;

function TXCameraTrack.Sub_00598698: Integer;
begin
  if FFirstIndex < 0 then
    Result := 0
  else
    Result := FFirstIndex;
end;

function TXCameraTrack.Sub_005986A8: Integer;
begin
  if Sub_00597FBC = 0 then
    Result := 0
  else if Sub_00597FBC <= FLastIndex then
    Result := Sub_00597FBC - 1
  else
    Result := FLastIndex;
end;

procedure TXCameraTrack.Sub_005986D8(Time: Single);
begin
  if Sub_00597FBC <= 0 then
    Exit;
  Sub_00597FCC;
  Sub_00598138;
  if FLength <= 0 then
    Exit;
  FSmoothMoveStep := (2 * FAccelerationFactor + 1) * FLength * (FSmoothMoveStepInterval / 1000) / Time;
end;

function TXCameraTrack.Sub_00598740: Single;
begin
  if Sub_00597FBC > 0 then
  begin
    Sub_00597FCC;
    Sub_00598138;
    FSmoothDuration := (2 * FAccelerationFactor + 1) * FLength /
      (FSmoothMoveStep / (FSmoothMoveStepInterval / 1000));
    Result := FSmoothDuration;
  end
  else
    Result := 0;                                 // PORT: the original returns an unset stack slot here
end;

procedure TXCameraTrack.Sub_0059879C(Time: Single);
begin
  if Sub_00597FBC <= 0 then
    Exit;
  Sub_00597FCC;
  Sub_00598138;
  if FLocalLength <= 0 then
    Exit;
  FSmoothLocalMoveStep := (2 * FAccelerationFactor + 1) * FLocalLength * (FSmoothLocalMoveStepInterval / 1000) / Time;
end;

function TXCameraTrack.Sub_00598804: Single;
begin
  if Sub_00597FBC > 0 then
  begin
    Sub_00597FCC;
    Sub_00598138;
    FSmoothLocalDuration := (2 * FAccelerationFactor + 1) * FLocalLength /
      (FSmoothLocalMoveStep / (FSmoothLocalMoveStepInterval / 1000));
    Result := FSmoothLocalDuration;
  end
  else
    Result := 0;                                 // PORT: the original returns an unset stack slot here
end;

function TXCameraTrack.Sub_00598860(T: Single): TAffineVector;
var
  A, B: Single;
  I: Integer;
begin
  if FLength <> 0 then
  begin
    I := 0;
    A := 0;
    B := FSegmentShares[0];
    while B <= T do
    begin
      A := A + PSingle(PAnsiChar(Pointer(FSegmentShares)) + I * 4)^;
      Inc(I);
      B := B + PSingle(PAnsiChar(Pointer(FSegmentShares)) + I * 4)^;
    end;
    FPositionSpline.Sub_004AFA90((I + Sub_00598698) + (T - A) / (B - A), Result);
  end
  else
    Result := Sub_005994B8(0).FTarget.Sub_00890D28;
end;

function TXCameraTrack.Sub_00598904(T: Single): TAffineVector;
var
  A, B: Single;
  I: Integer;
begin
  if FLocalLength <> 0 then
  begin
    I := 0;
    A := 0;
    B := FLocalSegmentShares[0];
    while B <= T do
    begin
      A := A + PSingle(PAnsiChar(Pointer(FLocalSegmentShares)) + I * 4)^;
      Inc(I);
      B := B + PSingle(PAnsiChar(Pointer(FLocalSegmentShares)) + I * 4)^;
    end;
    FLocalSpline.Sub_004AFA90((I + Sub_00598698) + (T - A) / (B - A), Result);
  end
  else
    Result := Sub_005994B8(0).FEye.Sub_00890D28;
end;

procedure TXCameraTrack.Sub_005989A8(const DeltaTime: Double);
var
  L4, L8, LC: Single;
  L18: Double;
  V: TAffineVector;
  K: TXCameraTrackPoint;
begin
  if FSmooth then
  begin
    if FLength > 0 then
    begin
      L8 := FSmoothMoveStep / (FSmoothMoveStepInterval / 1000);
      LC := 2 * FAccelerationFactor * FLength / L8;
      L18 := 1;
      if (FOwner <> nil) and (FOwner.FDateTimeManager <> nil) then
        L18 := FOwner.FDateTimeManager.GetCurrentIntervalFactor;
      FTime := FTime + DeltaTime;
      L4 := 1;
      if FTime <= LC then
        L4 := FTime / LC;
      if (FSmoothDuration - LC <= FTime) and (FTime <= FSmoothDuration) then
        L4 := 1 - (FTime - (FSmoothDuration - LC)) / LC;
      if (FTime > LC) and (FSmoothDuration - LC > FTime) then
        L4 := 1;
      FDistance := FOwner.FDateTimeManager.GetCurrentIntervalFactor * (DeltaTime * L8 * L4) * L18 + FDistance;
      if FLength <> 0 then
        if FDistance / FLength >= 0 then
          if FDistance / FLength <= 1 then
            case FMovementMode of
              1..3:
                begin
                  V := Sub_00598860(FDistance / FLength);
                  FOwner.FCamera.TargetObject.Position.Sub_00890D00(V);
                end;
              4:
                begin
                  V := Sub_00598860(1 - FDistance / FLength);
                  FOwner.FCamera.TargetObject.Position.Sub_00890D00(V);
                end;
            end;
    end;
  end
  else
  begin
    L18 := FDirectTime / FDirectDuration;
    if FOwner <> nil then
    begin
      K := Sub_00597F14;
      if K <> nil then
        case K.FMoveInterpolation of
          1: L18 := -Cos(Pi * L18) / 2 + 0.5;
          2: L18 := L18 * L18;
          3: L18 := Sqrt(L18);
        end;
      if (K <> nil) and (FOwner.FCamera <> nil) and (FOwner.FCamera.TargetObject <> nil) then
      begin
        if (Sub_00597E0C > 0) and (K.FMoveSpline = 1) then
        begin
          if Sub_00597F88 = 4 then
            FPositionSpline.Sub_004AFA90(Sub_00597E0C + (1 - L18), V)
          else
            FPositionSpline.Sub_004AFA90(Sub_00597E0C + L18 - 1, V);
          FOwner.FCamera.TargetObject.Position.Sub_00890D00(V);
        end
        else if (Sub_00597F88 = 4) and (K.FMoveSpline = 1) then
        begin
          FPositionSpline.Sub_004AFA90(1 - L18, V);
          FOwner.FCamera.TargetObject.Position.Sub_00890D00(V);
        end
        else
        begin
          V := Sub_004A2C00(FStartPosition, FEndPosition, L18);
          FOwner.FCamera.TargetObject.Position.Sub_00890D00(V);
        end;
      end;
    end;
    L18 := 1;
    if (FOwner <> nil) and (FOwner.FDateTimeManager <> nil) then
      L18 := FOwner.FDateTimeManager.GetCurrentIntervalFactor;
    FDirectTime := DeltaTime * L18 + FDirectTime;
  end;
end;

procedure TXCameraTrack.Sub_00598D7C(const DeltaTime: Double);
var
  L4, L8, LC: Single;
  L18: Double;
  V: TAffineVector;
  K: TXCameraTrackPoint;
begin
  if FSmooth then
  begin
    if FLocalLength > 0 then
    begin
      L8 := FSmoothLocalMoveStep / (FSmoothLocalMoveStepInterval / 1000);
      LC := 2 * FAccelerationFactor * FLocalLength / L8;
      L18 := 1;
      if (FOwner <> nil) and (FOwner.FDateTimeManager <> nil) then
        L18 := FOwner.FDateTimeManager.GetCurrentIntervalFactor;
      FLocalTime := DeltaTime * L18 + FLocalTime;
      L4 := 1;
      if FLocalTime <= LC then
        L4 := FLocalTime / LC;
      if (FSmoothLocalDuration - LC <= FLocalTime) and (FLocalTime <= FSmoothLocalDuration) then
        L4 := 1 - (FLocalTime - (FSmoothLocalDuration - LC)) / LC;
      if (FLocalTime > LC) and (FSmoothLocalDuration - LC > FLocalTime) then
        L4 := 1;
      FLocalDistance := FOwner.FDateTimeManager.GetCurrentIntervalFactor * (DeltaTime * L8 * L4) * L18 + FLocalDistance;
      if FLocalLength <> 0 then
        if FLocalDistance / FLocalLength >= 0 then
          if FLocalDistance / FLocalLength <= 1 then
            case FMovementMode of
              1..3:
                begin
                  V := Sub_00598904(FLocalDistance / FLocalLength);
                  FOwner.FCamera.Position.Sub_00890D00(V);
                end;
              4:
                begin
                  V := Sub_00598904(1 - FLocalDistance / FLocalLength);
                  FOwner.FCamera.Position.Sub_00890D00(V);
                end;
            end;
    end;
  end
  else
  begin
    L18 := FDirectLocalTime / FDirectLocalDuration;
    if FOwner <> nil then
    begin
      K := Sub_00597F14;
      if K <> nil then
        case K.FLocalMoveInterpolation of
          1: L18 := -Cos(Pi * L18) / 2 + 0.5;
          2: L18 := L18 * L18;
          3: L18 := Sqrt(L18);
        end;
      if (K <> nil) and (FOwner.FCamera <> nil) then
      begin
        if (Sub_00597E0C > 0) and (K.FLocalMoveSpline = 1) then
        begin
          if Sub_00597F88 = 4 then
            FLocalSpline.Sub_004AFA90(Sub_00597E0C + (1 - L18), V)
          else
            FLocalSpline.Sub_004AFA90(Sub_00597E0C + L18 - 1, V);
          FOwner.FCamera.Position.Sub_00890D00(V);
        end
        else if (Sub_00597F88 = 4) and (K.FLocalMoveSpline = 1) then
        begin
          FLocalSpline.Sub_004AFA90(1 - L18, V);
          FOwner.FCamera.Position.Sub_00890D00(V);
        end
        else
        begin
          V := Sub_004A2C00(FStartLocalPosition, FEndLocalPosition, L18);
          FOwner.FCamera.Position.Sub_00890D00(V);
        end;
      end;
    end;
    L18 := 1;
    if (FOwner <> nil) and (FOwner.FDateTimeManager <> nil) then
      L18 := FOwner.FDateTimeManager.GetCurrentIntervalFactor;
    FDirectLocalTime := DeltaTime * L18 + FDirectLocalTime;
  end;
end;

procedure TXCameraTrack.Sub_0059911C(const DeltaTime: Double);
var
  P, Q, B1, B2: Boolean;
  S: TXCameraTrackPoint;
  X: TOSWBaseSceneObject;
  V: TAffineVector;

  procedure SetTargetToCurrentPoint;
  begin
    if FOwner <> nil then
      if FOwner.FCamera <> nil then
      begin
        X := FOwner.FCamera.TargetObject;
        if X <> nil then
        begin
          V := Sub_00597F14.FTarget.Sub_00890D28;
          X.Position.Sub_00890D00(V);
        end;
      end;
  end;

begin
  if FSmooth then
  begin
    if Sub_00597F88 = 0 then
      Exit;
    Sub_005989A8(DeltaTime);
    Sub_00598D7C(DeltaTime);
    P := False;
    Q := False;
    if FLength = 0 then
      P := True
    else if (FDistance / FLength < 0) or (FDistance / FLength > 1) then
      P := True;
    if FLocalLength = 0 then
      Q := True
    else if (FLocalDistance / FLocalLength < 0) or (FLocalDistance / FLocalLength > 1) then
      Q := True;
    if P and Q then
    begin
      case FMovementMode of
        1: Sub_00597F8C(0);
        3: Sub_00597F8C(4);
        4: Sub_00597F8C(3);
      end;
      Sub_00598138;
    end;
  end
  else if (Sub_00597FBC > 0) and (Sub_00597F88 <> 0) then
  begin
    Sub_00597FCC;
    B1 := True;
    B2 := True;
    S := Sub_00597F14;
    if S <> nil then
      case S.FKind of
        0:
          if FDirectTime < FDirectDuration then
          begin
            Sub_005989A8(DeltaTime);
            B1 := False;
          end;
        1:
          begin
            if FDirectLocalTime < FDirectLocalDuration then
            begin
              Sub_00598D7C(DeltaTime);
              B2 := False;
            end;
            if (FDirectTime < FDirectDuration) and B2 then
            begin
              Sub_005989A8(DeltaTime);
              B1 := False;
            end;
          end;
        2:
          begin
            if FDirectTime < FDirectDuration then
            begin
              Sub_005989A8(DeltaTime);
              B1 := False;
            end
            else
              SetTargetToCurrentPoint;
            if (FDirectLocalTime < FDirectLocalDuration) and B1 then
            begin
              Sub_00598D7C(DeltaTime);
              B2 := False;
            end;
          end;
        3:
          begin
            if FDirectTime < FDirectDuration then
            begin
              Sub_005989A8(DeltaTime);
              B1 := False;
            end
            else
              SetTargetToCurrentPoint;
            if FDirectLocalTime < FDirectLocalDuration then
            begin
              Sub_00598D7C(DeltaTime);
              B2 := False;
            end;
          end;
      end;
    if B1 and B2 then
    begin
      case FMovementMode of
        1: if Sub_00597E0C = Sub_00597F44 then Sub_00597F8C(0);
        3: if Sub_00597E0C = Sub_00597F44 then Sub_00597F8C(4);
        4: if Sub_00597E0C = Sub_00597F2C then Sub_00597F8C(3);
      end;
      Sub_00597F54(Sub_00597E10);
      Sub_00598138;
    end;
  end;
end;

function TXCameraTrack.Sub_00599494: TXCameraTrackPoint;
begin
  Result := TXCameraTrackPoint.Create(Self);
  FPoints.Add(Result);
end;

function TXCameraTrack.Sub_005994B8(Index: Integer): TXCameraTrackPoint;
begin
  if (Index >= 0) and (Index < Sub_00597FBC) then
    Result := TXCameraTrackPoint(FPoints[Index])
  else
    Result := nil;
end;

procedure TXCameraTrack.Sub_005994E0(Index: Integer);
begin
  if (Index >= 0) and (Index < Sub_00597FBC) then
  begin
    TObject(FPoints[Index]).Free;
    FPoints.Delete(Index);
  end;
end;

procedure TXCameraTrack.Sub_00599514;
var
  I: Integer;
begin
  for I := 0 to Sub_00597FBC - 1 do
    TObject(FPoints[I]).Free;
  FPoints.Clear;
end;

function TXCameraTrack.Sub_0059954C(Index: Integer): TXCameraTrackPoint;
begin
  if (Index >= 0) and (Index < Sub_00597FBC) then
  begin
    Result := TXCameraTrackPoint.Create(Self);
    FPoints.Insert(Index, Result);
  end
  else
    Result := nil;
end;

procedure TXCameraTrack.Sub_00599588(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    FName := ValueReader.Sub_00846A44(Stream);
    Stream.Read(Count, 4);
    if Count > 0 then
      for I := 0 to Count - 1 do
        Sub_00599494.Sub_00597AC0(Stream);
    Stream.Read(FSmooth, 1);
    Stream.Read(FSmoothMoveStepInterval, 4);
    Stream.Read(FSmoothMoveStep, 4);
    Stream.Read(FSmoothLocalMoveStepInterval, 4);
    Stream.Read(FSmoothLocalMoveStep, 4);
    Stream.Read(FAccelerationFactor, 4);
    Stream.Read(FFirstIndex, 4);
    Stream.Read(FLastIndex, 4);
    Stream.Read(FDistance, 4);
    Stream.Read(FLocalDistance, 4);
    Stream.Read(FMovementMode, 1);
    Sub_00597F8C(FMovementMode);
    Stream.Read(FTime, 4);
    Stream.Read(FLocalTime, 4);
  end;
end;

procedure TXCameraTrack.Sub_005996E8(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    ValueReader.Sub_00846A88(Stream, FName);
    Count := Sub_00597FBC;
    Stream.Write(Count, 4);
    if Count > 0 then
      for I := 0 to Count - 1 do
        Sub_005994B8(I).Sub_00597C0C(Stream);
    Stream.Write(FSmooth, 1);
    Stream.Write(FSmoothMoveStepInterval, 4);
    Stream.Write(FSmoothMoveStep, 4);
    Stream.Write(FSmoothLocalMoveStepInterval, 4);
    Stream.Write(FSmoothLocalMoveStep, 4);
    Stream.Write(FAccelerationFactor, 4);
    Stream.Write(FFirstIndex, 4);
    Stream.Write(FLastIndex, 4);
    Stream.Write(FDistance, 4);
    Stream.Write(FLocalDistance, 4);
    Stream.Write(FMovementMode, 1);
    Stream.Write(FTime, 4);
    Stream.Write(FLocalTime, 4);
  end;
end;

{ TXCameraTrackList }

constructor TXCameraTrackList.Create;
begin
  { the original does not call the inherited constructor }
  FTracks := TList.Create;
  FCurrentTrackIndex := -1;
  FEnable := True;
end;

destructor TXCameraTrackList.Destroy;
begin
  Sub_00599ACC;
  FTracks.Free;
  inherited Destroy;
end;

procedure TXCameraTrackList.Sub_00599888(Value: TOSWCamera);
begin
  FCamera := Value;
end;

procedure TXCameraTrackList.Sub_0059988C(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
end;

procedure TXCameraTrackList.Sub_00599890(Value: Integer);
begin
  if (Value >= 0) and (Value < Sub_00599B04) then
    FCurrentTrackIndex := Value;
end;

function TXCameraTrackList.Sub_005998AC: String;
begin
  if Sub_00599988(FCurrentTrackIndex) <> nil then
    Result := Sub_00599988(FCurrentTrackIndex).FName
  else
    Result := '';
end;

procedure TXCameraTrackList.Sub_005998E4(Value: String);
var
  I: Integer;
begin
  I := Sub_00599A38(Value);
  if I >= 0 then
    Sub_00599890(I);
end;

procedure TXCameraTrackList.Sub_00599900(Value: Boolean);
begin
  FEnable := Value;
end;

procedure TXCameraTrackList.Sub_00599904(Value: TOSWCadencer);
begin
  if FCadencer <> Value then
  begin
    if FCadencer <> nil then
      FCadencer.Sub_0050ABEC(Self);
    FCadencer := Value;
    if FCadencer <> nil then
      FCadencer.Sub_0050ABAC(Self);
  end;
end;

procedure TXCameraTrackList.SetCamera(Value: TObject);
begin
  Sub_00599888(TOSWCamera(Value));
end;

procedure TXCameraTrackList.SetDateTimeManager(Value: TObject);
begin
  Sub_0059988C(TXDateTimeManager(Value));
end;

procedure TXCameraTrackList.SetEnable(Value: Boolean);
begin
  Sub_00599900(Value);
end;

procedure TXCameraTrackList.SetCadencer(Value: TObject);
begin
  Sub_00599904(TOSWCadencer(Value));
end;

function TXCameraTrackList.Sub_00599930: TXCameraTrack;
begin
  Result := TXCameraTrack.Create(Self);
  FTracks.Add(Result);
end;

procedure TXCameraTrackList.Sub_00599954(Index: Integer);
begin
  if (Index >= 0) and (Index < Sub_00599B04) then
  begin
    TXCameraTrack(FTracks[Index]).Destroy;
    FTracks.Delete(Index);
  end;
end;

function TXCameraTrackList.Sub_00599988(Index: Integer): TXCameraTrack;
begin
  if (Index >= 0) and (Index < Sub_00599B04) then
    Result := TXCameraTrack(FTracks[Index])
  else
    Result := nil;
end;

function TXCameraTrackList.Sub_005999B0(const Name: AnsiString): TXCameraTrack;
var
  I: Integer;
begin
  Result := nil;                                 // PORT: the original leaves Result unset when no track matches
  for I := 0 to Sub_00599B04 - 1 do
    if SameText(Sub_00599988(I).FName, Name) then
    begin
      Result := Sub_00599988(I);
      Break;
    end;
end;

function TXCameraTrackList.Sub_00599A38(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Sub_00599B04 - 1 do
    if SameText(TXCameraTrack(FTracks[I]).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;

function TXCameraTrackList.Sub_00599AC0(Track: TXCameraTrack): Integer;
begin
  Result := FTracks.IndexOf(Track);
end;

procedure TXCameraTrackList.Sub_00599ACC;
var
  I: Integer;
begin
  for I := 0 to Sub_00599B04 - 1 do
    TXCameraTrack(FTracks[I]).Destroy;
  FTracks.Clear;
end;

function TXCameraTrackList.Sub_00599B04: Integer;
begin
  Result := FTracks.Count;
end;

procedure TXCameraTrackList.Sub_00890850(const ProgressTime: TProgressTimes);
var
  Track: TXCameraTrack;
begin
  if FEnable then
  begin
    Track := Sub_00599988(FCurrentTrackIndex);
    if Track <> nil then
      Track.Sub_0059911C(ProgressTime.deltaTime);
    inherited Sub_00890850(ProgressTime);
  end;
end;

procedure TXCameraTrackList.Sub_00599B3C(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    Sub_00599ACC;
    Stream.Read(FEnable, 1);
    Stream.Read(Count, 4);
    if Count > 0 then
      for I := 0 to Count - 1 do
        Sub_00599930.Sub_00599588(Stream);
  end;
end;

procedure TXCameraTrackList.Sub_00599B94(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    Stream.Write(FEnable, 1);
    Count := Sub_00599B04;
    Stream.Write(Count, 4);
    if Count > 0 then
      for I := 0 to Count - 1 do
        Sub_00599988(I).Sub_005996E8(Stream);
  end;
end;

end.
