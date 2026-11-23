unit GB00597F8C;
interface
type
TV00597F8C = class;
TV00597F8C = class(TObject) Pad0: array[0..11] of Byte; FB: Byte; procedure dep_00597FCC; procedure dep_00598138; procedure sub_00597F8C(V: Byte); end;
implementation
procedure TV00597F8C.dep_00597FCC;
begin end;
procedure TV00597F8C.dep_00598138;
begin end;
procedure TV00597F8C.sub_00597F8C(V: Byte);
begin FB := V; dep_00597FCC; dep_00598138; end;
end.
