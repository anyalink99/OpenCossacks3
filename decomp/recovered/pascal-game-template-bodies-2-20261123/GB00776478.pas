unit GB00776478;
interface
type
TV00776478 = class;
TV00776478 = class(TObject) Pad0: array[0..31] of Byte; FA: Single; FB: Single; procedure sub_00776478(X, Y: Single); end;
implementation
procedure TV00776478.sub_00776478(X, Y: Single);
begin FA := X; FB := Y; end;
end.
