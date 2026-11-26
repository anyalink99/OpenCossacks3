unit GB008F0758;
interface
type
TMsg = record Msg: Cardinal; F4: Integer; F8: Integer; FC: Integer; end;
T70 = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
end;
TX = class;
TQ = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: T70;
  F74: Byte;
  procedure dep_007172B0(Sender: TX; var P: Integer; X: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TQ;
  procedure M(var Msg: TMsg);
end;
function dep_00473790(A: Integer): Integer;
implementation
procedure TQ.dep_007172B0(Sender: TX; var P: Integer; X: Integer); begin end;
function dep_00473790(A: Integer): Integer; begin Result := 0; end;
procedure TX.M(var Msg: TMsg);
begin
  if (F2FC <> nil) and (F2FC.F74 = 2) and F2FC.F70.F40 then begin
    Msg.FC := 1;
    F2FC.dep_007172B0(Self, Msg.F4, dep_00473790(Msg.F8));
  end else DefaultHandler(Msg);
end;
end.
