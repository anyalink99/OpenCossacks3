unit GB00515D34;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
  procedure sub_00515D34(V: Single);
end;
function dep_004A6E64(V, A, B: Single): Single;
implementation
function dep_004A6E64(V, A, B: Single): Single; begin Result := 0; end;
procedure TX.sub_00515D34(V: Single);
begin
  F30 := dep_004A6E64(V, 1, 60);
end;
end.
