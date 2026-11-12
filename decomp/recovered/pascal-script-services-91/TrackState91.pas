unit TrackState91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80,GridLayout91;
type
 TTrackState91=class;
 TTrackMode91=(tmNone,tmStop,tmLoop,tmCycle,tmReverse);
 TTrackActor91=class;
 TTrackGroup91=class(TObject)
 Gap004:array[0..$8B]of Byte;RadiusA,RadiusB:Single;UseRadius:Boolean;
 Gap099:array[0..$CA]of Byte;Leader:TTrackActor91;
 end;
 TTrackActor91=class(TObject)
 Gap004:array[0..$3F]of Byte;Coordinates:TCoordinatesView;
 Gap048:array[0..$63]of Byte;Group:TTrackGroup91;
 Gap0B0:array[0..$1B]of Byte;Track:TTrackState91;Gap0D0:Integer;Animator:Pointer;
 procedure Schedule(const Name:AnsiString);
 function Quarter(X,Y,Z,Angle:Single):Integer;
 end;
 TTrackPoints91=class(TGridObjectList91)
 function Item(Index:Integer):TTrackPointView;
 end;
 TTrackState91=class(TObject)
 Reserved004:Integer;Actor:TTrackActor91;Points:TTrackPoints91;
 ExtPoint:TVector3;UseExtPoint:Boolean;Gap01D:array[0..2]of Byte;
 Position:TVector3;Gap02C:array[0..15]of Byte;Reach:Single;Reserved040:Integer;Current:Integer;
 Mode:TTrackMode91;Gap049:array[0..14]of Byte;PointState:AnsiString;Reserved05C:Integer;FirstState:AnsiString;
 Gap064:array[0..19]of Byte;Target:TTrackActor91;Reserved07C:Integer;TargetCoords:TVector3;
 Gap08C:array[0..95]of Byte;Preset:Pointer;Gap0F0:array[0..59]of Byte;PathIndex:Integer;
 Gap130:array[0..55]of Byte;Restart:Boolean;Gap169:array[0..2]of Byte;Resume:Single;
 function Count:Integer;
 function FirstIndex:Integer;
 function LastIndex:Integer;
 function PathPoint(Index:Integer):TVector3;
 procedure UpdatePreset(Value:Pointer;var Saved:Integer);
 function MovementMode:TTrackMode91;
 procedure SetCurrentPoint(Index:Integer);
 procedure Changed;
 function TargetVector:TVector3;
 procedure ForcePresetUpdate;
 procedure Clear;
 function MoveQuarter:Integer;
 end;
procedure FreePoint91(Point:TTrackPointView);
implementation
procedure TTrackActor91.Schedule(const Name:AnsiString);begin raise Exception.Create('Retained native boundary');end;
function TTrackActor91.Quarter(X,Y,Z,Angle:Single):Integer;begin raise Exception.Create('Retained native boundary');end;
function TTrackPoints91.Item(Index:Integer):TTrackPointView;begin raise Exception.Create('Retained native boundary');end;
function TTrackState91.Count:Integer;begin raise Exception.Create('Retained native boundary');end;
function TTrackState91.FirstIndex:Integer;begin raise Exception.Create('Retained native boundary');end;
function TTrackState91.LastIndex:Integer;begin raise Exception.Create('Retained native boundary');end;
function TTrackState91.PathPoint(Index:Integer):TVector3;begin raise Exception.Create('Retained native boundary');end;
procedure TTrackState91.UpdatePreset(Value:Pointer;var Saved:Integer);begin raise Exception.Create('Retained native boundary');end;
procedure FreePoint91(Point:TTrackPointView);begin raise Exception.Create('Retained native boundary');end;

function TTrackState91.MovementMode:TTrackMode91;
begin
 if UseExtPoint or(PathIndex>=0)or(Cardinal(Current)<Points.Count)then Result:=Mode else Result:=tmNone;
end;
procedure TTrackState91.SetCurrentPoint(Index:Integer);
begin
 if Index<>Current then begin
  if Index>Count-1 then Current:=Count-1 else if Index<0 then Current:=0 else Current:=Index;
  if PointState<>'' then Actor.Schedule(PointState);
  if(FirstState<>'')and(Current=0)then Actor.Schedule(FirstState);
  if Restart then Resume:=1;
  Changed;
 end;
end;
procedure TTrackState91.Changed;
var Peer:TTrackActor91;
begin
 if UseExtPoint then Position:=ExtPoint
 else if(PathIndex>=0)and(Actor.Group<>nil)then begin
  Peer:=Actor.Group.Leader;
  if(Peer<>nil)and(Peer<>Actor)then Position:=Peer.Track.PathPoint(PathIndex)
  else Position:=Actor.Coordinates.AsAffine;
 end else if(Current>=0)and(Current<Count)then Position:=Points.Item(Current).Position;
end;
function TTrackState91.TargetVector:TVector3;
begin if Target<>nil then Result:=Target.Coordinates.AsAffine else Result:=TargetCoords;end;
procedure TTrackState91.ForcePresetUpdate;
var Saved:Integer;
begin if Preset<>nil then UpdatePreset(Actor.Animator,Saved);end;


procedure TTrackState91.Clear;
var I:Integer;
begin for I:=Points.Count-1 downto 0 do FreePoint91(Points.Item(I));Points.Clear;end;
function TTrackState91.MoveQuarter:Integer;
begin Result:=Actor.Quarter(Position.X,Position.Y,Position.Z,90);end;
end.
