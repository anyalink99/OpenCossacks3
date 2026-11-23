unit GB0084614C;
interface
type
TW0084614C_0 = class;
TW0084614C_1 = class;
TW0084614C_0 = class(TObject)
  F4: TW0084614C_1;
end;
TW0084614C_1 = class(TObject)

end;
TV0084614C = class(TObject) procedure sub_0084614C(A: TW0084614C_0); end;
implementation
procedure TV0084614C.sub_0084614C(A: TW0084614C_0);
begin
  if A = nil then Exit;
  if TObject(A.F4) <> Self then Exit;
  A.Destroy;
end;
end.
