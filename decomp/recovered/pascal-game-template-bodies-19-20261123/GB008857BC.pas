unit GB008857BC;
interface
type
TW008857BC_0 = class;
TV008857BC = class;
TW008857BC_2 = class;
TW008857BC_0 = class(TObject)
  function dep_00424DAC(P0: TObject): Integer;
  procedure dep_00424BA4(P0: TObject);
end;
TV008857BC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW008857BC_0;
  procedure sub_008857BC(A: TW008857BC_2);
end;
TW008857BC_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV008857BC;
end;
implementation
function TW008857BC_0.dep_00424DAC(P0: TObject): Integer;
begin Result := 0; end;
procedure TW008857BC_0.dep_00424BA4(P0: TObject);
begin end;
procedure TV008857BC.sub_008857BC(A: TW008857BC_2);
begin
  if Pointer(A) = nil then Exit;
  if F30.dep_00424DAC(A) >= 0 then Exit;
  F30.dep_00424BA4(A);
  A.F10 := Self;
end;
end.
