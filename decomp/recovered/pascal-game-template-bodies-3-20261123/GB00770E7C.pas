unit GB00770E7C;
interface
type
TV00770E7C = class;
TV00770E7C = class(TObject) Pad0: array[0..907] of Byte; FB: Byte; Pad1: array[0..6] of Byte; FC: Integer; procedure sub_00770E7C(B: Byte; C: Integer); end;
implementation
procedure TV00770E7C.sub_00770E7C(B: Byte; C: Integer);
begin FB := B; FC := C; end;
end.
