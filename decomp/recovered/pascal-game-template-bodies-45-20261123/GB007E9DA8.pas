unit GB007E9DA8;
interface
type
TV007E9DA8 = class;
TW007E9DA8_1 = class;
TW007E9DA8_2 = class;
TV007E9DA8 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_007E9E34(P0: Integer): TW007E9DA8_1;
  function sub_007E9DA8(A: AnsiString; B: Integer): Integer;
end;
TW007E9DA8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW007E9DA8_2;
end;
TW007E9DA8_2 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
implementation
function TV007E9DA8.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007E9DA8.dep_007E9E34(P0: Integer): TW007E9DA8_1;
begin Result := nil; end;
function TW007E9DA8_2.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
function TV007E9DA8.sub_007E9DA8(A: AnsiString; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_007E9E34(I1).FC.dep_0040BE30(A) then begin
Result := Integer(dep_007E9E34(I1));
Break;
end;
end;
end;
end.
