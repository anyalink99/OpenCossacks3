unit XMap;

interface
uses XPHDR, XStateMachine, XCover, XDecal, XAIRegion, OSWSerializer, XTerrain, XWorld, XSeason, XWaterField, XResource, XSound, XWater, XRenderer, XSpacePartition, XCamera, XGui, XTrigger, XCameraTrack, Classes;


type
  TMapUniqueID = string[32];
  TXMap = class(TObject) // @size $90
  public
    constructor Create(AOwner: TObject); // @addr $7393A8
    destructor Destroy; override; // @addr $7397F4
  public
    FWorld: TXWorld; // @offset $04
    FWidth: Integer; // @offset $08
    function GetRenderTree: TXRenderTree; // @addr $739BD8
    procedure DoInitState; // @addr $73A744
    procedure DoSaveState; // @addr $73A778
    procedure DoLoadState; // @addr $73A7AC
    procedure DoLoadFullState; // @addr $73A7E0
  public
    FHeight: Integer; // @offset $0C
    FProjectOwner: TObject; // @offset $10
    CellsPerTile: Byte; // @offset $14
    FSeasonSet: TXSeasonSet; // @offset $18
    FCellSize: Single; // @offset $1C
    FDecalManager: TXDecalManager; // @offset $20
    FWaterFields: TXWaterFields; // @offset $24
    FWaterManager: TXWaterManager; // @offset $28
    FCoverManager: TXCoverManager; // @offset $2C
    FPHDRCollection: TXPHDRCollection; // @offset $30
    FTriggerManager: TXTriggerManager; // @offset $34
    FScenario: TXAIRegionManager; // @offset $38
    FCameraTracks: TXCameraTrackList; // @offset $3C
    FAmbientThreads: TXAmbientThreadCollection; // @offset $40
    FInitState: AnsiString; // @offset $44
    FSaveState: AnsiString; // @offset $48
    FLoadState: AnsiString; // @offset $4C
    FLoadFullState: AnsiString; // @offset $50
    FStackStore: Boolean; // @offset $54
    FStateMachineReset: Boolean; // @offset $55
    FStateMachineStore: Boolean; // @offset $56
    FStateMachine: TXStateMachine; // @offset $58
    FLoadProgressBarActiveIndex: Integer; // @offset $5C
    FSaveProgressBarActiveIndex: Integer; // @offset $60
    FMapId: TMapUniqueID; // @offset $64
    FParserSelectMap: TOSWParserStruct; // @offset $88
    FInfoStructStore: Boolean; // @offset $8C
    FInfoStructReset: Boolean; // @offset $8D
    procedure GenerateUniqueId; // @addr $73A814
    function GetTerrain: TXTerrain; // @addr $739BF8
    procedure SetSeasonSet(Value: TXSeasonSet); // @addr $739268
    function GetResource: TXResource; // @addr $739C20
    function GetSpacePartition: TXSpacePartition; // @addr $739BE4
    function GetCameraList: TXCameraList; // @addr $739C0C
    function GetSoundVolumes: TXSoundVolumes; // @addr $739C28
    function GetBaseControl: TXBaseControl; // @addr $739C44
    procedure SetSpacePartitionSize(Width, Height: Integer; CellsPerTile: Byte; CellSize: Single); // @addr $739A04
    procedure Prepare; // @addr $739C58
    procedure Reset; // @addr $739C74
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure ExportToBinStream(Stream: TStream); // @unbound
    procedure ImportFromBinStream(Stream: TStream); // @unbound
    procedure LoadSeasonSetTiles; // @unbound
    procedure SaveToBinStream(Stream: TStream); // @addr $739D3C
    procedure LoadFromBinStream(Stream: TStream; PreserveTerrain: Boolean); // @addr $73A0B8
    procedure SetSize(Width, Height: Integer; CellsPerTile: Byte; CellSize: Single); // @addr $73988C
    procedure NewMap(Width, Height: Integer; Surface: Byte); // @addr $739B6C
    procedure SetWidth(Width: Integer); // @addr $739370
    procedure SetHeight(Height: Integer); // @addr $73938C
    procedure SetWorldResolution(Resolution: Byte); // @addr $739054
    procedure SetSpacePartitionStep(Step: Single); // @addr $7390A0
    procedure SetAmbientSound(Value: TXAmbientThreadCollection); // @addr $739C3C
    procedure DoSeasonSetChanged; // @addr $7391F8
    procedure DoTerrainDataChange(X, Y: Single); // @addr $7390F0
  published
    property Project: TObject read FProjectOwner;
    property World: TXWorld read FWorld;
    property SeasonSet: TXSeasonSet read FSeasonSet write SetSeasonSet;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
    property WorldResolution: Byte read CellsPerTile write SetWorldResolution;
    property SpacePartitionStep: Single read FCellSize write SetSpacePartitionStep;
    property RenderTree: TXRenderTree read GetRenderTree;
    property SpacePartition: TXSpacePartition read GetSpacePartition;
    property Terrain: TXTerrain read GetTerrain;
    property WaterFields: TXWaterFields read FWaterFields;
    property CameraList: TXCameraList read GetCameraList;
    property Resource: TXResource read GetResource;
    property DecalManager: TXDecalManager read FDecalManager;
    property WaterManager: TXWaterManager read FWaterManager;
    property CoverManager: TXCoverManager read FCoverManager;
    property PHDRCollection: TXPHDRCollection read FPHDRCollection;
    property TriggerManager: TXTriggerManager read FTriggerManager;
    property AIRegionManager: TXAIRegionManager read FScenario;
    property CameraTrackList: TXCameraTrackList read FCameraTracks;
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes;
    property AmbientSound: TXAmbientThreadCollection read FAmbientThreads write SetAmbientSound;
    property StateMachine: TXStateMachine read FStateMachine;
    property InitState: AnsiString read FInitState write FInitState;
    property SaveState: AnsiString read FSaveState write FSaveState;
    property LoadState: AnsiString read FLoadState write FLoadState;
    property LoadFullState: AnsiString read FLoadFullState write FLoadFullState;
    property StateMachineStore: Boolean read FStateMachineStore write FStateMachineStore;
    property StackStore: Boolean read FStackStore write FStackStore;
    property StateMachineReset: Boolean read FStateMachineReset write FStateMachineReset;
    property BaseControl: TXBaseControl read GetBaseControl;
    property PBarActiveLoadIndex: Integer read FLoadProgressBarActiveIndex write FLoadProgressBarActiveIndex;
    property PBarActiveSaveIndex: Integer read FSaveProgressBarActiveIndex write FSaveProgressBarActiveIndex;
    property UniqueId: TMapUniqueID read FMapId write FMapId;
    property InfoStruct: TOSWParserStruct read FParserSelectMap;
    property InfoStructStore: Boolean read FInfoStructStore write FInfoStructStore;
    property InfoStructReset: Boolean read FInfoStructReset write FInfoStructReset;
  end;

