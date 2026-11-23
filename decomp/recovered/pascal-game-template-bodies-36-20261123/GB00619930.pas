unit GB00619930;
interface
type
TV00619930 = class;
TW00619930_1 = class;
TW00619930_2 = class;
TW00619930_3 = class;
TV00619930 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00619930_2;
  F10: TW00619930_3;
  procedure dep_004CC5B4(P0: TObject);
  procedure sub_00619930(A: TW00619930_1);
end;
TW00619930_1 = class(TObject)
  procedure dep_0042A020;
end;
TW00619930_2 = class(TObject)
  procedure dep_00614730(P0: TObject);
end;
TW00619930_3 = class(TObject)
  procedure dep_00614730(P0: TObject);
end;
implementation
procedure TV00619930.dep_004CC5B4(P0: TObject);
begin end;
procedure TW00619930_1.dep_0042A020;
begin end;
procedure TW00619930_2.dep_00614730(P0: TObject);
begin end;
procedure TW00619930_3.dep_00614730(P0: TObject);
begin end;
procedure TV00619930.sub_00619930(A: TW00619930_1);
begin
  dep_004CC5B4(A);
  A.dep_0042A020;
  FC.dep_00614730(A);
  F10.dep_00614730(A);
end;
end.
