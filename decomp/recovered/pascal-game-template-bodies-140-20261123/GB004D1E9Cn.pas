unit GB004D1E9Cn;
interface
type
TV2 = record X, Y: Single; end;
TR = record W: Single; V: TV2; end;
TX = class(TObject)
  procedure dep_004D1DDC(const A: TV2; var B: TV2);
  procedure sub_004D1E9C(P1, P2: Pointer);
end;
function dep_004A215C(P: Pointer; S: Single): TR;
procedure dep_004A227C(P: Pointer; const V: TV2);
implementation
procedure TX.dep_004D1DDC(const A: TV2; var B: TV2); begin end;
function dep_004A215C(P: Pointer; S: Single): TR; begin end;
procedure dep_004A227C(P: Pointer; const V: TV2); begin end;
procedure TX.sub_004D1E9C(P1, P2: Pointer);
var A: TR;
begin
  repeat
  dep_004D1DDC(dep_004A215C(P1, 0).V, A.V);
  dep_004A227C(P2, A.V);
  until True;
end;
end.
