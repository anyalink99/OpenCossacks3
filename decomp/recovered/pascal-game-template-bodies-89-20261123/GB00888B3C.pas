unit GB00888B3C;
interface
var dep_008FAFA4: array[0..2] of AnsiString;
function sub_00888B3C(const S: AnsiString; B: Byte): Byte;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00888B3C(const S: AnsiString; B: Byte): Byte;
var I: Byte;
begin
  Result := B;
  for I := 0 to 2 do
    if dep_0040BE30(S, dep_008FAFA4[I]) then begin
      Result := I;
      Break;
    end;
end;
end.
