unit GB00864A80;
interface
type
TBits8 = set of 0..7;
TV00864A80 = class(TObject) Pad0: array[0..13] of Byte; FS: TBits8; function sub_00864A80: Boolean; end;
implementation
function TV00864A80.sub_00864A80: Boolean;
begin Result := 5 in FS; end;
end.
