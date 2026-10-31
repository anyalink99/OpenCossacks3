unit C3OSWProfiles;
interface
uses C3TerrainOSWModels,Classes,SysUtils,C3TerrainMesh,C3OSWArchive,C3OSWProperties;
type TStrings4=array[0..3]of AnsiString;PStrings4=^TStrings4;
 TPlayerProfile=class
 Unknown004:Integer;Nick,Country:AnsiString;ID,Score:Integer;States:Byte;Pad019:array[0..2]of Byte;GamesPlayed,GamesWin:Integer;Unknown024:Integer;LastGame:TDateTime;Info:AnsiString;Unknown034:Integer;Pingtime:Double;
 procedure Save(Node:C3OSWProperties.TNode);
 end;
 TGUIBase=class Gap004:array[0..$16B]of Byte;procedure Save(Node:C3OSWProperties.TNode);end;
 TGUIControl=class(TGUIBase)
 Events:Byte;Pad171:array[0..6]of Byte;InheritedName,Hint:AnsiString;
 function HitMask:AnsiString;procedure Save(Node:C3OSWProperties.TNode);
 end;
 TCycleItem=class Gap004:array[0..$F]of Byte;Flags:Byte;procedure Load(Node:C3OSWProperties.TNode);end;
 TCycleCollection=class(TCycleItem)
 Gap018:array[0..$37]of Byte;Options:C3TerrainMesh.TNodeFlags;CyclesList:Boolean;
 procedure Clear;function Add(Index:Integer):TCycleItem;procedure Read(Node:C3OSWArchive.TNode);
 end;
var PlayerStateNames:PStrings4;EventNames,CycleOptions:TStrings4;
procedure NativeWriteSet(Node:C3OSWProperties.TNode;Name:AnsiString;Names:PStrings4;HighIndex:Integer;Value:Pointer;Size:Integer);
procedure LoadCycle(Item:TCycleItem;Node:C3OSWProperties.TNode);
var FixtureCycleItems:TList;
implementation
procedure Boundary;begin raise Exception.Create('Retained OSW profile boundary');end;
procedure NativeWriteSet(Node:C3OSWProperties.TNode;Name:AnsiString;Names:PStrings4;HighIndex:Integer;Value:Pointer;Size:Integer);
var Section:C3OSWProperties.TNode;I:Integer;
begin Hit(25,Node,Value,Size);if(HighIndex< -1)or(HighIndex>3)then raise Exception.Create('Owned bridge supports four labels');if(Size<=8)and(HighIndex+1<=Size*8)then begin Section:=Node.Ensure(Name);for I:=HighIndex downto 0 do Section.WriteBoolean(Names^[I],(PByteArray(Value)^[I div 8]and(1 shl(I mod 8)))<>0);end;end;
procedure TGUIBase.Save(Node:C3OSWProperties.TNode);begin Hit(20,Self,Node,0);end;
function TGUIControl.HitMask:AnsiString;begin Hit(21,Self,nil,0);Result:=C3TerrainOSWModels.HitMask;end;
procedure LoadCycle(Item:TCycleItem;Node:C3OSWProperties.TNode);begin Hit(23,Item,Node,0);end;
procedure TCycleItem.Load(Node:C3OSWProperties.TNode);begin Hit(23,Self,Node,0);end;
procedure TCycleCollection.Clear;begin Hit(22,Self,nil,0);end;
function TCycleCollection.Add(Index:Integer):TCycleItem;begin Hit(24,Self,nil,Index);Result:=TCycleItem.Create;FixtureCycleItems.Add(Result);end;
procedure TPlayerProfile.Save(Node:C3OSWProperties.TNode);
begin Node.WriteString('Nick',Nick);Node.WriteString('Country',Country);Node.WriteInteger('ID',ID);Node.WriteInteger('Score',Score);NativeWriteSet(Node,'States',PlayerStateNames,3,@States,1);Node.WriteInteger('GamesPlayed',GamesPlayed);Node.WriteInteger('GamesWin',GamesWin);Node.WriteString('LastGame',TimeToStr(LastGame));Node.WriteString('Info',Info);Node.WriteInteger('Pingtime',Integer(Round(Pingtime*86400000)));end;
procedure TGUIControl.Save(Node:C3OSWProperties.TNode);
begin if Node<>nil then begin inherited Save(Node);NativeWriteSet(Node,'Events',@EventNames,3,@Events,1);Node.WriteString('Inherited',InheritedName);Node.WriteMultiline('Hint',Hint,True);Node.WriteString('HitMask',HitMask);end;end;
procedure TCycleCollection.Read(Node:C3OSWArchive.TNode);
var I:Integer;
begin Clear;if Node<>nil then begin CyclesList:=Node.ReadBoolean('CyclesList',False);
 if CyclesList then begin Options:=[];Flags:=0;end
 else begin Node.ReadSet('Options',CycleOptions,@Options,1);LoadCycle(Self,Node.Find('global'));end;
 Node:=Node.Find('items');if Node<>nil then for I:=0 to Node.Count-1 do LoadCycle(Add(-1),Node.At(I));
 end;end;
end.
