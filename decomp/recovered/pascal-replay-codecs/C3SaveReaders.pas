unit C3SaveReaders;
interface
uses Classes, SysUtils, C3PacketCodecs;
type
  { All declarations below are borrowed ABI views. They do not establish owning sizes. }
  TSaveObject = class
    procedure V00; virtual; abstract;
    procedure V04; virtual; abstract;
    procedure V08; virtual; abstract;
    procedure V0C; virtual; abstract;
    procedure V10; virtual; abstract;
    procedure V14; virtual; abstract;
    procedure V18; virtual; abstract;
    procedure V1C; virtual; abstract;
    procedure V20; virtual; abstract;
    procedure V24; virtual; abstract;
    procedure V28; virtual; abstract;
    procedure V2C; virtual; abstract;
    procedure V30; virtual; abstract;
    procedure V34; virtual; abstract;
    procedure V38; virtual; abstract;
    procedure V3C; virtual; abstract;
    procedure V40; virtual; abstract;
    procedure V44; virtual; abstract;
    procedure Clear48; virtual; abstract;
    procedure Clear; virtual; abstract;
  end;
  TSaveList = class(TSaveObject)
    Gap004: Integer;
    Data: Pointer;
    Count: Integer;
    function Item(Index: Integer): TObject;
    procedure Add(Value: TObject);
    function Pop: TObject;
  end;
  TMapServices = class
    Gap004: array[0..$AB] of Byte;
    ServiceB0, ServiceB4, GapB8, ServiceBC: TObject;
    GapC0: array[0..11] of Byte;
    ServiceCC, GapD0, ServiceD4: TObject;
  end;
  TMapAccess = class
    Gap004: array[0..11] of Byte;
    Owner: TObject;
    function Services: TMapServices;
    function ServiceB0: TObject;
    function ServiceB4: TObject;
    function ServiceBC: TObject;
    function ServiceD4: TObject;
    function ServiceCC: TObject;
  end;
  TWaterItem = class
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TWaterFields = class
    Items: TSaveList;
    function Count: Integer;
    function Item(Index: Integer): TWaterItem;
    procedure Save(Stream: TStream);
    procedure Clear;
    function Add: TWaterItem;
    procedure Load(Stream: TStream);
  end;
  TTrackNode = class
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TTrackList = class(TSaveList)
    Gap010: array[0..15] of Byte;
    Value20: Integer;
    function ItemNode(Index: Integer): TTrackNode;
    procedure Save(Stream: TStream);
    function Add: TTrackNode;
    procedure Finish;
    procedure Load(Stream: TStream);
  end;
  TTrackLists = class(TSaveList)
    Gap010: array[0..11] of Byte;
    Value1C: Integer;
    function Current: TTrackList;
    procedure Save(Stream: TStream);
    function SafeItem(Index: Integer): TTrackList;
    function AddList: TTrackList;
    procedure Load(Stream: TStream);
  end;
  TDecal = class
    Gap004: array[0..7] of Byte;
    Parent: TObject;
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TDecals = class
    Items: TSaveList;
    Gap008: array[0..19] of Byte;
    Value1C: Integer;
    procedure Clear;
    function Count: Integer;
    function Item(Index: Integer): TDecal;
    procedure Save(Stream: TStream);
    function Add: TDecal;
    procedure Load(Stream: TStream);
  end;
  TCountValue = class
    Gap004: Integer;
    Count: Integer;
    procedure Save(Stream: TStream);
    procedure SetCount(Value: Integer);
    procedure Load(Stream: TStream);
  end;
  TIndexValue = class
    Gap004: Integer;
    A, B: Integer;
    procedure Save(Stream: TStream);
    procedure SetIndex(Value: Integer);
    procedure Load(Stream: TStream);
  end;
  TBinaryItem = class
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TBinaryItems = class
    Gap004: array[0..43] of Byte;
    Items: TList;
    function Count: Integer;
    function Item(Index: Integer): TBinaryItem;
    procedure Save(Stream: TStream);
    procedure Delete(Index: Integer);
    procedure Clear;
    function Add: TBinaryItem;
    procedure Load(Stream: TStream);
  end;
  TNamedItem = class
    Gap004: array[0..59] of Byte;
    Transient: Boolean;
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TNamedItems = class
    Gap004: Integer;
    Clearing: Boolean;
    Pad009: array[0..2] of Byte;
    Items: TSaveList;
    function Count: Integer;
    function Item(Index: Integer): TNamedItem;
    procedure Delete(Index: Integer);
    procedure Save(Stream: TStream);
    procedure Clear;
    function Add(const Name: AnsiString): TNamedItem;
    procedure Load(Stream: TStream);
  end;
  TCollectionItem = class
    destructor Destroy; reintroduce;
    procedure Save(Stream: TStream);
    procedure Load(Stream: TStream);
  end;
  TItemCollection = class
    Gap004: array[0..43] of Byte;
    Items: TList;
    Gap034: Integer;
    Flag38: Boolean;
    procedure Clear;
    function Count: Integer;
    function Item(Index: Integer): TCollectionItem;
    procedure Save(Stream: TStream);
    function Add: TCollectionItem;
    procedure Load(Stream: TStream);
  end;
  TCameraCollection = class
    procedure Save(Stream: TStream; Fast: Integer);
    procedure Load(Stream: TStream; Fast: Integer);
  end;
  TCameraState = class
    Gap004: array[0..$2B] of Byte;
    Flag30: Boolean;
    Pad31: array[0..2] of Byte;
    Items: TCameraCollection;
    procedure Save(Stream: TStream; Fast: Integer);
    procedure Load(Stream: TStream; Fast: Integer);
  end;
  TScriptContext = class
    Gap004: array[0..$47] of Byte;
    LibraryObject: TObject;
  end;
  TSerialCache = class
    procedure ClearFirst;
    procedure ClearSecond;
    procedure ClearThird;
    procedure ClearFourth;
  end;
  TScriptState = class
    Gap004: array[0..$47] of Byte;
    Context: TScriptContext;
    Gap050: array[0..$63] of Byte;
    Serials: TSerialCache;
    function LibraryObject: TObject;
    procedure ClearSerials;
  end;
  TProjectRootView = class
    Gap004: array[0..$2B] of Byte;
    Map: TObject;
  end;
  TProjectAccess = class
    function Map: TObject;
  end;
  TGUIState = class
    procedure BeforeLoad;
    procedure AfterLoad;
    procedure SetName(const Value: AnsiString);
    procedure Load(Stream: TStream);
  end;
  TReplayPacketTag = class
    TimeTag: Single;
  end;
  TReplayProject = class
    Gap004: array[0..$193] of Byte;
    RecordKind: Byte;
  end;
  TReplayMetadata = class
    procedure Clear;
    procedure Load(Stream: TStream);
  end;
  TReplayState = class
    Gap004: array[0..$6B] of Byte;
    Project: TReplayProject;
    Gap074: array[0..$7F] of Byte;
    Writer: TPacketWire;
    Pending, Packages: TSaveList;
    Cursor: Integer;
    Gap104: Integer;
    Time108, Time110: Double;
    Gap118: array[0..23] of Byte;
    Flag130, Gap131, Flag132: Boolean;
    Gap133: Byte;
    Metadata: TReplayMetadata;
    Gap138, Version: Integer;
    MinValue, MaxValue: Single;
    procedure Reset;
    procedure Clear;
    procedure Load(Stream: TStream);
    function Append(Packet: TPacketWire): Boolean;
    procedure Finish;
    procedure AddPending(Value: TObject);
    function PackageAt(Index: Integer): TObject;
    function TotalPayloadBytes: Integer;
  end;
