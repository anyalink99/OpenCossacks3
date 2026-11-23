unit GB005E1680;
interface
type
TV005E1680 = class;
TW005E1680_1 = class;
TW005E1680_2 = class;
TW005E1680_3 = class;
TV005E1680 = class(TObject)
  F4: TW005E1680_1;
  function sub_005E1680: Integer;
end;
TW005E1680_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW005E1680_2;
end;
TW005E1680_2 = class(TObject)
  F4: TW005E1680_3;
end;
TW005E1680_3 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
implementation
function TV005E1680.sub_005E1680: Integer;
begin
  if (F4 <> nil) and (F4.F8 <> nil) and (F4.F8.F4 <> nil) then begin
Result := F4.F8.F4.F8;
Exit;
end;
  Result := 0;
end;
end.
