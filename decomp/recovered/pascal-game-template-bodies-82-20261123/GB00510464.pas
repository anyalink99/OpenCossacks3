unit GB00510464;
interface
type
TX = class(TObject)
  procedure dep_004A2188(X: Single; Y: Single; Z: Single);
  procedure sub_00510464(A: Single);
end;
function dep_004A64B8(V: Extended): Extended;
implementation
function dep_004A64B8(V: Extended): Extended; begin Result := 0; end;
procedure TX.dep_004A2188(X: Single; Y: Single; Z: Single); begin end;
procedure TX.sub_00510464(A: Single);
begin
  dep_004A2188(Cos(dep_004A64B8(A + 90)), 0, -Sin(dep_004A64B8(A + 90)));
end;
end.
