unit GB00568014W0;
interface
type
TV00568014 = class;
TW00568014_1 = class;
TV00568014 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Byte;
  procedure dep_00425C8C(P0: TObject);
  procedure dep_00567EBC(P0: Integer);
  procedure dep_00567EFC(P0: Integer);
  procedure sub_00568014(A: TW00568014_1);
end;
TW00568014_1 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
end;
TC0056790C = class(TW00568014_1) end;
implementation
procedure TV00568014.dep_00425C8C(P0: TObject);
begin end;
procedure TV00568014.dep_00567EBC(P0: Integer);
begin end;
procedure TV00568014.dep_00567EFC(P0: Integer);
begin end;
procedure TV00568014.sub_00568014(A: TW00568014_1);
begin
  dep_00425C8C(A);
  if not (A is TC0056790C) then Exit;
with TW00568014_1(A) do begin
  dep_00567EBC(F18);
  dep_00567EFC(F1C);
end;
  F28 := 1;
end;
end.
