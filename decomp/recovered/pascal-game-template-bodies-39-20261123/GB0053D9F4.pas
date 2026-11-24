unit GB0053D9F4;
interface
type
TV0053D9F4 = class;
TV0053D9F4 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: Integer;
  procedure dep_0053DA24(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_0053D9F4(A: Integer; B: Byte);
end;
implementation
procedure TV0053D9F4.dep_0053DA24(P0: Integer);
begin end;
procedure TV0053D9F4.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV0053D9F4.sub_0053D9F4(A: Integer; B: Byte);
begin
  if (B = 1) and (A = FA8) then begin
dep_0053DA24(0);
end;
  dep_00890834(A, B);
end;
end.
