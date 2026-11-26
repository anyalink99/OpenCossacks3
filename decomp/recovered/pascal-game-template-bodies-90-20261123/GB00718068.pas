unit GB00718068;
interface
type
TI = class(TObject)
  function dep_0086461C: AnsiString;
end;
TL = class(TObject)
  function dep_0056A934: Integer;
  function dep_0056A8A0(I: Integer): TI;
end;
TQ = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: Integer;
  Pad1: array[0..$5C-$50-1] of Byte;
  F5C: Integer;
end;
TR = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: TQ;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
  procedure sub_00718068(var S: AnsiString);
end;
implementation
function TI.dep_0086461C: AnsiString; begin end;
function TL.dep_0056A934: Integer; begin Result := 0; end;
function TL.dep_0056A8A0(I: Integer): TI; begin Result := nil; end;
function dep_00705944: TR; begin Result := nil; end;
function dep_006BE410(A, B: Integer): AnsiString; begin end;
function dep_006BE484(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_00718068(var S: AnsiString);
var I, A, B: Integer;
begin
  S := '';
  for I := 0 to F4C.dep_0056A934 - 1 do
    S := S + F4C.dep_0056A8A0(I).dep_0086461C;
  A := dep_00705944.F94.F4C;
  B := dep_00705944.F94.F5C;
  S := S + dep_006BE410(A, B);
  S := dep_006BE484(S);
end;
end.
