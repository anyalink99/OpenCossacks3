unit GB0081BE68;
interface
type
TV0081BE68 = class;
TW0081BE68_1 = class;
TV0081BE68 = class(TObject)
  Pad0: array[0..423] of Byte;
  F1AC: Single;
  procedure dep_004CBB04;
  procedure sub_0081BE68(A: TW0081BE68_1);
end;
TW0081BE68_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Double;
end;
implementation
procedure TV0081BE68.dep_004CBB04;
begin end;
procedure TV0081BE68.sub_0081BE68(A: TW0081BE68_1);
begin
  F1AC := A.F8;
  dep_004CBB04;
end;
end.