function NativeServices(Owner: TObject): TMapServices;
function NativeProjectRoot(Owner: TObject): TProjectRootView;
function NativeReadString(Stream: TStream): AnsiString;
function NativePacketBytes(Packet: TObject): Integer;
function ReadStreamInteger(Stream: TStream): Integer;
procedure WriteZeros(Stream: TStream; Count: Integer);
function EncodeIndex(A, B: Integer): Integer;
function AcquirePacket: TPacketWriter;
procedure ReleasePacket(Packet: TPacketWriter);
type TSaveFixtureHook = function(const Operation: ShortString; Instance: TObject; A,B: Integer): Integer;
var SaveFixtureHook: TSaveFixtureHook;
    PacketPool: TSaveList;
    DefaultVersion: Integer;
    DefaultMin, DefaultMax: Single;
implementation
procedure Boundary; forward;
function FixtureCall(const Operation: ShortString; Instance: TObject; A: Integer=0; B: Integer=0): Integer;
begin
 if not Assigned(SaveFixtureHook) then Boundary;
 Result := SaveFixtureHook(Operation,Instance,A,B);
end;
procedure WriteZeros(Stream: TStream; Count: Integer); begin FixtureCall('WriteZeros',nil,Integer(Stream),Count); end;
function EncodeIndex(A, B: Integer): Integer; begin Result := FixtureCall('EncodeIndex',nil,A,B); end;
procedure Boundary;
begin raise Exception.Create('Retained native boundary; fixture must supply explicit binding'); end;
function TSaveList.Item(Index: Integer): TObject; begin Result := TObject(FixtureCall('TSaveList.Item',Self,Index,0)); end;
procedure TSaveList.Add(Value: TObject); begin FixtureCall('TSaveList.Add',Self,Integer(Value),0); end;
function TSaveList.Pop: TObject; begin Result := TObject(FixtureCall('TSaveList.Pop',Self,0,0)); end;
function NativeServices(Owner: TObject): TMapServices; begin Result := TMapServices(FixtureCall('NativeServices',Owner,0,0)); end;
function NativePacketBytes(Packet: TObject): Integer; begin Result := TPacketWire(Packet).DataSize; end;
function TMapAccess.Services: TMapServices; begin Result := NativeServices(Owner); end;
function TMapAccess.ServiceB0: TObject; begin Result := Services.ServiceB0; end;
function TMapAccess.ServiceB4: TObject; begin Result := Services.ServiceB4; end;
function TMapAccess.ServiceBC: TObject; begin Result := Services.ServiceBC; end;
function TMapAccess.ServiceD4: TObject; begin Result := Services.ServiceD4; end;
function TMapAccess.ServiceCC: TObject; begin Result := Services.ServiceCC; end;
procedure TWaterItem.Load(Stream: TStream); begin FixtureCall('TWaterItem.Load',Self,Integer(Stream),0); end;
function TWaterFields.Add: TWaterItem; begin Result := TWaterItem(FixtureCall('TWaterFields.Add',Self,0,0)); end;
procedure TWaterFields.Clear;
var I: Integer;
begin
  for I := Items.Count-1 downto 0 do Items.Item(I).Free;
  Items.Clear48;
