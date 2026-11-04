unit C3ChildValues;
// Borrowed native field views; only explicitly proved stream methods install.
interface
uses Classes,SysUtils,C3StateWire;
type TVector3=packed record X,Y,Z:Single;end;TColor4=packed record X,Y,Z,W:Single;end;
 TSkyItem=class Gap004:array[0..7]of Byte;Value00C,Value010,Value014:Single;Color:TColor4;procedure Load(Stream:TStream);procedure Save(Stream:TStream);end;
 TBinaryPart=class procedure Save(Stream:TStream);procedure Load(Stream:TStream);end;
 TMachinePart=class procedure Save(Stream:TStream);procedure Load(Stream:TStream);end;
 TBinaryItem=class
 Gap004:Integer;Name,Text:AnsiString;Enabled,Active:Boolean;Pad012:Word;
 Machine:TMachinePart;Part:TBinaryPart;procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TCacheEntry=class procedure Load(Stream:TStream);end;
 TCache=class procedure Clear;function Add:TCacheEntry;procedure Load(Stream:TStream);end;
 TTrackNode=class
 Gap004:Integer;Name,Text:AnsiString;Position:TVector3;Gap01C:Integer;Value020:Integer;Names:TStrings;
 Gap028:array[0..$27]of Byte;SavedPosition:TVector3;
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TWaterPosition=class Gap004:array[0..$17]of Byte;X,Y,Z:Single;end;
 TWaterItem=class
 Gap004:array[0..$3F]of Byte;Position:TWaterPosition;Gap048:array[0..$57]of Byte;
 Name:AnsiString;Value0A4,Value0A8:Integer;procedure Save(Stream:TStream);
 end;
 TExtraMember=class Gap004:array[0..7]of Byte;Name:AnsiString;Gap010:array[0..$143]of Byte;ExtraIndex:Integer;end;
 TExtraMembers=class
 Gap004:array[0..7]of Byte;Count:Integer;
 function Item(Index:Integer):TExtraMember;procedure Add(Member:TExtraMember);
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
 procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
 procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
 procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
 procedure V40;virtual;abstract;procedure V44;virtual;abstract;procedure Clear;virtual;abstract;
 end;
 TExtraNames=class function Find(Name:AnsiString):TExtraMember;end;
 TExtraLibrary=class Gap004:array[0..$2B]of Byte;Names:TExtraNames;end;
 TExtraList=class function IndexOf(Item:TObject):Integer;end;
 TExtraOwner=class Items:TExtraList;LibraryView:TExtraLibrary;end;
 TExtraCommands=class procedure Load(Stream:TStream;Side:Byte);procedure Save(Stream:TStream;Side:Byte);end;
 TExtraItem=class
 Name:AnsiString;Members:TExtraMembers;Values00C:array[0..47]of Byte;
 Gap03C:array[0..$2F]of Byte;Values06C:array[0..11]of Byte;
 Gap078:array[0..$23]of Byte;Commands:TExtraCommands;Owner:TExtraOwner;
 procedure Load(Stream:TStream);procedure Save(Stream:TStream);
 end;
 TValuesOperation=(voPartSave,voPartLoad,voMachineSave,voMachineLoad,voCacheClear,voCacheAdd,voEntryLoad,voExtraItem,voExtraAdd,voExtraFind,voExtraIndex,voCommandsSave,voCommandsLoad);
 TValuesHook=function(Op:TValuesOperation;Instance:TObject;A,B:Pointer):Pointer;
var ValuesHook:TValuesHook;
procedure WriteZeros(Stream:TStream;Count:Integer);
implementation
function Service(Op:TValuesOperation;Instance:TObject;A,B:Pointer):Pointer;
begin if not Assigned(ValuesHook)then raise Exception.Create('Child values fixture hook required');Result:=ValuesHook(Op,Instance,A,B);end;
procedure TBinaryPart.Save(Stream:TStream);begin Service(voPartSave,Self,Stream,nil);end;
procedure TBinaryPart.Load(Stream:TStream);begin Service(voPartLoad,Self,Stream,nil);end;
procedure TMachinePart.Save(Stream:TStream);begin Service(voMachineSave,Self,Stream,nil);end;
procedure TMachinePart.Load(Stream:TStream);begin Service(voMachineLoad,Self,Stream,nil);end;
procedure TCache.Clear;begin Service(voCacheClear,Self,nil,nil);end;
function TCache.Add:TCacheEntry;begin Result:=TCacheEntry(Service(voCacheAdd,Self,nil,nil));end;
procedure TCacheEntry.Load(Stream:TStream);begin Service(voEntryLoad,Self,Stream,nil);end;
function TExtraMembers.Item(Index:Integer):TExtraMember;begin Result:=TExtraMember(Service(voExtraItem,Self,Pointer(Index),nil));end;
procedure TExtraMembers.Add(Member:TExtraMember);begin Service(voExtraAdd,Self,Member,nil);end;
function TExtraNames.Find(Name:AnsiString):TExtraMember;begin Result:=TExtraMember(Service(voExtraFind,Self,@Name,nil));end;
function TExtraList.IndexOf(Item:TObject):Integer;begin Result:=Integer(Service(voExtraIndex,Self,Item,nil));end;
procedure TExtraCommands.Save(Stream:TStream;Side:Byte);begin Service(voCommandsSave,Self,Stream,Pointer(Side));end;
procedure TExtraCommands.Load(Stream:TStream;Side:Byte);begin Service(voCommandsLoad,Self,Stream,Pointer(Side));end;
procedure WriteZeros(Stream:TStream;Count:Integer);var Z:Byte;begin Z:=0;while Count>0 do begin Stream.WriteBuffer(Z,1);Dec(Count);end;end;
procedure TSkyItem.Load(Stream:TStream);
var Value:Single;C:TColor4;
begin if Stream<>nil then begin
 Stream.Read(Value,4);C.X:=Value;Stream.Read(Value,4);C.Y:=Value;
 Stream.Read(Value,4);C.Z:=Value;Stream.Read(Value,4);C.W:=Value;Color:=C;
 Stream.Read(Value,4);Value00C:=Value;Stream.Read(Value,4);Value010:=Value;Stream.Read(Value,4);Value014:=Value;
