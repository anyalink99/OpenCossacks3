unit C3KnownLoad;
interface
uses Classes,C3TypedState,C3StateWire;
type TContext=class(C3TypedState.TContext)
procedure LoadKnown(Stream:TStream;Value:TTypeView;Dest:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback:Boolean);
end;
const KnownReadFlag:Boolean=True;
implementation
procedure TContext.LoadKnown(Stream:TStream;Value:TTypeView;Dest:Pointer;const AName:AnsiString;Owner:Pointer;UseCallback:Boolean);
var I:Integer;Skip:Boolean;Callback:TSizeCallback;ArrayValue:TTypeView;
begin case Value.Kind of
1:Stream.Seek(Int64(Value.Size),soCurrent);
2,3,5:Stream.Read(Dest^,Value.Size);
4:PAnsiString(Dest)^:=C3StateWire.ReadString(Stream);
6:begin ArrayValue:=Value;case BaseType(ArrayValue).Kind of
1:Stream.Seek(Int64(Value.Size),soCurrent);
2,3,5:Stream.Read(Dest^,Value.Size);
4,7:for I:=0 to ArrayValue.High-ArrayValue.Low do LoadKnown(Stream,Value.Element,Pointer(Integer(Dest)+I*Value.Element.Size),AName,Owner,True);end;end;7:begin PrepareRead(Value.Name,UseCallback,Skip,Callback);
if not Skip then for I:=0 to Value.MemberCount-1 do with Value.Member(I)do LoadKnown(Stream,ValueType,Pointer(Integer(Dest)+Integer(Data)),Name,Owner,True);
if Callback<>nil then Callback.ReadData(Stream,Dest,@AName,Owner,Value,nil,@KnownReadFlag);end;

end;end;
end.
