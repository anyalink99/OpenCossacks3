unit GB0078F73C;
interface
type
TW0078F73C_0 = class;
TV0078F73C = class;
TW0078F73C_2 = class;
TW0078F73C_0 = class(TObject)
  Pad0: array[0..415] of Byte;
  F1A4: Single;
  F1A8: Integer;
end;
TV0078F73C = class(TObject)
  Pad0: array[0..115] of Byte;
  F78: TW0078F73C_2;
  procedure sub_0078F73C(A: TW0078F73C_0);
end;
TW0078F73C_2 = class(TObject)
  procedure dep_0089E038(P0: TObject; P1: TObject);
end;
implementation
procedure TW0078F73C_2.dep_0089E038(P0: TObject; P1: TObject);
begin end;
procedure TV0078F73C.sub_0078F73C(A: TW0078F73C_0);
begin
  if A.F1A4 <= 0.0 then Exit;
  A.F1A4 := -1.0;
  A.F1A8 := -1;
  F78.dep_0089E038(A, Self);
end;
end.
