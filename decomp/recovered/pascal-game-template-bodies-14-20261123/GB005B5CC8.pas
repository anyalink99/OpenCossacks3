unit GB005B5CC8;
interface
type
TV005B5CC8 = class;
TV005B5CC8 = class(TObject) Pad0: array[0..207] of Byte; FD4: Byte; Pad1: array[0..2] of Byte; FD8: Integer; FDC: Integer; procedure sub_005B5CC8; end;
implementation
procedure TV005B5CC8.sub_005B5CC8;
begin FD4 := 0; FD8 := 0; FDC := 0; end;
end.
