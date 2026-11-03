unit C3ClosureValues;
interface
uses Classes,SysUtils,C3MachineState,C3SaveTail,C3StateWire;
type TMachineArg=record Value:Pointer;end;
 TValuesSave=class(TValues) procedure SaveTail(Stream:TStreamArg;Owner:TMachineArg);end;
implementation
procedure TValuesSave.SaveTail(Stream:TStreamArg;Owner:TMachineArg);
var Text:AnsiString;Header:Integer;ParserPresent,OwnerPresent:Boolean;Kind:Byte;I,N:Integer;Flags:SmallInt;
begin
 N:=Count;if(Parser=nil)or(TParserView(Parser).Count=0)then ParserPresent:=False else ParserPresent:=True;OwnerPresent:=(Owner.Value<>nil)and(TMachine(Owner.Value).Globals<>nil)and(TMachine(Owner.Value).Globals.Count<>0);Flags:=PackFlagsTail(Byte(ParserPresent),Byte(OwnerPresent));
 Header:=PackWordsTail(N,Flags);Stream.Value.Write(Header,4);
 for I:=0 to Count-1 do begin Text:=Serialize(I);WriteString(Stream.Value,Text);Kind:=Items[I].Kind;Stream.Value.Write(Kind,1);end;
 if(Parser<>nil)and(TParserView(Parser).Count>0)then TParserView(Parser).Save(Stream.Value);
 if(Owner.Value<>nil)and(TMachine(Owner.Value).Globals<>nil)and(TMachine(Owner.Value).Globals.Count>0)then TMachine(Owner.Value).Globals.Save(Stream.Value);
end;
end.
