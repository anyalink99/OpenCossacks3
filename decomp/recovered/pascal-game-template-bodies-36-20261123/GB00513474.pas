unit GB00513474;
interface
type
TV00513474 = class;
TW00513474_1 = class;
TV00513474 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TW00513474_1;
  function sub_00513474: Integer;
end;
TW00513474_1 = class(TObject)
  function dep_00406B74: Integer;
end;
implementation
function TW00513474_1.dep_00406B74: Integer;
begin Result := 0; end;
function TV00513474.sub_00513474: Integer;
begin
  if F2C.dep_00406B74 > 0 then begin
Result := Integer(F2C);
Exit;
end;
  Result := 0;
end;
end.
