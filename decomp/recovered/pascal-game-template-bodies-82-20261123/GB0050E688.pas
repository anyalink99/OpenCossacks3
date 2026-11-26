unit GB0050E688;
interface
type
TV = record X, Y, Z: Single end;
function dep_004A2504(const A, B: TV): TV;
function dep_004A29D0(const A, B: TV): Single;
function dep_004A368C(const A: TV; S: Single): TV;
procedure dep_004A2338(const A, B: TV; var R: TV);
procedure sub_0050E688(const A, B, C: TV; var D: TV);
implementation
function dep_004A2504(const A, B: TV): TV; begin end;
function dep_004A29D0(const A, B: TV): Single; begin Result := 0; end;
function dep_004A368C(const A: TV; S: Single): TV; begin end;
procedure dep_004A2338(const A, B: TV; var R: TV); begin end;
procedure sub_0050E688(const A, B, C: TV; var D: TV);
var S: Single; T1, T2: TV;
begin
  T1 := dep_004A2504(A, B);
  S := dep_004A29D0(C, T1);
  T2 := dep_004A368C(C, S);
  dep_004A2338(B, T2, D);
end;
end.
