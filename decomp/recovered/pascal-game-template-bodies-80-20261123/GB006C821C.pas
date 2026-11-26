unit GB006C821C;
interface
type
TO190 = class(TObject)
  function dep_00737FB8(A: Integer): AnsiString;
  function dep_00738764(const S: AnsiString): AnsiString;
end;
T4C = class(TObject)
  Pad0: array[0..$190-4-1] of Byte;
  F190: TO190;
end;
TG = class(TObject)
  Pad0: array[0..$4C-4-1] of Byte;
  F4C: T4C;
end;
function dep_00705944: TG;
function dep_0040CE48(const S: AnsiString): Integer;
function dep_0040D560(A: Integer): Double;
function dep_0040FC98(const Fmt: AnsiString; DT: Double): AnsiString;
function sub_006C821C(A: Integer): AnsiString; pascal;
implementation
function TO190.dep_00737FB8(A: Integer): AnsiString; begin end;
function TO190.dep_00738764(const S: AnsiString): AnsiString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040CE48(const S: AnsiString): Integer; begin Result := 0; end;
function dep_0040D560(A: Integer): Double; begin Result := 0; end;
function dep_0040FC98(const Fmt: AnsiString; DT: Double): AnsiString; begin end;
function sub_006C821C(A: Integer): AnsiString; pascal;
var O: TO190;
begin
  O := dep_00705944.F4C.F190;
  Result := dep_0040FC98('dd/mm/yy hh:nn', dep_0040D560(dep_0040CE48(O.dep_00738764(O.dep_00737FB8(A)))));
end;
end.
