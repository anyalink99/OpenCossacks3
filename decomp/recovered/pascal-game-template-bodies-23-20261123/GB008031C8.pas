unit GB008031C8;
interface
type
TW008031C8_0 = class;
TW008031C8_1 = class;
TV008031C8 = class;
TW008031C8_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW008031C8_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV008031C8 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW008031C8_1;
  procedure sub_008031C8(A: TW008031C8_0);
end;
implementation
procedure TW008031C8_1.dep_00424EEC;
begin end;
procedure TV008031C8.sub_008031C8(A: TW008031C8_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.
