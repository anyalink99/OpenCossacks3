unit GB005A67EC;
interface
type
TW005A67EC_0 = class;
TV005A67EC = class;
TW005A67EC_0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
end;
TV005A67EC = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: AnsiString;
  procedure dep_00425C8C(P0: TObject);
  procedure sub_005A67EC(A: TW005A67EC_0);
end;
TC005A5F90 = class(TW005A67EC_0) end;
implementation
procedure TV005A67EC.dep_00425C8C(P0: TObject);
begin end;
procedure TV005A67EC.sub_005A67EC(A: TW005A67EC_0);
begin
  if not (A is TC005A5F90) then Exit;
  F18 := A.F18;
  dep_00425C8C(A);
end;
end.
