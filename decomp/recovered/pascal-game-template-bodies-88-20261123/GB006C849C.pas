unit GB006C849C;
interface
type
TOb = class(TObject)
  function dep_00737EF4(const A: AnsiString): AnsiString;
  function dep_00738908(const A: AnsiString): AnsiString;
end;
TM = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: TOb;
end;
TG = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TM;
end;
function dep_00705944: TG;
function dep_0040CE48(const S: AnsiString): Integer;
function dep_0040D560(I: Integer): TDateTime;
function dep_0040FC98(const F: AnsiString; D: TDateTime): AnsiString;
function sub_006C849C(const A: AnsiString): AnsiString; pascal;
implementation
function TOb.dep_00737EF4(const A: AnsiString): AnsiString; begin end;
function TOb.dep_00738908(const A: AnsiString): AnsiString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040CE48(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040D560(I: Integer): TDateTime; begin Result := 0; end;
function dep_0040FC98(const F: AnsiString; D: TDateTime): AnsiString; begin end;
function sub_006C849C(const A: AnsiString): AnsiString; pascal;
var
  O: TOb;
begin
  O := dep_00705944.F4C.F190;
  Result := dep_0040FC98('dd/mm/yy hh:nn', dep_0040D560(dep_0040CE48(O.dep_00738908(O.dep_00737EF4(A)))));
end;
end.
