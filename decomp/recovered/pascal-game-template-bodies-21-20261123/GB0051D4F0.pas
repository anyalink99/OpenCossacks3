unit GB0051D4F0;
interface
type
TW0051D4F0_0 = class;
TV0051D4F0 = class;
TW0051D4F0_0 = class(TObject)
  function dep_0051CD14: Integer;
end;
TV0051D4F0 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: TW0051D4F0_0;
  procedure sub_0051D4F0;
end;
implementation
function TW0051D4F0_0.dep_0051CD14: Integer;
begin Result := 0; end;
procedure TV0051D4F0.sub_0051D4F0;
var T0: Integer;
begin
  T0 := F68.dep_0051CD14;
  if T0 = 0 then Exit;
  F68 := TW0051D4F0_0(T0);
end;
end.
