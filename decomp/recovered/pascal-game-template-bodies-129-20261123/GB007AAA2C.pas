unit GB007AAA2C;
interface
type
TReader = class(TObject)
  function dep_00896BAC(const Name: string; const Def: string): string;
  function dep_00896B1C(const Name: string; Def: Single): Single;
  function dep_008967B4(const Name: string; Def: Boolean): Boolean;
end;
PMark = ^TMark;
TMark = record
  Name: string[20];
  TargetX, TargetY, TargetZ, PosX, PosY, PosZ, DirX, DirY, DirZ, UpX, UpY, UpZ, FocalLength, DepthOfView, MoveSpeedToMark, TurnSpeedToMark: Single;
  RelativeMarkQuarter: Byte;
  MoveToMarkObject, TurnToMarkObject, Tracking: Boolean;
  TrackingDistance, TrackingOffsetX, TrackingOffsetY, TrackingOffsetZ: Single;
  MarkCustomName, MarkPlayerName: string;
  AutoRayCast: Boolean;
end;
function dep_008471A4(const S: string): Byte;
procedure Outer;
implementation
function TReader.dep_00896BAC(const Name: string; const Def: string): string; begin Result := ''; end;
function TReader.dep_00896B1C(const Name: string; Def: Single): Single; begin Result := 0; end;
function TReader.dep_008967B4(const Name: string; Def: Boolean): Boolean; begin Result := False; end;
function dep_008471A4(const S: string): Byte; begin Result := 0; end;
procedure Outer;
var
  Reader: TReader;
  procedure sub_007AAA2C(R: PMark);
  begin
    with R^ do begin
    Name := Reader.dep_00896BAC('Name', '');
    TargetX := Reader.dep_00896B1C('TargetX', 0);
    TargetY := Reader.dep_00896B1C('TargetY', 0);
    TargetZ := Reader.dep_00896B1C('TargetZ', 0);
    PosX := Reader.dep_00896B1C('PosX', 0);
    PosY := Reader.dep_00896B1C('PosY', 0);
    PosZ := Reader.dep_00896B1C('PosZ', 0);
    DirX := Reader.dep_00896B1C('DirX', 0);
    DirY := Reader.dep_00896B1C('DirY', 0);
    DirZ := Reader.dep_00896B1C('DirZ', 0);
    UpX := Reader.dep_00896B1C('UpX', 0);
    UpY := Reader.dep_00896B1C('UpY', 0);
    UpZ := Reader.dep_00896B1C('UpZ', 0);
    FocalLength := Reader.dep_00896B1C('FocalLength', 0);
    DepthOfView := Reader.dep_00896B1C('DepthOfView', 0);
    MoveSpeedToMark := Reader.dep_00896B1C('MoveSpeedToMark', 0);
    TurnSpeedToMark := Reader.dep_00896B1C('TurnSpeedToMark', 0);
    RelativeMarkQuarter := dep_008471A4(Reader.dep_00896BAC('RelativeMarkQuarter', ''));
    MoveToMarkObject := Reader.dep_008967B4('MoveToMarkObject', False);
    TurnToMarkObject := Reader.dep_008967B4('TurnToMarkObject', False);
    Tracking := Reader.dep_008967B4('Tracking', False);
    TrackingDistance := Reader.dep_00896B1C('TrackingDistance', 0);
    TrackingOffsetX := Reader.dep_00896B1C('TrackingOffsetX', 0);
    TrackingOffsetY := Reader.dep_00896B1C('TrackingOffsetY', 0);
    TrackingOffsetZ := Reader.dep_00896B1C('TrackingOffsetZ', 0);
    MarkCustomName := Reader.dep_00896BAC('MarkCustomName', '');
    MarkPlayerName := Reader.dep_00896BAC('MarkPlayerName', '');
    AutoRayCast := Reader.dep_008967B4('AutoRayCast', False);
    end;
  end;
var
  M: TMark;
begin
  Reader := nil;
  sub_007AAA2C(@M);
end;
end.
