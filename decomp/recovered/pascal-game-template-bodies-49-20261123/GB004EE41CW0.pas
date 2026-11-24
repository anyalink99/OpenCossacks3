unit GB004EE41CW0;
interface
type
TW004EE41C_0 = class;
TV004EE41C = class;
TW004EE41C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
end;
TV004EE41C = class(TObject)
  procedure dep_004EE604(P0: Integer);
  procedure dep_004EE610(P0: Integer);
  procedure dep_004EE620(P0: Integer);
  procedure dep_004EE62C(P0: Integer);
  procedure dep_00425698(P0: TObject);
  procedure sub_004EE41C(A: TW004EE41C_0);
end;
TC004E8328 = class(TW004EE41C_0) end;
implementation
procedure TV004EE41C.dep_004EE604(P0: Integer);
begin end;
procedure TV004EE41C.dep_004EE610(P0: Integer);
begin end;
procedure TV004EE41C.dep_004EE620(P0: Integer);
begin end;
procedure TV004EE41C.dep_004EE62C(P0: Integer);
begin end;
procedure TV004EE41C.dep_00425698(P0: TObject);
begin end;
procedure TV004EE41C.sub_004EE41C(A: TW004EE41C_0);
begin
  if (A is TC004E8328) then begin
with TW004EE41C_0(A) do begin
dep_004EE604(FC);
dep_004EE610(F10);
dep_004EE620(F14);
dep_004EE62C(F18);
end;
end else begin
dep_00425698(A);
end;
end;
end.
