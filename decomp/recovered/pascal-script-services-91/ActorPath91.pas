unit ActorPath91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type
 TActorPathGrid91=class(TObject)function WorldToCell(const Value:TVector3):TGridPoint;end;
 TActorPathRunner91=class(TPathRunnerView)
  procedure FindNearest(Z,X,MaxDepth:Integer;var OutZ,OutX:Integer);
 end;
 TActorPathCollision91=class(TObject)
  Grid:TActorPathGrid91;Mask:TObject;Path:TActorPathRunner91;
  function CheckLine(const First,Last:TVector3;var Hit:TVector3):Byte;
  function Walkable(X,Z:Integer):Boolean;
 end;
 TActorPathTrack91=class(TObject)
  Gap004:array[0..227]of Byte;Skip:Integer;
  procedure Clear;
  procedure Add(const Point:TVector3);
  procedure SetCurrent(Value:Integer);
  procedure Changed;
 end;
 TActorPath91=class(TObject)
  Gap004:array[0..199]of Byte;Track:TActorPathTrack91;Collision:TActorPathCollision91;
  function CalcPath(const First,Last:TVector3;Clear:Boolean;Current,Skip,MaxDepth:Integer):Integer;
 end;
implementation
function TActorPathGrid91.WorldToCell(const Value:TVector3):TGridPoint;begin raise Exception.Create('Native grid record-result boundary');end;
procedure TActorPathRunner91.FindNearest(Z,X,MaxDepth:Integer;var OutZ,OutX:Integer);begin raise Exception.Create('Native path nearest-cell boundary');end;
function TActorPathCollision91.CheckLine(const First,Last:TVector3;var Hit:TVector3):Byte;begin raise Exception.Create('Native collision line test boundary');end;
function TActorPathCollision91.Walkable(X,Z:Integer):Boolean;begin raise Exception.Create('Native collision cell check boundary');end;
procedure TActorPathTrack91.Clear;begin raise Exception.Create('Native track clear boundary');end;
procedure TActorPathTrack91.Add(const Point:TVector3);begin raise Exception.Create('Native track point append boundary');end;
procedure TActorPathTrack91.SetCurrent(Value:Integer);begin raise Exception.Create('Native track current index boundary');end;
procedure TActorPathTrack91.Changed;begin raise Exception.Create('Native track update notification boundary');end;
function TActorPath91.CalcPath(const First,Last:TVector3;Clear:Boolean;Current,Skip,MaxDepth:Integer):Integer;
var OutZ,OutX:Integer;Hit:TVector3;
begin
 if Collision.CheckLine(First,Last,Hit)<>0 then begin
  Collision.Path.First:=Collision.Grid.WorldToCell(First);
  Collision.Path.Last:=Collision.Grid.WorldToCell(Last);
  if MaxDepth>0 then begin
   Collision.Path.FindNearest(Collision.Path.Last.Z,Collision.Path.Last.X,MaxDepth,OutZ,OutX);
   Collision.Path.Last.X:=OutX;Collision.Path.Last.Z:=OutZ;
  end;
  if Collision.Walkable(Collision.Path.Last.X,Collision.Path.Last.Z)then begin
   if MaxDepth>0 then begin
    Collision.Path.FindNearest(Collision.Path.First.Z,Collision.Path.First.X,MaxDepth,OutZ,OutX);
    Collision.Path.First.X:=OutX;Collision.Path.First.Z:=OutZ;
   end;
   if Collision.Walkable(Collision.Path.First.X,Collision.Path.First.Z)then begin
    if Collision.Path.Execute then begin
     if Clear then Track.Clear;
     Collision.Path.Apply;
     if Clear then begin Track.SetCurrent(Current);Track.Skip:=Skip;end;
     Track.Changed;Result:=1;
    end else Result:=0;
   end else Result:=-2;
  end else Result:=-1;
 end else begin
  if Clear then Track.Clear;Track.Add(First);Track.Add(Last);
  if Clear then begin Track.SetCurrent(Current);Track.Skip:=Skip;end;
  Track.Changed;Result:=1;
 end;
end;
end.
