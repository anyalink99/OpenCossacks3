unit GB004F4270;
interface
type
TV004F4270 = class;
TV004F4270 = class(TObject) Pad0: array[0..23] of Byte; F1C: Integer; F20: Integer; procedure dep_004F44D8(P0: Integer; P1: Integer); procedure sub_004F4270(A: Integer); end;
implementation
procedure TV004F4270.dep_004F44D8(P0: Integer; P1: Integer);
begin end;
procedure TV004F4270.sub_004F4270(A: Integer);
begin F20 := A; dep_004F44D8(F1C, 0); end;
end.
