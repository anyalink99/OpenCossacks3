unit C3MapState;
interface
uses Classes, SysUtils, C3SeasonState, C3SaveReaders;
type
 TStateMap = class;
 TCellView = class
  Gap004:array[0..23]of Byte;
  Tag:Integer;
 end;
 TCellRow=array[0..$3FFFFFF]of TCellView;
 PCellRow=^TCellRow;
 TCellRows=array[0..$3FFFFFF]of PCellRow;
 PCellRows=^TCellRows;
 TGridView = class
  Width,Height:Integer;
  Rows:PCellRows;
  Gap010:array[0..63]of Byte;
  Active:Boolean;
  Gap051:array[0..10]of Byte;
  Tracks:TTrackLists;
  procedure Reconnect(Map:TStateMap);
 end;
 TStateFlags = class
  Gap004:array[0..$14B]of Byte;
  LegacyFlag:Boolean;
 end;
 TTerrainState = class
  Gap004:array[0..$C7]of Byte;
  Flags:TStateFlags;
  Base:Pointer;
  procedure Reset;
  procedure Load(Stream:TStream;Legacy:Boolean);
  procedure Save(Stream:TStream);
  procedure SetBase(Value:Pointer);
  procedure Rebuild;
 end;
 TCameraExtra = class
  procedure Load(Stream:TStream);
  procedure Save(Stream:TStream);
 end;
 TCameraOwner = class
  Gap004:array[0..$117]of Byte;
  Extra:TCameraExtra;
  procedure Load(Stream:TStream;Merge:Boolean);
  procedure Save(Stream:TStream);
 end;
 TModuleState = class
  procedure Load(Stream:TStream);
  procedure Save(Stream:TStream);
 end;
 TScriptValues = class
  procedure Load(Stream:TStream;Owner:TObject);
  procedure Save(Stream:TStream;Owner:TObject);
 end;
 TStateMachine = class
  Gap004:array[0..11]of Byte;
  Owner:TStateMap;
  Gap014:Integer;
  Values:TScriptValues;
  procedure Clear;
  procedure Load(Stream:TStream);
  procedure Save(Stream:TStream);
  function FindState(const Name:AnsiString):Integer;
  procedure SelectState(const Name:AnsiString);
  procedure Activate;
 end;
 TMapParser = class
  procedure Load(Stream:TStream);
  procedure Save(Stream:TStream);
  procedure Clear;
 end;
 TUpdateView=class
  Gap004:array[0..43]of Byte;
  Depth:Integer;
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure Changed(Sender:TObject);virtual;abstract;
  procedure BeginUpdate;
  procedure EndUpdate;
 end;
 TIndexList=class
  function Count:Integer;
 end;
 TSelectedIndex=class
  Gap004:array[0..51]of Byte;
  Items:TIndexList;
  Gap03C:Integer;
  Selected:Integer;
  procedure SetIndex(Value:Integer);
 end;
 TIndexOwner=class
  Gap004:array[0..$A3]of Byte;
  Index:TSelectedIndex;
 end;
 TServices=class
  Gap004:array[0..$57]of Byte;
  Updates:TUpdateView;
  Gap060:array[0..$57]of Byte;
  Indices:TIndexOwner;
 end;
 TResetView=class
  procedure V00;virtual;abstract;procedure V04;virtual;abstract;
  procedure V08;virtual;abstract;procedure V0C;virtual;abstract;
  procedure V10;virtual;abstract;procedure V14;virtual;abstract;
  procedure V18;virtual;abstract;procedure V1C;virtual;abstract;
  procedure V20;virtual;abstract;procedure V24;virtual;abstract;
  procedure V28;virtual;abstract;procedure V2C;virtual;abstract;
  procedure V30;virtual;abstract;procedure V34;virtual;abstract;
  procedure V38;virtual;abstract;procedure V3C;virtual;abstract;
  procedure V40;virtual;abstract;procedure V44;virtual;abstract;
  procedure V48;virtual;abstract;procedure V4C;virtual;abstract;
  procedure V50;virtual;abstract;procedure V54;virtual;abstract;
  procedure V58;virtual;abstract;procedure V5C;virtual;abstract;
  procedure V60;virtual;abstract;procedure V64;virtual;abstract;
  procedure V68;virtual;abstract;procedure V6C;virtual;abstract;
  procedure V70;virtual;abstract;procedure V74;virtual;abstract;
  procedure Reset;virtual;abstract;
 end;
 TGUIStateView=class
  Gap004:array[0..$36F]of Byte;
  Name:AnsiString;
  procedure BeforeSave;
  procedure AfterSave;
  procedure Save(Stream:TStream);
  procedure Load(Stream:TStream);
 end;
 TStateMap=class
  Grid:TGridView;
  Width,Height:Integer;
  Owner:TObject;
  Option:Boolean;
  Pad015:array[0..2]of Byte;
  Season:TSeasonSet;
  Scale:Single;
  Decals:TDecals;
  Water:TWaterFields;
  Index:TIndexValue;
  Gap02C:Integer;
  Counts:TCountValue;
  Triggers:TBinaryItems;
  Camera:TCameraState;
  CameraTracks:TItemCollection;
  Ambient:TNamedItems;
  ScriptName,SaveState,LoadState,StateData:AnsiString;
  SaveValues,ClearValues,SaveMachine:Boolean;
  Pad057:Byte;
  Machine:TStateMachine;
  Cache:TObject;
  Gap060:Integer;
  Identity:array[0..31]of Byte;
  Gap084:Integer;
  Parser:TMapParser;
  SaveParser,ClearParser:Boolean;
  Pad08E:Word;
  function Services:TServices;
  function ResetService:TResetView;
  function Terrain:TTerrainState;
  function CameraOwner:TCameraOwner;
  function ModuleState:TModuleState;
  function GUI:TGUIStateView;
  procedure Resize(AWidth,AHeight:Integer;AOption:Boolean;AScale:Single);
  procedure SetSeason(Value:TSeasonSet);
  procedure BeforeSave;
  procedure AfterLoad;
  procedure Save(Stream:TStream);
  procedure Load(Stream:TStream;Fast:Boolean);
 end;
