unit GB007F1BF0;
interface
type
TW007F1BF0_0 = class;
TV007F1BF0 = class;
TW007F1BF0_0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Integer;
end;
TV007F1BF0 = class(TObject)
  procedure dep_007F19D0(P0: Integer);
  procedure dep_007F1B20(P0: TObject);
  procedure dep_004CCA10(P0: TObject);
  procedure sub_007F1BF0(A: TW007F1BF0_0);
end;
TC007ECB68 = class(TW007F1BF0_0) end;
implementation
procedure TV007F1BF0.dep_007F19D0(P0: Integer);
begin end;
procedure TV007F1BF0.dep_007F1B20(P0: TObject);
begin end;
procedure TV007F1BF0.dep_004CCA10(P0: TObject);
begin end;
procedure TV007F1BF0.sub_007F1BF0(A: TW007F1BF0_0);
begin
  if (A is TC007ECB68) then begin
dep_007F19D0(A.F10);
dep_007F1B20(A);
end;
  dep_004CCA10(A);
end;
end.
