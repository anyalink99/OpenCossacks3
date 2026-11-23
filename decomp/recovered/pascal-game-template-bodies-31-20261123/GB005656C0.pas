unit GB005656C0;
interface
type
TV005656C0 = class;
TV005656C0 = class(TObject)
  Pad0: array[0..343] of Byte;
  F15C: Integer;
  function dep_0056566C(P0: Integer): Boolean;
  function dep_005658F4(P0: Integer): Integer;
  function sub_005656C0: Integer;
end;
implementation
function TV005656C0.dep_0056566C(P0: Integer): Boolean;
begin Result := False; end;
function TV005656C0.dep_005658F4(P0: Integer): Integer;
begin Result := 0; end;
function TV005656C0.sub_005656C0: Integer;
begin
  if dep_0056566C(F15C) then begin
Result := dep_005658F4(F15C);
Exit;
end;
  Result := 0;
end;
end.
