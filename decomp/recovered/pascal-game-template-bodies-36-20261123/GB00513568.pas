unit GB00513568;
interface
type
TV00513568 = class;
TW00513568_1 = class;
TV00513568 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00513568_1;
  function sub_00513568: Integer;
end;
TW00513568_1 = class(TObject)
  function dep_00406B74: Integer;
end;
implementation
function TW00513568_1.dep_00406B74: Integer;
begin Result := 0; end;
function TV00513568.sub_00513568: Integer;
begin
  if F10.dep_00406B74 > 0 then begin
Result := Integer(F10);
Exit;
end;
  Result := 0;
end;
end.
