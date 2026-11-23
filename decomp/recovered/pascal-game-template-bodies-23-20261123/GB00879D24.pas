unit GB00879D24;
interface
type
TV00879D24 = class;
TV00879D24 = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: Integer;
  F38: Integer;
  procedure dep_00879CC4(P0: Integer);
  procedure dep_00879C28(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_00879D24(A: Integer; B: Byte);
end;
implementation
procedure TV00879D24.dep_00879CC4(P0: Integer);
begin end;
procedure TV00879D24.dep_00879C28(P0: Integer);
begin end;
procedure TV00879D24.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV00879D24.sub_00879D24(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F34 then begin
dep_00879CC4(0);
end else begin
if A = F38 then begin
dep_00879C28(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
