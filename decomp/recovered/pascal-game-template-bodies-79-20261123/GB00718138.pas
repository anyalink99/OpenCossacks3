unit GB00718138;
interface
type
TIt = class(TObject) end;
TL = class(TObject)
  function dep_0056A934: Integer;
  function dep_0056A8A0(I: Integer): TIt;
end;
TG = class(TObject)
  Pad0: array[0..139] of Byte;
  F90: AnsiString;
end;
TV00718138 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TL;
  procedure M(var S: AnsiString);
end;
function dep_008646D8(X: TIt): AnsiString;
function dep_00705944: TG;
function dep_006BE484(const S: AnsiString): AnsiString;
implementation
function TL.dep_0056A934: Integer; begin Result := 0; end;
function TL.dep_0056A8A0(I: Integer): TIt; begin Result := nil; end;
function dep_008646D8(X: TIt): AnsiString; begin end;
function dep_00705944: TG; begin Result := nil; end;
function dep_006BE484(const S: AnsiString): AnsiString; begin end;
procedure TV00718138.M(var S: AnsiString);
var I: Integer;
begin
  S := '';
  for I := 0 to F4C.dep_0056A934 - 1 do
    S := S + dep_008646D8(F4C.dep_0056A8A0(I));
  S := S + dep_006BE484(dep_00705944.F90);
  S := dep_006BE484(S);
end;
end.
