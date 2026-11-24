unit GB00753E8C;
interface
type
TW00753E8C_0 = class;
TV00753E8C = class;
TW00753E8C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: AnsiString;
end;
TV00753E8C = class(TObject)
  Pad0: array[0..315] of Byte;
  F140: TW00753E8C_0;
  procedure sub_00753E8C(var A: AnsiString);
end;
implementation
procedure TV00753E8C.sub_00753E8C(var A: AnsiString);
begin
  A := F140.F10;
end;
end.
