unit C3SchemaLoad;
interface
uses SysUtils,Classes,Types,C3TypedState,C3SchemaState;
type TTypeView=C3TypedState.TTypeView;TVariableView=C3TypedState.TVariableView;TTypeFlags=C3TypedState.TTypeFlags;
TClassType=class(TTypeView)
 procedure V28;virtual;abstract;
 function NewMember(const Name:AnsiString;Flags:TTypeFlags;ValueType:TTypeView;Data:Pointer;Position:TPoint):TVariableView;virtual;abstract;
end;
TContext=class(C3SchemaState.TContext);
TContextPrefix=record Gap000:array[0..179]of Byte;Types:Pointer;end;PContextPrefix=^TContextPrefix;
TNodeView=class
 Gap004:array[0..11]of Byte;Name,Value:AnsiString;
function Count:Integer;function Get(Index:Integer):TObject;property Items[Index:Integer]:TObject read Get;default;
end;
function LoadArray(Context:TContext;Node:TNodeView):Pointer;
procedure LoadClass(const Context:TContextPrefix;Value:TClassType;Node:TNodeView);
const MemberFlags:TTypeFlags=[7,12];
implementation
procedure Boundary;begin raise Exception.Create('Retained native schema loader service');end;
function RawBuiltin(const Name:AnsiString):Pointer;begin Boundary;Result:=nil;end;
function TNodeView.Count:Integer;begin Boundary;Result:=0;end;
function TNodeView.Get(Index:Integer):TObject;begin Boundary;Result:=nil;end;
function RawFind(Table:Pointer;const Name:AnsiString):Pointer;begin Boundary;Result:=nil;end;
function LoadArray(Context:TContext;Node:TNodeView):Pointer;
begin Result:=Pointer(Context.GetOrCreateArray(Node.Name));if Result=nil then LogText('LoadSerialTypeArrayFromStruct() - failed to create array: '+Node.Value+'='+Node.Name);end;
procedure LoadClass(const Context:TContextPrefix;Value:TClassType;Node:TNodeView);
var I:Integer;Complete:Boolean;FieldType:Pointer;
begin Complete:=Node.Count>0;for I:=0 to Node.Count-1 do begin FieldType:=TTypeView(RawBuiltin(TNodeView(Node[I]).Name));
if FieldType=nil then FieldType:=TTypeView(RawFind(Context.Types,NormalizeName(TNodeView(Node[I]).Name)));
if FieldType<>nil then with TTypeView(FieldType)do begin if(Flags and 4)=0then Complete:=False;
if Value.MemberNamed(TNodeView(Node[I]).Value)=nil then begin
if Value.NewMember(TNodeView(Node[I]).Value,MemberFlags,TTypeView(FieldType),nil,Point(0,0))=nil then begin LogText('LoadSerialTypeClassFromStruct() - failed to create member of class: '+Node.Value+'::'+TNodeView(Node[I]).Value+'='+TNodeView(Node[I]).Name);Complete:=False;end;
end else begin LogText('LoadSerialTypeClassFromStruct() - already existed member of class: '+Node.Value+'::'+TNodeView(Node[I]).Value+'='+TNodeView(Node[I]).Name);Complete:=False;end;
end else begin LogText('LoadSerialTypeClassFromStruct() - failed to create member of class: '+Node.Value+'::'+TNodeView(Node[I]).Value+'='+TNodeView(Node[I]).Name);Complete:=False;end;
end;if Complete then Value.CompleteType;end;
end.
