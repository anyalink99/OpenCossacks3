unit GB008804A4;
interface
type
TQ = class(TObject)
  procedure dep_0088EFE8(A: Byte);
  procedure dep_0088EF90(A: Byte);
  procedure dep_0088FB78(A, B: Byte);
  procedure dep_0088FB34(A: Byte; V: Single);
end;
TP = record
  Pad: array[0..$63] of Byte;
  F64: TQ;
end;
TX = class(TObject)
  procedure sub_008804A4(var P: TP; A: Byte);
end;
implementation
procedure TQ.dep_0088EFE8(A: Byte); begin end;
procedure TQ.dep_0088EF90(A: Byte); begin end;
procedure TQ.dep_0088FB78(A, B: Byte); begin end;
procedure TQ.dep_0088FB34(A: Byte; V: Single); begin end;
procedure TX.sub_008804A4(var P: TP; A: Byte);
begin
  case A of
    0: begin P.F64.dep_0088EFE8(2); P.F64.dep_0088EFE8(0); end;
    1: begin P.F64.dep_0088EF90(2); P.F64.dep_0088EF90(0); P.F64.dep_0088FB78(6, 7); end;
    2: begin P.F64.dep_0088EF90(2); P.F64.dep_0088EF90(0); P.F64.dep_0088FB78(6, 1); end;
    3: begin P.F64.dep_0088EFE8(2); P.F64.dep_0088EF90(0); P.F64.dep_0088FB34(7, 0.5); end;
    4: begin P.F64.dep_0088EFE8(2); P.F64.dep_0088EF90(0); P.F64.dep_0088FB34(7, 1.0); end;
    5: begin P.F64.dep_0088EF90(2); P.F64.dep_0088EF90(0); P.F64.dep_0088FB78(4, 0); end;
  end;
end;
end.
