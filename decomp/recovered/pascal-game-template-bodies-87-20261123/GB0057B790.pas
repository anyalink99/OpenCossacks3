unit GB0057B790;
interface
type
TMsg = record
  Msg: Cardinal;
  WParam: Longint;
  LParam: Longint;
  Result: Longint;
end;
TEv = procedure(var Msg: TMsg) of object;
TX = class(TObject)
  Pad0: array[0..$D8-5] of Byte;
  FD8: TEv;
  procedure sub_0057B790(var Msg: TMsg);
end;
implementation
procedure TX.sub_0057B790(var Msg: TMsg);
begin
  case Msg.Msg of
    $14: Msg.Result := 1;
  else
    if Assigned(FD8) then FD8(Msg);
  end;
end;
end.