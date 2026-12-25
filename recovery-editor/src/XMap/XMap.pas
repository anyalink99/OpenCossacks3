unit XMap;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWMisc, OSWSerializer, XCover, XSpacePartition, XWater, XSeason, XDecal, XStateMachine, XCamera, XGui,
  XCameraTrack, XWorld, XTerrain, XPHDR, XSound, XRenderer, XResource, XTrigger, OSWVectorTypes;

type
  TXMap = class;

  { InstanceSize 144 }
  TXMap = class(TObject)
  public
    FWorld: TXWorld; // +4
    FWidth: Integer; // +8
    FHeight: Integer; // +C
    FProject: TObject; // +10
    Member0046: Byte; // +14
    FSeasonSet: TXSeasonSet; // +18
    FCellSize: Single; // +1C
    FDecalManager: TXDecalManager; // +20
    FWaterFields: TObject; // +24
    FWaterManager: TXWaterManager; // +28
    FCoverManager: TXCoverManager; // +2C
    FPHDRCollection: TXPHDRCollection; // +30
    FTriggerManager: TXTriggerManager; // +34
    FScenario: TOSWUpdateAbleComponent; // +38
    FCameraTracks: TXCameraTrackList; // +3C
    FField0105: TXAmbientThreadCollection; // +40
    FInitState: string; // +44
    FSaveState: string; // +48
    FLoadState: string; // +4C
    FLoadFullState: string; // +50
    FStackStore: Boolean; // +54
    FStateMachineReset: Boolean; // +55
    FStateMachineStore: Boolean; // +56
    FStateMachine: TXStateMachine; // +58
    FField0430: Integer; // +5C
    FField0742: Integer; // +60
    FField0438: array[0..8] of Integer; // +64
    FParserSelectMap: TOSWParserStruct; // +88
    FInfoStructStore: Boolean; // +8C
    FInfoStructReset: Boolean; // +8D
    procedure SetWorldResolution(Value: Byte); // @008A4400
    procedure SetSpacePartitionStep(Value: Single); // @008A444C
    procedure DoTerrainDataChange(Value, Value2: Single); // @008A449C
    procedure DoSeasonSetChanged; // @008A45A4
    procedure SetSeasonSet(ASeasonSet: TXSeasonSet); // @008A4614
    procedure SetWidth(Value: Integer); // @008A471C
    procedure SetHeight(Value: Integer); // @008A4738
    constructor Create(AOwner: TObject); // @008A4754
    destructor Destroy; override; // @008A4BA0
    procedure SetSize(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single); // @008A4C38
    procedure SetSpacePartitionSize(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single); // @008A4DB0
    procedure NewMap(AWidth, AHeight: Integer; AOption: Byte); // @008A4F18
    function GetRenderTree: TXRenderTree; // @008A4F84
    function GetSpacePartition: TXSpacePartition; // @008A4F90
    function GetTerrain: TXTerrain; // @008A4FA4
    function GetCameraList: TXCameraList; // @008A4FB8
    function GetResource: TXResource; // @008A4FCC
    function GetSoundVolumes: TXSoundVolumes; // @008A4FD4
    procedure SetAmbientSound(Value: TXAmbientThreadCollection); // @008A4FE8
    function GetBaseControl: TXBaseControl; // @008A4FF0
    procedure Prepare; // @008A5004
    procedure Reset; // @008A5020
    procedure SaveToBinFile(const S: string);
    procedure SaveToBinStream(Stream: TStream); // @008A50E8
    procedure LoadFromBinFile(const S: string);
    procedure LoadFromBinStream(Stream: TStream; AFast: Boolean); // @008A5464
    procedure ExportToBinStream(Stream: TStream);
    procedure ImportFromBinStream(Stream: TStream);
    procedure DoInitState; // @008A5E80
    procedure DoSaveState; // @008A5EB4
    procedure DoLoadState; // @008A5EE8
    procedure DoLoadFullState; // @008A5F1C
    procedure LoadSeasonSetTiles;
    procedure GenerateUniqueID; // @008A5F50
    property Project: TObject read FProject write FProject;
    property RenderTree: TXRenderTree read GetRenderTree; // ?
    property SpacePartition: TXSpacePartition read GetSpacePartition; // ?
    property Terrain: TXTerrain read GetTerrain; // ?
    property CameraList: TXCameraList read GetCameraList; // ?
    property Resource: TXResource read GetResource; // ?
    property SoundVolumes: TXSoundVolumes read GetSoundVolumes; // ?
    property BaseControl: TXBaseControl read GetBaseControl; // ?
    property CameraTracks: TXCameraTrackList read FCameraTracks write FCameraTracks; // ?
    property CellSize: Single read FCellSize write FCellSize; // ?
    property CoverManager: TXCoverManager read FCoverManager write FCoverManager; // ?
    property DecalManager: TXDecalManager read FDecalManager write FDecalManager; // ?
    property Height: Integer read FHeight write SetHeight;
    property InfoStructReset: Boolean read FInfoStructReset write FInfoStructReset; // ?
    property InfoStructStore: Boolean read FInfoStructStore write FInfoStructStore; // ?
    property InitState: string read FInitState write FInitState; // ?
    property LoadFullState: string read FLoadFullState write FLoadFullState; // ?
    property LoadState: string read FLoadState write FLoadState; // ?
    property ParserSelectMap: TOSWParserStruct read FParserSelectMap write FParserSelectMap; // ?
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write FPHDRCollection; // ?
    property SaveState: string read FSaveState write FSaveState; // ?
    property Scenario: TOSWUpdateAbleComponent read FScenario write FScenario; // ?
    property SeasonSet: TXSeasonSet read FSeasonSet write SetSeasonSet;
    property StackStore: Boolean read FStackStore write FStackStore; // ?
    property StateMachine: TXStateMachine read FStateMachine write FStateMachine; // ?
    property StateMachineReset: Boolean read FStateMachineReset write FStateMachineReset; // ?
    property StateMachineStore: Boolean read FStateMachineStore write FStateMachineStore; // ?
    property TriggerManager: TXTriggerManager read FTriggerManager write FTriggerManager; // ?
    property WaterFields: TObject read FWaterFields write FWaterFields; // ?
    property WaterManager: TXWaterManager read FWaterManager write FWaterManager; // ?
    property Width: Integer read FWidth write SetWidth;
    property World: TXWorld read FWorld write FWorld;
    property WorldResolution: Byte read Member0046 write SetWorldResolution; // ?
    property SpacePartitionStep: Single read FCellSize write SetSpacePartitionStep; // ?
    property AmbientSound: TXAmbientThreadCollection write SetAmbientSound; // ?
  end;


