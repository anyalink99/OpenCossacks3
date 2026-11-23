unit GB007EFEFC;
interface
type
TV007EFEFC = class;
TV007EFEFC = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure dep_007EFE0C(P0: Integer);
  procedure dep_007EFCC0(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_007EFEFC(A: Integer; B: Byte);
end;
implementation
procedure TV007EFEFC.dep_007EFE0C(P0: Integer);
begin end;
procedure TV007EFEFC.dep_007EFCC0(P0: Integer);
begin end;
procedure TV007EFEFC.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV007EFEFC.sub_007EFEFC(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F34 then begin
dep_007EFE0C(0);
end else begin
if A = F38 then begin
dep_007EFCC0(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
