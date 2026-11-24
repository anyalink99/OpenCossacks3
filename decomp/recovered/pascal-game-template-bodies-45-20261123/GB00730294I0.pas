unit GB00730294I0;
interface
type
TV00730294 = class;
TW00730294_1 = class;
TW00730294_2 = class;
TV00730294 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00730250(P0: Integer): TW00730294_1;
  function sub_00730294(A: AnsiString; B: Integer): Integer;
end;
TW00730294_1 = class(TObject)
  F4: TW00730294_2;
end;
TW00730294_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00730294.dep_00730250(P0: Integer): TW00730294_1;
begin Result := nil; end;
function TW00730294_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00730294.sub_00730294(A: AnsiString; B: Integer): Integer;
var I1: Integer;
begin
  Result := 0;
  for I1 := 0 to ((FC) - 1) do begin
if dep_00730250(I1).F4.dep_0040BE30(A) then begin
Result := Integer(dep_00730250(I1));
Break;
end;
end;
end;
end.