implementation

uses
  OSWScene, XMisc, XTerrainData, XCliff, XSeasonType;

procedure TXMap.SetWorldResolution(Value: Byte); {@008A4400}
begin
end;

procedure TXMap.SetSpacePartitionStep(Value: Single); {@008A444C}
begin
end;

procedure TXMap.DoTerrainDataChange(Value, Value2: Single); {@008A449C}
begin
end;

procedure TXMap.DoSeasonSetChanged; {@008A45A4}
begin
end;

procedure TXMap.SetSeasonSet(ASeasonSet: TXSeasonSet); {@008A4614}
begin
end;

procedure TXMap.SetWidth(Value: Integer); {@008A471C}
begin
end;

procedure TXMap.SetHeight(Value: Integer); {@008A4738}
begin
end;

constructor TXMap.Create(AOwner: TObject); {@008A4754}
begin
end;

destructor TXMap.Destroy; {@008A4BA0}
begin
end;

procedure TXMap.SetSize(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single); {@008A4C38}
begin
end;

procedure TXMap.SetSpacePartitionSize(AWidth, AHeight: Integer; ARes: Byte; ACellSize: Single); {@008A4DB0}
begin
end;

procedure TXMap.NewMap(AWidth, AHeight: Integer; AOption: Byte); {@008A4F18}
begin
end;

function TXMap.GetRenderTree: TXRenderTree; {@008A4F84}
begin
end;

function TXMap.GetSpacePartition: TXSpacePartition; {@008A4F90}
begin
end;

function TXMap.GetTerrain: TXTerrain; {@008A4FA4}
begin
end;

function TXMap.GetCameraList: TXCameraList; {@008A4FB8}
begin
end;

function TXMap.GetResource: TXResource; {@008A4FCC}
begin
end;

function TXMap.GetSoundVolumes: TXSoundVolumes; {@008A4FD4}
begin
end;

procedure TXMap.SetAmbientSound(Value: TXAmbientThreadCollection); {@008A4FE8}
begin
end;

