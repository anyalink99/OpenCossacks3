unit PilotUnit03;
interface
type
 PData = ^TData;
 TData = packed record case Integer of
  0: (I: array[0..4095] of Integer);
  1: (U: array[0..4095] of Cardinal);
  2: (B: array[0..16383] of Byte);
  3: (W: array[0..8191] of Word);
  4: (P: array[0..4095] of PData);
  5: (Q: array[0..2047] of Int64);
  6: (S: array[0..4095] of Single);
  7: (D: array[0..2047] of Double);
 end;
 TPoint = packed record X,Y: SmallInt; Cost: Integer; end; PPoint=^TPoint;
 PInt64Value=^Int64;

function sub_00551BD8(var A:TData):Integer;

implementation
function sub_00551BD8(var A:TData):Integer;
var R,Bound,Delta:Integer;
begin
case A.B[$104] of
2,3: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if Bound<R then begin
 R:=R-Bound-1+A.I[$E4 div 4]; if R>Bound then R:=Bound; end; end;
0,1: begin R:=A.I[$F0 div 4]+1; Bound:=A.I[$E8 div 4]; if Bound<R then R:=Bound; end;
4,5: begin R:=A.I[$F0 div 4]-1; Bound:=A.I[$E4 div 4]; if Bound>R then begin
 Delta:=Bound-R-1; R:=A.I[$E8 div 4]; Dec(R,Delta); if R<Bound then R:=Bound; end; end;
else R:=A.I[$F0 div 4]; end; Result:=R;
end;
end.
