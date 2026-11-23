unit GB00769FDC;
interface
type
TV00769FDC = class;
TV00769FDC = class(TObject) Pad0: array[0..648] of Byte; F28D: Byte; procedure dep_00769FD0; procedure dep_004C9A64; procedure sub_00769FDC; end;
implementation
procedure TV00769FDC.dep_00769FD0;
begin end;
procedure TV00769FDC.dep_004C9A64;
begin end;
procedure TV00769FDC.sub_00769FDC;
begin dep_00769FD0; F28D := 0; dep_004C9A64; end;
end.
