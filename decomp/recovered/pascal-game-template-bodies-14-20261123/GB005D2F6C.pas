unit GB005D2F6C;
interface
type
TV005D2F6C = class;
TV005D2F6C = class(TObject) Pad0: array[0..82] of Byte; F57: Byte; procedure dep_005D2ED0(P0: Integer); procedure dep_005D2B9C(P0: Integer); procedure sub_005D2F6C(A: Integer); end;
implementation
procedure TV005D2F6C.dep_005D2ED0(P0: Integer);
begin end;
procedure TV005D2F6C.dep_005D2B9C(P0: Integer);
begin end;
procedure TV005D2F6C.sub_005D2F6C(A: Integer);
begin dep_005D2ED0(A); dep_005D2B9C(A); F57 := 0; end;
end.
