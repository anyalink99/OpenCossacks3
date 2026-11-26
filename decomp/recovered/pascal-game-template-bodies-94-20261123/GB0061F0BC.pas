unit GB0061F0BC;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Byte;
  Pad1: array[0..$50-$31-1] of Byte;
  F50: AnsiString;
  procedure sub_0061F0BC(const Name: AnsiString; Value: AnsiString);
end;
var
  dep_008FA310: array[0..4] of AnsiString;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Integer;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_00895358(const A: array of AnsiString; const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0061F0BC(const Name: AnsiString; Value: AnsiString);
begin
  if dep_0040BE30('Mode', Name) then
    F30 := dep_00895358(dep_008FA310, Value, 0)
  else if dep_0040BE30('ReachedEvent', Name) then
    F50 := Value;
end;
end.
