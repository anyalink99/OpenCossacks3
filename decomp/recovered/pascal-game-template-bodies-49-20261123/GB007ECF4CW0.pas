unit GB007ECF4CW0;
interface
type
TW007ECF4C_0 = class;
TV007ECF4C = class;
TW007ECF4C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
end;
TV007ECF4C = class(TObject)
  procedure dep_007ED094(P0: Integer);
  procedure dep_007ED0A4(P0: Integer);
  procedure dep_007ED0B4(P0: Integer);
  procedure dep_007ED0C4(P0: Integer);
  procedure dep_004C43E0(P0: TObject);
  procedure sub_007ECF4C(A: TW007ECF4C_0);
end;
TC007EB76C = class(TW007ECF4C_0) end;
implementation
procedure TV007ECF4C.dep_007ED094(P0: Integer);
begin end;
procedure TV007ECF4C.dep_007ED0A4(P0: Integer);
begin end;
procedure TV007ECF4C.dep_007ED0B4(P0: Integer);
begin end;
procedure TV007ECF4C.dep_007ED0C4(P0: Integer);
begin end;
procedure TV007ECF4C.dep_004C43E0(P0: TObject);
begin end;
procedure TV007ECF4C.sub_007ECF4C(A: TW007ECF4C_0);
begin
  if (A is TC007EB76C) then begin
with TW007ECF4C_0(A) do begin
dep_007ED094(FC);
dep_007ED0A4(F10);
dep_007ED0B4(F14);
dep_007ED0C4(F18);
end;
end;
  dep_004C43E0(A);
end;
end.
