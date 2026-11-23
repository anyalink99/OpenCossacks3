unit GB00618C1C;
interface
type
TV00618C1C = class;
TV00618C1C = class(TObject) Pad0: array[0..7] of Byte; FC: Pointer; Pad1: array[0..11] of Byte; FB: Boolean; procedure dep_00618C00; procedure sub_00618C1C(P: Pointer); end;
implementation
procedure TV00618C1C.dep_00618C00;
begin end;
procedure TV00618C1C.sub_00618C1C(P: Pointer);
begin dep_00618C00; FC := P; FB := True; end;
end.
