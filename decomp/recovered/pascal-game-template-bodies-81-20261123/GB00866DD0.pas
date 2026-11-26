unit GB00866DD0;
interface
type
TI = class(TObject)
  F4: AnsiString;
  F8: Integer;
  FC: Boolean;
  F10: AnsiString;
  F14: Integer;
  F18: Integer;
end;
TD00404544 = class(TI) constructor dep_00404544; end;
TD00404544C = class of TD00404544;
TM = class(TObject)
  procedure dep_0089DD90(O: TI);
end;
TL = class(TObject)
  function dep_00866C94: TM;
end;
TX = class(TObject)
  function dep_00866C64: TL;
  procedure sub_00866DD0(const S1, S2: AnsiString; A: Integer);
end;
var
  dep_0086238C: TD00404544C;
implementation
constructor TD00404544.dep_00404544; begin end;
procedure TM.dep_0089DD90(O: TI); begin end;
function TL.dep_00866C94: TM; begin Result := nil; end;
function TX.dep_00866C64: TL; begin Result := nil; end;
procedure TX.sub_00866DD0(const S1, S2: AnsiString; A: Integer);
var L: TL; O: TI;
begin
  L := dep_00866C64;
  O := dep_0086238C.dep_00404544;
  O.F4 := S1;
  O.F8 := A;
  O.FC := True;
  O.F10 := S2;
  O.F14 := -1;
  O.F18 := -1;
  L.dep_00866C94.dep_0089DD90(O);
end;
end.
