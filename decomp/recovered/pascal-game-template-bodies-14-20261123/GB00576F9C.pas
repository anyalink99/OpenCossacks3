unit GB00576F9C;
interface
type
TV00576F9C = class;
TV00576F9C = class(TObject) Pad0: array[0..19] of Byte; F18: Integer; procedure dep_00576FA8; procedure sub_00576F9C(A: Integer); end;
implementation
procedure TV00576F9C.dep_00576FA8;
begin end;
procedure TV00576F9C.sub_00576F9C(A: Integer);
begin F18 := A; dep_00576FA8; end;
end.
