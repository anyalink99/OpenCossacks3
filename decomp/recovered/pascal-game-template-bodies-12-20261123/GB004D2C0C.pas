unit GB004D2C0C;
interface
type
TP004D2C0C = class(TObject) constructor Create; end;
TV004D2C0C = class(TP004D2C0C) Pad0: array[0..83] of Byte; F58: Integer; procedure dep_004D2BC4(V: Integer); procedure dep_004D2BE8(V: Integer); constructor Create; end;
implementation
constructor TP004D2C0C.Create;
begin end;
procedure TV004D2C0C.dep_004D2BC4(V: Integer);
begin end;
procedure TV004D2C0C.dep_004D2BE8(V: Integer);
begin end;
constructor TV004D2C0C.Create;
begin inherited Create; dep_004D2BC4(256); dep_004D2BE8(256); F58 := 1; end;
end.
