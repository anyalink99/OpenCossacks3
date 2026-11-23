unit GB007A4EA8;
interface
type
TV007A4EA8 = class;
TW007A4EA8_1 = class;
TW007A4EA8_2 = class;
TW007A4EA8_3 = class;
TV007A4EA8 = class(TObject)
  F4: TW007A4EA8_2;
  function dep_007A4E88: Integer;
  function sub_007A4EA8(A: TW007A4EA8_3): Integer;
end;
TW007A4EA8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TW007A4EA8_2 = class(TObject)
  function dep_0089DF30(P0: Integer): TW007A4EA8_1;
end;
TW007A4EA8_3 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV007A4EA8.dep_007A4E88: Integer;
begin Result := 0; end;
function TW007A4EA8_2.dep_0089DF30(P0: Integer): TW007A4EA8_1;
begin Result := nil; end;
function TW007A4EA8_3.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV007A4EA8.sub_007A4EA8(A: TW007A4EA8_3): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_007A4E88;
  for I1 := 0 to (L0 - 1) do begin
if A.dep_0040BE30(F4.dep_0089DF30(I1).FC) then begin
Result := I1;
Break;
end;
end;
end;
end.