procedure WriteZeros(Stream:TStream;Count:Integer);
procedure WriteInteger(Stream:TStream;Value:Integer);
function ReadInteger(Stream:TStream):Integer;
procedure WriteString(Stream:TStream;const Value:AnsiString);
function ReadString(Stream:TStream):AnsiString;
function ReadTag(Stream:TStream;const Value:AnsiString):Boolean;
type TIndexCountFixture=function(Items:TIndexList):Integer;
var IndexCountFixture:TIndexCountFixture;
procedure ClearCameraList(Items:TCameraCollection);
implementation
procedure Boundary;begin raise Exception.Create('Retained native map state boundary');end;
procedure ClearCameraList(Items:TCameraCollection);begin Boundary;end;
procedure TGridView.Reconnect(Map:TStateMap);begin Boundary;end;
procedure TTerrainState.Reset;begin Boundary;end;
procedure TTerrainState.Load(Stream:TStream;Legacy:Boolean);begin Boundary;end;
procedure TTerrainState.Save(Stream:TStream);begin Boundary;end;
procedure TTerrainState.SetBase(Value:Pointer);begin Boundary;end;
procedure TTerrainState.Rebuild;begin Boundary;end;
procedure TCameraExtra.Load(Stream:TStream);begin Boundary;end;
procedure TCameraExtra.Save(Stream:TStream);begin Boundary;end;
procedure TCameraOwner.Load(Stream:TStream;Merge:Boolean);begin Boundary;end;
procedure TCameraOwner.Save(Stream:TStream);begin Boundary;end;
procedure TModuleState.Load(Stream:TStream);begin Boundary;end;
procedure TModuleState.Save(Stream:TStream);begin Boundary;end;
procedure TScriptValues.Load(Stream:TStream;Owner:TObject);begin Boundary;end;
procedure TScriptValues.Save(Stream:TStream;Owner:TObject);begin Boundary;end;
procedure TStateMachine.Clear;begin Boundary;end;
procedure TStateMachine.Load(Stream:TStream);begin Boundary;end;
procedure TStateMachine.Save(Stream:TStream);begin Boundary;end;
function TStateMachine.FindState(const Name:AnsiString):Integer;begin Boundary;Result:=0;end;
procedure TStateMachine.SelectState(const Name:AnsiString);begin Boundary;end;
procedure TStateMachine.Activate;begin Boundary;end;
procedure TMapParser.Load(Stream:TStream);begin Boundary;end;
procedure TMapParser.Save(Stream:TStream);begin Boundary;end;
procedure TMapParser.Clear;begin Boundary;end;
procedure TUpdateView.BeginUpdate;begin Boundary;end;
function TIndexList.Count:Integer;begin if Assigned(IndexCountFixture)then Result:=IndexCountFixture(Self)else begin Boundary;Result:=0;end;end;
procedure TGUIStateView.BeforeSave;begin Boundary;end;
procedure TGUIStateView.AfterSave;begin Boundary;end;
procedure TGUIStateView.Load(Stream:TStream);begin Boundary;end;
function TStateMap.Services:TServices;begin Boundary;Result:=nil;end;
function TStateMap.ResetService:TResetView;begin Boundary;Result:=nil;end;
function TStateMap.Terrain:TTerrainState;begin Boundary;Result:=nil;end;
function TStateMap.CameraOwner:TCameraOwner;begin Boundary;Result:=nil;end;
function TStateMap.ModuleState:TModuleState;begin Boundary;Result:=nil;end;
function TStateMap.GUI:TGUIStateView;begin Boundary;Result:=nil;end;
procedure TStateMap.Resize(AWidth,AHeight:Integer;AOption:Boolean;AScale:Single);begin Boundary;end;
procedure TStateMap.SetSeason(Value:TSeasonSet);begin Boundary;end;
procedure WriteString(Stream:TStream;const Value:AnsiString);begin Boundary;end;
function ReadString(Stream:TStream):AnsiString;begin Boundary;Result:='';end;
function ReadTag(Stream:TStream;const Value:AnsiString):Boolean;begin Boundary;Result:=False;end;
function ReadInteger(Stream:TStream):Integer;begin Boundary;Result:=0;end;
procedure WriteZeros(Stream:TStream;Count:Integer);
var Zero,I:Integer;
begin
 Zero:=0;
 for I:=Count div 4 downto 1 do Stream.Write(Zero,4);
 I:=Count mod 4;
 if I>0 then Stream.Write(Zero,I);
