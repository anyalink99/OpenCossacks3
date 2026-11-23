unit GB00879C7C;
interface
type
TW00879C7C_0 = class;
TW00879C7C_1 = class;
TV00879C7C = class;
TW00879C7C_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW00879C7C_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV00879C7C = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00879C7C_1;
  procedure sub_00879C7C(A: TW00879C7C_0);
end;
implementation
procedure TW00879C7C_1.dep_00424EEC;
begin end;
procedure TV00879C7C.sub_00879C7C(A: TW00879C7C_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.
