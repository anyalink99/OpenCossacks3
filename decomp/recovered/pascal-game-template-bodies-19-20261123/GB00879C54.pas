unit GB00879C54;
interface
type
TW00879C54_0 = class;
TV00879C54 = class;
TW00879C54_2 = class;
TW00879C54_0 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TV00879C54 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW00879C54_0;
  procedure sub_00879C54(A: TW00879C54_2);
end;
TW00879C54_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV00879C54;
end;
implementation
function TW00879C54_0.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW00879C54_0.dep_00424BA4(P0: TObject);
begin end;
procedure TV00879C54.sub_00879C54(A: TW00879C54_2);
begin
  if Pointer(A) = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
end;
end.
