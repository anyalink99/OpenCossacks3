unit GB00731414;
interface
type
TV00731414 = class;
TW00731414_1 = class;
TW00731414_2 = class;
TV00731414 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00731360(P0: Integer): TW00731414_1;
  function sub_00731414(A: AnsiString; B: Integer): Integer;
end;
TW00731414_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00731414_2;
end;
TW00731414_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00731414.dep_00425DDC: Integer;
begin Result := 0; end;
function TV00731414.dep_00731360(P0: Integer): TW00731414_1;
begin Result := nil; end;
function TW00731414_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00731414.sub_00731414(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_00731360(I1).FC.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
