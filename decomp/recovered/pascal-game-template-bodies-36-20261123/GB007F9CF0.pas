unit GB007F9CF0;
interface
type
TW007F9CF0_0 = class;
TV007F9CF0 = class;
TW007F9CF0_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV007F9CF0 = class(TObject)
  procedure dep_007F9B4C(P0: Integer);
  procedure dep_007F9C5C(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_007F9CF0(A: TW007F9CF0_0);
end;
TC007F8A14 = class(TW007F9CF0_0) end;
implementation
procedure TV007F9CF0.dep_007F9B4C(P0: Integer);
begin end;
procedure TV007F9CF0.dep_007F9C5C(P0: TObject);
begin end;
procedure TV007F9CF0.dep_004CCA10(P0: TObject);
begin end;
procedure TV007F9CF0.sub_007F9CF0(A: TW007F9CF0_0);
begin
  if (A is TC007F8A14) then begin
dep_007F9B4C(A.F10);
dep_007F9C5C(A);
end;
  dep_004CCA10(A);
end;
end.
