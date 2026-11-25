unit GB00865F30;
//sym=TS.sub_00865F30
interface
type
TW1 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: AnsiString;
  F14: AnsiString;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TW1;
  function dep_008959F8(const S: AnsiString): TW1;
  function dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString;
end;
TS = class(TObject)
  procedure dep_00865314;
  procedure dep_00865458(const A, B: AnsiString);
  procedure sub_00865F30(A: TW1);
end;
implementation
function TW1.dep_008959B0: Integer; begin Result := 0; end;
function TW1.dep_00895D5C(I: Integer): TW1; begin Result := nil; end;
function TW1.dep_008959F8(const S: AnsiString): TW1; begin Result := nil; end;
function TW1.dep_00896BAC(const N: AnsiString; const D: AnsiString): AnsiString; begin Result := ''; end;
procedure TS.dep_00865314; begin end;
procedure TS.dep_00865458(const A, B: AnsiString); begin end;
procedure TS.sub_00865F30(A: TW1);
var L: TW1; I: Integer;
begin
  dep_00865314;
  if (A <> nil) and (A.dep_008959B0 > 0) then
    if A.dep_00895D5C(0).dep_008959B0 > 0 then
    begin
      L := A.dep_008959F8('Names');
      A := A.dep_008959F8('Values');
      if (L <> nil) and (A <> nil) then
        for I := 0 to L.dep_008959B0 - 1 do
          dep_00865458(L.dep_00895D5C(I).F10, A.dep_00896BAC(L.dep_00895D5C(I).F14, ''));
    end
    else
      for I := 0 to A.dep_008959B0 - 1 do
        dep_00865458(A.dep_00895D5C(I).F14, A.dep_00895D5C(I).F10);
end;
end.
