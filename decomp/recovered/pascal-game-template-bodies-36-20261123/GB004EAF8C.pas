unit GB004EAF8C;
interface
type
TW004EAF8C_0 = class;
TV004EAF8C = class;
TW004EAF8C_0 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Integer;
end;
TV004EAF8C = class(TObject)
  procedure dep_004EAF60(P0: Integer);
  procedure dep_00425698(P0: TObject);
  procedure sub_004EAF8C(A: TW004EAF8C_0);
end;
TC004E74FC = class(TW004EAF8C_0) end;
implementation
procedure TV004EAF8C.dep_004EAF60(P0: Integer);
begin end;
procedure TV004EAF8C.dep_00425698(P0: TObject);
begin end;
procedure TV004EAF8C.sub_004EAF8C(A: TW004EAF8C_0);
begin
  if (A is TC004E74FC) then begin
dep_004EAF60(A.F28);
Exit;
end;
  dep_00425698(A);
end;
end.
