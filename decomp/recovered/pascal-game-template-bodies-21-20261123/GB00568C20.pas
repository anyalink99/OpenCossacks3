unit GB00568C20;
interface
type
TW00568C20_0 = class;
TW00568C20_1 = class;
TV00568C20 = class;
TW00568C20_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TW00568C20_1 = class(TObject)
  function dep_00565904: TW00568C20_0;
end;
TV00568C20 = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW00568C20_1;
  FA4: Integer;
  FA8: Integer;
  procedure sub_00568C20;
end;
implementation
function TW00568C20_1.dep_00565904: TW00568C20_0;
begin Result := nil; end;
procedure TV00568C20.sub_00568C20;
var T0: TW00568C20_0;
begin
  T0 := FA0.dep_00565904;
  if T0 = nil then Exit;
  FA4 := T0.F10;
  FA8 := 0;
end;
end.
