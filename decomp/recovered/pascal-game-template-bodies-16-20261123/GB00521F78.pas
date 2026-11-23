unit GB00521F78;
interface
type
TV00521F78 = class;
TW00521F78_1 = class;
TV00521F78 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TW00521F78_1;
  procedure dep_00517458;
  procedure sub_00521F78;
end;
TW00521F78_1 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
  procedure dep_005214D8;
end;
implementation
procedure TV00521F78.dep_00517458;
begin end;
procedure TW00521F78_1.dep_005214D8;
begin end;
procedure TV00521F78.sub_00521F78;
begin
  dep_00517458;
  if F2C.F14 <> 5 then Exit;
  F2C.dep_005214D8;
end;
end.
