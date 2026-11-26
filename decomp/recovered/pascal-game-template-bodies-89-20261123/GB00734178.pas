//@TS.sub_00734178
unit GB00734178;
interface
type
TS = class(TObject)
  procedure sub_00734178(X, Y: Pointer);
end;
procedure dep_005B4838(X: Pointer; B: Byte);
function dep_0078E2B0(Y: Pointer): Byte;
implementation
procedure dep_005B4838(X: Pointer; B: Byte); begin end;
function dep_0078E2B0(Y: Pointer): Byte; begin Result := 0; end;
procedure TS.sub_00734178(X, Y: Pointer);
begin
  if Y = nil then dep_005B4838(X, $FF) else dep_005B4838(X, dep_0078E2B0(Y));
end;
end.
