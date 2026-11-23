unit GB00732040;
interface
type
TV00732040 = class;
TW00732040_1 = class;
TW00732040_2 = class;
TV00732040 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW00732040_1;
  Pad1: array[0..147] of Byte;
  F108: Double;
  procedure sub_00732040;
end;
TW00732040_1 = class(TObject)
  Pad0: array[0..107] of Byte;
  F70: TW00732040_2;
  Pad1: array[0..99] of Byte;
  FD8: Double;
end;
TW00732040_2 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: Boolean;
end;
function dep_00710218(P0: TObject): Integer;
function dep_00872E90(P0: Integer): Single;
implementation
function dep_00710218(P0: TObject): Integer;
begin Result := 0; end;
function dep_00872E90(P0: Integer): Single;
begin Result := 0; end;
procedure TV00732040.sub_00732040;
var L0: TW00732040_1;
begin
  L0 := F70;
  if L0.F70.F98 then Exit;
  F108 := ((dep_00872E90(dep_00710218(L0)) * F70.FD8) + F108);
end;
end.
