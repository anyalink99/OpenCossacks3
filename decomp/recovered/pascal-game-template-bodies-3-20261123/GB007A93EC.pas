unit GB007A93EC;
interface
type
TV007A93EC = class;
TV007A93EC = class(TObject) Pad0: array[0..787] of Byte; FC: Integer; FB: Byte; procedure sub_007A93EC(B: Byte); end;
implementation
procedure TV007A93EC.sub_007A93EC(B: Byte);
begin FB := B; FC := -1; end;
end.
