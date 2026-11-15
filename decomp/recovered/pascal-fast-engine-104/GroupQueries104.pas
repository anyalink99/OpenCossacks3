unit GroupQueries104;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
type
 TVector3=array[0..2]of Single;
 TGroup=class
  Gap004:array[0..67]of Byte;Position:TVector3;Gap054:array[0..235]of Byte;Margin:Single;
  function NearestInFront(Limit:Single):Integer;
  function NearestFacing(Limit:Single):Integer;
  function FriendBetween(Other:TGroup):TGroup;
  function EnemyBetween(Other:TGroup):TGroup;
  function FriendCrossing(Other:TGroup):TGroup;
  function EnemyCrossing(Other:TGroup):TGroup;
  function EnemyCount:Integer;
  function Enemy(Index:Integer):TGroup;
  function EnemyDistance(Index:Integer):Single;
  function IsInFront(Other:TGroup):Boolean;
  function FriendCount:Integer;
  function Friend(Index:Integer):TGroup;
  function Distance(Other:TGroup):Single;
  function Band(Other:TGroup;Range:Single):Byte;
  procedure Corners(out A,B,C,D:TVector3);
 end;
function Intersect(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var X,Z:Single):Boolean;
implementation
function TGroup.EnemyCount:Integer;begin Result:=0;end;
function TGroup.Enemy(Index:Integer):TGroup;begin Result:=nil;end;
function TGroup.EnemyDistance(Index:Integer):Single;begin Result:=0;end;
function TGroup.IsInFront(Other:TGroup):Boolean;begin Result:=False;end;
function TGroup.FriendCount:Integer;begin Result:=0;end;
function TGroup.Friend(Index:Integer):TGroup;begin Result:=nil;end;
function TGroup.Distance(Other:TGroup):Single;begin Result:=0;end;
function TGroup.Band(Other:TGroup;Range:Single):Byte;begin Result:=0;end;
procedure TGroup.Corners(out A,B,C,D:TVector3);begin end;
function Intersect(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var X,Z:Single):Boolean;begin Result:=False;end;
function TGroup.NearestInFront(Limit:Single):Integer;
var I:Integer;Best:Single;
begin
 Result:=-1;Best:=3.4e38;
 for I:=0 to EnemyCount-1 do
  if(EnemyDistance(I)<=Limit)and(EnemyDistance(I)<Best)and(IsInFront(Enemy(I)))then begin
   Result:=I;Best:=EnemyDistance(I);
  end;
end;
function TGroup.NearestFacing(Limit:Single):Integer;
var I:Integer;Best:Single;
begin
 Result:=-1;Best:=3.4e38;
 for I:=0 to EnemyCount-1 do
  if(EnemyDistance(I)<=Limit)and(EnemyDistance(I)<Best)and(Enemy(I).IsInFront(Self))then begin
   Result:=I;Best:=EnemyDistance(I);
  end;
end;
function TGroup.FriendBetween(Other:TGroup):TGroup;
var I:Integer;BaseDistance,OtherDistance:Single;Candidate:TGroup;
begin
 Result:=nil;BaseDistance:=Distance(Other);
 for I:=0 to FriendCount-1 do begin
  Candidate:=Friend(I);OtherDistance:=Candidate.Distance(Other);
  if(BaseDistance>OtherDistance)and(Other.Band(Candidate,Margin)=2)then begin Result:=Candidate;Break;end;
 end;
end;
function TGroup.EnemyBetween(Other:TGroup):TGroup;
var I:Integer;BaseDistance,OtherDistance:Single;Candidate:TGroup;
begin
 Result:=nil;BaseDistance:=Distance(Other);
 for I:=0 to EnemyCount-1 do begin
  Candidate:=Enemy(I);OtherDistance:=Candidate.Distance(Other);
  if(BaseDistance>OtherDistance)and(Other.Band(Candidate,Margin)=2)then begin Result:=Candidate;Break;end;
 end;
end;
function TGroup.FriendCrossing(Other:TGroup):TGroup;
var I:Integer;X,Z:Single;FromPosition,ToPosition,A,B,C,D:TVector3;Candidate:TGroup;
begin
 Result:=nil;FromPosition:=Position;ToPosition:=Other.Position;
 for I:=0 to FriendCount-1 do begin
  Candidate:=Friend(I);Candidate.Corners(A,B,C,D);
  if Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],A[0],A[2],B[0],B[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],B[0],B[2],C[0],C[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],C[0],C[2],D[0],D[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],D[0],D[2],A[0],A[2],X,Z)
  then begin Result:=Candidate;Break;end;
 end;
end;
function TGroup.EnemyCrossing(Other:TGroup):TGroup;
var I:Integer;X,Z:Single;FromPosition,ToPosition,A,B,C,D:TVector3;Candidate:TGroup;
begin
 Result:=nil;FromPosition:=Position;ToPosition:=Other.Position;
 for I:=0 to EnemyCount-1 do begin
  Candidate:=Enemy(I);Candidate.Corners(A,B,C,D);
  if Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],A[0],A[2],B[0],B[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],B[0],B[2],C[0],C[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],C[0],C[2],D[0],D[2],X,Z)
   or Intersect(FromPosition[0],FromPosition[2],ToPosition[0],ToPosition[2],D[0],D[2],A[0],A[2],X,Z)
  then begin Result:=Candidate;Break;end;
 end;
end;
end.
