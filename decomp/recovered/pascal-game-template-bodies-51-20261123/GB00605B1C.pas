unit GB00605B1C;
interface
type TMP00605B1C_20 = procedure(P0: TObject; P1: Integer) of object;
type
TV00605B1C = class;
TV00605B1C = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TMP00605B1C_20;
  procedure sub_00605B1C(A: Integer);
end;
implementation
procedure TV00605B1C.sub_00605B1C(A: Integer);
begin
  if not Assigned(F20) then Exit;
  F20(Self, A);
end;
end.
