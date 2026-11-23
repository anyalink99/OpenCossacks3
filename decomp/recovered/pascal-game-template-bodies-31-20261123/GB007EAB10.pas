unit GB007EAB10;
interface
type
TV007EAB10 = class;
TW007EAB10_1 = class;
TW007EAB10_2 = class;
TV007EAB10 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007E9E34(P0: Integer): TW007EAB10_1;
  function sub_007EAB10(A: Integer): Integer;
end;
TW007EAB10_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007EAB10_2;
end;
TW007EAB10_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV007EAB10.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007EAB10.dep_007E9E34(P0: Integer): TW007EAB10_1;
begin Result := nil; end;
function TW007EAB10_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV007EAB10.sub_007EAB10(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_007E9E34(I1).FC.dep_0040BE30(A) then begin
Result := I1;
Break;
end;
end;
end;
end.
