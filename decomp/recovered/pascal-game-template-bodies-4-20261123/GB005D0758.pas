unit GB005D0758;
interface
type
TBits8 = set of 0..7;
TV005D0758 = class;
TV005D0758 = class(TObject) Pad0: array[0..596] of Byte; FS: TBits8; procedure sub_005D0758(V: Boolean); end;
implementation
procedure TV005D0758.sub_005D0758(V: Boolean);
begin if V then Include(FS, 3) else Exclude(FS, 3); end;
end.
