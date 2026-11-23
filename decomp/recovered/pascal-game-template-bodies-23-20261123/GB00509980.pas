unit GB00509980;
interface
type
TV00509980 = class;
TV00509980 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: Integer;
  FB0: Integer;
  procedure dep_005098C4(P0: Integer);
  procedure dep_00509920(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_00509980(A: Integer; B: Byte);
end;
implementation
procedure TV00509980.dep_005098C4(P0: Integer);
begin end;
procedure TV00509980.dep_00509920(P0: Integer);
begin end;
procedure TV00509980.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV00509980.sub_00509980(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = FAC then begin
dep_005098C4(0);
end else begin
if A = FB0 then begin
dep_00509920(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