implementation

uses OSWGraph, XTerrainData, SysUtils, XProject, XStateMachineLibrary, XEnvironment, XAIRegionViewer, XGameObject, XTile, XCliff, XWorldViewer, XShadowMap, XHeightField, XSoundLibrary, OSWSound, OSWCrossPlatform, XMisc, OSWApplicationFileIO;

{$IFNDEF FPC}
type
  PtrInt = Integer;
  PtrUInt = Cardinal;
{$ENDIF}

{ @routine $739054 TXMap_SetWorldResolution }
procedure TXMap.SetWorldResolution(Resolution: Byte);
begin
  CellsPerTile := Resolution;
  FWorld.SetSize(Round(Sqrt(CellsPerTile) * FHeight),
    Round(Sqrt(CellsPerTile) * FWidth));
end;
{ @end $739054 }

{ @routine $7390A0 TXMap_SetSpacePartitionStep }
procedure TXMap.SetSpacePartitionStep(Step: Single);
begin
  if Step <> FCellSize then
  begin
    FCellSize := Step;
    if GetSpacePartition <> nil then
      GetSpacePartition.SetSpacePartitionProperties(FWidth, FHeight, FCellSize, FCellSize);
  end;
end;
{ @end $7390A0 }

{ @routine $7390F0 TXMap_DoTerrainDataChange }
procedure TXMap.DoTerrainDataChange(X, Y: Single);
var
  SP: TXSpacePartition;
  Sector: TXSpaceSector;
  Obj: TObject;
  I, Cnt: Integer;
begin
  SP := GetSpacePartition;
  if (SP = nil) or (SP.GetCount = 0) then Exit;
  Sector := SP.GetSpaceSectorByPosition(X, Y);
  if Sector <> nil then
  begin
    Cnt := Sector.Count;
    for I := 0 to Cnt - 1 do
    begin
      Obj := TXSpaceChild(Sector.List^[I]).FSceneObject;
      if Obj is TXGameObject then
      begin
        if TXGameObject(Obj).GetAutoRayCast then
        begin
          TXGameObject(Obj).FHeightUpdated := False;
          TXGameObject(Obj).DoRayCast(True);
        end;
      end
      else if Obj is TXWaterProxy then
        TXWaterProxy(Obj).HeightsCached := False
      else if Obj is TXDecal then
        TXDecal(Obj).TransformationChanged;
    end;
  end;
end;
{ @end $7390F0 }

{ @routine $7391F8 TXMap_DoSeasonSetChanged }
procedure TXMap.DoSeasonSetChanged;
var
  SP: TXSpacePartition;
  Obj: TObject;
  I: Integer;
begin
  SP := GetSpacePartition;
  if SP <> nil then
    for I := 0 to SP.GetCount - 1 do
    begin
      Obj := SP.Get(I);
      if Obj is TXGameObject then
        TXGameObject(Obj).DoSeasonChanged;
    end;
  TXProject(FProjectOwner).RenderTree.FMiniMap.Changed := False;
  FDecalManager.SeasonChanged;
end;
{ @end $7391F8 }

