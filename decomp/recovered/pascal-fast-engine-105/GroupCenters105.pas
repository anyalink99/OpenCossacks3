unit GroupCenters105;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;PVector3=^TVector3;
 TWorld=class Gap004:array[0..219]of Byte;Time:Double;end;PWorld=^TWorld;
 TTransform=class Gap004:array[0..23]of Byte;Position:TVector3;end;
 TActor=class
  Gap004:array[0..63]of Byte;Transform:TTransform;
 end;
 TActorArray=array[0..0]of TActor;PActorArray=^TActorArray;
 TActors=class Reserved004:Integer;Items:PActorArray;end;
 TGroup=class
  Gap004:array[0..11]of Byte;Actors:TActors;Gap014:array[0..51]of Byte;
  Position,Direction:TVector3;Reserved060:Integer;DirectPosition,DirectDirection:TVector3;
  Gap07C:array[0..147]of Byte;LastUpdate:Double;
  procedure UpdatePosition;
  procedure SetCentral(const NewPosition,NewDirection:TVector3);
  function HasDirectPath(Other:TGroup):Boolean;
  function TurnPosition(Heading:TVector3;Time,Speed:Single):TVector3;
  procedure TurnTo(Other:TGroup);
  procedure UpdateNative;
  procedure ApplyDirectionNative;
  function DirectPathNative(const A,B:TVector3;Margin:Single):Boolean;
  procedure TurnNative(const A,B:TVector3;Distance,Margin:Single;out Output:TVector3);
  function CountNative:Integer;
 end;
var ZeroVector:PVector3=nil;WorldSlot:PWorld=nil;
procedure Scale(var V:TVector3;Factor:Single);
function Normalized(const V:TVector3):TVector3;
function Subtract(const A,B:TVector3):TVector3;
implementation
function Normalized(const V:TVector3):TVector3;begin Result[0]:=0;end;
function Subtract(const A,B:TVector3):TVector3;begin Result[0]:=0;end;
procedure TGroup.UpdateNative;begin end;
procedure TGroup.ApplyDirectionNative;begin end;
function TGroup.DirectPathNative(const A,B:TVector3;Margin:Single):Boolean;begin Result:=False;end;
procedure TGroup.TurnNative(const A,B:TVector3;Distance,Margin:Single;out Output:TVector3);begin end;
function TGroup.CountNative:Integer;begin Result:=0;end;
procedure Scale(var V:TVector3;Factor:Single);begin end;
procedure TGroup.UpdatePosition;
var I:Integer;
begin
 if CountNative>0 then begin
  Position:=ZeroVector^;
  for I:=0 to CountNative-1 do begin
   Position[0]:=Position[0]+Actors.Items^[I].Transform.Position[0];
   Position[2]:=Position[2]+Actors.Items^[I].Transform.Position[2];
  end;
  Scale(Position,1/CountNative);
 end;
end;
procedure TGroup.SetCentral(const NewPosition,NewDirection:TVector3);
begin Position:=NewPosition;Direction:=NewDirection;LastUpdate:=WorldSlot^.Time;end;
function TGroup.HasDirectPath(Other:TGroup):Boolean;
var A,B:TVector3;
begin
 UpdateNative;Other.UpdateNative;A:=Position;B:=Other.Position;
 if DirectPathNative(A,B,1)then Result:=True else Result:=False;
end;
function TGroup.TurnPosition(Heading:TVector3;Time,Speed:Single):TVector3;
var A:TVector3;
begin UpdateNative;A:=Position;TurnNative(A,Heading,Time*Speed,1,Result);end;
procedure TGroup.TurnTo(Other:TGroup);
var Delta:TVector3;
begin
 if Other<>nil then begin
  UpdateNative;Other.UpdateNative;Delta:=Subtract(Other.Position,Position);DirectDirection:=Normalized(Delta);ApplyDirectionNative;
 end;
end;
end.
