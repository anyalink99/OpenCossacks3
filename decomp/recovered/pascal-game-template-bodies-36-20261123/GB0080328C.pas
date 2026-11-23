unit GB0080328C;
interface
type
TV0080328C = class;
TV0080328C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure dep_00803210(P0: Integer);
  procedure dep_00803150(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_0080328C(A: Integer; B: Byte);
end;
implementation
procedure TV0080328C.dep_00803210(P0: Integer);
begin end;
procedure TV0080328C.dep_00803150(P0: Integer);
begin end;
procedure TV0080328C.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV0080328C.sub_0080328C(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F34 then begin
dep_00803210(0);
end else begin
if A = F38 then begin
dep_00803150(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