{ @routine $739268 TXMap_SetSeasonSet }
procedure TXMap.SetSeasonSet(Value: TXSeasonSet);
begin
  if Value.GetDefaultSeason = nil then Exit;
  if (FSeasonSet <> nil) and (GetResource <> nil) then GetResource.ReloadTiles(True);
  if FSeasonSet <> nil then
    if FSeasonSet.FTerrainSetLibrary <> nil then
      if GetTerrain <> nil then
        if (Value <> FSeasonSet) or (GetTerrain.TerrainSet <> FSeasonSet.GetDefaultSeason) then
        begin
          if FSeasonSet.FTerrainSetLibrary.TileLibrary <> nil then
            FSeasonSet.FTerrainSetLibrary.TileLibrary.Unload;
          if FSeasonSet.FTerrainSetLibrary.CliffLibrary <> nil then
            FSeasonSet.FTerrainSetLibrary.CliffLibrary.Unload;
        end;
  FSeasonSet := Value;
  with FSeasonSet.GetDefaultSeason do
    if DefaultIndex >= 0 then
      ArrangeLibMatsByPriority(GetDefaultTileBlock.FMaterialLibrary, FSeasonSet.GetDefaultSeason,
      FSeasonSet.FTerrainSetLibrary.TileLibrary);
  if GetTerrain <> nil then
  begin
    GetTerrain.SetTerrainSet(FSeasonSet.GetDefaultSeason);
    GetTerrain.FHeightField.CoverSeason := Byte(FSeasonSet.DefaultIndex);
  end;
  DoSeasonSetChanged;
end;
{ @end $739268 }

{ @routine $739370 TXMap_SetWidth }
procedure TXMap.SetWidth(Width: Integer);
begin
  FWidth := Width;
  SetSize(FWidth, FHeight, CellsPerTile, FCellSize);
end;
{ @end $739370 }

{ @routine $73938C TXMap_SetHeight }
procedure TXMap.SetHeight(Height: Integer);
begin
  FHeight := Height;
  SetSize(FWidth, FHeight, CellsPerTile, FCellSize);
end;
{ @end $73938C }

{ @routine $7393A8 TXMap_Create }
constructor TXMap.Create(AOwner: TObject);
begin
  GenerateUniqueId;
  FParserSelectMap := TOSWParserStruct.Create(nil);
  FInfoStructStore := True;
  FInfoStructReset := True;
  FLoadProgressBarActiveIndex := 0;
  FSaveProgressBarActiveIndex := 0;
  FProjectOwner := AOwner;
  FWidth := 1;
  FHeight := 1;
  CellsPerTile := 4;
  FCellSize := cSpacePartitionStep;
  FWorld := TXWorld.Create(FHeight * CellsPerTile, FWidth * CellsPerTile);
  GetRenderTree.FWorldViewer.SetWorld(FWorld);
  GetRenderTree.FWorldViewer.SetMap(Self);
  FDecalManager := TXDecalManager.Create;
  FWaterManager := TXWaterManager.Create;
  WaterManager.SetMap(Self);
  FCoverManager := TXCoverManager.Create;
  TXProject(FProjectOwner).GetSpacePartition.FRenderEvent := WaterManager.DoWaterShaderUnApply;
  FWaterFields := TXWaterFields.Create;
  FWaterFields.Scene := GetSpacePartition;
  FWaterFields.WaterProvider := WaterManager;
  FPHDRCollection := TXPHDRCollection.Create;
  PHDRCollection.SetHDR(GetRenderTree.PHDR);
  PHDRCollection.SetLightShader(GetRenderTree.FShadowMap.LightShader);
  FTriggerManager := TXTriggerManager.Create(TXProject(FProjectOwner));
  FTriggerManager.SetCadencer(TXProject(FProjectOwner).FCadencer);
  FTriggerManager.SetEnabled(False);
  FTriggerManager.SetDateTimeManager(TXProject(FProjectOwner).GetDateTimeManager);
  FScenario := TXAIRegionManager.Create(TXProject(FProjectOwner));
  FScenario.SetCadencer(TXProject(FProjectOwner).FCadencer);
  FScenario.FEnabled := False;
  FScenario.FPlayers := TXProject(FProjectOwner).FPlayers;
  FScenario.SetSpacePartition(TXProject(FProjectOwner).GetSpacePartition);
  GetRenderTree.FAIRegionViewer.Regions := FScenario.FRegions;
  FCameraTracks := TXCameraTrackList.Create;
  FCameraTracks.SetCadencer(TXProject(FProjectOwner).FCadencer);
  FCameraTracks.SetEnable(False);
  FCameraTracks.SetDateTimeManager(TXProject(FProjectOwner).GetDateTimeManager);
  FCameraTracks.SetCamera(GetCameraList.FCamera);
  if GetSpacePartition <> nil then
  begin
    GetSpacePartition.ResetSpacePartition;
    GetSpacePartition.SetSpacePartitionProperties(FWidth, FHeight, FCellSize, FCellSize);
  end;
  if GetTerrain <> nil then
  begin
    GetTerrain.SetSize(FWidth, FHeight);
    GetTerrain.SetTerrainSet(nil);
    if GetResource <> nil then GetResource.Decals.HeightField := GetTerrain.FHeightField;
    GetTerrain.WaterManager := WaterManager;
    GetTerrain.FHeightField.OnTerrainChange := DoTerrainDataChange;
    GetTerrain.FHeightField.CoverManager := TXCoverManager(CoverManager);
  end;
  if GetCameraList <> nil then
  begin
    GetCameraList.FMapWidth := FWidth;
    GetCameraList.FMapHeight := FHeight;
  end;
  FSeasonSet := nil;
  FDecalManager.SetParent(GetRenderTree.FSpacePartition);
  FDecalManager.Map := Self;
  if GetResource <> nil then FDecalManager.SetDecalCollection(GetResource.Decals);
  if (GetSoundVolumes <> nil) and (GetResource <> nil) then
    GetSoundVolumes.SetSoundLibrary(GetResource.GetSoundLibraryVolumes);
  FAmbientThreads := TXAmbientThreadCollection.Create;
  if GetResource <> nil then FAmbientThreads.SetSoundLibrary(GetResource.GetSoundLibraryAmbient);
  FAmbientThreads.FProject := FProjectOwner;
  FStateMachine := TXProject(FProjectOwner).MachineLibrary.AddNew;
  StateMachine.FTagObjectByStateMachine := PtrInt(Self);
  FInitState := '';
  FSaveState := '';
  FLoadState := '';
  FLoadFullState := '';
  FStackStore := True;
  FStateMachineStore := True;
  FStateMachineReset := True;
