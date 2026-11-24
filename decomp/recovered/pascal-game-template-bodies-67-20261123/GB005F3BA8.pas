unit GB005F3BA8;
interface
type
TV005F3BA8 = class;
TW005F3BA8_1 = class;
TW005F3BA8_2 = class;
TV005F3BA8 = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): TW005F3BA8_1;
  function sub_005F3BA8(A: Integer): Integer;
end;
TW005F3BA8_1 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: TW005F3BA8_2;
  Pad1: array[0..239] of Byte;
  F18C: Integer;
end;
TW005F3BA8_2 = class(TObject)

end;
implementation
function TV005F3BA8.dep_004C9D90: Integer;
begin Result := 0; end;
function TV005F3BA8.dep_004C9D70(P0: Integer): TW005F3BA8_1;
begin Result := nil; end;
function TV005F3BA8.sub_005F3BA8(A: Integer): Integer;
var I1: Integer;
begin
  for I1 := (dep_004C9D90 - 1) downto 0 do begin
if (TObject(dep_004C9D70(I1).F98) = Self) and (A = dep_004C9D70(I1).F18C) then begin
Result := Integer(dep_004C9D70(I1));
Exit;
end;
end;
  Result := 0;
end;
end.
