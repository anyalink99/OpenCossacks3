unit GB005535D0;
interface
type
TQ = class(TObject)
  procedure dep_0088F0F0(K: Byte);
  procedure dep_0088F148(K: Byte);
  procedure dep_0088F7BC;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: TQ;
  procedure Outer(B: Boolean);
end;
implementation
procedure TQ.dep_0088F0F0(K: Byte); begin end;
procedure TQ.dep_0088F148(K: Byte); begin end;
procedure TQ.dep_0088F7BC; begin end;
procedure TP.Outer(B: Boolean);
var SA: Pointer absolute Self;
  procedure sub_005535D0;
  begin
    if B then F64.dep_0088F0F0(3) else F64.dep_0088F148(3);
    F64.dep_0088F7BC;
  end;
begin
  sub_005535D0;
end;
end.
