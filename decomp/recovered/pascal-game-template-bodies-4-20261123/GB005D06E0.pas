unit GB005D06E0;
interface
type
TBits8 = set of 0..7;
TV005D06E0 = class;
TV005D06E0 = class(TObject) Pad0: array[0..596] of Byte; FS: TBits8; procedure sub_005D06E0(V: Boolean); end;
implementation
procedure TV005D06E0.sub_005D06E0(V: Boolean);
begin if V then Include(FS, 1) else Exclude(FS, 1); end;
end.
