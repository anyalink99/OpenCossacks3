unit GB004CF18C;
interface
type
TW004CF18C_0 = class;
TV004CF18C = class;
TW004CF18C_0 = class(TObject)
  Pad0: array[0..159] of Byte;
  FA4: Integer;
end;
TV004CF18C = class(TObject)
  procedure dep_004CF338(P0: Integer);
  procedure dep_004CAB18(P0: TObject);
  procedure sub_004CF18C(A: TW004CF18C_0);
end;
TC004C7BF0 = class(TW004CF18C_0) end;
implementation
procedure TV004CF18C.dep_004CF338(P0: Integer);
begin end;
procedure TV004CF18C.dep_004CAB18(P0: TObject);
begin end;
procedure TV004CF18C.sub_004CF18C(A: TW004CF18C_0);
begin
  if (A is TC004C7BF0) then begin
dep_004CF338(A.FA4);
end;
  dep_004CAB18(A);
end;
end.
