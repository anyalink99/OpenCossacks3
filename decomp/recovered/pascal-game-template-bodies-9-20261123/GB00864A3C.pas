unit GB00864A3C;
interface
type
TBits8 = set of 0..7;
TV00864A3C = class(TObject) Pad0: array[0..13] of Byte; FS: TBits8; function sub_00864A3C: Boolean; end;
implementation
function TV00864A3C.sub_00864A3C: Boolean;
begin Result := 6 in FS; end;
end.
