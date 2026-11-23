unit GB0056566C;
interface
type
TV0056566C = class;
TW0056566C_1 = class;
TV0056566C = class(TObject)
  Pad0: array[0..339] of Byte;
  F158: TW0056566C_1;
  function sub_0056566C(A: Integer): Boolean;
end;
TW0056566C_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
implementation
function TV0056566C.sub_0056566C(A: Integer): Boolean;
begin
  if (F158 = nil) or (A < 0) or (A >= F158.FC) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