end;
{ @end $7393A8 }

{ @routine $7397F4 TXMap_Destroy }
destructor TXMap.Destroy;
begin
  FWorld.Destroy;
  FDecalManager.Destroy;
  WaterManager.Destroy;
  FWaterFields.Destroy;
  CoverManager.Destroy;
  PHDRCollection.Destroy;
  FTriggerManager.Destroy;
  FScenario.Destroy;
  FCameraTracks.Destroy;
  FAmbientThreads.Destroy;
  FParserSelectMap.Destroy;
  inherited Destroy;
end;
{ @end $7397F4 }

{ @routine $73988C TXMap_SetSize }
procedure TXMap.SetSize(Width, Height: Integer; CellsPerTile: Byte; CellSize: Single);
begin
  FWidth := Width;
  FHeight := Height;
  Self.CellsPerTile := CellsPerTile;
  FCellSize := 2;
  FWorld.SetSize(Round(Sqrt(Self.CellsPerTile) * Height), Round(Sqrt(Self.CellsPerTile) * Width));
  if GetSpacePartition <> nil then GetSpacePartition.SetSpacePartitionProperties(FWidth, FHeight, FCellSize, FCellSize);
  if GetTerrain <> nil then GetTerrain.SetSize(FWidth, FHeight);
  if GetRenderTree <> nil then GetRenderTree.FPatternMask.SetSize(FHeight, FWidth);
  if GetCameraList <> nil then
  begin
    GetCameraList.FMapWidth := FWidth;
    GetCameraList.FMapHeight := FHeight;
  end;
  TXProject(FProjectOwner).RenderTree.FMiniMap.FMapWidth := FWidth;
  TXProject(FProjectOwner).RenderTree.FMiniMap.FMapHeight := FHeight;
  TXProject(FProjectOwner).RenderTree.FMiniMap.Changed := False;
  if TXProject(FProjectOwner).RenderTree.FFogOfWar.FVisible then
    TXProject(FProjectOwner).RenderTree.FFogOfWar.Size(FWidth, FHeight);
end;
{ @end $73988C }

{ @routine $739A04 TXMap_SetSpacePartitionSize }
procedure TXMap.SetSpacePartitionSize(Width, Height: Integer; CellsPerTile: Byte; CellSize: Single);
begin
  FWidth := Width;
  FHeight := Height;
  Self.CellsPerTile := CellsPerTile;
  GetSpacePartition.DestroySectorArray;
  FWorld.SetSize(0, 0);
  FCellSize := 2;
  FWorld.SetSize(Round(Sqrt(Self.CellsPerTile) * Height), Round(Sqrt(Self.CellsPerTile) * Width));
  if GetSpacePartition <> nil then GetSpacePartition.SetSpacePartitionProperties(FWidth, FHeight, FCellSize, FCellSize);
  if GetCameraList <> nil then
  begin
    GetCameraList.FMapWidth := FWidth;
    GetCameraList.FMapHeight := FHeight;
  end;
  TXProject(FProjectOwner).RenderTree.FPatternMask.SetSize(Height, Width);
  TXProject(FProjectOwner).RenderTree.FMiniMap.FMapWidth := FWidth;
  TXProject(FProjectOwner).RenderTree.FMiniMap.FMapHeight := FHeight;
  TXProject(FProjectOwner).RenderTree.FMiniMap.Changed := False;
  if TXProject(FProjectOwner).RenderTree.FFogOfWar.FVisible then
    TXProject(FProjectOwner).RenderTree.FFogOfWar.Size(FWidth, FHeight);
end;
{ @end $739A04 }

