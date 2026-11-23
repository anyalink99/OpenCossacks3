unit GB00571FB0;
interface
type
TV00571FB0 = class;
TV00571FB0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  Pad1: array[0..775] of Byte;
  F328: Boolean;
  function sub_00571FB0: Integer;
end;
implementation
function TV00571FB0.sub_00571FB0: Integer;
begin
  if not F328 then begin
Result := F1C;
Exit;
end;
  Result := 32768;
end;
end.
