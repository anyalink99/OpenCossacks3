unit GB00629C6C;
interface
type
TW00629C6C_0 = class;
TV00629C6C = class;
TW00629C6C_2 = ^TW00629C6C_2R;
TW00629C6C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  F10: Integer;
end;
TV00629C6C = class(TObject)
  function dep_00629C44: TW00629C6C_0;
  procedure sub_00629C6C(A: Integer; B: TW00629C6C_2);
end;
TW00629C6C_2R = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
end;
implementation
function TV00629C6C.dep_00629C44: TW00629C6C_0;
begin Result := nil; end;
procedure TV00629C6C.sub_00629C6C(A: Integer; B: TW00629C6C_2);
var T0: TW00629C6C_0;
begin
  T0 := dep_00629C44;
  if T0 = nil then Exit;
  T0.F8 := B.F0;
  T0.FC := B.F4;
  T0.F10 := B.F8;
end;
end.
