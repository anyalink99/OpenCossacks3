unit GB00717B7C;
interface
type
TW00717B7C_0 = class;
TW00717B7C_1 = class;
TV00717B7C = class;
TW00717B7C_0 = class(TObject)
  function dep_007D761C: Integer;
  procedure dep_007D75B8;
end;
TW00717B7C_1 = class(TObject)
  F4: TW00717B7C_0;
end;
TV00717B7C = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW00717B7C_1;
  procedure sub_00717B7C;
end;
implementation
function TW00717B7C_0.dep_007D761C: Integer;
begin Result := 0; end;
procedure TW00717B7C_0.dep_007D75B8;
begin end;
procedure TV00717B7C.sub_00717B7C;
begin
  if F5C.F4.dep_007D761C <= 0 then Exit;
  F5C.F4.dep_007D75B8;
end;
end.
