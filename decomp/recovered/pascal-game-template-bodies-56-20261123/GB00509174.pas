unit GB00509174;
interface
type
TW00509174_0 = class;
TW00509174_1 = class;
TW00509174_2 = class;
TV00509174 = class;
TW00509174_0 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
end;
TW00509174_1 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00509174_0;
end;
TW00509174_2 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00509174_1;
end;
TV00509174 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: TW00509174_2;
  procedure dep_0050907C(P0: Integer);
  procedure dep_0089E600(P0: Pointer);
  procedure sub_00509174;
end;
procedure dep_00509130;
implementation
procedure TV00509174.dep_0050907C(P0: Integer);
begin end;
procedure TV00509174.dep_0089E600(P0: Pointer);
begin end;
procedure dep_00509130;
begin end;
procedure TV00509174.sub_00509174;
begin
  dep_0050907C(F1C.F30.F1C.FAC);
  dep_0089E600(@dep_00509130);
end;
end.
