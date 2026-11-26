unit GB005DF0C8;
interface
type
TN = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
end;
TOb = class(TObject)
  Pad0: array[0..$10-$4-1] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  procedure dep_005DED1C(const S: AnsiString);
end;
TV005DF0C8 = class(TObject)
  procedure dep_005DEF4C;
  function dep_005DEED8: TOb;
  procedure sub_005DF0C8(P: TN);
end;
implementation
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
function TN.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin end;
procedure TOb.dep_005DED1C(const S: AnsiString); begin end;
procedure TV005DF0C8.dep_005DEF4C; begin end;
function TV005DF0C8.dep_005DEED8: TOb; begin Result := nil; end;
procedure TV005DF0C8.sub_005DF0C8(P: TN);
var I: Integer; It: TN; O: TOb;
begin
  dep_005DEF4C;
  for I := 0 to P.dep_008959B0 - 1 do
  begin
    It := P.dep_00895D5C(I);
    O := dep_005DEED8;
    O.F10 := It.dep_00896BAC('FileName', '');
    O.F14 := It.dep_00896BAC('ID', '');
    O.dep_005DED1C(O.F10);
  end;
end;
end.
