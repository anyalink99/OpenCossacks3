//@TSteamCallbacksManager.Notification
//bind GB00703D28.TP.Notification=00890834
unit GB00703D28;
interface
type
TOperation = (opInsert, opRemove);
TP = class(TObject)
  procedure Notification(AComponent: TObject; Operation: TOperation); virtual;
end;
TSteamCallbacksManager = class(TP)
  Pad: array[0..$34-5] of Byte;
  F34: TObject;
  procedure dep_00703CFC(P: Pointer);
  procedure Notification(AComponent: TObject; Operation: TOperation); override;
end;
implementation
procedure TP.Notification(AComponent: TObject; Operation: TOperation); begin end;
procedure TSteamCallbacksManager.dep_00703CFC(P: Pointer); begin end;
procedure TSteamCallbacksManager.Notification(AComponent: TObject; Operation: TOperation);
begin
  Self := Self;
  Self := Self;
  Self := Self;
  Operation := Operation;
  Operation := Operation;
  Operation := Operation;
  if (Operation = opRemove) and (AComponent = F34) then dep_00703CFC(nil);
  inherited Notification(AComponent, Operation);
end;
end.
