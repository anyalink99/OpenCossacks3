unit GB00776464;
interface
type
TV00776464 = class;
TV00776464 = class(TObject) Pad0: array[0..23] of Byte; FA: Single; FB: Single; procedure sub_00776464(X, Y: Single); end;
implementation
procedure TV00776464.sub_00776464(X, Y: Single);
begin FA := X; FB := Y; end;
end.
