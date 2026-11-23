unit GB005994B8;
interface
type
TV005994B8 = class;
TW005994B8_1 = class;
TV005994B8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW005994B8_1;
  function dep_00597FBC: Integer;
  function sub_005994B8(A: Integer): Integer;
end;
TW005994B8_1 = class(TObject)
  function dep_00424D50(P0: Integer): Integer;
end;
implementation
function TV005994B8.dep_00597FBC: Integer;
begin Result := 0; end;
function TW005994B8_1.dep_00424D50(P0: Integer): Integer;
begin Result := 0; end;
function TV005994B8.sub_005994B8(A: Integer): Integer;
begin
  if A >= 0 then begin
if A < dep_00597FBC then begin
Result := FC.dep_00424D50(A);
Exit;
end;
end;
  Result := 0;
end;
end.
