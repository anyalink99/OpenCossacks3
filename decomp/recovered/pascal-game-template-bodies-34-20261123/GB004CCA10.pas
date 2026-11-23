unit GB004CCA10;
interface
type
TW004CCA10_0 = class;
TV004CCA10 = class;
TW004CCA10_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
end;
TV004CCA10 = class(TObject)
  procedure dep_004CC92C(P0: Byte);
  procedure dep_004C43E0(P0: TObject);
  procedure sub_004CCA10(A: TW004CCA10_0);
end;
TC004C6958 = class(TW004CCA10_0) end;
implementation
procedure TV004CCA10.dep_004CC92C(P0: Byte);
begin end;
procedure TV004CCA10.dep_004C43E0(P0: TObject);
begin end;
procedure TV004CCA10.sub_004CCA10(A: TW004CCA10_0);
begin
  if (A is TC004C6958) then begin
dep_004CC92C(A.FC);
end;
  dep_004C43E0(A);
end;
end.
