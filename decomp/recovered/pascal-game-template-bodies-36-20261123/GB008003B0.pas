unit GB008003B0;
interface
type
TW008003B0_0 = class;
TV008003B0 = class;
TW008003B0_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV008003B0 = class(TObject)
  procedure dep_00800278(P0: Integer);
  procedure dep_00800374(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_008003B0(A: TW008003B0_0);
end;
TC007FEB9C = class(TW008003B0_0) end;
implementation
procedure TV008003B0.dep_00800278(P0: Integer);
begin end;
procedure TV008003B0.dep_00800374(P0: TObject);
begin end;
procedure TV008003B0.dep_004CCA10(P0: TObject);
begin end;
procedure TV008003B0.sub_008003B0(A: TW008003B0_0);
begin
  if (A is TC007FEB9C) then begin
dep_00800278(A.F10);
dep_00800374(A);
end;
  dep_004CCA10(A);
end;
end.
