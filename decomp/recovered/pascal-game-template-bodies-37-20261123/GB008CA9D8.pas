unit GB008CA9D8;
interface
type
TV008CA9D8 = class;
TW008CA9D8_1 = class;
TV008CA9D8 = class(TObject)
  Pad0: array[0..923] of Byte;
  F3A0: Integer;
  Pad1: array[0..11] of Byte;
  F3B0: TW008CA9D8_1;
  Pad2: array[0..3] of Byte;
  F3B8: Byte;
  F3B9: Byte;
  function dep_008CB514: Boolean;
  procedure sub_008CA9D8;
end;
TW008CA9D8_1 = class(TObject)
  F4: Integer;
end;
implementation
function TV008CA9D8.dep_008CB514: Boolean;
begin Result := False; end;
procedure TV008CA9D8.sub_008CA9D8;
begin
  if dep_008CB514 then Exit;
  F3B8 := 1;
  F3B9 := 1;
  F3A0 := F3B0.F4;
end;
end.
