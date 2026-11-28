unit GB0088FAF8A;
interface
type
TX = class(TObject)
  Pad0: array[0..$114-5] of Byte;
  F114: Boolean;
  procedure sub_0088FAF8(V: Boolean);
end;
function dep_004AFB64(B: LongBool): Integer; stdcall;
implementation
function dep_004AFB64(B: LongBool): Integer; stdcall; begin Result := 0; end;
procedure TX.sub_0088FAF8(V: Boolean);
begin
  if V <> F114 then
  begin
    F114 := V;
    dep_004AFB64(V);
  end;
end;
end.
