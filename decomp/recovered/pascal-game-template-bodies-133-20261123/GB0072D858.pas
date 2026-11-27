unit GB0072D858;
interface
type
TN = class(TObject)
  function dep_00896BAC(const S: AnsiString; D: Integer): AnsiString;
end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TXTileCover = record A: Integer; S: AnsiString; end;
TX = class(TObject)
  F4: Integer;
  F8: array of TXTileCover;
  procedure sub_0072D858(P: TL);
end;
implementation
function TN.dep_00896BAC(const S: AnsiString; D: Integer): AnsiString; begin end;
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TX.sub_0072D858(P: TL);
var I: Integer;
begin
  if P <> nil then
  begin
    F4 := P.dep_008959B0;
    SetLength(F8, F4);
    for I := 0 to P.dep_008959B0 - 1 do
      F8[I].S := P.dep_00895D5C(I).dep_00896BAC('TileName', 0);
  end;
end;
end.
