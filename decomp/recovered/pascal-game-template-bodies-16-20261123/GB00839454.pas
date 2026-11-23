unit GB00839454;
interface
type
TV00839454 = class;
TW00839454_1 = class;
TV00839454 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  F9: Byte;
  procedure sub_00839454(A: TW00839454_1);
end;
TW00839454_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Byte;
  F9: Byte;
end;
implementation
procedure TV00839454.sub_00839454(A: TW00839454_1);
begin
  if Pointer(A) = nil then Exit;
  F8 := A.F8;
  F9 := A.F9;
end;
end.
