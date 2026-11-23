unit GB0071A6AC;
interface
type
TV0071A6AC = class;
TW0071A6AC_1 = class;
TV0071A6AC = class(TObject)
  F4: TW0071A6AC_1;
  function sub_0071A6AC: Integer;
end;
TW0071A6AC_1 = class(TObject)
  function dep_007101F8: Integer;
end;
implementation
function TW0071A6AC_1.dep_007101F8: Integer;
begin Result := 0; end;
function TV0071A6AC.sub_0071A6AC: Integer;
begin
  if F4 <> nil then begin
Result := F4.dep_007101F8;
Exit;
end;
  Result := 0;
end;
end.
