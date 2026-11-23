unit GB005D2AB4;
interface
type
TV005D2AB4 = class;
TV005D2AB4 = class(TObject) Pad0: array[0..79] of Byte; F54: Byte; procedure dep_005D2A94; procedure dep_005D29CC(P0: Integer); procedure sub_005D2AB4(A: Integer); end;
implementation
procedure TV005D2AB4.dep_005D2A94;
begin end;
procedure TV005D2AB4.dep_005D29CC(P0: Integer);
begin end;
procedure TV005D2AB4.sub_005D2AB4(A: Integer);
begin dep_005D2A94; dep_005D29CC(A); F54 := 0; end;
end.
