unit GB00822288;
interface
type
TV00822288 = class;
TV00822288 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  function sub_00822288(A: Integer): Boolean;
end;
implementation
function TV00822288.sub_00822288(A: Integer): Boolean;
begin
  if (A >= 0) and (A < FA8) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.
