unit GB0058267C;
interface
type
TQ = class(TObject)
  procedure dep_0088F0E0(K: Byte; V: Boolean);
  procedure dep_0088FB78(A, B: Boolean);
end;
TRec = record
  Pad0: array[0..$63] of Byte;
  F64: TQ;
end;
procedure Outer(const R: TRec);
implementation
procedure TQ.dep_0088F0E0(K: Byte; V: Boolean); begin end;
procedure TQ.dep_0088FB78(A, B: Boolean); begin end;
procedure Outer(const R: TRec);
var L5, L6, L7, L8, L9, LA, LB, LC: Boolean;
  procedure sub_0058267C;
  begin
    R.F64.dep_0088F0E0(5, L5);
    R.F64.dep_0088F0E0(8, L6);
    R.F64.dep_0088F0E0(7, L7);
    R.F64.dep_0088F0E0($17, L8);
    R.F64.dep_0088F0E0(2, L9);
    R.F64.dep_0088F0E0(0, LA);
    R.F64.dep_0088FB78(LB, LC);
  end;
begin
  L5 := False; L6 := False; L7 := False; L8 := False; L9 := False; LA := False; LB := False; LC := False;
  sub_0058267C;
end;
end.
