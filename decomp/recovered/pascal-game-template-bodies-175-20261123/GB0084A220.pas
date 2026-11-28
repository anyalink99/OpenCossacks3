unit GB0084A220;
// sym: TXCollisionMask.SetWidth
interface
uses Classes;
type
TXCollisionMask = class(TObject)
  F4: array of array of Boolean;
  F8, FC: Integer;
  F10, F14: Integer;
  FOnChange: TNotifyEvent;
  procedure SetWidth(V: Integer);
end;
implementation
procedure TXCollisionMask.SetWidth(V: Integer);
begin
  if V <> F8 then begin
    F8 := V;
    SetLength(F4, FC, F8);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;
end.
