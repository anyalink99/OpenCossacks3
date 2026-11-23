unit GB00521D8C;
interface
type
TV00521D8C = class;
TV00521D8C = class(TObject) Pad0: array[0..27] of Byte; F20: Integer; Pad1: array[0..3] of Byte; F28: Integer; procedure dep_00517300; procedure sub_00521D8C; end;
procedure dep_0051B5B0(var P0);
implementation
procedure TV00521D8C.dep_00517300;
begin end;
procedure dep_0051B5B0(var P0);
begin end;
procedure TV00521D8C.sub_00521D8C;
begin dep_0051B5B0(F20); F28 := 0; dep_00517300; end;
end.
