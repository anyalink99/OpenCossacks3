unit GB008857E4;
interface
type
TW008857E4_0 = class;
TW008857E4_1 = class;
TV008857E4 = class;
TW008857E4_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW008857E4_1 = class(TObject)
  procedure dep_00424EEC;
end;
TV008857E4 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW008857E4_1;
  procedure sub_008857E4(A: TW008857E4_0);
end;
implementation
procedure TW008857E4_1.dep_00424EEC;
begin end;
procedure TV008857E4.sub_008857E4(A: TW008857E4_0);
begin
  if A = nil then Exit;
  A.F10 := 0;
  F30.dep_00424EEC;
end;
end.
