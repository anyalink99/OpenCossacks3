unit GB00883EA0;
//SYM TX.sub_00883EA0
interface
type
TPA = array[0..1000] of TObject;
TL = class(TObject) F4: Integer; F8: ^TPA; FC: Integer; end;
TX = class(TObject)
  Pad0: array[0..$48-5] of Byte;
  F48: TL;
  procedure sub_00883EA0;
end;
implementation
procedure TX.sub_00883EA0;
begin
  while F48.FC > 0 do F48.F8^[0].Free;
end;
end.
