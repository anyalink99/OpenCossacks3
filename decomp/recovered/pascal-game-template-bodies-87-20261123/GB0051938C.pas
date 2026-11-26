unit GB0051938C;
interface
type
TQ = class(TObject)
  function dep_0051FD84(P: Pointer; B: Boolean): Integer;
end;
TP = class(TObject)
  procedure dep_00520250(P: Pointer; B: Byte; C: Byte);
end;
TDSManager = class(TP)
  Pad0: array[0..$34-5] of Byte;
  F34: TQ;
  procedure sub_0051938C(P: Pointer; B: Byte; C: Byte);
end;
implementation
function TQ.dep_0051FD84(P: Pointer; B: Boolean): Integer; begin Result := 0; end;
procedure TP.dep_00520250(P: Pointer; B: Byte; C: Byte); begin end;
procedure TDSManager.sub_0051938C(P: Pointer; B: Byte; C: Byte);
var PA: Pointer absolute P; R: Integer;
begin
  if B = 0 then R := F34.dep_0051FD84(P, True)
  else if B = 4 then R := F34.dep_0051FD84(P, True)
  else R := 0;
  if R = 0 then dep_00520250(P, B, C);
end;
end.