{ @routine $739B6C TXMap_NewMap }
procedure TXMap.NewMap(Width, Height: Integer; Surface: Byte);
begin
  GenerateUniqueId;
  Reset;
  SetSize(Width, Height, CellsPerTile, FCellSize);
  if (FSeasonSet <> nil) and (GetTerrain <> nil) then
  begin
    GetTerrain.Reset(Surface);
    GetTerrain.SetTerrainSet(FSeasonSet.GetDefaultSeason);
  end;
end;
{ @end $739B6C }

{ @routine $739BD8 TXMap_GetRenderTree }
function TXMap.GetRenderTree: TXRenderTree;
begin
  Result := TXProject(FProjectOwner).RenderTree;
end;
{ @end $739BD8 }

{ @routine $739BE4 TXMap_GetSpacePartition }
function TXMap.GetSpacePartition: TXSpacePartition;
begin
  Result := GetRenderTree.FSpacePartition;
end;
{ @end $739BE4 }

{ @routine $739BF8 TXMap_GetTerrain }
function TXMap.GetTerrain: TXTerrain;
begin
  Result := GetRenderTree.FTerrain;
end;
{ @end $739BF8 }

{ @routine $739C0C TXMap_GetCameraList }
function TXMap.GetCameraList: TXCameraList;
begin
  Result := GetRenderTree.FCameras;
end;
{ @end $739C0C }

{ @routine $739C20 TXMap_GetResource }
function TXMap.GetResource: TXResource;
begin
  Result := TXProject(FProjectOwner).Resources;
end;
{ @end $739C20 }

{ @routine $739C28 TXMap_GetSoundVolumes }
function TXMap.GetSoundVolumes: TXSoundVolumes;
begin
  Result := GetRenderTree.FSoundVolumes;
end;
{ @end $739C28 }

{ @routine $739C3C TXMap_SetAmbientSound }
procedure TXMap.SetAmbientSound(Value: TXAmbientThreadCollection);
begin
  FAmbientThreads.Assign(Value);
end;
{ @end $739C3C }

{ @routine $739C44 TXMap_GetBaseControl }
function TXMap.GetBaseControl: TXBaseControl;
begin
  Result := GetRenderTree.FGui;
end;
{ @end $739C44 }

{ @routine $739C58 TXMap_Prepare }
procedure TXMap.Prepare;
begin
  SetSize(1, 1, 4, cSpacePartitionStep);
end;
{ @end $739C58 }

{ @routine $739C74 TXMap_Reset }
procedure TXMap.Reset;
begin
  if GetRenderTree <> nil then
  begin
    FWaterFields.Reset;
    FDecalManager.Clear;
    WaterManager.Reset;
    GetRenderTree.ResetRenderTree;
  end;
  FTriggerManager.Clear;
  FTriggerManager.SetEnabled(False);
  FScenario.FRegions.Clear;
  FScenario.FEnabled := False;
  FCameraTracks.Clear;
  FCameraTracks.SetEnable(False);
  FAmbientThreads.Clear;
  if FStateMachineReset then
  begin
    FInitState := '';
    FSaveState := '';
    FLoadState := '';
    FLoadFullState := '';
    if StateMachine <> nil then
    begin
      StateMachine.Clear;
      StateMachine.FTagObjectByStateMachine := PtrInt(Self);
    end;
  end;
  if FInfoStructReset then
    FParserSelectMap.Clear;
  Prepare;
end;
{ @end $739C74 }

procedure TXMap.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $739D3C TXMap_SaveToBinStream }
procedure TXMap.SaveToBinStream(Stream: TStream);
var
  Index, Column, Version, WorldW, WorldH: Integer;
  RowBuf: array of LongInt;
