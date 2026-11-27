unit GB004A3B00a;
interface
type
TM = array[0..15] of Single;
function dep_004A3F34(B: Pointer; D: Single): TM;
procedure dep_004A4814(A: Pointer; const M: TM; C: Pointer);
procedure sub_004A3B00(A, B, C: Pointer; D: Single);
implementation
function dep_004A3F34(B: Pointer; D: Single): TM; begin end;
procedure dep_004A4814(A: Pointer; const M: TM; C: Pointer); begin end;
procedure sub_004A3B00(A, B, C: Pointer; D: Single);
var M: TM;
begin
  M := dep_004A3F34(B, D);
  dep_004A4814(A, M, Pointer(Integer(C) * 1));
end;
end.
