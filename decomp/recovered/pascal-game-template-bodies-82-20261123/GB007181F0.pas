unit GB007181F0;
interface
type
TI = class(TObject)
  function dep_008645B4: Integer;
end;
TL = class(TObject)
  function dep_0056A934: Integer;
  function dep_0056A8A0(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TL;
end;
TB = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: Integer;
end;
TG = class(TObject)
  Pad0: array[0..$94-5] of Byte;
  F94: TB;
end;
function dep_00705944: TG;
function sub_007181F0(O: TX): Integer;
implementation
function TI.dep_008645B4: Integer; begin Result := 0; end;
function TL.dep_0056A934: Integer; begin Result := 0; end;
function TL.dep_0056A8A0(I: Integer): TI; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_007181F0(O: TX): Integer;
var I: Integer;
begin
  O := O;
  Result := 0;
  for I := 0 to O.F4C.dep_0056A934 - 1 do
    Result := Result + O.F4C.dep_0056A8A0(I).dep_008645B4;
  Result := Result + dep_00705944.F94.F5C;
end;
end.
