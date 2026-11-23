unit GB0087E630;
interface
type
TW0087E630_0 = class;
TW0087E630_1 = class;
TV0087E630 = class;
TW0087E630_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW0087E630_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV0087E630 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0087E630_1;
  procedure sub_0087E630(A: TW0087E630_0);
end;
implementation
procedure TW0087E630_1.dep_00424EEC;
begin end;
procedure TV0087E630.sub_0087E630(A: TW0087E630_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.