function TXMap.GetBaseControl: TXBaseControl; {@008A4FF0}
begin
end;

procedure TXMap.Prepare; {@008A5004}
begin
end;

procedure TXMap.Reset; {@008A5020}
begin
end;

procedure TXMap.SaveToBinFile(const S: string);
begin
end;

procedure TXMap.SaveToBinStream(Stream: TStream); {@008A50E8}
begin
end;

procedure TXMap.LoadFromBinFile(const S: string);
begin
end;

procedure TXMap.LoadFromBinStream(Stream: TStream; AFast: Boolean); {@008A5464}
begin
end;

procedure TXMap.ExportToBinStream(Stream: TStream);
var
  X, Y, Tag: Integer;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, 'TerrainMapBegin');
    Stream.Write(FWidth, SizeOf(FWidth));
    Stream.Write(FHeight, SizeOf(FHeight));
    Stream.Write(Member0046, SizeOf(Member0046));
    Stream.Write(FCellSize, SizeOf(FCellSize));
    for Y := 0 to FWorld.FHeight - 1 do
      for X := 0 to FWorld.FWidth - 1 do
      begin
        Tag := FWorld.FCells[Y][X].FTag;
        Stream.Write(Tag, SizeOf(Tag));
      end;
    GetTerrain.SaveAsBinary(Stream);
    FSeasonSet.SaveAsBinary(Stream);
    FDecalManager.SaveToBinStream(Stream);
    FWaterManager.SaveToBinStream(Stream);
    SaveStrStream(Stream, 'TerrainMapEnd');
  end;
end;

procedure TXMap.ImportFromBinStream(Stream: TStream);
var
  Flag: Byte;
  Width, Height: Integer;
  CellSize: Single;
  Y, X, Tag: Integer;
  SeasonSet: TXSeasonSet;
begin
  SeasonSet := TXSeasonSet.Create;
  SeasonSet.SetTerrainSetLibrary(FSeasonSet.FTerrainSetLibrary);
  if Stream <> nil then
  begin
    if SeekToEndOfStrStream(Stream, 'TerrainMapBegin') then
    begin
      if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
        GetRenderTree.Scene.BeginUpdate;
      FDecalManager.Clear;
      Stream.Read(Width, SizeOf(Width));
      Stream.Read(Height, SizeOf(Height));
      Stream.Read(Flag, SizeOf(Flag));
      Stream.Read(CellSize, SizeOf(CellSize));
      if (Width = FWidth) and (Height = FHeight) then
      begin
        for Y := 0 to FWorld.FHeight - 1 do
          for X := 0 to FWorld.FWidth - 1 do
          begin
            Stream.Read(Tag, SizeOf(Tag));
            FWorld.FCells[Y][X].FTag := Tag;
          end;
        FWorld.FPathGridDirty := True;
        GetTerrain.LoadAsBinary(Stream, False);
        FWorld.UpdateMapData(Self);
        FWorld.RecalcAllQuadTrees;
        SeasonSet.LoadAsBinary(Stream);
        FSeasonSet.FSeasonSetLibrary.GetSet(SeasonSet.FName).SetDefaultIndex(SeasonSet.FSeasonIndex);
        SetSeasonSet(FSeasonSet.FSeasonSetLibrary.GetSet(SeasonSet.FName));
        GetTerrain.SetTerrainSet(FSeasonSet.GetDefaultSeason);
        FSeasonSet.FTerrainSetLibrary.FCliffBlockSetLibrary.Unload;
        GetTerrain.Update;
        FDecalManager.LoadFromBinStream(Stream);
        FWaterManager.LoadFromBinStream(Stream);
        if (GetRenderTree <> nil) and (GetRenderTree.Scene <> nil) then
          GetRenderTree.Scene.EndUpdate;
      end;
      SeekToEndOfStrStream(Stream, 'TerrainMapEnd');
    end
    else
      Exit;
  end;
  SeasonSet.Destroy;
end;

procedure TXMap.DoInitState; {@008A5E80}
begin
end;

procedure TXMap.DoSaveState; {@008A5EB4}
begin
end;

procedure TXMap.DoLoadState; {@008A5EE8}
begin
end;

procedure TXMap.DoLoadFullState; {@008A5F1C}
begin
end;

procedure TXMap.LoadSeasonSetTiles;
begin
end;

procedure TXMap.GenerateUniqueID; {@008A5F50}
begin
end;

end.
