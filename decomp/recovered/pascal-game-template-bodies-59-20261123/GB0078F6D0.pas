unit GB0078F6D0;
interface
type
TW0078F6D0_0 = class;
TV0078F6D0 = class;
TW0078F6D0_2 = class;
TW0078F6D0_0 = class(TObject)
  Pad0: array[0..371] of Byte;
  F178: Single;
  F17C: Integer;
end;
TV0078F6D0 = class(TObject)
  Pad0: array[0..111] of Byte;
  F74: TW0078F6D0_2;
  procedure sub_0078F6D0(A: TW0078F6D0_0);
end;
TW0078F6D0_2 = class(TObject)
  procedure dep_0089E038(P0: TObject; P1: TObject);
end;
implementation
procedure TW0078F6D0_2.dep_0089E038(P0: TObject; P1: TObject);
begin end;
procedure TV0078F6D0.sub_0078F6D0(A: TW0078F6D0_0);
begin
  if A.F178 <= 0.0 then Exit;
  A.F178 := -1.0;
  A.F17C := 0;
  F74.dep_0089E038(A, Self);
end;
end.
