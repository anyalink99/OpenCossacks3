unit GB005DE5E8;
interface
type
TIt = class(TObject)
  Pad0: array[0..$8-$4-1] of Byte;
  F8: AnsiString;
  FC: AnsiString;
  procedure dep_005DDA5C(const S: AnsiString);
end;
TN = class(TObject)
  function dep_00896BAC(const Name, Def: AnsiString): AnsiString;
end;
TP = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TN;
end;
TX = class(TObject)
  procedure dep_005DE0C4;
  function dep_005DDF5C: TIt;
  procedure sub_005DE5E8(P: TP);
end;
function dep_004C3618(const S: AnsiString): Boolean;
implementation
procedure TIt.dep_005DDA5C(const S: AnsiString); begin end;
function TN.dep_00896BAC(const Name, Def: AnsiString): AnsiString; begin end;
function TP.dep_008959B0: Integer; begin Result := 0; end;
function TP.dep_00895D5C(I: Integer): TN; begin Result := nil; end;
procedure TX.dep_005DE0C4; begin end;
function TX.dep_005DDF5C: TIt; begin Result := nil; end;
function dep_004C3618(const S: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_005DE5E8(P: TP);
var I: Integer; N: TN; It: TIt;
begin
  dep_005DE0C4;
  for I := 0 to P.dep_008959B0 - 1 do
  begin
    N := P.dep_00895D5C(I);
    It := dep_005DDF5C;
    It.F8 := N.dep_00896BAC('FileName', '');
    It.FC := N.dep_00896BAC('ID', '');
    if dep_004C3618(It.F8) then It.dep_005DDA5C(It.F8);
  end;
end;
end.
