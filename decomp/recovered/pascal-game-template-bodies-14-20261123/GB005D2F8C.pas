unit GB005D2F8C;
interface
type
TV005D2F8C = class;
TV005D2F8C = class(TObject) Pad0: array[0..80] of Byte; F55: Byte; procedure dep_005D2EF4; procedure dep_005D2C68(P0: Integer); procedure sub_005D2F8C(A: Integer); end;
implementation
procedure TV005D2F8C.dep_005D2EF4;
begin end;
procedure TV005D2F8C.dep_005D2C68(P0: Integer);
begin end;
procedure TV005D2F8C.sub_005D2F8C(A: Integer);
begin dep_005D2EF4; dep_005D2C68(A); F55 := 0; end;
end.
