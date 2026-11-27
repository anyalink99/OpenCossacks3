unit GB004A3B34a;
interface
type
TM = array[0..15] of Single;
function dep_004A3F34(B: Pointer; D: Single): TM;
procedure dep_004A4910(A: Pointer; const M: TM; C: Pointer);
procedure sub_004A3B34(A, B, C: Pointer; D: Single);
implementation
function dep_004A3F34(B: Pointer; D: Single): TM; begin end;
procedure dep_004A4910(A: Pointer; const M: TM; C: Pointer); begin end;
procedure sub_004A3B34(A, B, C: Pointer; D: Single);
var M: TM;
begin
  M := dep_004A3F34(B, D);
  dep_004A4910(A, M, Pointer(Integer(C) * 1));
end;
end.
