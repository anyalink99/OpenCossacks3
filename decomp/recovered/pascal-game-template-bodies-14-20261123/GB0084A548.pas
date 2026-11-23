unit GB0084A548;
interface
type
TV0084A548 = class;
TV0084A548 = class(TObject) Pad0: array[0..23] of Byte; F1C: Integer; F20: Integer; F24: Byte; F25: Byte; F26: Byte; F27: Byte; F28: Byte; F29: Byte; Pad1: array[0..13] of Byte; F38: Integer; F3C: Integer; F40: Integer; F44: Integer; F48: Byte; F49: Byte; F4A: Byte; F4B: Byte; F4C: Byte; F4D: Byte; procedure dep_0084D080; procedure dep_0084D648(P0: Integer; P1: Integer); procedure sub_0084A548(A: Integer; B: Integer); end;
implementation
procedure TV0084A548.dep_0084D080;
begin end;
procedure TV0084A548.dep_0084D648(P0: Integer; P1: Integer);
begin end;
procedure TV0084A548.sub_0084A548(A: Integer; B: Integer);
begin dep_0084D080; F38 := A; F3C := B; F40 := F20; F44 := F1C; F48 := F24; F49 := F25; F4A := F26; F4B := F27; F4C := F28; F4D := F29; dep_0084D648(A, B); end;
end.
