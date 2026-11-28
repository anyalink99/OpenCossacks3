unit GB007AB060;
interface
type
TWriter = class(TObject)
  procedure dep_008971C4(const Name: string; const V: string);
  procedure dep_0089713C(const Name: string; V: Single);
  procedure dep_00896E90(const Name: string; V: Boolean);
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
function dep_00847184(B: Byte): string;
procedure Outer;
implementation
procedure TWriter.dep_008971C4(const Name: string; const V: string); begin end;
procedure TWriter.dep_0089713C(const Name: string; V: Single); begin end;
procedure TWriter.dep_00896E90(const Name: string; V: Boolean); begin end;
function dep_00847184(B: Byte): string; begin Result := ''; end;
procedure Outer;
var
  W: TWriter;
  procedure sub_007AB060(R: PMark);
  begin
    with R^ do begin
    W.dep_008971C4('Name', Name);
    W.dep_0089713C('TargetX', TargetX);
    W.dep_0089713C('TargetY', TargetY);
    W.dep_0089713C('TargetZ', TargetZ);
    W.dep_0089713C('PosX', PosX);
    W.dep_0089713C('PosY', PosY);
    W.dep_0089713C('PosZ', PosZ);
    W.dep_0089713C('DirX', DirX);
    W.dep_0089713C('DirY', DirY);
    W.dep_0089713C('DirZ', DirZ);
    W.dep_0089713C('UpX', UpX);
    W.dep_0089713C('UpY', UpY);
    W.dep_0089713C('UpZ', UpZ);
    W.dep_0089713C('FocalLength', FocalLength);
    W.dep_0089713C('DepthOfView', DepthOfView);
    W.dep_0089713C('MoveSpeedToMark', MoveSpeedToMark);
    W.dep_0089713C('TurnSpeedToMark', TurnSpeedToMark);
    W.dep_008971C4('RelativeMarkQuarter', dep_00847184(RelativeMarkQuarter));
    W.dep_00896E90('MoveToMarkObject', MoveToMarkObject);
    W.dep_00896E90('TurnToMarkObject', TurnToMarkObject);
    W.dep_00896E90('Tracking', Tracking);
    W.dep_0089713C('TrackingDistance', TrackingDistance);
    W.dep_0089713C('TrackingOffsetX', TrackingOffsetX);
    W.dep_0089713C('TrackingOffsetY', TrackingOffsetY);
    W.dep_0089713C('TrackingOffsetZ', TrackingOffsetZ);
    W.dep_008971C4('MarkCustomName', MarkCustomName);
    W.dep_008971C4('MarkPlayerName', MarkPlayerName);
    W.dep_00896E90('AutoRayCast', AutoRayCast);
    end;
  end;
var
  M: TMark;
begin
  W := nil;
  sub_007AB060(@M);
end;
end.
