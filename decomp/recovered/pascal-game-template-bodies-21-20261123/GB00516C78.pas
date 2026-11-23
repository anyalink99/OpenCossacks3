unit GB00516C78;
interface
type
TV00516C78 = class;
TV00516C78 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..29] of Byte;
  F32: Byte;
  procedure sub_00516C78(A: Byte);
end;
procedure dep_0051610C(P0: Integer; P1: TObject; P2: Byte; P3: Integer);
implementation
procedure dep_0051610C(P0: Integer; P1: TObject; P2: Byte; P3: Integer);
begin end;
procedure TV00516C78.sub_00516C78(A: Byte);
var T0: Integer;
begin
  if A = F32 then Exit;
  F32 := A;
  T0 := F10;
  if Pointer(T0) = nil then Exit;
  dep_0051610C(T0, Self, F32, 1);
end;
end.
