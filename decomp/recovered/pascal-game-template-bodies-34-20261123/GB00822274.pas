unit GB00822274;
interface
type
TV00822274 = class;
TV00822274 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
  function sub_00822274(A: Integer): Boolean;
end;
implementation
function TV00822274.sub_00822274(A: Integer): Boolean;
begin
  if (A >= 0) and (A < FA4) then begin
Result := True;
Exit;
end;
  Result := False;
end;
end.
