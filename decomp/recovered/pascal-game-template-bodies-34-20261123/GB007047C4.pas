unit GB007047C4;
interface
type
TV007047C4 = class;
TV007047C4 = class(TObject)
  Pad0: array[0..643] of Byte;
  F288: Integer;
  F28C: Integer;
  function sub_007047C4: Boolean;
end;
implementation
function TV007047C4.sub_007047C4: Boolean;
begin
  if (F288 = 0) and (F28C = 0) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
