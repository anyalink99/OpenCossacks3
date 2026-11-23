unit GB00846764;
interface
type
TW00846764_0 = class;
TW00846764_0 = class(TObject)
  Pad0: array[0..4] of Byte;
  F9: Boolean;
end;
TV00846764 = class(TObject) function sub_00846764(A: TW00846764_0): Boolean; end;
implementation
function TV00846764.sub_00846764(A: TW00846764_0): Boolean;
begin
  if (A <> nil) and (not A.F9) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
