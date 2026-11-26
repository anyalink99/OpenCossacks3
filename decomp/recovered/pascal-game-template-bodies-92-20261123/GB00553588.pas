unit GB00553588;
interface
type
TQ = class(TObject)
  Pad0: array[0..$8C-5] of Byte;
  F8C: set of 0..7;
  procedure dep_0088F0F0(B: Byte);
  procedure dep_0088FC8C(A, B: Integer);
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TQ;
  procedure Outer;
end;
implementation
procedure TQ.dep_0088F0F0(B: Byte); begin end;
procedure TQ.dep_0088FC8C(A, B: Integer); begin end;
procedure TP.Outer;
var L: Boolean;
  procedure sub_00553588;
  begin
    L := 3 in F64.F8C;
    F64.dep_0088F0F0(3);
    F64.dep_0088FC8C($408, $1602);
  end;
begin
  sub_00553588;
  if L then Exit;
end;
end.
