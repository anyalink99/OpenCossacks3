unit GB00567E24;
interface
type
TBits8 = set of 0..7;
TV00567E24 = class;
TV00567E24 = class(TObject) Pad0: array[0..15] of Byte; FS: TBits8; FB: Boolean; procedure sub_00567E24; end;
implementation
procedure TV00567E24.sub_00567E24;
begin if not FB then Include(FS, 1); end;
end.
