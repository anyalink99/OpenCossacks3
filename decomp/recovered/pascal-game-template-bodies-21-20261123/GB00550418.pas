unit GB00550418;
interface
type
TV00550418 = class;
TW00550418_1 = class;
TV00550418 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  F14: Integer;
  F18: TW00550418_1;
  F1C: Integer;
  F20: Integer;
  procedure sub_00550418;
end;
TW00550418_1 = class(TObject)
  procedure dep_004A96C4;
end;
procedure dep_00402EAC(P0: Integer);
implementation
procedure TW00550418_1.dep_004A96C4;
begin end;
procedure dep_00402EAC(P0: Integer);
begin end;
procedure TV00550418.sub_00550418;
var T0: Integer;
begin
  T0 := F10;
  if Pointer(T0) = nil then Exit;
  dep_00402EAC(T0);
  F10 := 0;
  F14 := 0;
  F20 := 0;
  F1C := 0;
  F18.dep_004A96C4;
end;
end.
