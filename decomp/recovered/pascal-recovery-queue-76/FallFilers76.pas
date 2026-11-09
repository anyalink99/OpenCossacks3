unit FallFilers76;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,Effects76;
type TFallView=class(TStateView)
public
X00C:Single;
X010:Single;
X014:Single;
I018:Integer;
X01C:Single;
X020:Single;
I024:Integer;
Reserved028:array[40..51]of Byte;
X034:Single;
X038:Single;
X03C:Single;
X040:Single;
X044:Single;
B048:Boolean;
B049:Boolean;
B04A:Boolean;
R04B:Byte;
procedure WriteState(Writer:TWriter);
procedure ReadState(Reader:TReader);
end;
implementation
procedure TFallView.WriteState(Writer:TWriter);
begin inherited;Writer.WriteInteger(0);
Writer.WriteSingle(X00C);
Writer.WriteSingle(X010);
Writer.WriteSingle(X014);
Writer.WriteInteger(I018);
Writer.WriteSingle(X01C);
Writer.WriteSingle(X020);
Writer.WriteInteger(I024);
Writer.WriteSingle(X034);
Writer.WriteSingle(X038);
Writer.WriteSingle(X03C);
Writer.WriteSingle(X040);
Writer.WriteSingle(X044);
Writer.WriteBoolean(B048);
Writer.WriteBoolean(B049);
Writer.WriteBoolean(B04A);
end;
procedure TFallView.ReadState(Reader:TReader);
begin inherited;Reader.ReadInteger;
X00C:=Reader.ReadSingle;
X010:=Reader.ReadSingle;
X014:=Reader.ReadSingle;
I018:=Reader.ReadInteger;
X01C:=Reader.ReadSingle;
X020:=Reader.ReadSingle;
I024:=Reader.ReadInteger;
X034:=Reader.ReadSingle;
X038:=Reader.ReadSingle;
X03C:=Reader.ReadSingle;
X040:=Reader.ReadSingle;
X044:=Reader.ReadSingle;
B048:=Reader.ReadBoolean;
B049:=Reader.ReadBoolean;
B04A:=Reader.ReadBoolean;
end;
end.
