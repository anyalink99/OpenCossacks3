unit C3ScenarioArchive;
interface
uses Classes,SysUtils,C3StateWire,C3ScriptArchive;
type
 TActionView=class
 Gap004:array[0..19]of Byte;
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;
 procedure Save(Stream:TStream);virtual;abstract;procedure Load(Stream:TStream);virtual;abstract;
 end;
 TCameraActionView=class(TActionView)Gap018:Integer;end;
 TTrackActionView=class(TActionView)Gap018:Integer;end;
 TGroupActionView=class(TActionView)Gap018:array[0..127]of Byte;end;
 TActionClass=class of TActionView;
 TScenarioArchive=class
 Gap004:array[0..7]of Byte;Name:AnsiString;Flag10:Boolean;Gap011:array[0..6]of Byte;Time:Double;Flag20:Boolean;Gap021:array[0..2]of Byte;Value24:Integer;
 function Count:Integer;function Item(Index:Integer):TActionView;function AddAction(Value:TActionClass):TActionView;procedure Clear;
 procedure Save(Stream:TStream);procedure Load(Stream:TStream;Merge:Boolean);
 end;
 TPoolItem=class(TCollectionItem)
 public
 Name:AnsiString;
 procedure Load(const Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream;Legacy:Boolean);
 end;
 TPoolOwner=class
 Gap004:array[0..7]of Byte;Name:AnsiString;
 end;
 TPoolArchive=class(TCollection)
 public
 Owner:TPoolOwner;
 function Item(Index:Integer):TPoolItem;function AddItem:TPoolItem;
 function Find(Name:AnsiString):TPoolItem;
 procedure Load(const Stream:TStream;Legacy:Boolean);procedure Save(Stream:TStream;Legacy:Boolean);
 end;
implementation
procedure Boundary;begin raise Exception.Create('Retained native action and pool boundary');end;
function TScenarioArchive.Count:Integer;begin Boundary;Result:=0;end;
function TScenarioArchive.Item(Index:Integer):TActionView;begin Boundary;Result:=nil;end;
function TScenarioArchive.AddAction(Value:TActionClass):TActionView;begin Boundary;Result:=nil;end;
procedure TScenarioArchive.Clear;begin Boundary;end;
procedure TScenarioArchive.Save(Stream:TStream);
var I:Integer;
begin if Stream<>nil then begin WriteString(Stream,Name);I:=Count;Stream.Write(I,4);
 for I:=0 to Count-1 do begin WriteString(Stream,Item(I).ClassName);Item(I).Save(Stream);end;
 Stream.Write(Flag10,1);Stream.Write(Time,8);Stream.Write(Flag20,1);Stream.Write(Value24,4);
 end;end;
procedure TScenarioArchive.Load(Stream:TStream;Merge:Boolean);
var N,I:Integer;Kind:AnsiString;
begin if Stream<>nil then begin if not Merge then Clear;Name:=ReadString(Stream);Stream.Read(N,4);
 for I:=0 to N-1 do begin Kind:=ReadString(Stream);
 if NameEquals(Kind,'TXAction')then AddAction(TActionView).Load(Stream)
 else if NameEquals(Kind,'TXActionCamera')then AddAction(TCameraActionView).Load(Stream)
 else if NameEquals(Kind,'TXActionCameraTrack')then AddAction(TTrackActionView).Load(Stream)
 else if NameEquals(Kind,'TXActionGroup')then AddAction(TGroupActionView).Load(Stream);
 end;
 Stream.Read(Flag10,1);Stream.Read(Time,8);Stream.Read(Flag20,1);Stream.Read(Value24,4);
 end;end;
procedure TPoolItem.Load(const Stream:TStream;Legacy:Boolean);begin Boundary;end;
procedure TPoolItem.Save(Stream:TStream;Legacy:Boolean);begin Boundary;end;
function TPoolArchive.Item(Index:Integer):TPoolItem;begin Boundary;Result:=nil;end;
function TPoolArchive.AddItem:TPoolItem;begin Boundary;Result:=nil;end;
function TPoolArchive.Find(Name:AnsiString):TPoolItem;
var I:Integer;
begin Result:=nil;for I:=0 to Count-1 do if NameEquals(Item(I).Name,Name)then begin Result:=Item(I);Break;end;end;
procedure TPoolArchive.Load(const Stream:TStream;Legacy:Boolean);begin Boundary;end;
procedure TPoolArchive.Save(Stream:TStream;Legacy:Boolean);
var I:Integer;
begin if Stream<>nil then begin WriteString(Stream,Owner.Name);I:=Count;Stream.Write(I,4);for I:=0 to Count-1 do Item(I).Save(Stream,Legacy);end;end;
end.
