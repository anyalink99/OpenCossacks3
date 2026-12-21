unit XMap;
{$I oc3.inc}
{ Native unit XMap (code 0x739054..0x73A8F8): the map of a project. Class layout from port/decl/XMap.pas, except
  +$64, which the image proves to be a string[32] (GenerateUniqueID 0x73A814 stores 'UID' + IntToStr(RDTSC) with
  a 32-char shortstring assignment); the 36 bytes of the declared array cover it plus the alignment to +$88.
  Method roles from the Linux build's symbol names (TXMap.Create, SetSize, NewMap, LoadFromBinStream,
  SaveToBinStream, DoInitState, ...); methods keep their native Sub_<VA8> names.

  The map stream (Sub_00739D3C / Sub_0073A0B8) keeps the native order: 'TerrainMapBegin', Width, Height,
  WorldResolution (1 byte), SpacePartitionStep (Single), world cell tags, version 7, track nodes, 4 zero bytes,
  terrain, cameras, season set, decals, water, parser, triggers, AI regions, camera tracks, sound volumes,
  ambient sounds, state machine, GUI, colour table index + 1, PHDR, PHDR count, 1, water fields, 'TerrainMapEnd'.

  Fields of the render tree, terrain, camera list, resource and the other classes this unit reaches into are
  accessed by name (the comments give the native offsets): the FPC field and VMT layouts differ from Delphi 7's
  (TComponent alone is 4 bytes larger), so native offsets must not be used. }

interface

uses
  Classes, OSWMisc, XCameraTrack, XCover, XPHDR, XSeason, XSound, XStateMachine, XTrigger, XWater, XDecal, XWorld;

type
  TXMap = class(TObject)
  public
    FWorld: TXWorld;                             { 04 }
    FWidth: Integer;                             { 08 }
    FHeight: Integer;                            { 0C }
    FField0657: TObject;                         { 10 TXProject }
    Member0046: Byte;                            { 14 world resolution }
    FSeasonSet: TXSeasonSet;                     { 18 }
    FCellSize: Single;                           { 1C space partition step }
    FDecalManager: TXDecalManager;               { 20 }
    FWaterFields: TObject;                       { 24 TXWaterFields }
    FWaterManager: TXWaterManager;               { 28 }
    FCoverManager: TXCoverManager;               { 2C }
    FPHDRCollection: TXPHDRCollection;           { 30 }
    FTriggerManager: TXTriggerManager;           { 34 }
    FScenario: TOSWUpdateAbleComponent;          { 38 TXAIRegionManager }
    FCameraTracks: TXCameraTrackList;            { 3C }
    FField0105: TXAmbientThreadCollection;       { 40 }
    FInitState: AnsiString;                      { 44 }
    FSaveState: AnsiString;                      { 48 }
    FLoadState: AnsiString;                      { 4C }
    FLoadFullState: AnsiString;                  { 50 }
    FStackStore: Boolean;                        { 54 }
    FStateMachineReset: Boolean;                 { 55 }
    FStateMachineStore: Boolean;                 { 56 }
    FStateMachine: TXStateMachine;               { 58 }
    FField0430: Integer;                         { 5C }
    FField0742: Integer;                         { 60 }
    FUniqueID: string[32];                       { 64 }
    FParserSelectMap: TObject;                   { 88 TOSWParserStruct }
    FInfoStructStore: Boolean;                   { 8C }
    FInfoStructReset: Boolean;                   { 8D }
    constructor Create(AOwner: TObject);                                          { 0x7393A8 }
    destructor Destroy; override;                                                 { 0x7397F4 }
    procedure Sub_00739054(Value: Byte);                                          { SetWorldResolution }
    procedure Sub_007390A0(Value: Single);                                        { SetSpacePartitionStep }
    procedure Sub_007390F0(A, B: Single);                                         { DoTerrainDataChange }
    procedure Sub_007391F8;                                                       { DoSeasonSetChanged }
    procedure SetSeasonSet(Value: TXSeasonSet);                                   { 0x739268 }
    procedure SetWidth(Value: Integer);                                           { 0x739370 }
    procedure SetHeight(Value: Integer);                                          { 0x73938C }
    procedure Sub_0073988C(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single);  { SetSize }
    procedure Sub_00739A04(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single);  { SetSpacePartitionSize }
    procedure Sub_00739B6C(AWidth, AHeight: Integer; AOption: Byte);              { NewMap }
    function Sub_00739BD8: TObject;                                               { GetRenderTree }
    function Sub_00739BE4: TObject;                                               { GetSpacePartition }
    function Sub_00739BF8: TObject;                                               { GetTerrain }
    function Sub_00739C0C: TObject;                                               { GetCameraList }
    function Sub_00739C20: TObject;                                               { GetResource }
    function Sub_00739C28: TObject;                                               { GetSoundVolumes }
    procedure Sub_00739C3C(Value: TObject);                                       { SetAmbientSound }
    function Sub_00739C44: TObject;                                               { GetBaseControl }
    procedure Sub_00739C58;                                                       { reset the size (1x1) }
    procedure Sub_00739C74;                                                       { Reset }
    procedure Sub_00739D3C(Stream: TStream);                                      { SaveToBinStream }
    procedure Sub_0073A0B8(Stream: TStream; AFast: Boolean);                      { LoadFromBinStream }
    procedure Sub_0073A744;                                                       { DoInitState }
    procedure Sub_0073A778;                                                       { DoSaveState }
    procedure Sub_0073A7AC;                                                       { DoLoadState }
    procedure Sub_0073A7E0;                                                       { DoLoadFullState }
    procedure Sub_0073A814;                                                       { GenerateUniqueID }
    function GetTerrain: TObject; inline;
    property World: TXWorld read FWorld write FWorld;
    property SeasonSet: TXSeasonSet read FSeasonSet write SetSeasonSet;
    property Width: Integer read FWidth write SetWidth;
    property Height: Integer read FHeight write SetHeight;
  end;

