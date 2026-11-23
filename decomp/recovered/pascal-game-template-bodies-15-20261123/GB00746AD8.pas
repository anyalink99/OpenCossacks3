unit GB00746AD8;
interface
type
TV00746AD8 = class;
TV00746AD8 = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; Pad1: array[0..7] of Byte; F14: Integer; Pad2: array[0..7] of Byte; F20: AnsiString; F24: AnsiString; procedure dep_007452B8(var P0); procedure sub_00746AD8; end;
implementation
procedure TV00746AD8.dep_007452B8(var P0);
begin end;
procedure TV00746AD8.sub_00746AD8;
begin dep_007452B8(F14); dep_007452B8(F8); F24 := ''; F20 := ''; end;
end.
