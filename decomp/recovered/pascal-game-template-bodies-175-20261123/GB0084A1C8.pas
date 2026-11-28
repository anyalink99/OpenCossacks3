unit GB0084A1C8;
interface
uses Classes;
type
TX = class(TObject)
  F4: array of array of Boolean;
  F8: Integer;
  FC: Integer;
  F10, F14: Integer;
  F18: TNotifyEvent;
  procedure sub_0084A1C8(P1, P2: Integer);
end;
implementation
procedure TX.sub_0084A1C8(P1, P2: Integer);
begin
  if (P2 <> F8) or (P1 <> FC) then begin
    F8 := P2;
    FC := P1;
    SetLength(F4, P1, P2);
    if Assigned(F18) then F18(Self);
  end;
end;
end.
