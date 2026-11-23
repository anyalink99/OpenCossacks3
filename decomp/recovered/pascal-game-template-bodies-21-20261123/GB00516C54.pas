unit GB00516C54;
interface
type
TV00516C54 = class;
TV00516C54 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
  Pad1: array[0..28] of Byte;
  F31: Byte;
  procedure sub_00516C54(A: Byte);
end;
procedure dep_00516054(P0: Integer; P1: TObject; P2: Byte; P3: Integer);
implementation
procedure dep_00516054(P0: Integer; P1: TObject; P2: Byte; P3: Integer);
begin end;
procedure TV00516C54.sub_00516C54(A: Byte);
var T0: Integer;
begin
  if A = F31 then Exit;
  F31 := A;
  T0 := F10;
  if Pointer(T0) = nil then Exit;
  dep_00516054(T0, Self, F31, 1);
end;
end.