end;
procedure WriteInteger(Stream:TStream;Value:Integer);
begin if Stream<>nil then Stream.Write(Value,4);end;
procedure TUpdateView.EndUpdate;
begin Dec(Depth);if Depth=0 then Changed(Self);end;
procedure TSelectedIndex.SetIndex(Value:Integer);
begin if (Value>=0)and(Value<Items.Count)then Selected:=Value else Selected:=-1;end;
procedure TGUIStateView.Save(Stream:TStream);
begin
 if Stream<>nil then begin
  BeforeSave;WriteString(Stream,Name);WriteZeros(Stream,8);AfterSave;
 end;
end;
procedure TStateMap.BeforeSave;
begin
 if (SaveState<>'')and(Machine<>nil)then
  if Machine.FindState(SaveState)<>-1 then begin
   Machine.SelectState(SaveState);Machine.Activate;
  end;
end;
procedure TStateMap.AfterLoad;
begin
 if (LoadState<>'')and(Machine<>nil)then
  if Machine.FindState(LoadState)<>-1 then begin
   Machine.SelectState(LoadState);Machine.Activate;
  end;
end;
procedure TStateMap.Save(Stream:TStream);
var Y,X,Tag,Version:Integer;
begin
 if Stream<>nil then begin
  BeforeSave;WriteString(Stream,'TerrainMapBegin');
  Stream.Write(Width,4);Stream.Write(Height,4);Stream.Write(Option,1);Stream.Write(Scale,4);
  for Y:=0 to Grid.Height-1 do
   for X:=0 to Grid.Width-1 do begin
    Tag:=Grid.Rows^[Y]^[X].Tag;Stream.Write(Tag,4);
   end;
  Version:=7;WriteInteger(Stream,Version);Grid.Tracks.Save(Stream);WriteZeros(Stream,4);Terrain.Save(Stream);
  WriteString(Stream,'MergeCameraBegin');CameraOwner.Save(Stream);CameraOwner.Extra.Save(Stream);
  WriteString(Stream,'MergeCameraEnd');Season.WriteToStream(Stream);Decals.Save(Stream);Index.Save(Stream);
  WriteString(Stream,'MergeModulesBegin');Stream.Write(SaveParser,1);Stream.Write(ClearParser,1);
  if SaveParser then Parser.Save(Stream);
  Triggers.Save(Stream);Camera.Save(Stream,Version);CameraTracks.Save(Stream);ModuleState.Save(Stream);Ambient.Save(Stream);
  Stream.Write(SaveMachine,1);Stream.Write(SaveValues,1);Stream.Write(ClearValues,1);
  if SaveMachine then begin
   WriteString(Stream,ScriptName);WriteString(Stream,SaveState);WriteString(Stream,LoadState);WriteString(Stream,StateData);
   if Machine<>nil then Machine.Save(Stream);
  end else if SaveValues and(Machine<>nil)then Machine.Values.Save(Stream,nil);
  GUI.Save(Stream);WriteString(Stream,'MergeModulesEnd');
  Y:=Services.Indices.Index.Selected+1;Stream.Write(Y,4);Counts.Save(Stream);
  Y:=Counts.Count;WriteInteger(Stream,Y);Version:=1;WriteInteger(Stream,Version);Water.Save(Stream);WriteString(Stream,'TerrainMapEnd');
 end;
