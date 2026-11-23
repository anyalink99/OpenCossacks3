unit GB005E16F4;
interface
type
TV005E16F4 = class;
TW005E16F4 = class;
TV005E16F4 = class(TObject)  function dep_005E1680: TW005E16F4; procedure sub_005E16F4(P: Pointer; K: Byte); end;
TW005E16F4 = class(TObject)  procedure dep_005E2AE0(P: Pointer; S: TObject; K: Byte); end;
implementation
function TV005E16F4.dep_005E1680: TW005E16F4;
begin Result := nil; end;
procedure TW005E16F4.dep_005E2AE0(P: Pointer; S: TObject; K: Byte);
begin end;
procedure TV005E16F4.sub_005E16F4(P: Pointer; K: Byte);
var X: TW005E16F4;
begin X := dep_005E1680; if X <> nil then X.dep_005E2AE0(P, Self, K); end;
end.
