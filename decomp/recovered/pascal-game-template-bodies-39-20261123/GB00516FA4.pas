unit GB00516FA4;
interface
type
TW00516FA4_0 = class;
TV00516FA4 = class;
TW00516FA4_2 = class;
TW00516FA4_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TV00516FA4 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW00516FA4_2;
  function sub_00516FA4: Integer;
end;
TW00516FA4_2 = class(TObject)
  function dep_005151E8: TW00516FA4_0;
end;
implementation
function TW00516FA4_2.dep_005151E8: TW00516FA4_0;
begin Result := nil; end;
function TV00516FA4.sub_00516FA4: Integer;
begin
  if Pointer(F18.dep_005151E8) <> nil then begin
Result := F18.dep_005151E8.F14;
Exit;
end;
  Result := 0;
end;
end.
