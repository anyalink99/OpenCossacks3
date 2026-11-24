unit GB008984F0;
interface
type
TV008984F0 = class;
TW008984F0_1 = class;
TV008984F0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): TW008984F0_1;
  function sub_008984F0(A: AnsiString; B: Integer): Integer;
end;
TW008984F0_1 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
implementation
function TV008984F0.dep_008959B0: Integer;
begin Result := 0; end;
function TV008984F0.dep_00895D5C(P0: Integer): TW008984F0_1;
begin Result := nil; end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
function TV008984F0.sub_008984F0(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer; L2: TW008984F0_1;
begin
  Result := -1;
  L0 := dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_00895D5C(I1);
if dep_0040BE30(A, L2.F10) then begin
Result := I1;
Break;
end;
end;
end;
end.
