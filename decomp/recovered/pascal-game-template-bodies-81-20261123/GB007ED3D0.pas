unit GB007ED3D0;
//SYM TX.sub_007ED3D0
interface
type
TI = class(TObject) F4: Integer; F8: array[0..63] of Byte; end;
TL = class(TObject)
  function dep_00859110: Integer;
  function dep_008590E0(I: Integer): TI;
end;
TS = class(TObject)
  procedure dep_0042C238(V: Integer);
  procedure dep_0042B928(const Buf; N: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: TL;
  procedure sub_007ED3D0(S: TS);
end;
implementation
function TL.dep_00859110: Integer; begin Result := 0; end;
function TL.dep_008590E0(I: Integer): TI; begin Result := nil; end;
procedure TS.dep_0042C238(V: Integer); begin end;
procedure TS.dep_0042B928(const Buf; N: Integer); begin end;
procedure TX.sub_007ED3D0(S: TS);
var L: TL; I: Integer;
begin
  L := F44;
  if L = nil then
    S.dep_0042C238(0)
  else begin
    S.dep_0042C238(L.dep_00859110);
    for I := 0 to F44.dep_00859110 - 1 do begin
      S.dep_0042C238(F44.dep_008590E0(I).F4);
      S.dep_0042B928(F44.dep_008590E0(I).F8, $40);
    end;
  end;
end;
end.