end;end;
procedure TSkyItem.Save(Stream:TStream);
var Value:Single;
begin if Stream<>nil then begin
 Value:=Color.X;Stream.Write(Value,4);Value:=Color.Y;Stream.Write(Value,4);
 Value:=Color.Z;Stream.Write(Value,4);Value:=Color.W;Stream.Write(Value,4);
 Value:=Value00C;Stream.Write(Value,4);Value:=Value010;Stream.Write(Value,4);Value:=Value014;Stream.Write(Value,4);
end;end;
procedure TBinaryItem.Load(Stream:TStream);
begin if Stream<>nil then begin Name:=ReadString(Stream);Text:=ReadString(Stream);
 Stream.Read(Enabled,1);Stream.Read(Active,1);Part.Load(Stream);Machine.Load(Stream);
end;end;
procedure TBinaryItem.Save(Stream:TStream);
begin if Stream<>nil then begin WriteString(Stream,Name);WriteString(Stream,Text);
 Stream.Write(Enabled,1);Stream.Write(Active,1);Part.Save(Stream);Machine.Save(Stream);
end;end;
procedure TCache.Load(Stream:TStream);
var Count,I:Integer;
begin Clear;if Stream<>nil then begin Stream.Read(Count,4);for I:=0 to Count-1 do Add.Load(Stream);end;end;
procedure TTrackNode.Load(Stream:TStream);
var Count,I:Integer;
begin if Stream<>nil then begin
 Name:=ReadString(Stream);Stream.ReadBuffer(Position,12);SavedPosition:=Position;
 Stream.Read(Value020,4);Stream.Read(Count,4);Self.Text:=ReadString(Stream);Stream.Seek(Int64(12),soCurrent);
 for I:=0 to Count-1 do Names.Add(ReadString(Stream));
end;end;
procedure TTrackNode.Save(Stream:TStream);
var I,Count:Integer;
begin if Stream<>nil then begin
 WriteString(Stream,Name);Stream.WriteBuffer(Position,12);Stream.Write(Value020,4);
 Count:=Names.Count;Stream.Write(Count,4);WriteString(Stream,Text);WriteZeros(Stream,12);
 for I:=0 to Count-1 do WriteString(Stream,Names[I]);
end;end;
procedure TWaterItem.Save(Stream:TStream);
begin if Stream<>nil then begin WriteString(Stream,Name);
 Stream.Write(Value0A4,4);Stream.Write(Value0A8,4);Stream.Write(Position.Y,4);Stream.Write(Position.X,4);Stream.Write(Position.Z,4);
end;end;
procedure TExtraItem.Save(Stream:TStream);
var Count,I:Integer;
begin if Stream<>nil then begin WriteString(Stream,Name);Count:=Members.Count;Stream.Write(Count,4);
 for I:=0 to Count-1 do WriteString(Stream,Members.Item(I).Name);
 Commands.Save(Stream,0);Stream.Write(Values00C,48);Stream.Write(Values06C,12);WriteZeros(Stream,8);
end;end;
procedure TExtraItem.Load(Stream:TStream);
var Count,I:Integer;Member:TExtraMember;MemberName:AnsiString;
begin if Stream<>nil then begin Name:=ReadString(Stream);Stream.Read(Count,4);Members.Clear;
 for I:=0 to Count-1 do begin MemberName:=ReadString(Stream);Member:=Owner.LibraryView.Names.Find(MemberName);
  if Member<>nil then begin Members.Add(Member);Member.ExtraIndex:=Owner.Items.IndexOf(Self);end;
 end;
 Commands.Load(Stream,0);Stream.Read(Values00C,48);Stream.Read(Values06C,12);Stream.Seek(Int64(8),soCurrent);
end;end;
end.
