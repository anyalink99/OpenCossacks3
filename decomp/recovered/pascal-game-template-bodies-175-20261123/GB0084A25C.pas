unit GB0084A25C;
// sym: TXCollisionMask.SetHeight
interface
uses Classes;
type
TXCollisionMask = class(TObject)
  F4: array of array of Boolean;
  F8, FC: Integer;
  F10, F14: Integer;
  FOnChange: TNotifyEvent;
  procedure SetHeight(V: Integer);
end;
implementation
procedure TXCollisionMask.SetHeight(V: Integer);
begin
  if V <> FC then begin
    FC := V;
    SetLength(F4, FC, F8);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
end.
