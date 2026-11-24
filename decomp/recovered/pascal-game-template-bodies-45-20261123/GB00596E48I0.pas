unit GB00596E48I0;
interface
type
TW00596E48_0 = class;
TV00596E48 = class;
TW00596E48_2 = class;
TW00596E48_3 = class;
TW00596E48_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00596E48 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00596E48_0;
  function dep_00596D9C(P0: Integer): TW00596E48_2;
  function sub_00596E48(A: AnsiString; B: Integer): Integer;
end;
TW00596E48_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00596E48_3;
end;
TW00596E48_3 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00596E48.dep_00596D9C(P0: Integer): TW00596E48_2;
begin Result := nil; end;
function TW00596E48_3.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00596E48.sub_00596E48(A: AnsiString; B: Integer): Integer;
var I1: Integer;
begin
  Result := 0;
  for I1 := 0 to ((F14.FC) - 1) do begin
if dep_00596D9C(I1).FA0.dep_0040BE30(A) then begin
Result := Integer(dep_00596D9C(I1));
Break;
end;
end;
end;
end.