begin
  if Stream <> nil then
  begin
    DoSaveState;
    SaveStrStream(Stream, 'TerrainMapBegin');
    Stream.Write(FWidth, SizeOf(FWidth));
    Stream.Write(FHeight, SizeOf(FHeight));
    Stream.Write(CellsPerTile, SizeOf(CellsPerTile));
    Stream.Write(FCellSize, SizeOf(FCellSize));
    WorldW := FWorld.Width;
    WorldH := FWorld.Height;
    if (WorldW > 0) and (WorldH > 0) then
    begin
      SetLength(RowBuf, WorldW);
      for Index := 0 to WorldH - 1 do
      begin
        for Column := 0 to WorldW - 1 do
          RowBuf[Column] := FWorld.Cells[Index, Column].Priority;
        Stream.Write(RowBuf[0], WorldW * SizeOf(LongInt));
      end;
    end;
    Version := 7;
    SaveInt32Stream(Stream, Version);
    FWorld.FTrackNodes.SaveToBinStream(Stream);
    FillStreamZeroBytes(Stream, 4);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if (FProjectOwner = nil) or (TXProject(FProjectOwner).FRecordManager = nil) or
       (not TXProject(FProjectOwner).FRecordManager.FReplayFastDynamicSnapshot) then
    {$ENDIF}{$ENDIF}
      GetTerrain.SaveAsBinary(Stream);
    SaveStrStream(Stream, 'MergeCameraBegin');
    GetCameraList.SaveToStream(Stream);
    GetCameraList.FCamera.SaveToStream(Stream);
    SaveStrStream(Stream, 'MergeCameraEnd');
    {$IFDEF FPC}{$IFNDEF LINUX}
    if (FProjectOwner = nil) or (TXProject(FProjectOwner).FRecordManager = nil) or
       (not TXProject(FProjectOwner).FRecordManager.FReplayFastDynamicSnapshot) then
    {$ENDIF}{$ENDIF}
    begin
      FSeasonSet.SaveAsBinary(Stream);
      FDecalManager.SaveToBinStream(Stream);
      WaterManager.SaveToBinStream(Stream);
    end;
    SaveStrStream(Stream, 'MergeModulesBegin');
    Stream.Write(FInfoStructStore, SizeOf(FInfoStructStore));
    Stream.Write(FInfoStructReset, SizeOf(FInfoStructReset));
    if FInfoStructStore then
      FParserSelectMap.SaveToBinStream(Stream);
    FTriggerManager.SaveToStream(Stream);
    FScenario.SaveToStream(Stream, Version);
    FCameraTracks.SaveToBinStream(Stream);
    GetSoundVolumes.SaveToBinStream(Stream);
    FAmbientThreads.SaveToBinStream(Stream);
    Stream.Write(FStateMachineStore, SizeOf(FStateMachineStore));
    Stream.Write(FStackStore, SizeOf(FStackStore));
    Stream.Write(FStateMachineReset, SizeOf(FStateMachineReset));
    if FStateMachineStore then
    begin
      SaveStrStream(Stream, FInitState);
      SaveStrStream(Stream, FSaveState);
      SaveStrStream(Stream, FLoadState);
      SaveStrStream(Stream, FLoadFullState);
      if StateMachine <> nil then
        StateMachine.SaveToBinStream(Stream);
    end
    else if FStackStore and (StateMachine <> nil) then
      StateMachine.FStack.SaveToBinStream(Stream, nil);
    GetBaseControl.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'MergeModulesEnd');
    Index := TXEnvironment(GetRenderTree.Environment).ColorTableInterface.StaticIndex + 1;
    Stream.Write(Index, SizeOf(Index));
    PHDRCollection.SaveToBinStream(Stream);
    Index := PHDRCollection.CurrentIndex;
    SaveInt32Stream(Stream, Index);
    Version := 1;
    SaveInt32Stream(Stream, Version);
    FWaterFields.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'TerrainMapEnd');
  end;
end;
{ @end $739D3C }

procedure TXMap.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream, False);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $73A0B8 TXMap_LoadFromBinStream }
procedure TXMap.LoadFromBinStream(Stream: TStream; PreserveTerrain: Boolean);
var
  TileCells: Byte;
  Width, Height: Integer;
  CellSize: Single;
  Row, Column, WorldW, WorldH: Integer;
  RowBuf: array of LongInt;
  SavedSeason, FoundSeason: TXSeasonSet;
  Version: Integer;
  LegacyTerrain: Boolean;