end;
procedure TWaterFields.Load(Stream: TStream);
var Count, I: Integer;
begin
  if Stream <> nil then begin
    Clear;
    Stream.Read(Count,4);
    for I := 0 to Count-1 do Add.Load(Stream);
  end;
end;
procedure TTrackNode.Load(Stream: TStream); begin FixtureCall('TTrackNode.Load',Self,Integer(Stream),0); end;
function TTrackList.Add: TTrackNode; begin Result := TTrackNode(FixtureCall('TTrackList.Add',Self,0,0)); end;
procedure TTrackList.Finish; begin FixtureCall('TTrackList.Finish',Self,0,0); end;
procedure TTrackList.Load(Stream: TStream);
var Count, I: Integer;
begin
  if Stream <> nil then begin
    Clear;
    Stream.Read(Value20,4); Stream.Read(Count,4);
    Stream.Seek(Int64(16),soCurrent);
    for I := 0 to Count-1 do Add.Load(Stream);
    Finish;
  end;
end;
function TTrackLists.SafeItem(Index: Integer): TTrackList;
begin if (Index > -1) and (Index < Count) then Result := TTrackList(Item(Index)) else Result := nil; end;
function TTrackLists.AddList: TTrackList; begin Result := TTrackList(FixtureCall('TTrackLists.AddList',Self,0,0)); end;
procedure TTrackLists.Load(Stream: TStream);
begin FixtureCall('TTrackLists.Load',Self,Integer(Stream)); end;
function TDecals.Add: TDecal; begin Result := TDecal(FixtureCall('TDecals.Add',Self,0,0)); end;
procedure TDecal.Load(Stream: TStream); begin FixtureCall('TDecal.Load',Self,Integer(Stream)); end;
procedure TDecals.Clear; begin Items.Clear; end;
procedure TDecals.Load(Stream: TStream);
begin FixtureCall('TDecals.Load',Self,Integer(Stream)); end;
procedure TCountValue.SetCount(Value: Integer); begin FixtureCall('TCountValue.SetCount',Self,Integer(Value),0); end;
procedure TCountValue.Load(Stream: TStream);
var Value: Integer;
begin if Stream <> nil then begin Stream.Read(Value,4); SetCount(Value); end; end;
procedure TIndexValue.SetIndex(Value: Integer); begin FixtureCall('TIndexValue.SetIndex',Self,Integer(Value),0); end;
procedure TIndexValue.Load(Stream: TStream);
var Value: Integer;
begin if Stream <> nil then begin Stream.Read(Value,4); SetIndex(Value); end; end;
procedure TBinaryItem.Load(Stream: TStream); begin FixtureCall('TBinaryItem.Load',Self,Integer(Stream),0); end;
procedure TBinaryItems.Clear;
var I: Integer;
begin for I := Count-1 downto 0 do Delete(I); end;
procedure TBinaryItems.Delete(Index: Integer); begin FixtureCall('TBinaryItems.Delete',Self,Index,0); end;
function TBinaryItems.Add: TBinaryItem; begin Result := TBinaryItem(FixtureCall('TBinaryItems.Add',Self,0,0)); end;
procedure TBinaryItems.Load(Stream: TStream);
var Count, I: Integer;
begin
  Clear;
  if Stream <> nil then begin Stream.Read(Count,4); for I := 0 to Count-1 do Add.Load(Stream); end;