const
  { Typed constant 0x8FA500 (default space partition step). }
  G008FA500: Single = 2.0;

implementation

uses
  SysUtils, OSWCrossPlatform, OSWApplicationFileIO, OSWSerializer, OSWScene, ValueReader, XProject, XRenderer,
  XSpacePartition, XTerrain, XTerrainData, XTile, XCliff, XCamera, XResource, XGui, XWorldViewer, XWaterField,
  XAIRegion, XGameObject, XPatternMask, XFOWRender, XColorTable, XStateMachineLibrary, XTrackNode, XMiniMap,
  XEnvironment, XAIRegionViewer, XShadowMap, XHeightField;

function Prj(M: TXMap): TXProject; inline;
begin
  Result := TXProject(M.FField0657);
end;

{ Typed views of the render tree, terrain and camera list (the native code reads their fields directly; the
  FPC field layout differs from Delphi 7's, so the port names the fields instead of using native offsets). }
function RT(M: TXMap): TXRenderTree; inline;
begin
  Result := TXRenderTree(M.Sub_00739BD8);
end;

function Ter(M: TXMap): TXTerrain; inline;
begin
  Result := TXTerrain(M.Sub_00739BF8);
end;

function Cams(M: TXMap): TXCameraList; inline;
begin
  Result := TXCameraList(M.Sub_00739C0C);
end;

function AIM(M: TXMap): TXAIRegionManager; inline;
begin
  Result := TXAIRegionManager(M.FScenario);
end;

{ ------------------------------------------------------------------------------------------------------ TXMap }

constructor TXMap.Create(AOwner: TObject);
var
  WT: TXWaterFields;
  AI: TXAIRegionManager;
  T: TObject;
begin
  inherited Create;
  Sub_0073A814;
  FParserSelectMap := TOSWParserStruct.Create(nil);
  FInfoStructStore := True;
  FInfoStructReset := True;
  FField0430 := 0;
  FField0742 := 0;
  FField0657 := AOwner;
  FWidth := 1;
  FHeight := 1;
  Member0046 := 4;
  FCellSize := G008FA500;
  FWorld := TXWorld.Create(FHeight * Member0046, FWidth * Member0046);
  TXWorldViewer(RT(Self).FWorldViewer).SetWorld(FWorld);      { render tree +D8 }
  TXWorldViewer(RT(Self).FWorldViewer).SetMap(Self);
  FDecalManager := TXDecalManager.Create;
  FWaterManager := TXWaterManager.Create;
  FWaterManager.Sub_00851D44(Self);
  FCoverManager := TXCoverManager.Create;
  Prj(Self).Sub_00710238.FOnRender := FWaterManager.Sub_0085224C;  { space partition +178/+17C }
  WT := TXWaterFields.Create;
  FWaterFields := WT;
  WT.FSpacePartition := TXSpacePartition(Sub_00739BE4);        { +8 }
  WT.FWaterManager := FWaterManager;                           { +C }
  FPHDRCollection := TXPHDRCollection.Create;
  FPHDRCollection.SetHDR(RT(Self).FPHDR);                      { render tree +148 }
  FPHDRCollection.SetLightShader(RT(Self).FShadowMap.FLightShader);  { render tree +C4 -> shadow map +190 }
  FTriggerManager := TXTriggerManager.Create(TComponent(FField0657));
  FTriggerManager.SetCadencer(Prj(Self).FCadencer);         // PORT: TXProject +$70 cadencer
  FTriggerManager.SetEnabled(False);
  FTriggerManager.SetDateTimeManager(Prj(Self).GetDateTimeManager);
  AI := TXAIRegionManager.Create(TComponent(FField0657));
  FScenario := TOSWUpdateAbleComponent(AI);
  AI.SetCadencer(Prj(Self).FCadencer);
  AI.FEnabled := False;                                        { +30 }
  AI.FPlayers := Prj(Self).FPlayers;                           { +3C := project +60 }
  AI.SetSpacePartition(Prj(Self).Sub_00710238);
  TXAIRegionViewer(RT(Self).FAIRegionViewer).FAIRegions := AI.FAIRegions;  { render tree +E4 -> +A0 := +34 }
  FCameraTracks := TXCameraTrackList.Create;
  FCameraTracks.SetCadencer(Prj(Self).FCadencer);               { project +70 }
  FCameraTracks.SetEnable(False);
  FCameraTracks.SetDateTimeManager(Prj(Self).GetDateTimeManager);
  FCameraTracks.SetCamera(Cams(Self).FMainCamera);             { camera list +11C }
  if Sub_00739BE4 <> nil then
  begin
    TXSpacePartition(Sub_00739BE4).Reset;
    TXSpacePartition(Sub_00739BE4).SetDimensions(FWidth, FHeight, FCellSize, FCellSize);
  end;
  if Sub_00739BF8 <> nil then
  begin
    TXTerrain(Sub_00739BF8).Sub_0080CF5C(FWidth, FHeight);
    TXTerrain(Sub_00739BF8).SetTerrainSet(nil);
    if Sub_00739C20 <> nil then
      TXResource(Sub_00739C20).FDecalCollection.FHeightField := Ter(Self).FCC;  { resource +5C -> +20 := terrain +CC }
    Ter(Self).FE0 := FWaterManager;                            { terrain +E0 }
    Ter(Self).FCC.FOnCellChanged := Sub_007390F0;              { height field +160/+164 }
    Ter(Self).FCC.FCoverManager := FCoverManager;              { height field +17C }
  end;
  if Sub_00739C0C <> nil then
  begin
    Cams(Self).FMapW := FWidth;                                { camera list +104/+108 }
    Cams(Self).FMapH := FHeight;
  end;
  FSeasonSet := nil;
  FDecalManager.SetParent(RT(Self).FSpacePartition);           { render tree +B0 }
  FDecalManager.FMap := Self;
  if Sub_00739C20 <> nil then
    FDecalManager.SetDecalCollection(TXResource(Sub_00739C20).FDecalCollection);  { resource +5C }
  if (Sub_00739C28 <> nil) and (Sub_00739C20 <> nil) then
    TXSoundVolumes(Sub_00739C28).SetSoundLibrary(TXResource(Sub_00739C20).GetSoundLibraryVolumes);
  FField0105 := TXAmbientThreadCollection.Create;
  if Sub_00739C20 <> nil then
    FField0105.Sub_00836364(TXResource(Sub_00739C20).GetSoundLibraryAmbient);
  FField0105.FProject := FField0657;                           { ambient collection +4 }
  FStateMachine := Prj(Self).FMachineLibrary.Sub_0056A8F8;      { project +4C }
  FStateMachine.FField0842 := Self;                            { state machine +10 owner }
  FInitState := '';
  FSaveState := '';
  FLoadState := '';
  FLoadFullState := '';
  FStackStore := True;
  FStateMachineStore := True;
  FStateMachineReset := True;
end;

destructor TXMap.Destroy;
begin
  FWorld.Destroy;
  FDecalManager.Destroy;
  FWaterManager.Destroy;
  TXWaterFields(FWaterFields).Destroy;
  FCoverManager.Destroy;
  FPHDRCollection.Destroy;
  FTriggerManager.Destroy;
  FScenario.Destroy;
  FCameraTracks.Destroy;
  FField0105.Destroy;
  FParserSelectMap.Destroy;
  inherited Destroy;
end;

procedure TXMap.Sub_00739054(Value: Byte);
var
  W: Integer;
begin
  Member0046 := Value;
  W := Round(Sqrt(Member0046) * FWidth);
  FWorld.Sub_007D7CCC(Round(Sqrt(Value) * FHeight), W);
end;

procedure TXMap.Sub_007390A0(Value: Single);
begin
  if Value <> FCellSize then
  begin
    FCellSize := Value;
    if Sub_00739BE4 <> nil then
      TXSpacePartition(Sub_00739BE4).SetDimensions(FWidth, FHeight, FCellSize, FCellSize);
  end;
end;

{ Scene object of a space sector child (TXSpaceChild +$0C). }
function SectorObj(L: TXSpaceSector; I: Integer): TObject; inline;
begin
  Result := TXSpaceChild(L.Child(I)).FSceneObject;
end;

procedure TXMap.Sub_007390F0(A, B: Single);
var
  L: TXSpaceSector;
  I: Integer;
  O: TObject;
begin
  L := TXSpacePartition(Sub_00739BE4).SectorAt(A, B);
  if L <> nil then
    for I := 0 to L.Count - 1 do
    begin
      if SectorObj(L, I) is TXGameObject then
      begin
        O := SectorObj(L, I);
        if TXGameObject(O).Sub_007CA824 then
        begin
          TXGameObject(SectorObj(L, I)).FField0379 := False;   { +15C }
          TXGameObject(SectorObj(L, I)).Sub_007CBA68(True);
        end;
      end
      else if SectorObj(L, I) is TXWaterProxy then
        TXWaterProxy(SectorObj(L, I)).FFlagA4 := False         { +A4 }
      else if SectorObj(L, I) is TXDecal then
        TXDecal(SectorObj(L, I)).Sub_004CB8DC;                 { virtual +A8 TransformationChanged }
    end;
end;

procedure TXMap.Sub_007391F8;
var
  I: Integer;
begin
  for I := 0 to TOSWBaseSceneObject(Sub_00739BE4).Sub_004C9D90 - 1 do
    if TOSWBaseSceneObject(Sub_00739BE4).Sub_004C9D70(I) is TXGameObject then
      TXGameObject(TOSWBaseSceneObject(Sub_00739BE4).Sub_004C9D70(I)).Sub_007CA8D8;
  TXMiniMap(Prj(Self).Sub_007101F0.FMiniMap).FChanged := False;  { render tree +11C -> +190 }
  FDecalManager.Sub_0080C9E8;
end;

procedure TXMap.SetSeasonSet(Value: TXSeasonSet);
var
  S: TXTerrainSet;
begin
  if Value.GetDefaultSeason = nil then
    Exit;
  if (FSeasonSet <> nil) and (Sub_00739C20 <> nil) then
    TXResource(Sub_00739C20).Sub_00753160(True);
  if FSeasonSet <> nil then
    if FSeasonSet.FTerrainSetLibrary <> nil then
      if Sub_00739BF8 <> nil then
        if (Value <> FSeasonSet) or (Ter(Self).FD0 <> FSeasonSet.GetDefaultSeason) then  { terrain +D0 }
        begin
          if FSeasonSet.FTerrainSetLibrary.FTileBlockLibrary <> nil then
            FSeasonSet.FTerrainSetLibrary.FTileBlockLibrary.Sub_0054446C;
          if FSeasonSet.FTerrainSetLibrary.FCliffBlockSetLibrary <> nil then
            FSeasonSet.FTerrainSetLibrary.FCliffBlockSetLibrary.Sub_008509C4;
        end;
  FSeasonSet := Value;
  S := FSeasonSet.GetDefaultSeason;
  if S.FDefaultIndex >= 0 then
    Sub_0082DB18(S.GetDefaultTileBlock.FMaterialLibrary, FSeasonSet.GetDefaultSeason,
      FSeasonSet.FTerrainSetLibrary.FTileBlockLibrary);
  if Sub_00739BF8 <> nil then
  begin
    TXTerrain(Sub_00739BF8).SetTerrainSet(FSeasonSet.GetDefaultSeason);
    PByte(@Ter(Self).FCC.FFlag182)^ := FSeasonSet.FSeasonIndex;  { height field +182 (byte) }
  end;
  Sub_007391F8;
end;

procedure TXMap.SetWidth(Value: Integer);
begin
  FWidth := Value;
  Sub_0073988C(Value, FHeight, Member0046, FCellSize);
end;

procedure TXMap.SetHeight(Value: Integer);
begin
  FHeight := Value;
  Sub_0073988C(FWidth, Value, Member0046, FCellSize);
end;

{ Render tree dimensions shared by 0x73988C and 0x739A04. }
procedure SetRenderDims(M: TXMap);
var
  MM: TXMiniMap;
begin
  MM := TXMiniMap(Prj(M).Sub_007101F0.FMiniMap);              { render tree +11C -> +204/+208/+190 }
  MM.FMapWidth := M.FWidth;
  MM.FMapHeight := M.FHeight;
  MM.FChanged := False;
  if Prj(M).Sub_007101F0.FFOWRender.FVisible then            { render tree +118 (fog of war) +64 }
    TXFOWRender(Prj(M).Sub_007101F0.FFOWRender).Sub_00764498(M.FWidth, M.FHeight);
end;

procedure TXMap.Sub_0073988C(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single);
var
  W: Integer;
begin
  FWidth := AWidth;
  FHeight := AHeight;
  Member0046 := ARes;
  FCellSize := 2.0;
  W := Round(Sqrt(Member0046) * AWidth);
  FWorld.Sub_007D7CCC(Round(Sqrt(Member0046) * AHeight), W);
  if Sub_00739BE4 <> nil then
    TXSpacePartition(Sub_00739BE4).SetDimensions(FWidth, FHeight, FCellSize, FCellSize);
  if Sub_00739BF8 <> nil then
    TXTerrain(Sub_00739BF8).Sub_0080CF5C(FWidth, FHeight);
  if Sub_00739BD8 <> nil then
    TXPatternMask(RT(Self).FPatternMask).Sub_007650B0(FHeight, FWidth);  { render tree +DC }
  if Sub_00739C0C <> nil then
  begin
    Cams(Self).FMapW := FWidth;
    Cams(Self).FMapH := FHeight;
  end;
  SetRenderDims(Self);
end;

procedure TXMap.Sub_00739A04(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single);
var
  W: Integer;
begin
  FWidth := AWidth;
  FHeight := AHeight;
  Member0046 := ARes;
  TXSpacePartition(Sub_00739BE4).Clear;
  FWorld.Sub_007D7CCC(0, 0);
  FCellSize := 2.0;
  W := Round(Sqrt(Member0046) * AWidth);
  FWorld.Sub_007D7CCC(Round(Sqrt(Member0046) * AHeight), W);
  if Sub_00739BE4 <> nil then
    TXSpacePartition(Sub_00739BE4).SetDimensions(FWidth, FHeight, FCellSize, FCellSize);
  if Sub_00739C0C <> nil then
  begin
    Cams(Self).FMapW := FWidth;
    Cams(Self).FMapH := FHeight;
  end;
  TXPatternMask(Prj(Self).Sub_007101F0.FPatternMask).Sub_007650B0(AHeight, AWidth);
  SetRenderDims(Self);
end;

procedure TXMap.Sub_00739B6C(AWidth, AHeight: Integer; AOption: Byte);
begin
  Sub_0073A814;
  Sub_00739C74;
  Sub_0073988C(AWidth, AHeight, Member0046, FCellSize);
  if FSeasonSet <> nil then
    if Sub_00739BF8 <> nil then
    begin
      TXTerrain(Sub_00739BF8).Sub_0080CFE4(AOption);
      TXTerrain(Sub_00739BF8).SetTerrainSet(FSeasonSet.GetDefaultSeason);
    end;
end;

function TXMap.Sub_00739BD8: TObject;
begin
  Result := Prj(Self).Sub_007101F0;
end;

function TXMap.Sub_00739BE4: TObject;
begin
  Result := RT(Self).FSpacePartition;                         { render tree +B0 }
end;

function TXMap.Sub_00739BF8: TObject;
begin
  Result := RT(Self).FTerrain;                                { render tree +B4 }
end;

function TXMap.Sub_00739C0C: TObject;
begin
  Result := RT(Self).FCameraList;                             { render tree +BC }
end;

function TXMap.Sub_00739C20: TObject;
begin
  Result := Prj(Self).FResource;                              { project +50 }
end;

function TXMap.Sub_00739C28: TObject;
begin
  Result := RT(Self).FSoundVolumes;                           { render tree +D4 }
end;

procedure TXMap.Sub_00739C3C(Value: TObject);
begin
  FField0105.Sub_00836398(Value);                              { virtual slot 0 of the ambient collection }
end;

function TXMap.Sub_00739C44: TObject;
begin
  Result := RT(Self).FGuiBaseControl;                         { render tree +CC }
end;

procedure TXMap.Sub_00739C58;
begin
  Sub_0073988C(1, 1, 4, G008FA500);
end;

procedure TXMap.Sub_00739C74;
begin
  if Sub_00739BD8 <> nil then
  begin
    TXWaterFields(FWaterFields).Sub_0073B8AC;
    FDecalManager.Sub_0080C5C4;
    FWaterManager.Sub_0085208C;
    Sub_005DBDC0(Sub_00739BD8);
  end;
  FTriggerManager.Sub_00861204;
  FTriggerManager.SetEnabled(False);
  AIM(Self).FAIRegions.Clear;                                  { AI region manager +34 }
  AIM(Self).FEnabled := False;                                 { +30 }
  FCameraTracks.Sub_00599ACC;
  FCameraTracks.SetEnable(False);
  FField0105.Sub_0083616C;
  if FStateMachineReset then
  begin
    FInitState := '';
    FSaveState := '';
    FLoadState := '';
    FLoadFullState := '';
    if FStateMachine <> nil then
    begin
      FStateMachine.Sub_008628BC;
      FStateMachine.FField0842 := Self;
    end;
  end;
  if FInfoStructReset then
    TOSWParserStruct(FParserSelectMap).Sub_00895878;
  Sub_00739C58;
end;

procedure TXMap.Sub_00739D3C(Stream: TStream);
var
  I, J, V: Integer;
begin
  if Stream = nil then
    Exit;
  Sub_0073A778;
  Sub_00846A88(Stream, 'TerrainMapBegin');
  Stream.Write(FWidth, 4);
  Stream.Write(FHeight, 4);
  Stream.Write(Member0046, 1);
  Stream.Write(FCellSize, 4);
  for I := 0 to FWorld.FHeight - 1 do
    for J := 0 to FWorld.FWidth - 1 do
    begin
      V := FWorld.FCells[I][J].FTag;
      Stream.Write(V, 4);
    end;
  Sub_00846C28(Stream, 7);
  FWorld.FTrackNodes.Sub_007E6010(Stream);
  Sub_004C31D4(Stream, 4);
  TXTerrain(Sub_00739BF8).Sub_0080FB2C(Stream);
  Sub_00846A88(Stream, 'MergeCameraBegin');
  TXCameraList(Sub_00739C0C).Sub_007AA644(Stream);
  Cams(Self).FMainCamera.Sub_007A9B4C(Stream);
  Sub_00846A88(Stream, 'MergeCameraEnd');
  FSeasonSet.Sub_00576E40(Stream);
  FDecalManager.Sub_0080CA70(Stream);
  FWaterManager.Sub_0085203C(Stream);
  Sub_00846A88(Stream, 'MergeModulesBegin');
  Stream.Write(FInfoStructStore, 1);
  Stream.Write(FInfoStructReset, 1);
  if FInfoStructStore then
    TOSWParserStruct(FParserSelectMap).Sub_008982D4(Stream);
  FTriggerManager.Sub_00861234(Stream);
  TXAIRegionManager(FScenario).Sub_00769128(Stream, 7);
  FCameraTracks.Sub_00599B94(Stream);
  TXSoundVolumes(Sub_00739C28).Sub_008348D8(Stream);
  FField0105.Sub_0083643C(Stream);
  Stream.Write(FStateMachineStore, 1);
  Stream.Write(FStackStore, 1);
  Stream.Write(FStateMachineReset, 1);
  if FStateMachineStore then
  begin
    Sub_00846A88(Stream, FInitState);
    Sub_00846A88(Stream, FSaveState);
    Sub_00846A88(Stream, FLoadState);
    Sub_00846A88(Stream, FLoadFullState);
    if FStateMachine <> nil then
      FStateMachine.Sub_00863620(Stream);
  end
  else if FStackStore and (FStateMachine <> nil) then
    FStateMachine.FStack.Sub_008658DC(Stream, nil);
  TXBaseControl(Sub_00739C44).Sub_0076F7F4(Stream);
  Sub_00846A88(Stream, 'MergeModulesEnd');
  V := TXEnvironment(RT(Self).FEnvironment).FColorTableInterface.CurrTableInd + 1;  { render tree +B8 -> +A8 -> +40 }
  Stream.Write(V, 4);
  FPHDRCollection.Sub_005D62D0(Stream);
  V := FPHDRCollection.FCurrentHDRIndex;                       { +8 }
  Sub_00846C28(Stream, V);
  Sub_00846C28(Stream, 1);
  TXWaterFields(FWaterFields).Sub_0073BA20(Stream);
  Sub_00846A88(Stream, 'TerrainMapEnd');
end;

procedure TXMap.Sub_0073A0B8(Stream: TStream; AFast: Boolean);
var
  AOption: Byte;
  AWidth, AHeight, I, J, V, Version: Integer;
  AScale: Single;
  Temp: TXSeasonSet;
  Legacy: Boolean;
begin
  Temp := TXSeasonSet.Create;
  try
    Temp.SetTerrainSetLibrary(FSeasonSet.FTerrainSetLibrary);
    if Stream = nil then
      Exit;
    if Sub_00846C40(Stream, 'TerrainMapBegin') then
    begin
      if Sub_00739BD8 <> nil then
        if RT(Self).FScene <> nil then                         { render tree +5C scene }
          RT(Self).FScene.Sub_004CFEF4;
      AIM(Self).FAIRegions.Clear;
      if not AFast then
      begin
        TXWaterFields(FWaterFields).Sub_0073B8AC;
        TXSpacePartition(Sub_00739BE4).Sub_004C9A64;           { virtual +78 DeleteChildren }
        FDecalManager.Sub_0080C5C4;
        TXTerrain(Sub_00739BF8).Sub_0080CED8;
      end;
      Stream.Read(AWidth, 4);
      Stream.Read(AHeight, 4);
      Stream.Read(AOption, 1);
      Stream.Read(AScale, 4);
      if not AFast then
        Sub_00739A04(AWidth, AHeight, AOption, FCellSize);
      for I := 0 to FWorld.FHeight - 1 do
        for J := 0 to FWorld.FWidth - 1 do
        begin
          Stream.Read(V, 4);
          FWorld.FCells[I][J].FTag := V;
        end;
      FWorld.FPathGridDirty := True;
      Version := Sub_00846C08(Stream);
      Legacy := True;
      if Version = 0 then
        Stream.Seek(Int64(8), soCurrent)
      else if Version = 1 then
      begin
        FWorld.FTrackNodes.Sub_007E5F5C(0).Sub_007E4DA8(Stream);
        Stream.Seek(Int64(8), soCurrent);
      end
      else if Version = 2 then
        FWorld.FTrackNodes.Sub_007E5FB4(Stream)
      else if Version >= 3 then
      begin
        FWorld.FTrackNodes.Sub_007E5FB4(Stream);
        Stream.Seek(Int64(4), soCurrent);
        if Version = 4 then
          Legacy := Ord(Ter(Self).FCC.FColorMode) = 0            { height field +150 (byte) }
        else if Version > 4 then
          Legacy := False;
      end;
      if not AFast then
        TXTerrain(Sub_00739BF8).Sub_0080FAAC(Stream, Legacy);
      FWorld.Sub_007D8A14(Self);
      if Sub_00846C40(Stream, 'MergeCameraBegin') then
      begin
        TXCameraList(Sub_00739C0C).Sub_007AA8AC(Stream, True);
        Cams(Self).FMainCamera.Sub_007A9710(Stream);
        Sub_00846C40(Stream, 'MergeCameraEnd');
      end;
      if not AFast then
      begin
        Temp.Sub_00576E88(Stream);
        FSeasonSet.FSeasonSetLibrary.Sub_00577068(Temp.FName).SetDefaultIndex(Temp.FSeasonIndex);
        SetSeasonSet(FSeasonSet.FSeasonSetLibrary.Sub_00577068(Temp.FName));
        TXTerrain(Sub_00739BF8).SetTerrainSet(FSeasonSet.GetDefaultSeason);
        FSeasonSet.FTerrainSetLibrary.FCliffBlockSetLibrary.Sub_008509C4;
        TXTerrain(Sub_00739BF8).Sub_0080D024;
        FDecalManager.Sub_0080CA1C(Stream);
        FWaterManager.Sub_00852068(Stream);
      end;
      if Sub_00846C40(Stream, 'MergeModulesBegin') then
      begin
        if Version >= 3 then
        begin
          Stream.Read(FInfoStructStore, 1);
          Stream.Read(FInfoStructReset, 1);
          if FInfoStructStore then
            TOSWParserStruct(FParserSelectMap).Sub_008983A4(Stream)
          else if FInfoStructReset then
            TOSWParserStruct(FParserSelectMap).Sub_00895878;
        end
        else
          TOSWParserStruct(FParserSelectMap).Sub_008983A4(Stream);
        FTriggerManager.Sub_00861290(Stream);
        TXAIRegionManager(FScenario).Sub_00769158(Stream, Version);
        FCameraTracks.Sub_00599B3C(Stream);
        TXSoundVolumes(Sub_00739C28).Sub_008349BC(Stream);
        FField0105.Sub_008363A8(Stream);
        if Version >= 3 then
        begin
          Stream.Read(FStateMachineStore, 1);
          Stream.Read(FStackStore, 1);
          Stream.Read(FStateMachineReset, 1);
          if FStateMachineStore then
          begin
            FInitState := Sub_00846A44(Stream);
            FSaveState := Sub_00846A44(Stream);
            FLoadState := Sub_00846A44(Stream);
            if Version >= 4 then
              FLoadFullState := Sub_00846A44(Stream);
            if FStateMachine <> nil then
              FStateMachine.Sub_00863780(Stream);
          end
          else if FStackStore and (FStateMachine <> nil) then
            FStateMachine.FStack.Sub_00865A2C(Stream, nil)
          else if FStateMachineReset then
          begin
            FInitState := '';
            FSaveState := '';
            FLoadState := '';
            FLoadFullState := '';
            if FStateMachine <> nil then
            begin
              FStateMachine.Sub_008628BC;
              FStateMachine.FField0842 := Self;
            end;
          end;
        end
        else
        begin
          FInitState := Sub_00846A44(Stream);
          if FStateMachine <> nil then
            FStateMachine.Sub_00863780(Stream);
        end;
        Sub_0073A7AC;
        TXBaseControl(Sub_00739C44).Sub_0076F784(Stream);
        Sub_00846C40(Stream, 'MergeModulesEnd');
      end;
      if Sub_00739BD8 <> nil then
        if RT(Self).FScene <> nil then
          RT(Self).FScene.Sub_004CFEF8;
    end
    else
      Exit;
    Stream.Read(I, 4);
    TXEnvironment(RT(Self).FEnvironment).FColorTableInterface.SetCurrTableInd(I - 1);
    FPHDRCollection.Sub_005D62E8(Stream);
    I := Sub_00846C08(Stream);
    Version := Sub_00846C08(Stream);
    if Version >= 1 then
      TXWaterFields(FWaterFields).Sub_0073BA74(Stream);
    Sub_00846C40(Stream, 'TerrainMapEnd');
  finally
    Temp.Free;
  end;
end;

procedure StateCall(M: TXMap; const S: AnsiString);
begin
  if (S <> '') and (M.FStateMachine <> nil) and (M.FStateMachine.Sub_00863C3C(S) <> -1) then
  begin
    M.FStateMachine.Sub_00863A38(S);
    M.FStateMachine.Sub_00863984;
  end;
end;

procedure TXMap.Sub_0073A744;
begin
  StateCall(Self, FInitState);
end;

procedure TXMap.Sub_0073A778;
begin
  StateCall(Self, FSaveState);
end;

procedure TXMap.Sub_0073A7AC;
begin
  StateCall(Self, FLoadState);
end;

procedure TXMap.Sub_0073A7E0;
begin
  StateCall(Self, FLoadFullState);
end;

procedure TXMap.Sub_0073A814;
begin
  FUniqueID := 'UID' + IntToStr(Sub_00891784);
end;

function TXMap.GetTerrain: TObject;
begin
  Result := Sub_00739BF8;
end;

function MapGetTerrain(Map: TObject): TObject;
begin
  Result := TXMap(Map).Sub_00739BF8;
end;

function MapGetResource(Map: TObject): TObject;
begin
  Result := TXMap(Map).Sub_00739C20;
end;

initialization
  GXMapClass := TXMap;
  GXMapGetTerrain := MapGetTerrain;
  GXMapGetResource := MapGetResource;
end.
