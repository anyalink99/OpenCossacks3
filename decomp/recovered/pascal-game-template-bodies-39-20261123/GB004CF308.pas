unit GB004CF308;
interface
type
TV004CF308 = class;
TV004CF308 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
  procedure dep_004CF338(P0: Integer);
  procedure dep_00890834(P0: Integer; P1: Byte);
  procedure sub_004CF308(A: Integer; B: Byte);
end;
implementation
procedure TV004CF308.dep_004CF338(P0: Integer);
begin end;
procedure TV004CF308.dep_00890834(P0: Integer; P1: Byte);
begin end;
procedure TV004CF308.sub_004CF308(A: Integer; B: Byte);
begin
  if (B = 1) and (A = FA4) then begin
dep_004CF338(0);
end;
  dep_00890834(A, B);
end;
end.
