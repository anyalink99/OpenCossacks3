unit GB00865338;
// sym: TX.sub_00865338
interface
type
TRec = record Name: string; A, B: Integer; end;
TX = class(TObject)
  F4: array of TRec;
  function sub_00865338(const S: string): Integer;
end;
function dep_0040BE30(const A, B: string): Boolean;
implementation
function dep_0040BE30(const A, B: string): Boolean; begin Result := False; end;
function TX.sub_00865338(const S: string): Integer;
var I: Integer;
begin
  for I := High(F4) downto 0 do
    if dep_0040BE30(F4[I].Name, S) then begin Result := I; Exit; end;
  Result := -1;
end;
end.
