unit GB00597FA4;
interface
type
TV00597FA4 = class;
TV00597FA4 = class(TObject) Pad0: array[0..27] of Byte; FB: Byte; procedure dep_00597FCC; procedure dep_00598138; procedure sub_00597FA4(V: Byte); end;
implementation
procedure TV00597FA4.dep_00597FCC;
begin end;
procedure TV00597FA4.dep_00598138;
begin end;
procedure TV00597FA4.sub_00597FA4(V: Byte);
begin FB := V; dep_00597FCC; dep_00598138; end;
end.
