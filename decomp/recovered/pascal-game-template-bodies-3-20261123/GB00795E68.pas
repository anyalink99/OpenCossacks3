unit GB00795E68;
interface
type
TV00795E68 = class;
TV00795E68 = class(TObject) Pad0: array[0..195] of Byte; FB: Byte; procedure sub_00795E68(V: Byte); end;
implementation
procedure TV00795E68.sub_00795E68(V: Byte);
begin if V <> FB then FB := V; end;
end.
