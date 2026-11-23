unit GB008030A4;
interface
type
TV008030A4 = class;
TV008030A4 = class(TObject)
  Pad0: array[0..56299] of Byte;
  FDBF0: Integer;
  procedure dep_00803094(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_008030A4(A: Integer; B: Byte);
end;
implementation
procedure TV008030A4.dep_00803094(P0: Integer);
begin end;
procedure TV008030A4.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV008030A4.sub_008030A4(A: Integer; B: Byte);
begin
  if (B = 1) and (A = FDBF0) then begin
dep_00803094(0);
end;
  dep_00890834(A, B);
end;
end.
