unit GB0089A1E0;
//sym GB0089A1E0
interface
type
TD0089DD0C = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Boolean;
  constructor dep_0089DD0C;
end;
TD0089DD0CC = class of TD0089DD0C;
TD00404544 = class(TObject)
  constructor dep_00404544;
  procedure dep_00424F38(N: Integer);
end;
TD00404544C = class of TD00404544;
var dep_004229D8: TD00404544C;
  dep_00905320: TD00404544;
  dep_0089D1DC: TD0089DD0CC;
  dep_008FB300: TD0089DD0C;
procedure sub_0089A1E0;
implementation
constructor TD0089DD0C.dep_0089DD0C; begin end;
constructor TD00404544.dep_00404544; begin end;
procedure TD00404544.dep_00424F38(N: Integer); begin end;
procedure sub_0089A1E0;
begin end;
initialization
  dep_00905320 := dep_004229D8.dep_00404544;
  dep_008FB300 := dep_0089D1DC.dep_0089DD0C;
  dep_008FB300.F18 := False;
end.
