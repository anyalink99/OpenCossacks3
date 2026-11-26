unit GB0084A150;
interface
type
TBA = array[0..MaxInt div 2] of Byte;
PBA = ^TBA;
TRows = array[0..1000] of PBA;
PRows = ^TRows;
TNotifyEvent = procedure(Sender: TObject) of object;
TX = class(TObject)
  F4: PRows;
  Pad0: array[0..$18-8-1] of Byte;
  F18: TNotifyEvent;
  procedure sub_0084A150(I, J: Integer; V: Byte);
end;
implementation
procedure TX.sub_0084A150(I, J: Integer; V: Byte);
begin
  if F4^[I]^[J] <> V then begin
    F4^[I]^[J] := V;
    if Assigned(F18) then F18(Self);
  end;
end;
end.
