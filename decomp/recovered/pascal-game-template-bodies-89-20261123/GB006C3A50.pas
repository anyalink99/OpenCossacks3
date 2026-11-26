unit GB006C3A50;
interface
type
TD00864914 = class(TObject)
  F4: Integer;
  F8: AnsiString;
  constructor dep_00864914;
end;
TD00864914C = class of TD00864914;
TL = class(TObject)
  procedure dep_00863B5C(O: TD00864914);
end;
var dep_008625E4: TD00864914C;
procedure sub_006C3A50(L: TL; const S: AnsiString); stdcall;
implementation
constructor TD00864914.dep_00864914; begin end;
procedure TL.dep_00863B5C(O: TD00864914); begin end;
procedure sub_006C3A50(L: TL; const S: AnsiString); stdcall;
var O: TD00864914;
begin
  L := L;
  O := dep_008625E4.dep_00864914;
  O := O; O := O; O := O;
  O.F8 := S;
  L.dep_00863B5C(O);
end;
end.
