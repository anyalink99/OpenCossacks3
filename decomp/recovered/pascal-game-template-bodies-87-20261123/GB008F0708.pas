unit GB008F0708;
interface
type
TMsg = record
  Msg: Cardinal;
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TQ = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
end;
TW = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TQ;
  F74: Byte;
  procedure dep_007171E4(Sender: TObject; var P: Integer; Q: Pointer);
end;
TP = class(TObject)
  procedure dep_00491C80(var Msg: TMsg);
end;
TMainForm = class(TP)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TW;
  procedure sub_008F0708(var Msg: TMsg);
end;
function dep_00473790(V: Integer): Pointer;
implementation
procedure TW.dep_007171E4(Sender: TObject; var P: Integer; Q: Pointer); begin end;
procedure TP.dep_00491C80(var Msg: TMsg); begin end;
function dep_00473790(V: Integer): Pointer; begin Result := nil; end;
procedure TMainForm.sub_008F0708(var Msg: TMsg);
begin
  if (F2FC <> nil) and (F2FC.F74 = 2) and F2FC.F70.F40 then begin
    Msg.FC := 1;
    F2FC.dep_007171E4(Self, Msg.F4, dep_00473790(Msg.F8));
  end else dep_00491C80(Msg);
end;
end.