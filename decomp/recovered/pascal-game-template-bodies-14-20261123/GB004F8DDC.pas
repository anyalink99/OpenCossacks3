unit GB004F8DDC;
interface
type
TV004F8DDC = class;
TV004F8DDC = class(TObject) Pad0: array[0..87] of Byte; F5C: Byte; procedure dep_004FA014(P0: Byte; P1: Byte); procedure sub_004F8DDC; end;
implementation
procedure TV004F8DDC.dep_004FA014(P0: Byte; P1: Byte);
begin end;
procedure TV004F8DDC.sub_004F8DDC;
begin F5C := 1; dep_004FA014(1, 1); end;
end.
