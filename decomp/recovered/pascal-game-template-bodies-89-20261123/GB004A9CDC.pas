unit GB004A9CDC;
interface
type
TV2 = record X, Y: Single; end;
TV3 = record X, Y, Z: Single; end;
TX = class(TObject)
  procedure dep_004A9C10(const V: TV3);
  procedure sub_004A9CDC(const V: TV2);
end;
function dep_004A2144(A, B, C: Single): TV3;
implementation
function dep_004A2144(A, B, C: Single): TV3; begin end;
procedure TX.dep_004A9C10(const V: TV3); begin end;
procedure TX.sub_004A9CDC(const V: TV2);
begin
  dep_004A9C10(dep_004A2144(V.X, V.Y, 0));
end;
end.
