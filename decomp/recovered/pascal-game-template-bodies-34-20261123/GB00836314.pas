unit GB00836314;
interface
type
TV00836314 = class;
TW00836314_1 = class;
TW00836314_2 = class;
TV00836314 = class(TObject)
  F4: TW00836314_1;
  function sub_00836314: Integer;
end;
TW00836314_1 = class(TObject)
  Pad0: array[0..131] of Byte;
  F88: TW00836314_2;
end;
TW00836314_2 = class(TObject)
  function dep_00835268: Integer;
end;
implementation
function TW00836314_2.dep_00835268: Integer;
begin Result := 0; end;
function TV00836314.sub_00836314: Integer;
begin
  if F4 <> nil then begin
Result := F4.F88.dep_00835268;
Exit;
end;
  Result := 0;
end;
end.
