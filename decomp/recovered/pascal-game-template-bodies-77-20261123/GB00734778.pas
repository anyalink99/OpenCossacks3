unit GB00734778;
interface
type
T14 = class(TObject)
  F4: Integer; F8: Byte; F9: Byte;
  Pad: array[0..$30-$A-1] of Byte;
  F30: Integer; F34: Integer; F38: Byte; F39: Byte; F3A: Byte;
  procedure dep_007C2544(V: Integer);
  procedure dep_007C255C(V: Byte);
  procedure dep_007C2834(V: Byte);
  procedure dep_007C0540;
end;
TO1 = class(TObject)
  Pad: array[0..$14-4-1] of Byte;
  F14: T14;
end;
TR = class(TObject)
  function dep_005B4180: SmallInt;
  procedure dep_005B3E84(var Buf; Count: Integer);
  procedure dep_005B3E6C;
  procedure dep_005B3E78;
  function dep_005B40E4: Byte;
end;
TX = class(TObject)
  procedure dep_00734250(R: TR; var O: TO1; var X: Integer);
  function sub_00734778(R: TR): Boolean;
end;
implementation
procedure T14.dep_007C2544(V: Integer); begin end;
procedure T14.dep_007C255C(V: Byte); begin end;
procedure T14.dep_007C2834(V: Byte); begin end;
procedure T14.dep_007C0540; begin end;
function TR.dep_005B4180: SmallInt; begin Result := 0; end;
procedure TR.dep_005B3E84(var Buf; Count: Integer); begin end;
procedure TR.dep_005B3E6C; begin end;
procedure TR.dep_005B3E78; begin end;
function TR.dep_005B40E4: Byte; begin Result := 0; end;
procedure TX.dep_00734250(R: TR; var O: TO1; var X: Integer); begin end;
function TX.sub_00734778(R: TR): Boolean;
var O: TO1; X: Integer; B1, B2: Byte;
begin
  Result := False;
  dep_00734250(R, O, X);
  if O <> nil then
  begin
    O.F14.dep_007C2544(R.dep_005B4180);
    R.dep_005B3E84(B1, 1);
    O.F14.dep_007C255C(B1);
    O.F14.F30 := R.dep_005B4180;
    O.F14.F34 := R.dep_005B4180;
    R.dep_005B3E84(B2, 1);
    O.F14.F3A := B2;
    R.dep_005B3E6C;
    O.F14.dep_007C2834(R.dep_005B40E4);
    O.F14.F38 := R.dep_005B40E4;
    O.F14.F9 := R.dep_005B40E4;
    R.dep_005B3E78;
    O.F14.dep_007C0540;
    Result := True;
  end;
end;
end.
