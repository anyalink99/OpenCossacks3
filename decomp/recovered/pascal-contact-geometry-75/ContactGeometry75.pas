unit ContactGeometry75;
{$C-}{$R-}{$Q-}{$B-}
interface
uses GroupGeometry;
const InsideRegionClass=1;
function Distance(A,B:PGroup):Single;
procedure UpdateBounds(A:PGroup);
function PointClass(const A,B,C,D:TVector3;X,Z:Single):Integer;
function SegmentDistance(const A,B,C,D:TVector3):Single;
implementation
uses SysUtils;
procedure UpdateBounds(A:PGroup);begin raise Exception.Create('Uninstalled native bounds boundary');end;
function PointClass(const A,B,C,D:TVector3;X,Z:Single):Integer;begin raise Exception.Create('Uninstalled native point boundary');end;
function SegmentDistance(const A,B,C,D:TVector3):Single;begin raise Exception.Create('Uninstalled native segment boundary');end;
function Distance(A,B:PGroup):Single;
var D:Single;PA,PB:array[0..3]of TVector3;I,J:Integer;
begin
 Result:=3.4e38;UpdateBounds(A);UpdateBounds(B);
 PA[0]:=TopLeft(A);PA[1]:=TopRight(A);PA[2]:=BottomRight(A);PA[3]:=BottomLeft(A);
 PB[0]:=TopLeft(B);PB[1]:=TopRight(B);PB[2]:=BottomRight(B);PB[3]:=BottomLeft(B);
 if PointClass(PA[0],PA[1],PA[2],PA[3],PB[0].X,PB[0].Z)=InsideRegionClass then Result:=0
 else if PointClass(PB[0],PB[1],PB[2],PB[3],PA[0].X,PA[0].Z)=InsideRegionClass then Result:=0
 else for I:=0 to 3 do for J:=0 to 3 do begin
 D:=SegmentDistance(PA[I],PA[(I+1)mod 4],PB[J],PB[(J+1)mod 4]);
 if D<Result then Result:=D;
 end;
end;
end.
