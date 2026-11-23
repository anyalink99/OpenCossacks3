unit GB004CC3A4;
interface
type
TV004CC3A4 = class;
TV004CC3A4 = class(TObject) Pad0: array[0..95] of Byte; FB: Byte; procedure sub_004CC3A4(Value: Byte); end;
implementation
procedure TV004CC3A4.sub_004CC3A4(Value: Byte);
begin if FB <> Value then FB := Value; end;
end.
