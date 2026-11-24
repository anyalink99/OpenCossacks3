unit GB00599A38;
interface
type
TV00599A38 = class;
TW00599A38_1 = class;
TW00599A38_2 = class;
TW00599A38_3 = class;
TV00599A38 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00599A38_3;
  function dep_00599B04: Integer;
  function sub_00599A38(A: AnsiString; B: Integer): Integer;
end;
TW00599A38_1 = class(TObject)
  F4: TW00599A38_2;
end;
TW00599A38_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00599A38_3 = class(TObject)
  function dep_00424D50(P0: Integer): TW00599A38_1;
end;
implementation
function TV00599A38.dep_00599B04: Integer;
begin Result := 0; end;
function TW00599A38_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TW00599A38_3.dep_00424D50(P0: Integer): TW00599A38_1;
begin Result := nil; end;
function TV00599A38.sub_00599A38(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00599B04;
  for I1 := 0 to (L0 - 1) do begin
if F30.dep_00424D50(I1).F4.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
