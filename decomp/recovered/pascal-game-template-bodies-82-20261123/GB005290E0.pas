unit GB005290E0;
interface
type
TX = class(TObject)
  F4: Pointer;
  F8: Integer;
  FC: Integer;
  constructor sub_005290E0;
end;
var
  dep_00528EF4: Pointer;
procedure dep_00406E7C(var A; TI: Pointer);
implementation
procedure dep_00406E7C(var A; TI: Pointer); begin end;
constructor TX.sub_005290E0;
begin
  dep_00406E7C(F4, dep_00528EF4);
  F8 := 0;
  FC := 0;
end;
end.
