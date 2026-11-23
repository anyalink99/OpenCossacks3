unit GB00613C1C;
interface
type
TV00613C1C = class;
TW00613C1C_1 = class;
TV00613C1C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: AnsiString;
  F14: AnsiString;
  procedure dep_004CC59C(P0: TObject);
  procedure sub_00613C1C(A: TW00613C1C_1);
end;
TW00613C1C_1 = class(TObject)
  procedure dep_0042C238(P0: Integer);
  procedure dep_0042DA78(const P0: AnsiString);
  procedure dep_0042C108(P0: Single);
end;
implementation
procedure TV00613C1C.dep_004CC59C(P0: TObject);
begin end;
procedure TW00613C1C_1.dep_0042C238(P0: Integer);
begin end;
procedure TW00613C1C_1.dep_0042DA78(const P0: AnsiString);
begin end;
procedure TW00613C1C_1.dep_0042C108(P0: Single);
begin end;
procedure TV00613C1C.sub_00613C1C(A: TW00613C1C_1);
begin
  dep_004CC59C(A);
  A.dep_0042C238(0);
  A.dep_0042DA78(F10);
  A.dep_0042DA78(F14);
  A.dep_0042C108(FC);
end;
end.