end;
procedure TNamedItem.Load(Stream: TStream); begin FixtureCall('TNamedItem.Load',Self,Integer(Stream),0); end;
procedure TNamedItems.Clear;
var I: Integer;
begin Clearing := True; for I := Count-1 downto 0 do Delete(I); Clearing := False; end;
procedure TNamedItems.Delete(Index: Integer); begin FixtureCall('TNamedItems.Delete',Self,Index,0); end;
function TNamedItems.Add(const Name: AnsiString): TNamedItem; begin Result := TNamedItem(FixtureCall('TNamedItems.Add',Self,Integer(Name),0)); end;
procedure TNamedItems.Load(Stream: TStream);
var Count: Integer;
begin
  if Stream <> nil then begin
    Clear; Stream.Read(Count,4);
    for Count := Count-1 downto 0 do Add('').Load(Stream);
  end;
end;
procedure TItemCollection.Clear;
var I: Integer;
begin for I := 0 to Count-1 do TCollectionItem(Items[I]).Destroy; Items.Clear; end;
procedure TCollectionItem.Load(Stream: TStream); begin FixtureCall('TCollectionItem.Load',Self,Integer(Stream),0); end;
function TItemCollection.Add: TCollectionItem; begin Result := TCollectionItem(FixtureCall('TItemCollection.Add',Self,0,0)); end;
procedure TItemCollection.Load(Stream: TStream);
var Count, I: Integer;
begin
  if Stream <> nil then begin
    Clear; Stream.Read(Flag38,1); Stream.Read(Count,4);
    if Count > 0 then for I := 0 to Count-1 do Add.Load(Stream);
  end;
end;
procedure TCameraCollection.Load(Stream: TStream; Fast: Integer); begin FixtureCall('TCameraCollection.Load',Self,Integer(Stream),Fast); end;
procedure TCameraState.Load(Stream: TStream; Fast: Integer);
begin if Stream <> nil then begin Stream.Read(Flag30,1); Items.Load(Stream,Fast); end; end;
procedure TReplayState.Finish; begin Flag130 := Flag132; end;
procedure TReplayState.AddPending(Value: TObject); begin Pending.Add(Value); end;
function TReplayState.PackageAt(Index: Integer): TObject;
begin Result := TObject(FixtureCall('TReplayState.PackageAt',Self,Index)); end;
function TReplayState.TotalPayloadBytes: Integer;
var I: Integer;
begin Result := 0; for I := 0 to Packages.Count-1 do Inc(Result, NativePacketBytes(Packages.Item(I))); end;
function ReadStreamInteger(Stream: TStream): Integer;
begin if Stream <> nil then Stream.Read(Result,4) else Result := 0; end;

