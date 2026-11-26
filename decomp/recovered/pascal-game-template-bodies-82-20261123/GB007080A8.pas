unit GB007080A8;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: AnsiString;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_007080A8(L: TL; const S: AnsiString): Boolean;
implementation
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_007080A8(L: TL; const S: AnsiString): Boolean;
var I: Integer; SA: Pointer absolute S; RA: Boolean absolute Result;
begin
  Result := False;
  if L <> nil then
    for I := 0 to L.dep_008959B0 - 1 do
      if dep_0040BE30(S, L.dep_00895D5C(I).F10) then begin
        Result := True;
        Break;
      end;
end;
end.