begin
  SavedSeason := TXSeasonSet.Create;
  SavedSeason.SetTerrainSetLibrary(FSeasonSet.FTerrainSetLibrary);
  if Stream <> nil then
  begin
    if SeekToEndOfStrStream(Stream, 'TerrainMapBegin') then
    begin
      if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
        GetRenderTree.Scene.BeginUpdate;
      FScenario.FRegions.Clear;
      if not PreserveTerrain then
      begin
        FWaterFields.Reset;
        GetSpacePartition.DeleteChildren;
        FDecalManager.Clear;
        GetTerrain.ResetTerrain;
      end;
      Stream.Read(Width, SizeOf(Width));
      Stream.Read(Height, SizeOf(Height));
      Stream.Read(TileCells, SizeOf(TileCells));
      Stream.Read(CellSize, SizeOf(CellSize));
      if not PreserveTerrain then
        SetSpacePartitionSize(Width, Height, TileCells, FCellSize);
      WorldW := FWorld.Width;
      WorldH := FWorld.Height;
      if (WorldW > 0) and (WorldH > 0) then
      begin
        SetLength(RowBuf, WorldW);
        for Row := 0 to WorldH - 1 do
        begin
          FillChar(RowBuf[0], WorldW * SizeOf(LongInt), 0);
          Stream.Read(RowBuf[0], WorldW * SizeOf(LongInt));
          for Column := 0 to WorldW - 1 do
            FWorld.Cells[Row, Column].Priority := RowBuf[Column];
        end;
      end;
      FWorld.PathGridDirty := True;
      Version := LoadInt32Stream(Stream);
      LegacyTerrain := True;
      if Version = 0 then
        Stream.Seek(Int64(8), soCurrent)
      else if Version = 1 then
      begin
        FWorld.FTrackNodes.GetTrackNodeList(0).LoadFromBinStream(Stream);
        Stream.Seek(Int64(8), soCurrent);
      end
      else if Version = 2 then
        FWorld.FTrackNodes.LoadFromBinStream(Stream)
      else if Version >= 3 then
      begin
        FWorld.FTrackNodes.LoadFromBinStream(Stream);
        Stream.Seek(Int64(4), soCurrent);
        if Version = 4 then
          LegacyTerrain := GetTerrain.FHeightField.DrawMode = hfcmNone
        else if Version > 4 then
          LegacyTerrain := False;
      end;
      if not PreserveTerrain then
        GetTerrain.LoadAsBinary(Stream, LegacyTerrain);
      FWorld.UpdateMapData(Self);
      if SeekToEndOfStrStream(Stream, 'MergeCameraBegin') then
      begin
        GetCameraList.LoadFromStream(Stream, True);
        GetCameraList.FCamera.LoadFromStream(Stream);
        SeekToEndOfStrStream(Stream, 'MergeCameraEnd');
      end;
      if not PreserveTerrain then
      begin
        SavedSeason.LoadAsBinary(Stream);
        FoundSeason := FSeasonSet.FSeasonSetLibrary.GetSet(SavedSeason.FName);
        if FoundSeason <> nil then
        begin
          FoundSeason.SetDefaultIndex(SavedSeason.DefaultIndex);
          SetSeasonSet(FoundSeason);
        end;
        if GetTerrain.TerrainSet <> FSeasonSet.GetDefaultSeason then
          GetTerrain.SetTerrainSet(FSeasonSet.GetDefaultSeason);
        FSeasonSet.FTerrainSetLibrary.CliffLibrary.Unload;
        GetTerrain.Update;
        FDecalManager.LoadFromBinStream(Stream);
        WaterManager.LoadFromBinStream(Stream);
      end;
      if SeekToEndOfStrStream(Stream, 'MergeModulesBegin') then
      begin
        if Version >= 3 then
        begin
          Stream.Read(FInfoStructStore, SizeOf(FInfoStructStore));
          Stream.Read(FInfoStructReset, SizeOf(FInfoStructReset));
          if FInfoStructStore then
            FParserSelectMap.LoadFromBinStream(Stream)
          else if FInfoStructReset then
            FParserSelectMap.Clear;
        end
        else
          FParserSelectMap.LoadFromBinStream(Stream);
        FTriggerManager.LoadFromStream(Stream);
        FScenario.LoadFromStream(Stream, Version);
        FCameraTracks.LoadFromBinStream(Stream);
        GetSoundVolumes.LoadFromBinStream(Stream);
        FAmbientThreads.LoadFromBinStream(Stream);
        if Version >= 3 then
        begin
          Stream.Read(FStateMachineStore, SizeOf(FStateMachineStore));
          Stream.Read(FStackStore, SizeOf(FStackStore));
          Stream.Read(FStateMachineReset, SizeOf(FStateMachineReset));
          if FStateMachineStore then
          begin
            FInitState := LoadStrStream(Stream);
            FSaveState := LoadStrStream(Stream);
            FLoadState := LoadStrStream(Stream);
            if Version >= 4 then
              FLoadFullState := LoadStrStream(Stream);
            if StateMachine <> nil then
              StateMachine.LoadFromBinStream(Stream);
          end
          else if FStackStore and (StateMachine <> nil) then
            StateMachine.FStack.LoadFromBinStream(Stream, nil)
          else if FStateMachineReset then
          begin
            FInitState := '';
            FSaveState := '';
            FLoadState := '';
            FLoadFullState := '';
            if StateMachine <> nil then
            begin
              StateMachine.Clear;
              StateMachine.FTagObjectByStateMachine := PtrInt(Self);
            end;
          end;
        end
        else
        begin
          FInitState := LoadStrStream(Stream);
          if StateMachine <> nil then
            StateMachine.LoadFromBinStream(Stream);
        end;
        DoLoadState;
        GetBaseControl.LoadFromBinStream(Stream);
        SeekToEndOfStrStream(Stream, 'MergeModulesEnd');
      end;
      if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
        GetRenderTree.Scene.EndUpdate;
    end
    else
    begin
      SavedSeason.Free;
      Exit;
    end;
    Stream.Read(Row, SizeOf(Row));
    TXEnvironment(GetRenderTree.Environment).ColorTableInterface.SetCurrTableInd(Row - 1);
    PHDRCollection.LoadFromBinStream(Stream);
    Row := LoadInt32Stream(Stream);
    Version := LoadInt32Stream(Stream);
    if Version >= 1 then
      FWaterFields.LoadFromBinStream(Stream);
    SeekToEndOfStrStream(Stream, 'TerrainMapEnd');
  end;
  SavedSeason.Free;
end;
{ @end $73A0B8 }

procedure TXMap.ExportToBinStream(Stream: TStream);
var
  Row, Column, WorldW, WorldH: Integer;
  RowBuf: array of LongInt;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, 'TerrainMapBegin');
    Stream.Write(FWidth, SizeOf(FWidth));
    Stream.Write(FHeight, SizeOf(FHeight));
    Stream.Write(CellsPerTile, SizeOf(CellsPerTile));
    Stream.Write(FCellSize, SizeOf(FCellSize));
    WorldW := FWorld.Width;
    WorldH := FWorld.Height;
    if (WorldW > 0) and (WorldH > 0) then
    begin
      SetLength(RowBuf, WorldW);
      for Row := 0 to WorldH - 1 do
      begin
        for Column := 0 to WorldW - 1 do
          RowBuf[Column] := FWorld.Cells[Row, Column].Priority;
        Stream.Write(RowBuf[0], WorldW * SizeOf(LongInt));
      end;
    end;
    GetTerrain.SaveAsBinary(Stream);
    FSeasonSet.SaveAsBinary(Stream);
    FDecalManager.SaveToBinStream(Stream);
    WaterManager.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'TerrainMapEnd');
  end;
