unit GB00718234;
interface
type
TOb = class(TObject)
  Pad0: array[0..$90-5] of Byte;
  F90: AnsiString;
end;
TL = class(TObject)
  function dep_0056A934: Integer;
  function dep_0056A8A0(I: Integer): TObject;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
  function sub_00718234: Integer;
end;
function dep_008645E8(O: TObject): Integer;
function dep_00705944: TOb;
implementation
function TL.dep_0056A934: Integer; begin Result := 0; end;
function TL.dep_0056A8A0(I: Integer): TObject; begin Result := nil; end;
function dep_008645E8(O: TObject): Integer; begin Result := 0; end;
function dep_00705944: TOb; begin Result := nil; end;
function TX.sub_00718234: Integer;
var I: Integer;
begin
  Result := 0;
  for I := 0 to F4C.dep_0056A934 - 1 do
    Result := Result + dep_008645E8(F4C.dep_0056A8A0(I));
  Result := Result + Length(dep_00705944.F90);
end;
end.
