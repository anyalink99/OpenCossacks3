unit GB005BA7F4;
interface
type TMP005BA7F4_50 = procedure(P0: TObject; P1: Integer) of object;
type
TV005BA7F4 = class;
TV005BA7F4 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TMP005BA7F4_50;
  procedure sub_005BA7F4(A: Integer);
end;
implementation
procedure TV005BA7F4.sub_005BA7F4(A: Integer);
begin
  if not Assigned(F50) then Exit;
  F50(Self, A);
end;
end.
