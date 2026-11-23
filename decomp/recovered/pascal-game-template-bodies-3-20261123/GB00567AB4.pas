unit GB00567AB4;
interface
type
TBits8 = set of 0..7;
TV00567AB4 = class;
TV00567AB4 = class(TObject) Pad0: array[0..15] of Byte; FS: TBits8; function sub_00567AB4: Boolean; end;
implementation
function TV00567AB4.sub_00567AB4: Boolean;
begin Result := 0 in FS; end;
end.
