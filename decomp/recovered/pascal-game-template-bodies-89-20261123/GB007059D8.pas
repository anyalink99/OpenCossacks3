unit GB007059D8;
//SYM sub_007059D8
interface
type
TP = procedure(A: Integer; B: Single); stdcall;
TR4 = record X: Single; end;
procedure sub_007059D8(P: TP; A: TR4);
implementation
procedure sub_007059D8(P: TP; A: TR4);
var AA: TR4 absolute A; PA: Pointer absolute P;
begin
  P(0, A.X);
end;
end.
