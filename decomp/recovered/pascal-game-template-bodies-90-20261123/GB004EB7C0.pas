unit GB004EB7C0;
interface
type
TA = array[0..255] of Pointer;
TX = class(TObject)
  procedure M(B: Byte);
end;
var dep_008FC9F4: ^TA;
procedure dep_004AFB8C(P: Pointer); stdcall;
implementation
procedure dep_004AFB8C(P: Pointer); stdcall; begin end;
procedure TX.M(B: Byte);
begin
  dep_004AFB8C(dep_008FC9F4^[B]);
end;
end.
