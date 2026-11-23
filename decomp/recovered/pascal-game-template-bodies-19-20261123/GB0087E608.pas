unit GB0087E608;
interface
type
TW0087E608_0 = class;
TV0087E608 = class;
TW0087E608_2 = class;
TW0087E608_0 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TV0087E608 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0087E608_0;
  procedure sub_0087E608(A: TW0087E608_2);
end;
TW0087E608_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV0087E608;
end;
implementation
function TW0087E608_0.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW0087E608_0.dep_00424BA4(P0: TObject);
begin end;
procedure TV0087E608.sub_0087E608(A: TW0087E608_2);
begin
  if Pointer(A) = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
end;
end.
