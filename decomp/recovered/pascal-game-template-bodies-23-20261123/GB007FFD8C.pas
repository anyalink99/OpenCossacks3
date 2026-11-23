unit GB007FFD8C;
interface
type
TV007FFD8C = class;
TV007FFD8C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure dep_007FFD60(P0: Integer);
  procedure dep_007FFCC4(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_007FFD8C(A: Integer; B: Byte);
end;
implementation
procedure TV007FFD8C.dep_007FFD60(P0: Integer);
begin end;
procedure TV007FFD8C.dep_007FFCC4(P0: Integer);
begin end;
procedure TV007FFD8C.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV007FFD8C.sub_007FFD8C(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F34 then begin
dep_007FFD60(0);
end else begin
if A = F38 then begin
dep_007FFCC4(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
