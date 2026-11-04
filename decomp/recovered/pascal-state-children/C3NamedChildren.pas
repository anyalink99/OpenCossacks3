unit C3NamedChildren;
interface
uses Classes,SysUtils,C3StateWire;
type TNamedPart=class Gap004:array[0..$B]of Byte;Name:AnsiString;end;
 TNamedParts=class procedure Load(Stream:TStream);procedure Save(Stream:TStream);function Count:Integer;function Item(Index:Integer):TNamedPart;end;
 TDefinition=class Gap004:array[0..$40]of Byte;Marked:Boolean;end;
 TDefinitions=class function Find(const Name:AnsiString):TDefinition;end;
 TNameManager=class Gap004:array[0..$2B]of Byte;Definitions:TDefinitions;end;
 TNameOwner=class Gap004:array[0..$B]of Byte;Manager:TNameManager;end;
 TNamedState=class
 Name:AnsiString;Parts:TNamedParts;Gap00C:Integer;
 Flag010,Flag011,Flag012,Flag013:Boolean;Value014:Integer;Flag018:Boolean;
 Gap019:array[0..$12]of Byte;Owner:TNameOwner;Value030,Value034:Integer;
 Flag038,Flag039,Dirty:Boolean;Pad03B:Byte;Value03C:Single;
 function Index:Integer;procedure SetIndex(Value:Integer);procedure SetFlag11(Value:Boolean);procedure SetFlag12(Value:Boolean);
 procedure SetValue14(Value:Integer);procedure SetFlag13(Value:Boolean);procedure SetVisible(Value,Update,Propagate:Boolean);
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);end;
 TNamedOperation=(nmLoad,nmSave,nmCount,nmItem,nmFind,nmIndex,nmSetIndex,nmFlag11,nmFlag12,nmValue14,nmFlag13,nmVisible);
 TNamedHook=function(Op:TNamedOperation;Instance:TObject;A,B,C:Pointer):Pointer;
var NamedHook:TNamedHook;
implementation
function Service(Op:TNamedOperation;Instance:TObject;A,B,C:Pointer):Pointer;
begin if not Assigned(NamedHook)then raise Exception.Create('Named fixture hook required');Result:=NamedHook(Op,Instance,A,B,C);end;
procedure TNamedParts.Load(Stream:TStream);begin Service(nmLoad,Self,Stream,nil,nil);end;
procedure TNamedParts.Save(Stream:TStream);begin Service(nmSave,Self,Stream,nil,nil);end;
function TNamedParts.Count:Integer;begin Result:=Integer(Service(nmCount,Self,nil,nil,nil));end;
function TNamedParts.Item(Index:Integer):TNamedPart;begin Result:=TNamedPart(Service(nmItem,Self,Pointer(Index),nil,nil));end;
function TDefinitions.Find(const Name:AnsiString):TDefinition;begin Result:=TDefinition(Service(nmFind,Self,@Name,nil,nil));end;
function TNamedState.Index:Integer;begin Result:=Integer(Service(nmIndex,Self,nil,nil,nil));end;
procedure TNamedState.SetIndex(Value:Integer);begin Service(nmSetIndex,Self,Pointer(Value),nil,nil);end;
procedure TNamedState.SetFlag11(Value:Boolean);begin Service(nmFlag11,Self,Pointer(Ord(Value)),nil,nil);end;
procedure TNamedState.SetFlag12(Value:Boolean);begin Service(nmFlag12,Self,Pointer(Ord(Value)),nil,nil);end;
procedure TNamedState.SetValue14(Value:Integer);begin Service(nmValue14,Self,Pointer(Value),nil,nil);end;
procedure TNamedState.SetFlag13(Value:Boolean);begin Service(nmFlag13,Self,Pointer(Ord(Value)),nil,nil);end;
procedure TNamedState.SetVisible(Value,Update,Propagate:Boolean);begin Service(nmVisible,Self,Pointer(Ord(Value)),Pointer(Ord(Update)),Pointer(Ord(Propagate)));end;
procedure TNamedState.Load(Stream:TStream);
var I:Integer;Def:TDefinition;
begin if Stream<>nil then begin
 Parts.Load(Stream);if Owner.Manager<>nil then for I:=Parts.Count-1 downto 0 do begin
  Def:=Owner.Manager.Definitions.Find(Parts.Item(I).Name);if Def<>nil then Def.Marked:=True;
 end;
 Stream.Read(I,4);Name:=ReadString(Stream);
 Stream.Read(Flag011,1);Stream.Read(Flag012,1);Stream.Read(Value014,4);Stream.Read(Flag013,1);Stream.Read(Flag010,1);Stream.Read(Flag018,1);
 Stream.Read(Value030,4);Stream.Read(Value034,4);Stream.Read(Flag038,1);Stream.Read(Flag039,1);Dirty:=True;Value03C:=2;
 SetIndex(I);SetFlag11(Flag011);SetFlag12(Flag012);SetValue14(Value014);SetFlag13(Flag013);
 Flag010:=not Flag010;SetVisible(not Flag010,False,False);
end;end;
procedure TNamedState.Save(Stream:TStream);
var I:Integer;
begin if Stream<>nil then begin
 Parts.Save(Stream);I:=Index;Stream.Write(I,4);WriteString(Stream,Name);
 Stream.Write(Flag011,1);Stream.Write(Flag012,1);Stream.Write(Value014,4);Stream.Write(Flag013,1);Stream.Write(Flag010,1);Stream.Write(Flag018,1);
 Stream.Write(Value030,4);Stream.Write(Value034,4);Stream.Write(Flag038,1);Stream.Write(Flag039,1);
end;end;
end.
