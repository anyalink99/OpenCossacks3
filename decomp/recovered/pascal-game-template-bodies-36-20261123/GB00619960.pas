unit GB00619960;
interface
type
TV00619960 = class;
TW00619960_1 = class;
TW00619960_2 = class;
TW00619960_3 = class;
TV00619960 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00619960_2;
  F10: TW00619960_3;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_00619960(A: TW00619960_1);
end;
TW00619960_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
end;
TW00619960_2 = class(TObject)
  procedure dep_00614750(P0: TObject);
end;
TW00619960_3 = class(TObject)
  procedure dep_00614750(P0: TObject);
end;
implementation
procedure TV00619960.dep_004CC59C(P0: TObject);
begin end;
procedure TW00619960_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00619960_2.dep_00614750(P0: TObject);
begin end;
procedure TW00619960_3.dep_00614750(P0: TObject);
begin end;
procedure TV00619960.sub_00619960(A: TW00619960_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  FC.dep_00614750(A);
  F10.dep_00614750(A);
end;
end.
