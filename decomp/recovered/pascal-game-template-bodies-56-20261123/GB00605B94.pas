unit GB00605B94;
interface
type
TW00605B94_0 = class;
TV00605B94 = class;
TW00605B94_2 = class;
TW00605B94_0 = class(TObject)
  Pad0: array[0..67] of Byte;
  F48: Pointer;
  F4C: TV00605B94;
  F50: Pointer;
  F54: TV00605B94;
end;
TV00605B94 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00605B94_2;
  procedure sub_00605B94;
end;
TW00605B94_2 = class(TObject)
  function dep_00605920: TW00605B94_0;
end;
procedure dep_00605B1C;
procedure dep_00605B34;
implementation
function TW00605B94_2.dep_00605920: TW00605B94_0;
begin Result := nil; end;
procedure dep_00605B1C;
begin end;
procedure dep_00605B34;
begin end;
procedure TV00605B94.sub_00605B94;
var T0: TW00605B94_0;
begin
  T0 := FC.dep_00605920;
  T0.F4C := Self;
  T0.F48 := @dep_00605B1C;
  T0.F54 := Self;
  T0.F50 := @dep_00605B34;
end;
end.
