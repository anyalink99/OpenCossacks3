unit GB0087E6B4;
interface
type
TV0087E6B4 = class;
TV0087E6B4 = class(TObject)
  Pad0: array[0..51] of Byte;
  F38: Integer;
  Pad1: array[0..7] of Byte;
  F44: Integer;
  procedure dep_0087E678(P0: Integer);
  procedure dep_0087E460(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_0087E6B4(A: Integer; B: Byte);
end;
implementation
procedure TV0087E6B4.dep_0087E678(P0: Integer);
begin end;
procedure TV0087E6B4.dep_0087E460(P0: Integer);
begin end;
procedure TV0087E6B4.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV0087E6B4.sub_0087E6B4(A: Integer; B: Byte);
begin
  if B = 1 then begin
if A = F38 then begin
dep_0087E678(0);
end else begin
if A = F44 then begin
dep_0087E460(0);
end;
end;
end;
  dep_00890834(A, B);
end;
end.
