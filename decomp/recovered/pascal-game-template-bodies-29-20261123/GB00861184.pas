unit GB00861184;
interface
type
TV00861184 = class;
TW00861184_1 = class;
TW00861184_2 = class;
TV00861184 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00861184_2;
  function dep_0086122C: Integer;
  procedure sub_00861184(A: Integer);
end;
TW00861184_1 = class(TObject)

end;
TW00861184_2 = class(TObject)
  function dep_00424D50(P0: Integer): TW00861184_1;
  procedure dep_00424BF0(P0: Integer);
end;
implementation
function TV00861184.dep_0086122C: Integer;
begin Result := 0; end;
function TW00861184_2.dep_00424D50(P0: Integer): TW00861184_1;
begin Result := nil; end;
procedure TW00861184_2.dep_00424BF0(P0: Integer);
begin end;
procedure TV00861184.sub_00861184(A: Integer);
begin
  if A < 0 then Exit;
  if A >= dep_0086122C then Exit;
  F30.dep_00424D50(A).Destroy;
  F30.dep_00424BF0(A);
end;
end.
