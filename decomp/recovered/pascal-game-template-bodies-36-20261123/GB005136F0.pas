unit GB005136F0;
interface
type
TV005136F0 = class;
TW005136F0_1 = class;
TV005136F0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW005136F0_1;
  function sub_005136F0: Integer;
end;
TW005136F0_1 = class(TObject)
  function dep_00406B74: Integer;
end;
implementation
function TW005136F0_1.dep_00406B74: Integer;
begin Result := 0; end;
function TV005136F0.sub_005136F0: Integer;
begin
  if F10.dep_00406B74 > 0 then begin
Result := Integer(F10);
Exit;
end;
  Result := 0;
end;
end.
