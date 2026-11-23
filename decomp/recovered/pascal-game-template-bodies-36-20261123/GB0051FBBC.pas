unit GB0051FBBC;
interface
type
TV0051FBBC = class;
TW0051FBBC_1 = class;
TV0051FBBC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0051FBBC_1;
  function sub_0051FBBC: Integer;
end;
TW0051FBBC_1 = class(TObject)
  procedure V0; virtual;
  function V1: Integer; virtual;
end;
implementation
procedure TW0051FBBC_1.V0;
begin end;
function TW0051FBBC_1.V1: Integer;
begin Result := 0; end;
function TV0051FBBC.sub_0051FBBC: Integer;
begin
  if F8 <> nil then begin
Result := F8.V1;
Exit;
end;
  Result := 0;
end;
end.
