unit GB0082839C;
interface
type
TV0082839C = class;
TV0082839C = class(TObject)
  Pad0: array[0..325] of Byte;
  F14A: Boolean;
  procedure dep_00822480;
  procedure sub_0082839C;
end;
implementation
procedure TV0082839C.dep_00822480;
begin end;
procedure TV0082839C.sub_0082839C;
begin
  if not F14A then Exit;
  dep_00822480;
end;
end.
