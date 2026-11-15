unit GroupState101;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;
 TGroup=class;
 TNode=class Gap004:array[0..11]of Byte;Identifier:Integer;end;
 TTrack=class
  Gap004:array[0..63]of Byte;CurrentIndex:Integer;
  function FindIndex(Identifier:Integer):Integer;
  procedure SetIndex(Value:Integer);
  function IsGreen:Boolean;
  function GetNode(Index:Integer):TNode;
 end;
 TActor=class
  Gap004:array[0..199]of Byte;Track:TTrack;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure SetVisible(Value:Boolean);virtual;abstract;
 end;
 TActorArray=array[0..0]of TActor;PActorArray=^TActorArray;
 TActors=class Reserved004:Integer;Items:PActorArray;Count:Integer;function GetItem(Index:Integer):TActor;end;
 TVectors=class Reserved004:Integer;Count:Integer;procedure Clear;function Add(const Value:TVector3):Integer;end;
 TPath=class
  Gap004:array[0..23]of Byte;Vectors:TVectors;
  procedure FindNative(Group:TGroup;const FromPosition,ToPosition:TVector3);
 end;
 TGroup=class
  Gap004:array[0..11]of Byte;Actors:TActors;Gap014:array[0..51]of Byte;
  Position:TVector3;Gap054:array[0..15]of Byte;DirectPosition,DirectDirection:TVector3;
  Gap07C:array[0..35]of Byte;HasPath,DirectPath,DisableTrack:Boolean;Gap0A3:array[0..4]of Byte;
  CompletedCount,TrackIndex,NotifiedCount,NotifiedIndex:Integer;Gap0B8:array[0..1]of Byte;TrackEnabled:Boolean;
  Gap0BB:array[0..156]of Byte;RestartValue:Integer;Gap15C:array[0..43]of Byte;
  State188,State18C:Cardinal;Reserved190:Integer;Visible:Boolean;Gap195:array[0..2]of Byte;WorkingVectors:TVectors;
  function Radius:Single;
  procedure NotifyIndex(Sender:TActor;Index:Integer);
  procedure NotifyTrack(Sender:TActor;Identifier:Integer);
  procedure RemoveTrack(Actor:TActor);
  procedure ResetTrack(Identifier:Integer);
  procedure SetDirect(const NewPosition,NewDirection:TVector3);
  procedure SetVisible(Value:Boolean);
  procedure SetPath(const Target:TVector3;Path:TPath);
  function CountNative:Integer;
  procedure RestartNative(Value:Integer);
  function CenterNative:TVector3;
  function MinimumNative:TVector3;
  function MaximumNative:TVector3;
  function DirectPathNative(const FromPosition,ToPosition:TVector3;Margin:Single):Boolean;
  procedure SetTargetNative(const Target:TVector3);
 end;
function DistanceNative(const A,B:TVector3):Single;
implementation
function TTrack.FindIndex(Identifier:Integer):Integer;begin Result:=0;end;
procedure TTrack.SetIndex(Value:Integer);begin end;
function TTrack.IsGreen:Boolean;begin Result:=False;end;
function TTrack.GetNode(Index:Integer):TNode;begin Result:=nil;end;
function TActors.GetItem(Index:Integer):TActor;begin Result:=nil;end;
procedure TVectors.Clear;begin end;
function TVectors.Add(const Value:TVector3):Integer;begin Result:=0;end;
procedure TPath.FindNative(Group:TGroup;const FromPosition,ToPosition:TVector3);begin end;
function TGroup.CountNative:Integer;begin Result:=0;end;
procedure TGroup.RestartNative(Value:Integer);begin end;
function TGroup.CenterNative:TVector3;begin Result[0]:=0;end;
function TGroup.MinimumNative:TVector3;begin Result[0]:=0;end;
function TGroup.MaximumNative:TVector3;begin Result[0]:=0;end;
function TGroup.DirectPathNative(const FromPosition,ToPosition:TVector3;Margin:Single):Boolean;begin Result:=False;end;
procedure TGroup.SetTargetNative(const Target:TVector3);begin end;
function DistanceNative(const A,B:TVector3):Single;begin Result:=0;end;
function TGroup.Radius:Single;
var A,B:Single;Center,Minimum,Maximum:TVector3;
begin
 Center:=CenterNative;Minimum:=MinimumNative;Maximum:=MaximumNative;
 A:=DistanceNative(Center,Minimum)/2;B:=DistanceNative(Center,Maximum)/2;
 Result:=Sqrt(Sqr(A)+Sqr(B));
end;
procedure TGroup.NotifyIndex(Sender:TActor;Index:Integer);
begin
 if Index=NotifiedIndex then begin
  Inc(NotifiedCount);
  if Actors.Count<=NotifiedCount then begin Inc(NotifiedIndex);NotifiedCount:=0;State188:=0;State18C:=0;end;
 end;
end;
procedure TGroup.NotifyTrack(Sender:TActor;Identifier:Integer);
var I,Index:Integer;
begin
 if TrackEnabled then begin
  Inc(CompletedCount);
  if Actors.Count<=CompletedCount then begin
   Inc(TrackIndex);NotifiedIndex:=TrackIndex;State188:=0;State18C:=0;
   for I:=0 to Actors.Count-1 do begin
    Index:=Actors.GetItem(I).Track.FindIndex(Identifier);
    if Index>=0 then Actors.Items^[I].Track.SetIndex(Index);
   end;
   ResetTrack(Identifier);
  end;
 end;
end;
procedure TGroup.RemoveTrack(Actor:TActor);
begin
 if TrackEnabled then if Actor.Track.IsGreen and(CompletedCount>0)then begin
  Dec(CompletedCount);
  if Actors.Count<=CompletedCount then ResetTrack(Actor.Track.GetNode(Actor.Track.CurrentIndex-1).Identifier);
 end;
end;
procedure TGroup.ResetTrack(Identifier:Integer);
begin CompletedCount:=0;RestartNative(RestartValue);end;
procedure TGroup.SetDirect(const NewPosition,NewDirection:TVector3);
begin DirectPosition:=NewPosition;DirectDirection:=NewDirection;end;
procedure TGroup.SetVisible(Value:Boolean);
var I:Integer;
begin
 if Value<>Visible then begin
  Visible:=Value;for I:=0 to CountNative-1 do Actors.Items^[I].SetVisible(Visible);
 end;
end;
procedure TGroup.SetPath(const Target:TVector3;Path:TPath);
begin
 HasPath:=False;DirectPath:=False;WorkingVectors:=Path.Vectors;
 if DirectPathNative(Position,Target,0.5)then begin
  WorkingVectors.Clear;WorkingVectors.Add(Position);WorkingVectors.Add(Target);DirectPath:=True;
  if DisableTrack then TrackEnabled:=False;
 end else Path.FindNative(Self,Position,Target);
 if WorkingVectors.Count>0 then begin HasPath:=True;SetTargetNative(Target);end;
 WorkingVectors:=nil;
end;
end.
