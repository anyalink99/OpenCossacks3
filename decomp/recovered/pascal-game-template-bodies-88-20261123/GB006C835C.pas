unit GB006C835C;
interface
type
TL = class(TObject)
  function dep_00737D78(A: Integer): AnsiString;
  function dep_00738834(const A: AnsiString): AnsiString;
end;
TK = class(TObject)
  Pad: array[0..$190-4-1] of Byte;
  F190: TL;
end;
TM = class(TObject)
  Pad: array[0..$4C-4-1] of Byte;
  F4C: TK;
end;
function dep_00705944: TM;
function dep_0040CE48(const S: AnsiString): Integer;
function dep_0040D560(A: Integer): Double;
function dep_0040FC98(const F: AnsiString; D: Double): AnsiString;
function sub_006C835C(A: Integer): AnsiString; pascal;
implementation
function TL.dep_00737D78(A: Integer): AnsiString; begin end;
function TL.dep_00738834(const A: AnsiString): AnsiString; begin end;
function dep_00705944: TM; begin Result := nil; end;
function dep_0040CE48(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040D560(A: Integer): Double; begin Result := 0; end;
function dep_0040FC98(const F: AnsiString; D: Double): AnsiString; begin end;
function sub_006C835C(A: Integer): AnsiString; pascal;
var L: TL;
begin
  L := dep_00705944.F4C.F190;


  Result := dep_0040FC98('dd/mm/yy hh:nn', dep_0040D560(dep_0040CE48(L.dep_00738834(L.dep_00737D78(A)))));
end;
end.