end;
procedure TStateMap.Load(Stream:TStream;Fast:Boolean);
var AOption:Boolean;AWidth,AHeight,AScale,Y,X,Tag:Integer;
 Temp:TSeasonSet;Version:Integer;Legacy:Boolean;
begin
 Temp:=TSeasonSet.Create;Temp.BindOwner(Season.Owner);
 if Stream<>nil then begin
  if ReadTag(Stream,'TerrainMapBegin')then begin
  if Services<>nil then if Services.Updates<>nil then Services.Updates.BeginUpdate;
  ClearCameraList(Camera.Items);
  if not Fast then begin Water.Clear;ResetService.Reset;Decals.Clear;Terrain.Reset;end;
  Stream.Read(AWidth,4);Stream.Read(AHeight,4);Stream.Read(AOption,1);Stream.Read(AScale,4);
  if not Fast then Resize(AWidth,AHeight,AOption,Scale);
  for Y:=0 to Grid.Height-1 do
   for X:=0 to Grid.Width-1 do begin Stream.Read(Tag,4);Grid.Rows^[Y]^[X].Tag:=Tag;end;
  Grid.Active:=True;Version:=ReadInteger(Stream);Legacy:=True;
  if Version=0 then Stream.Seek(Int64(8),soCurrent)
  else if Version=1 then begin Grid.Tracks.SafeItem(0).Load(Stream);Stream.Seek(Int64(8),soCurrent);end
  else if Version=2 then Grid.Tracks.Load(Stream)
  else if Version>=3 then begin
   Grid.Tracks.Load(Stream);Stream.Seek(Int64(4),soCurrent);
   if Version=4 then Legacy:=Terrain.Flags.LegacyFlag=False
   else if Version>4 then Legacy:=False;
  end;
  if not Fast then Terrain.Load(Stream,Legacy);
  Grid.Reconnect(Self);
  if ReadTag(Stream,'MergeCameraBegin')then begin
   CameraOwner.Load(Stream,True);CameraOwner.Extra.Load(Stream);ReadTag(Stream,'MergeCameraEnd');
  end;
  if not Fast then begin
   Temp.ReadFromStream(Stream);Season.Catalog.Find(Temp.Name).SetActive(Temp.Active);
   SetSeason(Season.Catalog.Find(Temp.Name));Terrain.SetBase(Season.Selected);
   Season.Owner.Objects.Clear;Terrain.Rebuild;Decals.Load(Stream);Index.Load(Stream);
  end;
  if ReadTag(Stream,'MergeModulesBegin')then begin
   if Version>=3 then begin
    Stream.Read(SaveParser,1);Stream.Read(ClearParser,1);
    if SaveParser then Parser.Load(Stream)else if ClearParser then Parser.Clear;
   end else Parser.Load(Stream);
   Triggers.Load(Stream);Camera.Load(Stream,Version);CameraTracks.Load(Stream);ModuleState.Load(Stream);Ambient.Load(Stream);
   if Version>=3 then begin
    Stream.Read(SaveMachine,1);Stream.Read(SaveValues,1);Stream.Read(ClearValues,1);
    if SaveMachine then begin
     ScriptName:=ReadString(Stream);SaveState:=ReadString(Stream);LoadState:=ReadString(Stream);
     if Version>=4 then StateData:=ReadString(Stream);
     if Machine<>nil then Machine.Load(Stream);
    end else if SaveValues and(Machine<>nil)then Machine.Values.Load(Stream,nil)
    else if ClearValues then begin
     ScriptName:='';SaveState:='';LoadState:='';StateData:='';
     if Machine<>nil then begin Machine.Clear;Machine.Owner:=Self;end;
    end;
   end else begin ScriptName:=ReadString(Stream);if Machine<>nil then Machine.Load(Stream);end;
   AfterLoad;GUI.Load(Stream);ReadTag(Stream,'MergeModulesEnd');
  end;
  if Services<>nil then if Services.Updates<>nil then Services.Updates.EndUpdate;
  end else begin Temp.Free;Exit;end;
  Stream.Read(Y,4);Services.Indices.Index.SetIndex(Y-1);Counts.Load(Stream);
  Y:=ReadInteger(Stream);Version:=ReadInteger(Stream);if Version>=1 then Water.Load(Stream);
  ReadTag(Stream,'TerrainMapEnd');
 end;
 Temp.Free;
end;
end.
