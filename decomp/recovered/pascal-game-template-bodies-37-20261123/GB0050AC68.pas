unit GB0050AC68;
interface
type
TV0050AC68 = class;
TW0050AC68_1 = ^TW0050AC68_1R;
TV0050AC68 = class(TObject)
  procedure dep_0050B090;
  procedure sub_0050AC68(A: Integer; B: TW0050AC68_1);
end;
TW0050AC68_1R = record
  F0: Byte;
end;
implementation
procedure TV0050AC68.dep_0050B090;
begin end;
procedure TV0050AC68.sub_0050AC68(A: Integer; B: TW0050AC68_1);
begin
  dep_0050B090;
  B.F0 := 0;
end;
end.
