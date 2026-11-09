unit Effects76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes;
type TStateView=class
 R04:array[4..11]of Byte;
 procedure BaseWrite(Writer:TWriter);
 procedure BaseRead(Reader:TReader);
 procedure WriteState(Writer:TWriter);
 procedure ReadState(Reader:TReader);
end;
 TEffectStateView=class(TStateView)
 Enabled:Boolean;R0D:array[13..15]of Byte;
 procedure SetEnabled(Value:Boolean);
 procedure WriteState(Writer:TWriter);
 procedure ReadState(Reader:TReader);
end;
implementation
uses SysUtils;
procedure TStateView.BaseWrite(Writer:TWriter);begin raise Exception.Create('Uninstalled base writer boundary');end;
procedure TStateView.BaseRead(Reader:TReader);begin raise Exception.Create('Uninstalled base reader boundary');end;
procedure TEffectStateView.SetEnabled(Value:Boolean);begin raise Exception.Create('Uninstalled effect enabled boundary');end;
procedure TStateView.WriteState(Writer:TWriter);begin BaseWrite(Writer);Writer.WriteInteger(0);end;
procedure TStateView.ReadState(Reader:TReader);begin BaseRead(Reader);Reader.ReadInteger;end;
procedure TEffectStateView.WriteState(Writer:TWriter);begin inherited;Writer.WriteInteger(0);Writer.WriteBoolean(Enabled);end;
procedure TEffectStateView.ReadState(Reader:TReader);begin inherited;Reader.ReadInteger;SetEnabled(Reader.ReadBoolean);end;
end.
