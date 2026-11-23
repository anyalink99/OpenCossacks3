unit GB00507BE8;
interface
type
TV00507BE8 = class;
TW00507BE8_1 = class;
TW00507BE8_2 = class;
TV00507BE8 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00507BE8_1;
  F28: TW00507BE8_2;
  procedure dep_00506798;
  procedure sub_00507BE8(A: Integer; B: Integer; S0: Integer);
end;
TW00507BE8_1 = class(TObject)
  procedure dep_004AA56C(P0: Integer);
end;
TW00507BE8_2 = class(TObject)
  procedure dep_004AA56C(P0: Integer);
end;
implementation
procedure TV00507BE8.dep_00506798;
begin end;
procedure TW00507BE8_1.dep_004AA56C(P0: Integer);
begin end;
procedure TW00507BE8_2.dep_004AA56C(P0: Integer);
begin end;
procedure TV00507BE8.sub_00507BE8(A: Integer; B: Integer; S0: Integer);
begin
  dep_00506798;
  F24.dep_004AA56C(B);
  F28.dep_004AA56C(S0);
end;
end.
