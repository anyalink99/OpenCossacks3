unit GB00509114;
interface
type
TV00509114 = class;
TW00509114_1 = class;
TW00509114_2 = class;
TV00509114 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00509114_1;
  function sub_00509114: Boolean;
end;
TW00509114_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00509114_2;
end;
TW00509114_2 = class(TObject)
  function dep_004EFD28: Boolean;
end;
implementation
function TW00509114_2.dep_004EFD28: Boolean;
begin Result := False; end;
function TV00509114.sub_00509114: Boolean;
var L0: TW00509114_1;
begin
  L0 := F10;
  if (L0 <> nil) and (L0.F18.dep_004EFD28) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
