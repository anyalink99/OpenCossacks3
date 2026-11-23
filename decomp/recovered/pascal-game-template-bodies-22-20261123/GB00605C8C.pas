unit GB00605C8C;
interface
type
TV00605C8C = class;
TV00605C8C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  procedure dep_00605C44(P0: Integer);
  function sub_00605C8C: Integer;
end;
implementation
procedure TV00605C8C.dep_00605C44(P0: Integer);
begin end;
function TV00605C8C.sub_00605C8C: Integer;
begin
  dep_00605C44((F14 + 1));
  Result := F14;
end;
end.
