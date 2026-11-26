unit GB007CFA9C;
//sym TX.sub_007CFA9C
interface
type
TB = class(TObject)
  Pad0: array[0..$1B8-5] of Byte;
  F1B8: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TB;
  procedure dep_0056A364(L: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  procedure dep_007CED34;
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TX;
  procedure sub_007CFA9C;
end;
implementation
procedure TA.dep_0056A364(L: Integer); begin end;
procedure TX.dep_007CED34; begin end;
function TX.dep_004C9D90: Integer; begin Result := 0; end;
function TX.dep_004C9D70(I: Integer): TX; begin Result := nil; end;
procedure TX.sub_007CFA9C;
var L, I: Integer;
begin
  dep_007CED34;
  L := FA4.FA0.F1B8;
  for I := 1 to dep_004C9D90 - 1 do
    with dep_004C9D70(I).FA4 do
      if FA0.F1B8 >= 0 then dep_0056A364(L);
end;
end.
