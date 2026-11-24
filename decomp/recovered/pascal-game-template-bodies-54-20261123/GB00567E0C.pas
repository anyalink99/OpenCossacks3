unit GB00567E0C;
interface
type
TV00567E0C = class;
TW00567E0C_1 = class;
TV00567E0C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00567E0C_1;
  Pad1: array[0..3] of Byte;
  F14: Byte;
  procedure sub_00567E0C;
end;
TW00567E0C_1 = class(TObject)
  procedure dep_00565624;
end;
const dep_00567E20: Byte = 0;
implementation
procedure TW00567E0C_1.dep_00565624;
begin end;
procedure TV00567E0C.sub_00567E0C;
begin
  F14 := dep_00567E20;
  FC.dep_00565624;
end;
end.
