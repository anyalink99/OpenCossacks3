unit GB00860F60;
interface
type
TP = class(TObject)
  procedure Notification(A: TObject; Op: Byte);
end;
TXTriggerManager = class(TP)
  Pad0: array[0..$34-5] of Byte;
  F34: TObject;
  procedure Notification(A: TObject; Op: Byte);
end;
implementation
procedure TP.Notification(A: TObject; Op: Byte); begin end;
procedure TXTriggerManager.Notification(A: TObject; Op: Byte);
begin
  if (Op = 1) and (A = F34) then
    F34 := nil;
  inherited Notification(A, Op);
end;
end.
