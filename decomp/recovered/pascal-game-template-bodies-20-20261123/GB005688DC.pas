unit GB005688DC;
interface
type
TV005688DC = class;
TW005688DC_1 = class;
TV005688DC = class(TObject)
  Pad0: array[0..155] of Byte;
  FA0: TW005688DC_1;
  Pad1: array[0..15] of Byte;
  FB4: Integer;
  Pad2: array[0..23] of Byte;
  FD0: Byte;
  procedure sub_005688DC;
end;
TW005688DC_1 = class(TObject)
  Pad0: array[0..147] of Byte;
  F98: Integer;
  Pad1: array[0..83] of Byte;
  FF0: Integer;
  Pad2: array[0..15] of Byte;
  F104: Byte;
end;
implementation
procedure TV005688DC.sub_005688DC;
var T0: TW005688DC_1;
begin
  T0 := FA0;
  if Pointer(Self) <> Pointer(T0.F98) then Exit;
  T0.FF0 := FB4;
  T0.F104 := FD0;
end;
end.