destructor TCollectionItem.Destroy; begin FixtureCall('TCollectionItem.Destroy',Self,0,0); end;
procedure TCollectionItem.Save(Stream: TStream); begin FixtureCall('TCollectionItem.Save',Self,Integer(Stream),0); end;
procedure TBinaryItem.Save(Stream: TStream); begin FixtureCall('TBinaryItem.Save',Self,Integer(Stream),0); end;
procedure TNamedItem.Save(Stream: TStream); begin FixtureCall('TNamedItem.Save',Self,Integer(Stream),0); end;
procedure TWaterItem.Save(Stream: TStream); begin FixtureCall('TWaterItem.Save',Self,Integer(Stream),0); end;
procedure TTrackNode.Save(Stream: TStream); begin FixtureCall('TTrackNode.Save',Self,Integer(Stream),0); end;
procedure TDecal.Save(Stream: TStream); begin FixtureCall('TDecal.Save',Self,Integer(Stream),0); end;
function TWaterFields.Count: Integer; begin Result := Items.Count; end;
function TWaterFields.Item(Index: Integer): TWaterItem;
begin if (Index >= 0) and (Index < Count) then begin Result := TWaterItem(Items.Item(Index)); Exit; end; Result := nil; end;
procedure TWaterFields.Save(Stream: TStream);
var N,I: Integer;
begin if Stream <> nil then begin N := Count; Stream.Write(N,4); for I := 0 to N-1 do Item(I).Save(Stream); end; end;
function TTrackList.ItemNode(Index: Integer): TTrackNode;
begin if (Index > -1) and (Index < Count) then Result := TTrackNode(Item(Index)) else Result := nil; end;
procedure TTrackList.Save(Stream: TStream);
var I: Integer;
begin if Stream <> nil then begin Stream.Write(Value20,4); Stream.Write(Count,4); WriteZeros(Stream,16); for I := 0 to Count-1 do ItemNode(I).Save(Stream); end; end;
function TTrackLists.Current: TTrackList; begin Result := SafeItem(Value1C); end;
procedure TTrackLists.Save(Stream: TStream);
var I: Integer;
begin if Stream <> nil then begin Stream.Write(Count,4); for I := 0 to Count-1 do SafeItem(I).Save(Stream); Stream.Write(Value1C,4); end; end;
function TDecals.Count: Integer; begin Result := Items.Count; end;
function TDecals.Item(Index: Integer): TDecal;
type TObjects = array[0..$0FFFFFFF] of TDecal; PObjects = ^TObjects;
begin if (Index >= 0) and (Index < Items.Count) then Result := PObjects(Items.Data)^[Index] else Result := nil; end;
procedure TDecals.Save(Stream: TStream);
var N,I: Integer;
begin
 N := 0; for I := 0 to Count-1 do if Item(I).Parent = nil then Inc(N);
 Stream.Write(N,4);
 for I := 0 to Count-1 do if Item(I).Parent = nil then Item(I).Save(Stream);
 Stream.Write(Value1C,4);
end;
procedure TCountValue.Save(Stream: TStream); begin if Stream <> nil then Stream.Write(Count,4); end;
procedure TIndexValue.Save(Stream: TStream);
var Value: Integer;
begin if Stream <> nil then begin Value := EncodeIndex(A,B); Stream.Write(Value,4); end; end;
function TBinaryItems.Count: Integer; begin Result := Items.Count; end;
function TBinaryItems.Item(Index: Integer): TBinaryItem;
begin if (Index >= 0) and (Index < Count) then begin Result := TBinaryItem(Items[Index]); Exit; end; Result := nil; end;
procedure TBinaryItems.Save(Stream: TStream);
var N,I: Integer;
begin if Stream <> nil then begin N := Count; Stream.Write(N,4); for I := 0 to Count-1 do Item(I).Save(Stream); end; end;
function TNamedItems.Count: Integer; begin Result := Items.Count; end;
function TNamedItems.Item(Index: Integer): TNamedItem; begin Result := TNamedItem(FixtureCall('TNamedItems.Item',Self,Index,0)); end;
procedure TNamedItems.Save(Stream: TStream);
var N,I: Integer;
begin if Stream <> nil then begin N := Count; Stream.Write(N,4); for N := 0 to Count-1 do if not Item(N).Transient then Item(N).Save(Stream); end; end;
function TItemCollection.Count: Integer; begin Result := Items.Count; end;
function TItemCollection.Item(Index: Integer): TCollectionItem;
begin if (Index >= 0) and (Index < Count) then begin Result := TCollectionItem(Items[Index]); Exit; end; Result := nil; end;
procedure TItemCollection.Save(Stream: TStream);
var N,I: Integer;
begin if Stream <> nil then begin Stream.Write(Flag38,1); N := Count; Stream.Write(N,4); if N > 0 then for I := 0 to N-1 do Item(I).Save(Stream); end; end;
procedure TCameraCollection.Save(Stream: TStream; Fast: Integer); begin FixtureCall('TCameraCollection.Save',Self,Integer(Stream),Fast); end;
procedure TCameraState.Save(Stream: TStream; Fast: Integer); begin if Stream <> nil then begin Stream.Write(Flag30,1); Items.Save(Stream,Fast); end; end;
procedure TReplayMetadata.Clear; begin FixtureCall('TReplayMetadata.Clear',Self,0,0); end;
procedure TReplayMetadata.Load(Stream: TStream); begin FixtureCall('TReplayMetadata.Load',Self,Integer(Stream),0); end;
function NativeProjectRoot(Owner: TObject): TProjectRootView;
begin Result := TProjectRootView(FixtureCall('NativeProjectRoot',Owner)); end;
function NativeReadString(Stream: TStream): AnsiString;
begin Boundary; Result := ''; end;
function TProjectAccess.Map: TObject;
begin Result := NativeProjectRoot(Self).Map; end;
function TScriptState.LibraryObject: TObject;
begin if Context <> nil then Result := Context.LibraryObject else Result := nil; end;
procedure TScriptState.ClearSerials;
begin
 if Serials <> nil then begin
  Serials.ClearFirst; Serials.ClearSecond; Serials.ClearThird; Serials.ClearFourth;
 end;