end;

procedure TXMap.ImportFromBinStream(Stream: TStream);
var
  TileCells: Byte;
  Width, Height: Integer;
  CellSize: Single;
  Row, Column, WorldW, WorldH: Integer;
  RowBuf: array of LongInt;
  SavedSeason, FoundSeason: TXSeasonSet;
begin
  SavedSeason := TXSeasonSet.Create;
  SavedSeason.SetTerrainSetLibrary(FSeasonSet.FTerrainSetLibrary);
  if Stream <> nil then
  begin
    if not SeekToEndOfStrStream(Stream, 'TerrainMapBegin') then
    begin
      SavedSeason.Free;
      Exit;
    end;
    if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
      GetRenderTree.Scene.BeginUpdate;
    FDecalManager.Clear;
    Stream.Read(Width, SizeOf(Width));
    Stream.Read(Height, SizeOf(Height));
    Stream.Read(TileCells, SizeOf(TileCells));
    Stream.Read(CellSize, SizeOf(CellSize));
    if Width = FWidth then
      if Height = FHeight then
      begin
        WorldW := FWorld.Width;
        WorldH := FWorld.Height;
        if (WorldW > 0) and (WorldH > 0) then
        begin
          SetLength(RowBuf, WorldW);
          for Row := 0 to WorldH - 1 do
          begin
            FillChar(RowBuf[0], WorldW * SizeOf(LongInt), 0);
            Stream.Read(RowBuf[0], WorldW * SizeOf(LongInt));
            for Column := 0 to WorldW - 1 do
              FWorld.Cells[Row, Column].Priority := RowBuf[Column];
          end;
        end;
        FWorld.PathGridDirty := True;
        GetTerrain.LoadAsBinary(Stream, False);
        FWorld.UpdateMapData(Self);
        FWorld.RecalcAllQuadTrees;
        SavedSeason.LoadAsBinary(Stream);
        FoundSeason := FSeasonSet.FSeasonSetLibrary.GetSet(SavedSeason.FName);
        if FoundSeason <> nil then
        begin
          FoundSeason.SetDefaultIndex(SavedSeason.DefaultIndex);
          SetSeasonSet(FoundSeason);
        end;
        if GetTerrain.TerrainSet <> FSeasonSet.GetDefaultSeason then
          GetTerrain.SetTerrainSet(FSeasonSet.GetDefaultSeason);
        FSeasonSet.FTerrainSetLibrary.CliffLibrary.Unload;
        GetTerrain.Update;
        FDecalManager.LoadFromBinStream(Stream);
        WaterManager.LoadFromBinStream(Stream);
        if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
          GetRenderTree.Scene.EndUpdate;
      end;
    SeekToEndOfStrStream(Stream, 'TerrainMapEnd');
  end;
  SavedSeason.Destroy;
end;

{ @routine $73A744 TXMap_DoInitState }
procedure TXMap.DoInitState;
begin
  if (FInitState <> '') and (StateMachine <> nil) and
    (StateMachine.IndexOfState(FInitState) <> -1) then
  begin
    StateMachine.SwitchToState(FInitState);
    StateMachine.Evaluate;
  end;
end;
{ @end $73A744 }

{ @routine $73A778 TXMap_DoSaveState }
procedure TXMap.DoSaveState;
begin
  if (FSaveState <> '') and (StateMachine <> nil) and
    (StateMachine.IndexOfState(FSaveState) <> -1) then
  begin
    StateMachine.SwitchToState(FSaveState);
    StateMachine.Evaluate;
  end;
end;
{ @end $73A778 }

{ @routine $73A7AC TXMap_DoLoadState }
procedure TXMap.DoLoadState;
begin
  if (FLoadState <> '') and (StateMachine <> nil) and
    (StateMachine.IndexOfState(FLoadState) <> -1) then
  begin
    StateMachine.SwitchToState(FLoadState);
    StateMachine.Evaluate;
  end;
end;
{ @end $73A7AC }

{ @routine $73A7E0 TXMap_DoLoadFullState }
procedure TXMap.DoLoadFullState;
begin
  if (FLoadFullState <> '') and (StateMachine <> nil) and
    (StateMachine.IndexOfState(FLoadFullState) <> -1) then
  begin
    StateMachine.SwitchToState(FLoadFullState);
    StateMachine.Evaluate;
  end;
end;
{ @end $73A7E0 }

procedure TXMap.LoadSeasonSetTiles;
begin
end;

{ @routine $73A814 TXMap_GenerateUniqueId }
procedure TXMap.GenerateUniqueId;
begin
  FMapId := 'UID' + SysUtils.IntToStr(OSWCrossPlatform.RDTSC);
end;
{ @end $73A814 }

// @unit-initialization $73A8F0
// @unit-finalization $73A8C0
initialization
finalization
end.
