unit GB00596DC4I0;
interface
type
TW00596DC4_0 = class;
TV00596DC4 = class;
TW00596DC4_2 = class;
TW00596DC4_3 = class;
TW00596DC4_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV00596DC4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00596DC4_0;
  function dep_00596D9C(P0: Integer): TW00596DC4_2;
  function sub_00596DC4(A: AnsiString; B: Integer): Integer;
end;
TW00596DC4_2 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00596DC4_3;
end;
TW00596DC4_3 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV00596DC4.dep_00596D9C(P0: Integer): TW00596DC4_2;
begin Result := nil; end;
function TW00596DC4_3.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV00596DC4.sub_00596DC4(A: AnsiString; B: Integer): Integer;
var I1: Integer;
begin
  Result := -1;
  for I1 := 0 to ((F14.FC) - 1) do begin
if dep_00596D9C(I1).FA0.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
