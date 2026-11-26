unit GB00873284;
interface
type
TX = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TDateTime;
  function sub_00873284: TDateTime;
end;
implementation
function TX.sub_00873284: TDateTime;
begin
  Result := F8;
end;
end.
