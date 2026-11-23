unit GB005D06A4;
interface
type
TBits8 = set of 0..7;
TV005D06A4 = class;
TV005D06A4 = class(TObject) Pad0: array[0..596] of Byte; FS: TBits8; procedure sub_005D06A4(V: Boolean); end;
implementation
procedure TV005D06A4.sub_005D06A4(V: Boolean);
begin if V then Include(FS, 0) else Exclude(FS, 0); end;
end.
