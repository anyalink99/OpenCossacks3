//@sub_0056F4BC
unit GB0056F4BC;
interface
type
TF0 = function: Pointer; cdecl;
TF1 = function(P: Pointer): Pointer; cdecl;
TP1 = procedure(P: Pointer); cdecl;
var dep_0090359C: TF0;
var dep_009035A0: TF1;
var dep_00903598: TP1;
var dep_009035A8: TP1;
procedure sub_0056F4BC;
implementation
procedure sub_0056F4BC;
var H, P: Pointer;
begin
  H := dep_0090359C;
  P := dep_009035A0(H);
  dep_00903598(H);
  dep_009035A8(P);
end;
end.
