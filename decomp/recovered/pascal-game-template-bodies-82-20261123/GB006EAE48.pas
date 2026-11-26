unit GB006EAE48;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TI;
end;
TG = class(TObject)
  function dep_0070643C(L: TL): Pointer;
end;
var
  dep_008FC930: ^AnsiString;
function dep_00705944: TG;
function sub_006EAE48(L: TL; I: Integer): AnsiString; stdcall;
implementation
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TI; begin Result := nil; end;
function TG.dep_0070643C(L: TL): Pointer; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function sub_006EAE48(L: TL; I: Integer): AnsiString; stdcall;
begin
  if (dep_00705944.dep_0070643C(L) <> nil) and (I >= 0) and (I < L.dep_008959B0) then
    Result := L.dep_00895D5C(I).F10
  else
    Result := dep_008FC930^;
end;
end.
