unit GB005F0AB0;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: Int64;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Integer;
  F20: Int64;
  F28: Int64;
  F30: Int64;
  procedure sub_005F0AB0;
end;
procedure dep_00891630(var T: Int64);
implementation
procedure dep_00891630(var T: Int64); begin end;
procedure TX.sub_005F0AB0;
var T: Int64;
begin
  Dec(F10);
  if F10 = 0 then begin
    dep_00891630(T);
    Inc(F18);
    F8 := T - F8;
    F20 := F20 + F8;
    if F8 >= F28 then F28 := F8;
    if F8 <= F30 then F30 := F8;
  end;
end;
end.
