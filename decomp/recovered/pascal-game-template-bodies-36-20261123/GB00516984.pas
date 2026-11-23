unit GB00516984;
interface
type
TV00516984 = class;
TW00516984_1 = class;
TW00516984_2 = class;
TV00516984 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: TW00516984_2;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_00516984(A: TW00516984_1);
end;
TW00516984_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042BA14(P0: Byte);
end;
TW00516984_2 = class(TObject)
  procedure dep_00515040(P0: TObject);
end;
implementation
procedure TV00516984.dep_004CC59C(P0: TObject);
begin end;
procedure TW00516984_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00516984_1.dep_0042BA14(P0: Byte);
begin end;
procedure TW00516984_2.dep_00515040(P0: TObject);
begin end;
procedure TV00516984.sub_00516984(A: TW00516984_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  F18.dep_00515040(A);
  A.dep_0042BA14(F14);
end;
end.
