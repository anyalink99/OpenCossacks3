unit GB0088FC28;
interface
type
TX = class(TObject)
  Pad0: array[0..$13E-5] of Byte;
  F13E: Byte;
  procedure sub_0088FC28(V: Byte);
end;
var dep_008FB1E8: array[Byte] of Cardinal;
procedure dep_004AFB4C(M: Cardinal); stdcall;
implementation
procedure dep_004AFB4C(M: Cardinal); stdcall; begin end;
procedure TX.sub_0088FC28(V: Byte);
begin
  if V <> F13E then begin
    F13E := V;
    dep_004AFB4C(dep_008FB1E8[V]);
  end;
end;
end.
