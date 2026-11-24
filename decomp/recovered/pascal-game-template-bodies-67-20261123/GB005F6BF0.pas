unit GB005F6BF0;
interface
type
TV005F6BF0 = class;
TW005F6BF0_1 = class;
TW005F6BF0_2 = class;
TV005F6BF0 = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(P0: Integer): TW005F6BF0_1;
  function sub_005F6BF0(A: Integer): Integer;
end;
TW005F6BF0_1 = class(TObject)
  Pad0: array[0..367] of Byte;
  F174: TW005F6BF0_2;
end;
TW005F6BF0_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
TC005F659C = class(TW005F6BF0_1) end;
implementation
function TV005F6BF0.dep_004C9D90: Integer;
begin Result := 0; end;
function TV005F6BF0.dep_004C9D70(P0: Integer): TW005F6BF0_1;
begin Result := nil; end;
function TW005F6BF0_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV005F6BF0.sub_005F6BF0(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  L0 := dep_004C9D90;
  for I1 := 0 to (L0 - 1) do begin
if ((dep_004C9D70(I1) is TC005F659C)) and (dep_004C9D70(I1).F174.dep_0040BE30(A)) then begin
Result := Integer(dep_004C9D70(I1));
Exit;
end;
end;
  Result := 0;
end;
end.
