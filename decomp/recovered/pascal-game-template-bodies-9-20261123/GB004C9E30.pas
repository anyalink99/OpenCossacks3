unit GB004C9E30;
interface
type
TBits8 = set of 0..7;
TV004C9E30 = class(TObject) Pad0: array[0..55] of Byte; FS: TBits8; function sub_004C9E30: Boolean; end;
implementation
function TV004C9E30.sub_004C9E30: Boolean;
begin Result := 5 in FS; end;
end.
