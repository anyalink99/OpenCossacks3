unit XLODActorLibrary;
{$I oc3.inc}

{ The LOD actor library of the native unit XLODActorLibrary (RTTI/IDR unit name): TXDummyCollection (VMT 0x567584,
  the invisible scene parent of the library actors), TXLODActorLibItem (VMT 0x5676C8, InstanceSize 0x20) and
  TXLODActorLibrary (VMT 0x567958, InstanceSize 0x30). Ported from this repository's decomp/ recovery and the
  disassembly of decomp/game-g/cossacks.exe. Property names are the published RTTI names of the game image; the
  names of unpublished fields are descriptive. }

interface

uses
  Classes, SysUtils, OSWMisc, OSWScene, OSWTexture, OSWPersistentClasses, OSWApplicationFileIO, OSWSerializer,
  XMaterialLibraryInterface, XMeshObjectsLibrary, XLODActor;

type
  { Scene object that holds the library actors: it neither progresses nor renders (all four overrides are empty). }
  TXDummyCollection = class(TOSWBaseSceneObject)
  public
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override;                     { slot 12, 0x567A6C }
    procedure Sub_004C9A0C(var rci: TRenderContextInfo); override;                            { slot 36, 0x567A70 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { 38, 0x567A5C }
    procedure Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo); override; { 39, 0x567A64 }
  end;

  TXLODActorLibItemState = (lisLoaded, lisRequested);
  TXLODActorLibItemStates = set of TXLODActorLibItemState;

  TXLODActorLibItem = class(TCollectionItem)
  public { t5c: read by XProject }
    FLODActor: TXLODActor;                                        { 0C }
    FLODActorFileName: String;                                    { 10 }
    FState: TXLODActorLibItemStates;                              { 14 }
    FHoldRequested: Boolean;                                      { 15 }
    FMaterialLibraryInterfaceName: String;                        { 18 }
    FMaterialLibraryInterfaceItem: TXMaterialLibraryInterfaceItem; { 1C }
    procedure SetLODActor(Value: TXLODActor);
    procedure SetLODActorLoaded(Value: Boolean);
    function GetLODActorLoaded: Boolean;
    function GetLODActorRequested: Boolean;
    procedure SetLODActorFileName(const Value: String);
    function GetDummyCollection: TXDummyCollection;
    function GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection;
    procedure SetMaterialLibraryInterfaceName(const Value: String);
    function GetMaterialLibraryInterface: TXMaterialLibraryInterface;
    function GetLibActorName: String;
    procedure SetLibActorName(const Value: String);
  public
    constructor Create(Collection: TCollection); override;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00567DB0: Boolean;          { load the LOD actor file }
    procedure Sub_00567E0C;                  { unload }
    procedure Sub_00567E24;                  { request (unless held) }
  published
    property LODActor: TXLODActor read FLODActor write SetLODActor;
    property LibActorName: String read GetLibActorName write SetLibActorName;
    property LODActorFileName: String read FLODActorFileName write SetLODActorFileName;
    property LODActorLoaded: Boolean read GetLODActorLoaded write SetLODActorLoaded;
    property LODActorRequested: Boolean read GetLODActorRequested;
    property MaterialLibraryInterfaceName: String read FMaterialLibraryInterfaceName
      write SetMaterialLibraryInterfaceName;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection
      read GetMaterialLibraryInterfaceCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read GetMaterialLibraryInterface;
    property DummyCollection: TXDummyCollection read GetDummyCollection;
    property HoldRequested: Boolean read FHoldRequested;
  end;

  TXLODActorLibrary = class(TCollection)
  private
    FDummyCollection: TXDummyCollection;                                      { 18 }
    FMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection; { 1C }
    FMeshObjectsLibrary: TXMeshObjectsLibrary;                                { 20 }
    FNames: TStringList;                                                      { 24 lib actor name -> index }
    FNamesChanged: Boolean;                                                   { 28 }
    FLevelNames: TStringList;                                                 { 2C LOD level name parts }
    procedure SetDummyCollection(Value: TXDummyCollection);
    procedure SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection);
  public
    constructor Create; reintroduce;
    destructor Destroy; override;
    procedure Assign(Source: TPersistent); override;
    function Sub_00567E34(Index: Integer): TXLODActorLibItem;                 { item or nil }
    function Sub_00567E5C(const Name: String): TXLODActorLibItem;             { item by lib actor name }
    function Sub_00568054: TXLODActorLibItem;                                 { add }
    function Sub_00568070(const Name: String): Integer;                       { index by lib actor name }
    procedure Sub_005680B0(const FileName: String);                           { load items from file }
    procedure Sub_00568110(Stream: TStream);                                  { load items from stream }
    procedure Sub_005682C0;                                                   { unload all }
    procedure Sub_005682EC;
    procedure Sub_0056831C;                                                   { rebuild the name index }
    procedure Sub_005683A8(const FileName: String);                           { load level names from file }
    procedure Sub_00568408(Stream: TStream);                                  { load level names from stream }
    procedure Sub_005684E4;                                                   { link the LOD levels }
    function Sub_005685D0(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem;
  published
    property DummyCollection: TXDummyCollection read FDummyCollection write SetDummyCollection;
    property MaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection
      read FMaterialLibraryInterfaceCollection write SetMaterialLibraryInterfaceCollection;
    property MeshObjectsLibrary: TXMeshObjectsLibrary read FMeshObjectsLibrary;
  end;

implementation

uses
  D7StrFloat;

{ TXDummyCollection }

procedure TXDummyCollection.Sub_00890850(const ProgressTime: TProgressTimes);
begin
end;

procedure TXDummyCollection.Sub_004C9A0C(var rci: TRenderContextInfo);
begin
end;

procedure TXDummyCollection.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
end;

procedure TXDummyCollection.Sub_004CBFB4(FirstChildIndex, LastChildIndex: Integer; var rci: TRenderContextInfo);
begin
end;

{ TXLODActorLibItem }

{ 0x567A74 }
procedure TXLODActorLibItem.SetLODActor(Value: TXLODActor);
begin
  FLODActor.Assign(Value);
end;

{ 0x567A88 }
procedure TXLODActorLibItem.SetLODActorLoaded(Value: Boolean);
begin
  if lisLoaded in FState then
  begin
    if not Value then
      Sub_00567E0C
    else
      Include(FState, lisRequested);
  end
  else if Value then
    Sub_00567DB0;
end;

{ 0x567AB4 }
function TXLODActorLibItem.GetLODActorLoaded: Boolean;
begin
  Result := lisLoaded in FState;
end;

{ 0x567ABC }
function TXLODActorLibItem.GetLODActorRequested: Boolean;
begin
  Result := lisRequested in FState;
end;

{ 0x567AC4 }
procedure TXLODActorLibItem.SetLODActorFileName(const Value: String);
begin
  if SameText(FLODActorFileName, Value) then
    Exit;
  FLODActorFileName := Value;
  if GetLODActorLoaded then
    Sub_00567DB0;
end;

{ 0x567AF8 }
function TXLODActorLibItem.GetDummyCollection: TXDummyCollection;
begin
  Result := TXLODActorLibrary(Collection).FDummyCollection;
end;

{ 0x567B00 }
function TXLODActorLibItem.GetMaterialLibraryInterfaceCollection: TXMaterialLibraryInterfaceCollection;
begin
  Result := TXLODActorLibrary(Collection).FMaterialLibraryInterfaceCollection;
end;

{ 0x567B08 }
procedure TXLODActorLibItem.SetMaterialLibraryInterfaceName(const Value: String);
begin
  FMaterialLibraryInterfaceItem := nil;
  FMaterialLibraryInterfaceName := Value;
  if GetMaterialLibraryInterfaceCollection <> nil then
  begin
    FMaterialLibraryInterfaceItem :=
      GetMaterialLibraryInterfaceCollection.Sub_008714F4(FMaterialLibraryInterfaceName);
    if FMaterialLibraryInterfaceItem <> nil then
      FLODActor.Material.MaterialLibrary :=
        FMaterialLibraryInterfaceItem.MaterialLibraryInterface.MaterialLibrary
    else
      FLODActor.Material.MaterialLibrary := nil;
  end
  else
    FLODActor.Material.MaterialLibrary := nil;
end;

{ 0x567B7C }
function TXLODActorLibItem.GetMaterialLibraryInterface: TXMaterialLibraryInterface;
begin
  if FMaterialLibraryInterfaceItem <> nil then
    Result := FMaterialLibraryInterfaceItem.MaterialLibraryInterface
  else
    Result := nil;
end;

{ 0x567B8C }
function TXLODActorLibItem.GetLibActorName: String;
begin
  Result := FLODActor.LibActorName;
end;

{ 0x567BA8 }
procedure TXLODActorLibItem.SetLibActorName(const Value: String);
begin
  FLODActor.LibActorName := Value;
end;

{ 0x567BC0 }
constructor TXLODActorLibItem.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FHoldRequested := False;
  FLODActorFileName := '';
  FState := [];
  FLODActor := TXLODActor.Create(nil);
  FLODActor.FLibItem := Self;
  FLODActor.Material.MaterialLibrary := nil;
  FLODActor.MeshObjectsLibrary := TXLODActorLibrary(Collection).FMeshObjectsLibrary;
  SetLibActorName(Format('LibActor%d', [Collection.Count]));
  FMaterialLibraryInterfaceName := '';
  FMaterialLibraryInterfaceItem := nil;
  if GetDummyCollection <> nil then
    GetDummyCollection.Sub_004C9E8C(FLODActor);
end;

{ 0x567CE8 }
destructor TXLODActorLibItem.Destroy;
begin
  FLODActor.Destroy;
  FLODActor := nil;
  inherited Destroy;
end;

{ 0x567D1C: copies only from another library item (no inherited call otherwise, as in the game) }
procedure TXLODActorLibItem.Assign(Source: TPersistent);
var
  Src: TXLODActorLibItem;
begin
  if Source is TXLODActorLibItem then
  begin
    Src := TXLODActorLibItem(Source);
    SetLibActorName(Src.GetLibActorName);
    FLODActorFileName := Src.FLODActorFileName;
    FMaterialLibraryInterfaceName := Src.FMaterialLibraryInterfaceName;
    FMaterialLibraryInterfaceItem := Src.FMaterialLibraryInterfaceItem;
    FLODActor.Assign(Src.FLODActor);
    FState := Src.FState;
  end;
end;

{ 0x567DB0 }
function TXLODActorLibItem.Sub_00567DB0: Boolean;
begin
  if OSWApplicationFileIO.Sub_004C3618(FLODActorFileName) then
  begin
    if (FMaterialLibraryInterfaceItem <> nil)
      and not FMaterialLibraryInterfaceItem.MaterialLibraryInterfaceLoaded then
      FMaterialLibraryInterfaceItem.MaterialLibraryInterfaceLoaded := True;
    FLODActor.Sub_00509408(FLODActorFileName);
    FState := [lisLoaded, lisRequested];
    Result := True;
  end
  else
  begin
    FState := [lisRequested];
    Result := False;
  end;
end;

{ 0x567E0C }
procedure TXLODActorLibItem.Sub_00567E0C;
begin
  FState := [];
  FLODActor.Sub_00565624;
end;

{ 0x567E24 }
procedure TXLODActorLibItem.Sub_00567E24;
begin
  if not FHoldRequested then
    Include(FState, lisRequested);
end;

{ TXLODActorLibrary }

{ 0x567E34. Out of range the game returns an uninitialised register; the port answers nil. }
function TXLODActorLibrary.Sub_00567E34(Index: Integer): TXLODActorLibItem;
begin
  Result := nil;
  if (Index >= 0) and (Index < Count) then
    Result := TXLODActorLibItem(Items[Index]);
end;

{ 0x567E5C }
function TXLODActorLibrary.Sub_00567E5C(const Name: String): TXLODActorLibItem;
var
  I: Integer;
begin
  I := Sub_00568070(Name);
  if I >= 0 then
    Result := Sub_00567E34(I)
  else
    Result := nil;
end;

{ 0x567EBC }
procedure TXLODActorLibrary.SetDummyCollection(Value: TXDummyCollection);
var
  I: Integer;
begin
  if Value = FDummyCollection then
    Exit;
  FDummyCollection := Value;
  for I := 0 to Count - 1 do
    Sub_00567E34(I).FLODActor.Sub_004CB90C(FDummyCollection);
end;

{ 0x567EFC }
procedure TXLODActorLibrary.SetMaterialLibraryInterfaceCollection(Value: TXMaterialLibraryInterfaceCollection);
var
  I: Integer;
begin
  if Value = FMaterialLibraryInterfaceCollection then
    Exit;
  FMaterialLibraryInterfaceCollection := Value;
  for I := 0 to Count - 1 do
    Sub_00567E34(I).SetMaterialLibraryInterfaceName(Sub_00567E34(I).FMaterialLibraryInterfaceName);
end;

{ 0x567F40 }
constructor TXLODActorLibrary.Create;
begin
  inherited Create(TXLODActorLibItem);
  FDummyCollection := nil;
  FMaterialLibraryInterfaceCollection := nil;
  FMeshObjectsLibrary := TXMeshObjectsLibrary.Create;
  FNames := TStringList.Create;
  FNames.CaseSensitive := False;
  FNames.Sorted := True;
  FNames.Duplicates := dupAccept;
  FNamesChanged := True;
  FLevelNames := TStringList.Create;
end;

{ 0x567FD4 }
destructor TXLODActorLibrary.Destroy;
begin
  inherited Destroy;
  FMeshObjectsLibrary.Destroy;
  FNames.Free;
  FLevelNames.Free;
end;

{ 0x568014 }
procedure TXLODActorLibrary.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if Source is TXLODActorLibrary then
  begin
    SetDummyCollection(TXLODActorLibrary(Source).FDummyCollection);
    SetMaterialLibraryInterfaceCollection(TXLODActorLibrary(Source).FMaterialLibraryInterfaceCollection);
    FNamesChanged := True;
  end;
end;

{ 0x568054 }
function TXLODActorLibrary.Sub_00568054: TXLODActorLibItem;
begin
  Result := Add as TXLODActorLibItem;
  FNamesChanged := True;
end;

{ 0x568070 }
function TXLODActorLibrary.Sub_00568070(const Name: String): Integer;
var
  I: Integer;
begin
  if Name = '' then
  begin
    Result := -1;
    Exit;
  end;
  if FNamesChanged then
    Sub_0056831C;
  I := FNames.IndexOf(Name);
  if I < 0 then
    Result := -1
  else
    Result := Integer(PtrInt(FNames.Objects[I]));
end;

{ 0x5680B0 }
procedure TXLODActorLibrary.Sub_005680B0(const FileName: String);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_00568110(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x568110 }
procedure TXLODActorLibrary.Sub_00568110(Stream: TStream);
var
  Parser: TOSWParserEx;
  Struct: TOSWParserStruct;
  Item: TXLODActorLibItem;
  I, N: Integer;
  S: AnsiString;
begin
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  N := Parser.Sub_0089909C;
  for I := 0 to N - 1 do
  begin
    Struct := Parser.Sub_008990A4(I);
    Item := Sub_00568054;
    if Struct.Sub_00895F6C(S, 'LODActorName') then
      Item.SetLibActorName(S);
    if Struct.Sub_00895F6C(S, 'LODActorFileName') then
      Item.SetLODActorFileName(S);
    if Struct.Sub_00895F6C(S, 'MaterialLibraryInterfaceName') then
      Item.SetMaterialLibraryInterfaceName(S);
    Item.FHoldRequested := Struct.Sub_008967B4('HoldRequested', False);
    Item.FLODActor.FLODLevel := Struct.Sub_00896A8C('AAGroup', -1);
  end;
  Parser.Free;
end;

{ 0x5682C0 }
procedure TXLODActorLibrary.Sub_005682C0;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_00567E34(I).Sub_00567E0C;
end;

{ 0x5682EC }
procedure TXLODActorLibrary.Sub_005682EC;
var
  I: Integer;
begin
  for I := 0 to Count - 1 do
    Sub_00567E34(I).FLODActor.Sub_005673D0;
end;

{ 0x56831C }
procedure TXLODActorLibrary.Sub_0056831C;
var
  I: Integer;
begin
  FNames.BeginUpdate;
  FNames.Clear;
  for I := Count - 1 downto 0 do
    FNames.AddObject(Sub_00567E34(I).GetLibActorName, TObject(PtrInt(I)));
  FNames.EndUpdate;
  FNamesChanged := False;
end;

{ 0x5683A8 }
procedure TXLODActorLibrary.Sub_005683A8(const FileName: String);
var
  Stream: TStream;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  Stream := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_00568408(Stream);
  finally
    Stream.Free;
  end;
end;

{ 0x568408 }
procedure TXLODActorLibrary.Sub_00568408(Stream: TStream);
var
  Parser: TOSWParserEx;
  Root: TOSWParserStruct;
  I, J, K, N, C: Integer;
begin
  FLevelNames.Clear;
  if Stream = nil then
    Exit;
  Parser := TOSWParserEx.Create;
  Parser.Sub_0089917C(Stream);
  if Parser.Sub_0089909C > 0 then
  begin
    Root := Parser.Sub_008990A4(0);
    N := Root.Sub_008959B0;
    for I := 0 to N - 1 do
    begin
      J := D7StrToIntDef(Root.Sub_00895D5C(I).FName, -1);
      if J >= 0 then
      begin
        C := FLevelNames.Count;
        for K := C to J do
          FLevelNames.Add('');
        FLevelNames[J] := Root.Sub_00895D5C(I).FValue;
      end;
    end;
  end;
  Parser.Free;
end;

{ 0x5684E4 }
procedure TXLODActorLibrary.Sub_005684E4;
var
  I, J, N: Integer;
  E, T: TXLODActorLibItem;
begin
  N := Count;
  for I := 0 to N - 1 do
  begin
    E := Sub_00567E34(I);
    E.FLODActor.FLODLinks.Sub_0089E0F0(FLevelNames.Count);
    J := E.FLODActor.FLODLevel;
    if (J < 0) or (J >= FLevelNames.Count) then
    begin
      for J := 0 to FLevelNames.Count - 1 do
        E.FLODActor.FLODLinks.Sub_0089E030(J, nil);
    end
    else
      for J := 0 to FLevelNames.Count - 1 do
      begin
        T := Sub_005685D0(E, J);
        if T <> nil then
          E.FLODActor.FLODLinks.Sub_0089E030(J, T.FLODActor)
        else
          E.FLODActor.FLODLinks.Sub_0089E030(J, nil);
      end;
  end;
end;

{ 0x5685D0: the item of the same actor at another LOD level (its name with the level part replaced) }
function TXLODActorLibrary.Sub_005685D0(Item: TXLODActorLibItem; Level: Integer): TXLODActorLibItem;
var
  NewPart, OldPart: String;
begin
  if (Item.FLODActor.FLODLevel < 0) or (Item.FLODActor.FLODLevel >= FLevelNames.Count) then
    Result := nil
  else if (Level < 0) or (FLevelNames.Count <= Level) then
    Result := nil
  else
  begin
    NewPart := FLevelNames[Level];
    OldPart := FLevelNames[Item.FLODActor.FLODLevel];
    Result := Sub_00567E5C(StringReplace(Item.GetLibActorName, OldPart, NewPart, [rfReplaceAll, rfIgnoreCase]));
  end;
end;

initialization
  { 0x5686DC: unit init counter only }

finalization
  { 0x5686AC: nothing }

end.