end;
procedure TSerialCache.ClearFirst; begin FixtureCall('TSerialCache.ClearFirst',Self); end;
procedure TSerialCache.ClearSecond; begin FixtureCall('TSerialCache.ClearSecond',Self); end;
procedure TSerialCache.ClearThird; begin FixtureCall('TSerialCache.ClearThird',Self); end;
procedure TSerialCache.ClearFourth; begin FixtureCall('TSerialCache.ClearFourth',Self); end;
procedure TGUIState.BeforeLoad; begin FixtureCall('TGUIState.BeforeLoad',Self); end;
procedure TGUIState.AfterLoad; begin FixtureCall('TGUIState.AfterLoad',Self); end;
procedure TGUIState.SetName(const Value: AnsiString); begin FixtureCall('TGUIState.SetName',Self,Integer(Value)); end;
procedure TGUIState.Load(Stream: TStream);
var Value: AnsiString;
begin
 if Stream <> nil then begin
  BeforeLoad;
  Value := NativeReadString(Stream);
  SetName(Value);
  Stream.Seek(Int64(8),soCurrent);
  AfterLoad;
 end;
end;
procedure TReplayState.Reset;
begin
  Flag130 := False;
  Packages.Clear;
  Pending.Clear;
  Writer.ResetPacket(1200);
  Metadata.Clear;
  Cursor := 0;
  Time108 := 0;
  Version := DefaultVersion;
  MinValue := DefaultMin;
  MaxValue := DefaultMax;
end;
procedure TReplayState.Clear; begin Reset; Finish; end;
procedure TReplayState.Load(Stream: TStream);
var Tag: Cardinal; Count, I: Integer; P: TPacketWriter;
begin
  Packages.Clear;
  Writer.ResetPacket(1200);
  Metadata.Load(Stream);
  Stream.Read(Time108,8);
  Stream.Read(Version,4);
  Stream.Read(MinValue,4);
  Stream.Read(MaxValue,4);
  if MinValue >= MaxValue then begin MinValue := DefaultMin; MaxValue := DefaultMax; end;
  if Project.RecordKind = 2 then begin Time110 := Time108; Time108 := 0; end;
  Stream.Seek(Int64(96),soCurrent);
  Stream.Read(Count,4);
  for I := 0 to Count-1 do begin
    P := AcquirePacket;
    Stream.Read(Tag,4);
    P.PacketTag := Tag;
    P.LoadFromStream(Stream);
    Packages.Add(P);
  end;
end;
function TReplayState.Append(Packet: TPacketWire): Boolean;
begin
  if Packet.DataSize > 0 then begin
    Result := True;
    TReplayPacketTag(Packet).TimeTag := Time108;
    Packages.Add(Packet);
  end else Result := False;
end;
function AcquirePacket: TPacketWriter;
begin if PacketPool.Count = 0 then Result := TPacketWriter.Create else Result := TPacketWriter(PacketPool.Pop); end;
procedure ReleasePacket(Packet: TPacketWriter);
begin if Packet <> nil then begin if PacketPool.Count < 32 then PacketPool.Add(Packet) else Packet.Free; end; end;

end.
