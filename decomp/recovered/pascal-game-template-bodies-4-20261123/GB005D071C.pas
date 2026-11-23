unit GB005D071C;
interface
type
TBits8 = set of 0..7;
TV005D071C = class;
TV005D071C = class(TObject) Pad0: array[0..596] of Byte; FS: TBits8; procedure sub_005D071C(V: Boolean); end;
implementation
procedure TV005D071C.sub_005D071C(V: Boolean);
begin if V then Include(FS, 2) else Exclude(FS, 2); end;
end.
