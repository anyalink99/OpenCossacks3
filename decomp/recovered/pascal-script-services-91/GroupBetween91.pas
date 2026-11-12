unit GroupBetween91;
{$C-}{$R-}{$Q-}{$B-}{$A4}
interface
uses SysUtils,ScriptNative80;
type TGroupBetween91=class(TGroupView)
 function PrimaryCount:Integer;
 function PrimaryItem(Index:Integer):TGroupBetween91;
 function SecondaryCount:Integer;
 function SecondaryItem(Index:Integer):TGroupBetween91;
 procedure Corners(var A,B,C,D:TVector3);
 function Between(const First,Last:TVector3):TGroupView;
 end;
function Segments91(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var HitX,HitZ:Single):Boolean;
implementation
function TGroupBetween91.PrimaryCount:Integer;begin raise Exception.Create('Retained primary candidate count boundary');end;
function TGroupBetween91.PrimaryItem(Index:Integer):TGroupBetween91;begin raise Exception.Create('Retained primary candidate boundary');end;
function TGroupBetween91.SecondaryCount:Integer;begin raise Exception.Create('Retained secondary candidate count boundary');end;
function TGroupBetween91.SecondaryItem(Index:Integer):TGroupBetween91;begin raise Exception.Create('Retained secondary candidate boundary');end;
procedure TGroupBetween91.Corners(var A,B,C,D:TVector3);begin raise Exception.Create('Retained native corners boundary');end;
function Segments91(X1,Z1,X2,Z2,X3,Z3,X4,Z4:Single;var HitX,HitZ:Single):Boolean;begin raise Exception.Create('Retained native planar intersection boundary');end;
function TGroupBetween91.Between(const First,Last:TVector3):TGroupView;
var I:Integer;HitX,HitZ:Single;A,B,C,D:TVector3;Obj:TGroupBetween91;
begin
 Result:=nil;
 for I:=0 to PrimaryCount-1 do begin
  Obj:=PrimaryItem(I);Obj.Corners(A,B,C,D);
  if Segments91(First.X,First.Z,Last.X,Last.Z,A.X,A.Z,B.X,B.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,B.X,B.Z,C.X,C.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,C.X,C.Z,D.X,D.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,D.X,D.Z,A.X,A.Z,HitX,HitZ)then begin Result:=Obj;Exit;end;
 end;
 for I:=0 to SecondaryCount-1 do begin
  Obj:=SecondaryItem(I);Obj.Corners(A,B,C,D);
  if Segments91(First.X,First.Z,Last.X,Last.Z,A.X,A.Z,B.X,B.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,B.X,B.Z,C.X,C.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,C.X,C.Z,D.X,D.Z,HitX,HitZ)or
   Segments91(First.X,First.Z,Last.X,Last.Z,D.X,D.Z,A.X,A.Z,HitX,HitZ)then begin Result:=Obj;Exit;end;
 end;
end;
end.
