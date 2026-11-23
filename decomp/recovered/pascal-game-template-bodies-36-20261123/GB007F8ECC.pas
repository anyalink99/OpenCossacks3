unit GB007F8ECC;
interface
type
TV007F8ECC = class;
TV007F8ECC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure dep_007F8E50(P0: Integer);
  procedure dep_007F8D7C(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_007F8ECC(A: Integer; B: Byte);
end;
implementation
procedure TV007F8ECC.dep_007F8E50(P0: Integer);
begin end;
procedure TV007F8ECC.dep_007F8D7C(P0: Integer);
begin end;
procedure TV007F8ECC.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV007F8ECC.sub_007F8ECC(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F34 then begin
dep_007F8E50(0);
end else begin
if A = F38 then begin
dep_007F8D7C(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
