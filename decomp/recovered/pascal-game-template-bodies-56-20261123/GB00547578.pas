unit GB00547578;
interface
type TD0089DD0C = class(TObject) constructor dep_0089DD0C; end; TD0089DD0CC = class of TD0089DD0C;
type
TV00547578 = class;
TV00547578 = class(TObject)
  F4: Integer;
  F8: TD0089DD0C;
  Pad0: array[0..3] of Byte;
  F10: Pointer;
  F14: TV00547578;
  F18: Pointer;
  F1C: TV00547578;
  F20: Pointer;
  F24: TV00547578;
  F28: Pointer;
  F2C: TV00547578;
  constructor Create;
end;
var dep_0089D1DC: TD0089DD0CC;
procedure dep_005472A8;
procedure dep_005472EC;
procedure dep_005474C8;
procedure dep_005474FC;
implementation
constructor TD0089DD0C.dep_0089DD0C;
begin end;
procedure dep_005472A8;
begin end;
procedure dep_005472EC;
begin end;
procedure dep_005474C8;
begin end;
procedure dep_005474FC;
begin end;
constructor TV00547578.Create;
begin
  F8 := dep_0089D1DC.dep_0089DD0C;
  F4 := 0;
  F14 := Self;
  F10 := @dep_005472A8;
  F1C := Self;
  F18 := @dep_005472EC;
  F24 := Self;
  F20 := @dep_005474C8;
  F2C := Self;
  F28 := @dep_005474FC;
end;
end.
