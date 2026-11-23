unit GB00864524;
interface
type
TV00864524 = class;
TW00864524_1 = class;
TV00864524 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00864524_1;
  function sub_00864524(A: Integer): Boolean;
end;
TW00864524_1 = class(TObject)
  function dep_00865328: Integer;
end;
implementation
function TW00864524_1.dep_00865328: Integer;
begin Result := 0; end;
function TV00864524.sub_00864524(A: Integer): Boolean;
begin
  if (A < 0) or (A >= F18.dep_00865328) then begin
Result := False;
Exit;
end;
  Result := True;
end;
end.
