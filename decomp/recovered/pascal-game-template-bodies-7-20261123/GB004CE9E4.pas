unit GB004CE9E4;
interface
type
TV004CE9E4 = class;
TV004CE9E4 = class(TObject) Pad0: array[0..195] of Byte; FB: Byte; procedure sub_004CE9E4(Value: Byte); end;
implementation
procedure TV004CE9E4.sub_004CE9E4(Value: Byte);
begin if FB <> Value then FB := Value; end;
end.
