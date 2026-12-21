unit XProperty;
{$I oc3.inc}

{ The property blocks of the game objects (native unit XProperty). Ported from this repository's decomp/ recovery
  and the disassembly of decomp/game-g/cossacks.exe; method names from the symbols of the Linux build of the game.

  Field layout: port/decl/XProperty.pas (offsets in the comments are those of the 32-bit original).
  Virtual slots of TXBaseProperty (VMT 0x836BB8), declared below in this order:
    00 LoadFromStruct, 04 SaveToStruct, 08 Create, 0C Assign, 10 AssignDynamic, 14 GetClassName,
    18 SaveToBinStream, 1C LoadFromBinStream.
  Binary streams (saves, replays): every field is written with its original size and order.
  Routines other units call by address are also exported as Sub_<VA>. }

interface

uses Classes, SysUtils, Types, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, XCmd, XCollisionMask,
  XTypes, XAnimation, OSWVectorFileObjects, OSWTexture, dsBase, XStateMachineLibrary, XStateMachine;

type
  TXProperties = class;
  TXBaseProperty = class;
  TXPropertyClass = class of TXBaseProperty;

  { option names of the minimap property (typed constant 0x8FA7C4) }
  TXMiniMapOption = (mmvoNone, mmvoObject, mmvoPoint, mmvoBox, mmvoCircle, mmvoFillBox, mmvoFillCircle,
    mmvoMiniMapIcon);

  TXBaseProperty = class(TObject)
  private
    FOwner: TXProperties;                      { 04 }
  public { f2: read by XPlayer }
    FEnabled: Boolean;                         { 08 }
  private
    FStatic: Boolean;                          { 09 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; virtual;          { 0x83959C }
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; virtual;            { 0x8394E8 }
    constructor Create(AOwner: TXProperties); virtual;                             { 0x839408 }
    procedure Assign(Source: TXBaseProperty); virtual;                             { 0x839454 }
    function AssignDynamic(Source: TXBaseProperty): Boolean; virtual;              { 0x839468 }
    function GetClassName: AnsiString; virtual;                                    { 0x83947C }
    procedure SaveToBinStream(Stream: TStream); virtual;                           { 0x839488 }
    procedure LoadFromBinStream(Stream: TStream); virtual;                         { 0x8394B8 }
    destructor Destroy; override;                                                  { 0x83942C }
    property Owner: TXProperties read FOwner;
    property Enabled: Boolean read FEnabled write FEnabled;
    property Static: Boolean read FStatic write FStatic;
  end;

  TXMainProperty = class(TXBaseProperty)
  private
    FCustomName: String;                       { 0C }
    FRaceName: String;                         { 10 }
    FBaseName: String;                         { 14 }
    FPlayerID: Integer;                        { 18 }
    FPlayerName: String;                       { 1C }
    FPriority: Integer;                        { 20 }
    FPlayableObject: Boolean;                  { 24 }
    FStaticObject: Boolean;                    { 25 }
    FTargetObject: Boolean;                    { 26 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    property CustomName: String read FCustomName write FCustomName;
    property RaceName: String read FRaceName write FRaceName;
    property BaseName: String read FBaseName write FBaseName;
    property PlayerID: Integer read FPlayerID write FPlayerID;
    property PlayerName: String read FPlayerName write FPlayerName;
    property Priority: Integer read FPriority write FPriority;
    property PlayableObject: Boolean read FPlayableObject write FPlayableObject;
    property StaticObject: Boolean read FStaticObject write FStaticObject;
    property TargetObject: Boolean read FTargetObject write FTargetObject;
  end;

  TXDebugProperty = class(TXBaseProperty)
  private
    FDebugShowAxes: Boolean;                   { 0C }
    FDebugShowBoundingBox: Boolean;            { 0D }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    property DebugShowAxes: Boolean read FDebugShowAxes write FDebugShowAxes;
    property DebugShowBoundingBox: Boolean read FDebugShowBoundingBox write FDebugShowBoundingBox;
  end;

  TXDesignProperty = class(TXBaseProperty)
  private
    FVisibleAtDesignTime: Boolean;             { 0C }
    FDesignPriority: Integer;                  { 10 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    property VisibleAtDesignTime: Boolean read FVisibleAtDesignTime write FVisibleAtDesignTime;
    property DesignPriority: Integer read FDesignPriority write FDesignPriority;
  end;

  TXStringProperty = class(TXBaseProperty)
  public { private in the native class; read by XDScriptGameObject }
    FCategorieName: String;                    { 0C }
    FDescription: String;                      { 10 }
    FClassification: TStringList;              { 14 }
    FStringTag: Integer;                       { 18 }
    procedure SetClassification(Value: TStringList);                               { 0x83A234 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property CategorieName: String read FCategorieName write FCategorieName;
    property Description: String read FDescription write FDescription;
    property Classification: TStringList read FClassification write SetClassification;
    property StringTag: Integer read FStringTag write FStringTag;
  end;

  TXSoundProperty = class(TXBaseProperty)
  private
    FSoundLibraryName: String;                 { 0C }
    FSoundSourceName: String;                  { 10 }
    FSoundRadius: Single;                      { 14 }
    FSoundVolume: Single;                      { 18 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property SoundLibraryName: String read FSoundLibraryName write FSoundLibraryName;
    property SoundSourceName: String read FSoundSourceName write FSoundSourceName;
    property SoundRadius: Single read FSoundRadius write FSoundRadius;
    property SoundVolume: Single read FSoundVolume write FSoundVolume;
  end;

  TXDispersitionProperty = class(TXBaseProperty)
  private
    FRandomDispersition: Boolean;              { 0C }
    FDefaultDispersition: Single;              { 10 }
    FMaxDispersition: Single;                  { 14 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property RandomDispersition: Boolean read FRandomDispersition write FRandomDispersition;
    property DefaultDispersition: Single read FDefaultDispersition write FDefaultDispersition;
    property MaxDispersition: Single read FMaxDispersition write FMaxDispersition;
  end;

  TXDecalProperty = class(TXBaseProperty)
  private
    FRandomDecal: Boolean;                     { 0C }
    FDefaultDecalName: String;                 { 10 }
    FAutoDestroyDecal: Boolean;                { 14 }
    FDecalLibraryNames: TStrings;              { 18 }
    procedure SetDecalLibraryNames(Value: TStrings);                               { 0x844C7C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property RandomDecal: Boolean read FRandomDecal write FRandomDecal;
    property DefaultDecalName: String read FDefaultDecalName write FDefaultDecalName;
    property AutoDestroyDecal: Boolean read FAutoDestroyDecal write FAutoDestroyDecal;
    property DecalLibraryNames: TStrings read FDecalLibraryNames write SetDecalLibraryNames;
  end;

  TXChildProperty = class;
  TXMeshChildrenProperty = class;
  TXMeshMaterialProperty = class;

  TXAutoChildrenProperty = class(TXBaseProperty)
  private
    FMeshList: TPersistentObjectList;          { 0C }
    FCustom: Boolean;                          { 10 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    procedure SetMeshList(Value: TPersistentObjectList);                           { 0x8441E0 }
    function Add: TXMeshChildrenProperty;                                          { 0x844234 }
    function Get(Index: Integer): TXMeshChildrenProperty;                          { 0x844258 }
    procedure Clear;                                                               { 0x84427C }
    function Count: Integer;                                                       { 0x8442B0 }
    property MeshList: TPersistentObjectList read FMeshList write SetMeshList;
    property Custom: Boolean read FCustom write FCustom;
    procedure Sub_008441E0(Value: TPersistentObjectList); inline;
    function Sub_00844234: TXMeshChildrenProperty; inline;
    function Sub_00844258(Index: Integer): TXMeshChildrenProperty; inline;
    procedure Sub_0084427C; inline;
    function Sub_008442B0: Integer; inline;
  end;

  TXCmdsProperty = class(TXBaseProperty)
  private
    FCmds: TXCmds;                             { 0C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property Cmds: TXCmds read FCmds;
  end;

  TXActorProperty = class(TXBaseProperty)
  private
    FLODActorName: String;                     { 0C }
    FRandomMeshName: Boolean;                  { 10 }
    FDefaultMeshName: String;                  { 14 }
    FUseableMeshes: TBooleanDynArray;          { 18 }
    FUseParentTLFToPosition: Boolean;          { 1C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    function GetUseableMesh(Index: Integer): Boolean;                              { 0x83E290 }
    procedure SetUseableMesh(Index: Integer; Value: Boolean);                      { 0x83E2B4 }
    function GetCountUseableMeshes: Integer;                                       { 0x83E2E0 }
    procedure SetCountUseableMeshes(Value: Integer);                               { 0x83E2EC }
    property LODActorName: String read FLODActorName write FLODActorName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName;
    property DefaultMeshName: String read FDefaultMeshName write FDefaultMeshName;
    property CountUseableMeshes: Integer read GetCountUseableMeshes write SetCountUseableMeshes;
    property UseableMeshes[Index: Integer]: Boolean read GetUseableMesh write SetUseableMesh;
    property UseParentTLFToPosition: Boolean read FUseParentTLFToPosition write FUseParentTLFToPosition;
    function Sub_0083E290(Index: Integer): Boolean; inline;
    procedure Sub_0083E2B4(Index: Integer; Value: Boolean); inline;
  end;

  TXMaterialProperty = class(TXBaseProperty)
  private
    FMeshMaterials: TPersistentObjectList;     { 0C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    function GetMeshMaterial(Index: Integer): TXMeshMaterialProperty;              { 0x83F060 }
    function GetMeshMaterialsCount: Integer;                                       { 0x83F088 }
    procedure SetMeshMaterialsCount(Value: Integer);                               { 0x83F090 }
    function MeshMaterialsAdd: TXMeshMaterialProperty;                             { 0x83F348 }
    procedure MeshMaterialsClear;                                                  { 0x83F36C }
    property MeshMaterials[Index: Integer]: TXMeshMaterialProperty read GetMeshMaterial;
    property MeshMaterialsCount: Integer read GetMeshMaterialsCount write SetMeshMaterialsCount;
    function Sub_0083F060(Index: Integer): TXMeshMaterialProperty; inline;
    function Sub_0083F348: TXMeshMaterialProperty; inline;
    procedure Sub_0083F36C; inline;
  end;

  TXMeshChildrenProperty = class(TXBaseProperty)
  private
    FChildren: TPersistentObjectList;          { 0C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    procedure SetChildren(Value: TPersistentObjectList);                           { 0x843BAC }
    function Add: TXChildProperty;                                                 { 0x843DE0 }
    function Get(Index: Integer): TXChildProperty;                                 { 0x843E04 }
    procedure Clear;                                                               { 0x843E28 }
    function Count: Integer;                                                       { 0x843E5C }
    property Children: TPersistentObjectList read FChildren write SetChildren;
    procedure Sub_00843BAC(Value: TPersistentObjectList); inline;
    function Sub_00843DE0: TXChildProperty; inline;
    function Sub_00843E04(Index: Integer): TXChildProperty; inline;
    procedure Sub_00843E28; inline;
    function Sub_00843E5C: Integer; inline;
  end;

  TXMoveProperty = class(TXBaseProperty)
  private
    FMoveStep: Single;                       { 0C }
    FMoveStepInterval: Integer;              { 10 }
    FEpsilonDistance: Single;                { 14 }
    FVirtualDirection: TAffineVector;        { 18 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property MoveStep: Single read FMoveStep write FMoveStep;
    property MoveStepInterval: Integer read FMoveStepInterval write FMoveStepInterval;
    property EpsilonDistance: Single read FEpsilonDistance write FEpsilonDistance;
    property VirtualDirection: TAffineVector read FVirtualDirection write FVirtualDirection;
  end;

  TXRotateProperty = class(TXBaseProperty)
  private
    FTurnStepInterval: Integer;              { 0C }
    FTurnStep: Single;                       { 10 }
    FEpsilonAngle: Single;                   { 14 }
    FVirtualUp: TAffineVector;               { 18 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property TurnStepInterval: Integer read FTurnStepInterval write FTurnStepInterval;
    property TurnStep: Single read FTurnStep write FTurnStep;
    property EpsilonAngle: Single read FEpsilonAngle write FEpsilonAngle;
    property VirtualUp: TAffineVector read FVirtualUp write FVirtualUp;
  end;

  TXOffsetProperty = class(TXBaseProperty)
  public { t1b: read by XDScriptGameObject }
    FOffset: TAffineVector;                  { 0C }
    FAutoOffset: Boolean;                    { 18 }
    FOffsetCollideOption: Byte;              { 19 }
    FAutoExt: Boolean;                       { 1A }
    FAutoPlateauTerrain: Boolean;            { 1B }
    FAutoPlateauTerrainRadius: Single;       { 1C }
    FAutoNormalizeTerrain: Boolean;          { 20 }
    FAutoDirectToCenter: Boolean;            { 21 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property Offset: TAffineVector read FOffset write FOffset;
    property AutoOffset: Boolean read FAutoOffset write FAutoOffset;
    property OffsetCollideOption: Byte read FOffsetCollideOption write FOffsetCollideOption;
    property AutoExt: Boolean read FAutoExt write FAutoExt;
    property AutoPlateauTerrain: Boolean read FAutoPlateauTerrain write FAutoPlateauTerrain;
    property AutoPlateauTerrainRadius: Single read FAutoPlateauTerrainRadius write FAutoPlateauTerrainRadius;
    property AutoNormalizeTerrain: Boolean read FAutoNormalizeTerrain write FAutoNormalizeTerrain;
    property AutoDirectToCenter: Boolean read FAutoDirectToCenter write FAutoDirectToCenter;
  end;

  TXScaleProperty = class(TXBaseProperty)
  public { t1b: read by XDScriptGameObject }
    FDefaultScale: TAffineVector;            { 0C }
    FRandomScale: Boolean;                   { 18 }
    FMinScaleFactor: Single;                 { 1C }
    FMaxScaleFactor: Single;                 { 20 }
    FDefaultScaleFactor: Single;             { 24 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property DefaultScale: TAffineVector read FDefaultScale write FDefaultScale;
    property RandomScale: Boolean read FRandomScale write FRandomScale;
    property MinScaleFactor: Single read FMinScaleFactor write FMinScaleFactor;
    property MaxScaleFactor: Single read FMaxScaleFactor write FMaxScaleFactor;
    property DefaultScaleFactor: Single read FDefaultScaleFactor write FDefaultScaleFactor;
  end;

  TXDirectionUpProperty = class(TXBaseProperty)
  private
    FDefaultDirection: TVector;              { 0C }
    FDefaultUp: TVector;                     { 1C }
    FRandomPitchAngle: Boolean;              { 2C }
    FDefaultPitchAngle: Single;              { 30 }
    FDeltaPitchAngle: Single;                { 34 }
    FRandomRollAngle: Boolean;               { 38 }
    FDefaultRollAngle: Single;               { 3C }
    FDeltaRollAngle: Single;                 { 40 }
    FRandomTurnAngle: Boolean;               { 44 }
    FDefaultTurnAngle: Single;               { 48 }
    FDeltaTurnAngle: Single;                 { 4C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property DefaultDirection: TVector read FDefaultDirection write FDefaultDirection;
    property DefaultUp: TVector read FDefaultUp write FDefaultUp;
    property RandomPitchAngle: Boolean read FRandomPitchAngle write FRandomPitchAngle;
    property DefaultPitchAngle: Single read FDefaultPitchAngle write FDefaultPitchAngle;
    property DeltaPitchAngle: Single read FDeltaPitchAngle write FDeltaPitchAngle;
    property RandomRollAngle: Boolean read FRandomRollAngle write FRandomRollAngle;
    property DefaultRollAngle: Single read FDefaultRollAngle write FDefaultRollAngle;
    property DeltaRollAngle: Single read FDeltaRollAngle write FDeltaRollAngle;
    property RandomTurnAngle: Boolean read FRandomTurnAngle write FRandomTurnAngle;
    property DefaultTurnAngle: Single read FDefaultTurnAngle write FDefaultTurnAngle;
    property DeltaTurnAngle: Single read FDeltaTurnAngle write FDeltaTurnAngle;
  end;

  TXCollisionMaskProperty = class(TXBaseProperty)
  private
    FPriority: Integer;                          { 0C }
    FNullPriority: Integer;                      { 10 }
    FRotate: Integer;                            { 14 }
    FScaleFactor: Single;                        { 18 }
    FReflect: Boolean;                           { 1C }
    FMask: TXCollisionMask;                      { 20 }
    FTransformMaskOptions: TXCollisionTransformMaskOptions; { 24 }
    FTransformChildrenMaskOptions: TXCollisionTransformMaskOptions; { 25 }
    FLayerOptions: TXCollisionLayerOptions;      { 26 }
    FOptions: TXCollisionOptions;                { 27 }
    FChildrenOptions: TXCollisionOptions;        { 28 }
    FTestTypeOption: TXCollisionTestTypeOption;  { 29 }
    FTestPriorityOption: TXCollisionTestPriorityOption; { 2A }
    FTestClassificationUnitOption: TXCollisionTestUnitOption; { 2B }
    FTestClassificationUnitList: TStrings;       { 2C }
    FTestBaseNameUnitOption: TXCollisionTestUnitOption; { 30 }
    FTestBaseNameUnitList: TStrings;             { 34 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    procedure SetMask(Value: TXCollisionMask);                                     { 0x83B0E4 }
    function GetTestClassificationUnitList: TStrings;                              { 0x83B0F0 }
    procedure SetTestClassificationUnitList(Value: TStrings);                      { 0x83B0F4 }
    function GetTestBaseNameUnitList: TStrings;                                    { 0x83B104 }
    procedure SetTestBaseNameUnitList(Value: TStrings);                            { 0x83B108 }
    procedure SetReflect(Value: Boolean);                                          { 0x83B118 }
    property Priority: Integer read FPriority write FPriority;
    property NullPriority: Integer read FNullPriority write FNullPriority;
    property Rotate: Integer read FRotate write FRotate;
    property ScaleFactor: Single read FScaleFactor write FScaleFactor;
    property Reflect: Boolean read FReflect write SetReflect;
    property Mask: TXCollisionMask read FMask write SetMask;
    property TransformMaskOptions: TXCollisionTransformMaskOptions read FTransformMaskOptions write FTransformMaskOptions;
    property TransformChildrenMaskOptions: TXCollisionTransformMaskOptions read FTransformChildrenMaskOptions write FTransformChildrenMaskOptions;
    property LayerOptions: TXCollisionLayerOptions read FLayerOptions write FLayerOptions;
    property Options: TXCollisionOptions read FOptions write FOptions;
    property ChildrenOptions: TXCollisionOptions read FChildrenOptions write FChildrenOptions;
    property TestTypeOption: TXCollisionTestTypeOption read FTestTypeOption write FTestTypeOption;
    property TestPriorityOption: TXCollisionTestPriorityOption read FTestPriorityOption write FTestPriorityOption;
    property TestClassificationUnitOption: TXCollisionTestUnitOption read FTestClassificationUnitOption write FTestClassificationUnitOption;
    property TestClassificationUnitList: TStrings read GetTestClassificationUnitList write SetTestClassificationUnitList;
    property TestBaseNameUnitOption: TXCollisionTestUnitOption read FTestBaseNameUnitOption write FTestBaseNameUnitOption;
    property TestBaseNameUnitList: TStrings read GetTestBaseNameUnitList write SetTestBaseNameUnitList;
  end;

  TXFrameAnimationProperty = class(TXBaseProperty)
  private
    FDefaultFrameAnimationName: String;          { 0C }
    FDefaultFrameAnimationMode: TActorAnimationMode; { 10 }
    FFrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption; { 11 }
    FFrameAnimationSwitchChildren: Boolean;      { 12 }
    FDefaultFrameAnimationCycles: String;        { 14 }
    FFrameAnimationCyclesLibName: String;        { 18 }
    FRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation; { 1C }
    FRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; { 1D }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property DefaultFrameAnimationName: String read FDefaultFrameAnimationName write FDefaultFrameAnimationName;
    property DefaultFrameAnimationMode: TActorAnimationMode read FDefaultFrameAnimationMode write FDefaultFrameAnimationMode;
    property FrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption read FFrameAnimationSynchronizeOption write FFrameAnimationSynchronizeOption;
    property FrameAnimationSwitchChildren: Boolean read FFrameAnimationSwitchChildren write FFrameAnimationSwitchChildren;
    property DefaultFrameAnimationCycles: String read FDefaultFrameAnimationCycles write FDefaultFrameAnimationCycles;
    property FrameAnimationCyclesLibName: String read FFrameAnimationCyclesLibName write FFrameAnimationCyclesLibName;
    property RandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimationCycles write FRandomOffsetFrameAnimationCycles;
    property RandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimation write FRandomOffsetFrameAnimation;
  end;

  TXChildProperty = class(TXBaseProperty)
  private
    FBaseName: String;                       { 0C }
    FRaceName: String;                       { 10 }
    FDefaultMeshName: String;                { 14 }
    FRandomMeshName: Boolean;                { 18 }
    FMesh: TStringList;                      { 1C }
    FDefaultMaterialName: String;            { 20 }
    FRandomMaterialName: Boolean;            { 24 }
    FMaterials: TStringList;                 { 28 }
    FOption: Byte;                           { 2C }
    FStartStateName: String;                 { 30 }
    FUseable: Boolean;                       { 34 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    property BaseName: String read FBaseName write FBaseName;
    property RaceName: String read FRaceName write FRaceName;
    property DefaultMeshName: String read FDefaultMeshName write FDefaultMeshName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName;
    property Mesh: TStringList read FMesh;
    property DefaultMaterialName: String read FDefaultMaterialName write FDefaultMaterialName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property Materials: TStringList read FMaterials;
    property Option: Byte read FOption write FOption;
    property StartStateName: String read FStartStateName write FStartStateName;
    property Useable: Boolean read FUseable write FUseable;
  end;

  TXMeshMaterialProperty = class(TXBaseProperty)
  public { private in the native class; read by XDScriptGameObject }
    FDefaultMaterialName: String;            { 0C }
    FRandomMaterialName: Boolean;            { 10 }
    FUseableMaterials: TStringList;          { 14 }
    FUseSeasonMaterial: Boolean;             { 18 }
    FUseableSummerMaterials: TStringList;    { 1C }
    FUseableAutumnMaterials: TStringList;    { 20 }
    FUseableWinterMaterials: TStringList;    { 24 }
    FUseableSpringMaterials: TStringList;    { 28 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    { AssignDynamic: the base routine (VMT slot $10 = 0x839468) }
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    function GetUseableMaterials: TStrings;                                        { 0x83E724 }
    procedure SetUseableMaterials(Value: TStrings);                                { 0x83E728 }
    procedure SetUseableSummerMaterials(Value: TStrings);                          { 0x83E738 }
    procedure SetUseableAutumnMaterials(Value: TStrings);                          { 0x83E748 }
    procedure SetUseableWinterMaterials(Value: TStrings);                          { 0x83E758 }
    procedure SetUseableSpringMaterials(Value: TStrings);                          { 0x83E768 }
    property DefaultMaterialName: String read FDefaultMaterialName write FDefaultMaterialName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property UseableMaterials: TStrings read GetUseableMaterials write SetUseableMaterials;
    property UseSeasonMaterial: Boolean read FUseSeasonMaterial write FUseSeasonMaterial;
    property UseableSummerMaterials: TStringList read FUseableSummerMaterials;
    property UseableAutumnMaterials: TStringList read FUseableAutumnMaterials;
    property UseableWinterMaterials: TStringList read FUseableWinterMaterials;
    property UseableSpringMaterials: TStringList read FUseableSpringMaterials;
  end;

  TXSelectionProperty = class(TXBaseProperty)
  private
    FSelectionOption: TXSelectionOption;         { 0C }
    FSelectionSize: Single;                      { 10 }
    FSelectionOffsetY: Single;                   { 14 }
    FSelectionAutoScale: Boolean;                { 18 }
    FSelectionTerrainCollide: Boolean;           { 19 }
    FSelectionWidth: Single;                     { 1C }
    FSelectionColor: TOSWColor;                  { 20 }
    FMaterialName: String;                       { 24 }
    FMaterialLibraryName: String;                { 28 }
    FMaterial: TOSWMaterial;                     { 2C }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    procedure SetSelectionColor(Value: TOSWColor);                                 { 0x8446E0 }
    property SelectionOption: TXSelectionOption read FSelectionOption write FSelectionOption;
    property SelectionSize: Single read FSelectionSize write FSelectionSize;
    property SelectionOffsetY: Single read FSelectionOffsetY write FSelectionOffsetY;
    property SelectionAutoScale: Boolean read FSelectionAutoScale write FSelectionAutoScale;
    property SelectionTerrainCollide: Boolean read FSelectionTerrainCollide write FSelectionTerrainCollide;
    property SelectionWidth: Single read FSelectionWidth write FSelectionWidth;
    property SelectionColor: TOSWColor read FSelectionColor write SetSelectionColor;
    property MaterialName: String read FMaterialName write FMaterialName;
    property MaterialLibraryName: String read FMaterialLibraryName write FMaterialLibraryName;
    property Material: TOSWMaterial read FMaterial;
  end;

  TXStateMachineProperty = class(TXBaseProperty)
  private
  public { f2: read by XPlayer }
    FActive: Boolean;                            { 0C }
  public { private in the native class; read by XDScriptGameObject }
    FStateMachine: TXStateMachine;               { 10 }
    FInitStateName: String;                      { 14 }
    FDestroyStateName: String;                   { 18 }
    FDesignInitStateName: String;                { 1C }
  public { f2: read by XPlayer }
    FProgressOption: TXStateMachineProgressOption; { 20 }
  public { private in the native class; read by XDScriptGameObject }
    FProgressChildOption: TXStateMachineProgressChildrenOption; { 21 }
  public { f2: read by XPlayer }
    FInterval: Integer;                          { 24 }
  public { private in the native class; read by XDScriptGameObject }
    FBeforeSaveStateName: String;                { 28 }
    FBeforeSaveStateIndex: Integer;              { 2C }
    FAfterLoadStateName: String;                 { 30 }
    FAfterLoadStateIndex: Integer;               { 34 }
    FInLoadStateName: String;                    { 38 }
    FInLoadStateIndex: Integer;                  { 3C }
    FTagChangedStateName: String;                { 40 }
    FTagChangedStateIndex: Integer;              { 44 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    function GetAfterLoadStateIndex: Integer;                                      { 0x83FAEC }
    function GetInLoadStateIndex: Integer;                                         { 0x83FB2C }
    function GetTagChangedStateIndex: Integer;                                     { 0x83FB6C }
    procedure SetTagChangedStateName(const Value: AnsiString);                     { 0x83FB88 }
    function GetBeforeSaveStateIndex: Integer;                                     { 0x83FBA4 }
    procedure SetStateMachine(Value: TXStateMachine);                              { 0x83FBE4 }
    property Active: Boolean read FActive write FActive;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property InitStateName: String read FInitStateName write FInitStateName;
    property DestroyStateName: String read FDestroyStateName write FDestroyStateName;
    property DesignInitStateName: String read FDesignInitStateName write FDesignInitStateName;
    property ProgressOption: TXStateMachineProgressOption read FProgressOption write FProgressOption;
    property ProgressChildOption: TXStateMachineProgressChildrenOption read FProgressChildOption write FProgressChildOption;
    property Interval: Integer read FInterval write FInterval;
    property BeforeSaveStateName: String read FBeforeSaveStateName write FBeforeSaveStateName;
    property BeforeSaveStateIndex: Integer read GetBeforeSaveStateIndex;
    property AfterLoadStateName: String read FAfterLoadStateName write FAfterLoadStateName;
    property AfterLoadStateIndex: Integer read GetAfterLoadStateIndex;
    property InLoadStateName: String read FInLoadStateName write FInLoadStateName;
    property InLoadStateIndex: Integer read GetInLoadStateIndex;
    property TagChangedStateName: String read FTagChangedStateName write SetTagChangedStateName;
    property TagChangedStateIndex: Integer read GetTagChangedStateIndex;
  end;

  TXPFXProperty = class(TXBaseProperty)
  private
    FLibSourceID: Integer;                       { 0C }
    FLibSourceName: String;                      { 10 }
    FLibManagerName: String;                     { 14 }
    FBehaviourClass: String;                     { 18 }
    FBehaviourStruct: TObject;                   { 1C TOSWParserStruct }
    FEffectClass: String;                        { 20 }
    FEffectStruct: TObject;                      { 24 TOSWParserStruct }
    FBehavioursStored: Boolean;                  { 28 }
    FEffectsStored: Boolean;                     { 29 }
    FEffects: TObject;                           { 2C TOSWParserStruct }
    FBehaviours: TObject;                        { 30 TOSWParserStruct }
    FRunProg: TDSBaseObject;                     { 34 compiled RunCode }
    FRunCode: String;                            { 38 }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    destructor Destroy; override;
    procedure DoRunCode(Sender: TObject);                                          { 0x841568 }
    property LibSourceID: Integer read FLibSourceID write FLibSourceID;
    property LibSourceName: String read FLibSourceName write FLibSourceName;
    property LibManagerName: String read FLibManagerName write FLibManagerName;
    property BehaviourClass: String read FBehaviourClass write FBehaviourClass;
    property BehaviourStruct: TObject read FBehaviourStruct;
    property EffectClass: String read FEffectClass write FEffectClass;
    property EffectStruct: TObject read FEffectStruct;
    property BehavioursStored: Boolean read FBehavioursStored write FBehavioursStored;
    property EffectsStored: Boolean read FEffectsStored write FEffectsStored;
    property Effects: TObject read FEffects;
    property Behaviours: TObject read FBehaviours;
    property RunCode: String read FRunCode write FRunCode;
    procedure Sub_00841568(Sender: TObject); inline;
  end;

  TXCollisionMeshProperty = class(TXBaseProperty)
  public { private in the native class; read by XDScriptGameObject }
    FDetection: Boolean;                     { 0C }
    FRayCastIntersect: Boolean;              { 0D }
    FPriority: Integer;                      { 10 }
    FBoundingMode: Byte;                     { 14 }
    FBoundingData: Byte;                     { 15 }
    FBoundingSpace: Byte;                    { 16 }
    FCustomBoundingAABBMin: TAffineVector;   { 18 }
    FCustomBoundingAABBMax: TAffineVector;   { 24 }
    FCustomBoundingSphere: Single;           { 30 }
    FCollidedStateName: String;              { 34 }
    FUncollidedStateName: String;            { 38 }
    FUseCustAABBinSP: Boolean;               { 3C }
    FUseCameraCollision: Boolean;            { 3D }
    FUseNoSPCull: Boolean;                   { 3E }
    FUseCustTransformed: Boolean;            { 3F }
    FUncollideDelta: Single;                 { 40 }
    FRayCastUsingTLF: Boolean;               { 44 }
    FRayCastNotifyState: String;             { 48 }
    FCIEnabled: Boolean;                     { 4C }
    FCIMovable: Boolean;                     { 4D }
    FCIMass: Single;                         { 50 }
    FCIIntersectRadius: Single;              { 54 }
    FCIMaxDistKoef: Single;                  { 58 }
    FCIDeltaStep: Single;                    { 5C }
    FCIRotationSpeed: Single;                { 60 }
    FCIStuckAngle: Single;                   { 64 }
    FCIEpsilonAngle: Single;                 { 68 }
    FCIEpsilonShift: Single;                 { 6C }
    FCIEpsilonMove: Single;                  { 70 }
    FCIDistExtPointEpsilon: Single;          { 74 }
    FCIAvoidPointMaxAngle: Single;           { 78 }
    FCIMaxCollideCounter: Integer;           { 7C }
    FCIMaxProcessObject: Integer;            { 80 }
    FBVRayCastIntersect: Boolean;            { 84 }
    FBVUseTrackNode: Boolean;                { 85 }
    FBVTestEnabled: Boolean;                 { 86 }
    FBVTestShpereRadius: Single;             { 88 }
    FCollidedExecRQFr: Byte;                 { 8C }
    FCollidedExecRQFOVFr: Single;            { 90 }
    FCollidedExecMMNoneFr: Boolean;          { 94 }
    FCollidedExecRQEn: Byte;                 { 95 }
    FCollidedExecRQFOVEn: Single;            { 98 }
    FCollidedExecMMNoneEn: Boolean;          { 9C }
    FCollidedExecRQNl: Byte;                 { 9D }
    FCollidedExecRQFOVNl: Single;            { A0 }
    FCollidedExecMMNoneNl: Boolean;          { A4 }
    FUnCollidedExecRQFr: Byte;               { A5 }
    FUnCollidedExecRQFOVFr: Single;          { A8 }
    FUnCollidedExecRQTestAllFrontFr: Boolean; { AC }
    FUnCollidedExecMMNoneFr: Boolean;        { AD }
    FUnCollidedExecRQEn: Byte;               { AE }
    FUnCollidedExecRQFOVEn: Single;          { B0 }
    FUnCollidedExecMMNoneEn: Boolean;        { B4 }
    FUnCollidedExecRQNl: Byte;               { B5 }
    FUnCollidedExecRQFOVNl: Single;          { B8 }
    FUnCollidedExecMMNoneNl: Boolean;        { BC }
    FExecStateAsFunc: Boolean;               { BD }
    FCollidedStateCache: Pointer;            { C0 script function of CollidedStateName }
    FUncollidedStateCache: Pointer;          { C4 script function of UncollidedStateName }
  public
    function LoadFromStruct(AStruct: TOSWParserStruct): Boolean; override;
    function SaveToStruct(AStruct: TOSWParserStruct): Boolean; override;
    constructor Create(AOwner: TXProperties); override;
    procedure Assign(Source: TXBaseProperty); override;
    function AssignDynamic(Source: TXBaseProperty): Boolean; override;
    function GetClassName: AnsiString; override;
    procedure SaveToBinStream(Stream: TStream); override;
    procedure LoadFromBinStream(Stream: TStream); override;
    procedure SetCollidedStateName(const Value: AnsiString);                       { 0x83B90C }
    procedure SetUncollidedStateName(const Value: AnsiString);                     { 0x83B970 }
    procedure ResetAddress;                                                        { 0x83DED8 }
    procedure DoCollide(Sender: TObject);                                          { 0x83DEEC }
    procedure DoUncollide(Sender: TObject);                                        { 0x83DF44 }
    property Detection: Boolean read FDetection write FDetection;
    property RayCastIntersect: Boolean read FRayCastIntersect write FRayCastIntersect;
    property Priority: Integer read FPriority write FPriority;
    property BoundingMode: Byte read FBoundingMode write FBoundingMode;
    property BoundingData: Byte read FBoundingData write FBoundingData;
    property BoundingSpace: Byte read FBoundingSpace write FBoundingSpace;
    property CustomBoundingAABBMin: TAffineVector read FCustomBoundingAABBMin write FCustomBoundingAABBMin;
    property CustomBoundingAABBMax: TAffineVector read FCustomBoundingAABBMax write FCustomBoundingAABBMax;
    property CustomBoundingSphere: Single read FCustomBoundingSphere write FCustomBoundingSphere;
    property CollidedStateName: String read FCollidedStateName write SetCollidedStateName;
    property UncollidedStateName: String read FUncollidedStateName write SetUncollidedStateName;
    property UseCustAABBinSP: Boolean read FUseCustAABBinSP write FUseCustAABBinSP;
    property UseCameraCollision: Boolean read FUseCameraCollision write FUseCameraCollision;
    property UseNoSPCull: Boolean read FUseNoSPCull write FUseNoSPCull;
    property UseCustTransformed: Boolean read FUseCustTransformed write FUseCustTransformed;
    property UncollideDelta: Single read FUncollideDelta write FUncollideDelta;
    property RayCastUsingTLF: Boolean read FRayCastUsingTLF write FRayCastUsingTLF;
    property RayCastNotifyState: String read FRayCastNotifyState write FRayCastNotifyState;
    property CIEnabled: Boolean read FCIEnabled write FCIEnabled;
    property CIMovable: Boolean read FCIMovable write FCIMovable;
    property CIMass: Single read FCIMass write FCIMass;
    property CIIntersectRadius: Single read FCIIntersectRadius write FCIIntersectRadius;
    property CIMaxDistKoef: Single read FCIMaxDistKoef write FCIMaxDistKoef;
    property CIDeltaStep: Single read FCIDeltaStep write FCIDeltaStep;
    property CIRotationSpeed: Single read FCIRotationSpeed write FCIRotationSpeed;
    property CIStuckAngle: Single read FCIStuckAngle write FCIStuckAngle;
    property CIEpsilonAngle: Single read FCIEpsilonAngle write FCIEpsilonAngle;
    property CIEpsilonShift: Single read FCIEpsilonShift write FCIEpsilonShift;
    property CIEpsilonMove: Single read FCIEpsilonMove write FCIEpsilonMove;
    property CIDistExtPointEpsilon: Single read FCIDistExtPointEpsilon write FCIDistExtPointEpsilon;
    property CIAvoidPointMaxAngle: Single read FCIAvoidPointMaxAngle write FCIAvoidPointMaxAngle;
    property CIMaxCollideCounter: Integer read FCIMaxCollideCounter write FCIMaxCollideCounter;
    property CIMaxProcessObject: Integer read FCIMaxProcessObject write FCIMaxProcessObject;
    property BVRayCastIntersect: Boolean read FBVRayCastIntersect write FBVRayCastIntersect;
    property BVUseTrackNode: Boolean read FBVUseTrackNode write FBVUseTrackNode;
    property BVTestEnabled: Boolean read FBVTestEnabled write FBVTestEnabled;
    property BVTestShpereRadius: Single read FBVTestShpereRadius write FBVTestShpereRadius;
    property CollidedExecRQFr: Byte read FCollidedExecRQFr write FCollidedExecRQFr;
    property CollidedExecRQFOVFr: Single read FCollidedExecRQFOVFr write FCollidedExecRQFOVFr;
    property CollidedExecMMNoneFr: Boolean read FCollidedExecMMNoneFr write FCollidedExecMMNoneFr;
    property CollidedExecRQEn: Byte read FCollidedExecRQEn write FCollidedExecRQEn;
    property CollidedExecRQFOVEn: Single read FCollidedExecRQFOVEn write FCollidedExecRQFOVEn;
    property CollidedExecMMNoneEn: Boolean read FCollidedExecMMNoneEn write FCollidedExecMMNoneEn;
    property CollidedExecRQNl: Byte read FCollidedExecRQNl write FCollidedExecRQNl;
    property CollidedExecRQFOVNl: Single read FCollidedExecRQFOVNl write FCollidedExecRQFOVNl;
    property CollidedExecMMNoneNl: Boolean read FCollidedExecMMNoneNl write FCollidedExecMMNoneNl;
    property UnCollidedExecRQFr: Byte read FUnCollidedExecRQFr write FUnCollidedExecRQFr;
    property UnCollidedExecRQFOVFr: Single read FUnCollidedExecRQFOVFr write FUnCollidedExecRQFOVFr;
    property UnCollidedExecRQTestAllFrontFr: Boolean read FUnCollidedExecRQTestAllFrontFr write FUnCollidedExecRQTestAllFrontFr;
    property UnCollidedExecMMNoneFr: Boolean read FUnCollidedExecMMNoneFr write FUnCollidedExecMMNoneFr;
    property UnCollidedExecRQEn: Byte read FUnCollidedExecRQEn write FUnCollidedExecRQEn;
    property UnCollidedExecRQFOVEn: Single read FUnCollidedExecRQFOVEn write FUnCollidedExecRQFOVEn;
    property UnCollidedExecMMNoneEn: Boolean read FUnCollidedExecMMNoneEn write FUnCollidedExecMMNoneEn;
    property UnCollidedExecRQNl: Byte read FUnCollidedExecRQNl write FUnCollidedExecRQNl;
    property UnCollidedExecRQFOVNl: Single read FUnCollidedExecRQFOVNl write FUnCollidedExecRQFOVNl;
    property UnCollidedExecMMNoneNl: Boolean read FUnCollidedExecMMNoneNl write FUnCollidedExecMMNoneNl;
    property ExecStateAsFunc: Boolean read FExecStateAsFunc write FExecStateAsFunc;
    procedure Sub_0083DEEC(Sender: TObject); inline;
    procedure Sub_0083DF44(Sender: TObject); inline;
    procedure Sub_0083DED8; inline;
  end;

  TXProperties = class(TObject)
  public { private in the native class; read by XDScriptGameObject }
    FOwner: TXProperties;                        { 04 }
    FMainProperty: TXMainProperty;               { 08 }
    FDebugProperty: TXDebugProperty;             { 0C }
    FDesignProperty: TXDesignProperty;           { 10 }
    FStringProperty: TXStringProperty;           { 14 }
    FCollisionMaskProperty: TXCollisionMaskProperty; { 18 }
  public { f2: read by XPlayer }
    FCollisionMeshProperty: TXCollisionMeshProperty; { 1C }
  public { private in the native class; read by XDScriptGameObject }
    FActorProperty: TXActorProperty;             { 20 }
    FMaterialProperty: TXMaterialProperty;       { 24 }
  public { f2: read by XPlayer }
    FStateMachineProperty: TXStateMachineProperty; { 28 }
  public { private in the native class; read by XDScriptGameObject }
    FMoveProperty: TXMoveProperty;               { 2C }
    FRotateProperty: TXRotateProperty;           { 30 }
    FSoundProperty: TXSoundProperty;             { 34 }
    FPFXProperty: TXPFXProperty;                 { 38 }
    FFrameAnimationProperty: TXFrameAnimationProperty; { 3C }
    FScaleProperty: TXScaleProperty;             { 40 }
    FDirectionUpProperty: TXDirectionUpProperty; { 44 }
    FDispersitionProperty: TXDispersitionProperty; { 48 }
    FOffsetProperty: TXOffsetProperty;           { 4C }
    FAutoChildrenProperty: TXAutoChildrenProperty; { 50 }
    FSelectionProperty: TXSelectionProperty;     { 54 }
    FDecalProperty: TXDecalProperty;             { 58 }
    FCmdsProperty: TXCmdsProperty;               { 5C }
    FStateMachineLibrary: TXStateMachineLibrary; { 60 }
  public
    constructor Create(AOwner: TXProperties);                                      { 0x846244 }
    destructor Destroy; override;                                                  { 0x846280 }
    procedure SetMainProperty(Value: TXMainProperty);                              { 0x845B78 }
    procedure SetDebugProperty(Value: TXDebugProperty);                            { 0x845B98 }
    procedure SetDesignProperty(Value: TXDesignProperty);                          { 0x845BB8 }
    procedure SetStringProperty(Value: TXStringProperty);                          { 0x845BD8 }
    procedure SetCollisionMaskProperty(Value: TXCollisionMaskProperty);            { 0x845BF8 }
    procedure SetCollisionMeshProperty(Value: TXCollisionMeshProperty);            { 0x845C18 }
    procedure SetActorProperty(Value: TXActorProperty);                            { 0x845C38 }
    procedure SetMaterialProperty(Value: TXMaterialProperty);                      { 0x845C58 }
    procedure SetStateMachineProperty(Value: TXStateMachineProperty);              { 0x845C78 }
    procedure SetMoveProperty(Value: TXMoveProperty);                              { 0x845C98 }
    procedure SetRotateProperty(Value: TXRotateProperty);                          { 0x845CB8 }
    procedure SetSoundProperty(Value: TXSoundProperty);                            { 0x845CD8 }
    procedure SetPFXProperty(Value: TXPFXProperty);                                { 0x845CF8 }
    procedure SetFrameAnimationProperty(Value: TXFrameAnimationProperty);          { 0x845D18 }
    procedure SetScaleProperty(Value: TXScaleProperty);                            { 0x845D38 }
    procedure SetDirectionUpProperty(Value: TXDirectionUpProperty);                { 0x845D58 }
    procedure SetDispersitionProperty(Value: TXDispersitionProperty);              { 0x845D78 }
    procedure SetOffsetProperty(Value: TXOffsetProperty);                          { 0x845D98 }
    procedure SetAutoChildrenProperty(Value: TXAutoChildrenProperty);              { 0x845DB8 }
    procedure SetSelectionProperty(Value: TXSelectionProperty);                    { 0x845DD8 }
    procedure SetDecalProperty(Value: TXDecalProperty);                            { 0x845DF8 }
    procedure SetCmdsProperty(Value: TXCmdsProperty);                              { 0x845E18 }
    procedure SetOwner(AOwner: TXProperties);                                      { 0x845E38 }
    function GetStateMachineLibrary: TXStateMachineLibrary;                        { 0x8460AC }
    procedure SetStateMachineLibrary(Value: TXStateMachineLibrary);                { 0x8460BC }
    function AssignBaseProperty(AClass: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty; { 0x8460C8 }
    function CreateBaseProperty(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty; { 0x84610C }
    procedure DestroyBaseProperty(AProperty: TXBaseProperty);                      { 0x84614C }
    procedure DestroyBaseProperties;                                               { 0x846160 }
    procedure Assign(Source: TXProperties);                                        { 0x8462AC }
    procedure LoadFromFile(const FileName: AnsiString);                            { 0x8462BC }
    procedure LoadFromStream(Stream: TStream);                                     { 0x84631C }
    function GetPropertyEnabled(AProperty: TXBaseProperty): Boolean;               { 0x846754 }
    function GetPropertyStatic(AProperty: TXBaseProperty): Boolean;                { 0x846764 }
    property Owner: TXProperties read FOwner write SetOwner;
    property MainProperty: TXMainProperty read FMainProperty write SetMainProperty;
    property DebugProperty: TXDebugProperty read FDebugProperty write SetDebugProperty;
    property DesignProperty: TXDesignProperty read FDesignProperty write SetDesignProperty;
    property StringProperty: TXStringProperty read FStringProperty write SetStringProperty;
    property CollisionMaskProperty: TXCollisionMaskProperty read FCollisionMaskProperty write SetCollisionMaskProperty;
    property CollisionMeshProperty: TXCollisionMeshProperty read FCollisionMeshProperty write SetCollisionMeshProperty;
    property ActorProperty: TXActorProperty read FActorProperty write SetActorProperty;
    property MaterialProperty: TXMaterialProperty read FMaterialProperty write SetMaterialProperty;
    property StateMachineProperty: TXStateMachineProperty read FStateMachineProperty write SetStateMachineProperty;
    property MoveProperty: TXMoveProperty read FMoveProperty write SetMoveProperty;
    property RotateProperty: TXRotateProperty read FRotateProperty write SetRotateProperty;
    property SoundProperty: TXSoundProperty read FSoundProperty write SetSoundProperty;
    property PFXProperty: TXPFXProperty read FPFXProperty write SetPFXProperty;
    property FrameAnimationProperty: TXFrameAnimationProperty read FFrameAnimationProperty write SetFrameAnimationProperty;
    property ScaleProperty: TXScaleProperty read FScaleProperty write SetScaleProperty;
    property DirectionUpProperty: TXDirectionUpProperty read FDirectionUpProperty write SetDirectionUpProperty;
    property DispersitionProperty: TXDispersitionProperty read FDispersitionProperty write SetDispersitionProperty;
    property OffsetProperty: TXOffsetProperty read FOffsetProperty write SetOffsetProperty;
    property AutoChildrenProperty: TXAutoChildrenProperty read FAutoChildrenProperty write SetAutoChildrenProperty;
    property SelectionProperty: TXSelectionProperty read FSelectionProperty write SetSelectionProperty;
    property DecalProperty: TXDecalProperty read FDecalProperty write SetDecalProperty;
    property CmdsProperty: TXCmdsProperty read FCmdsProperty write SetCmdsProperty;
    property StateMachineLibrary: TXStateMachineLibrary read GetStateMachineLibrary write SetStateMachineLibrary;
    function Sub_008460AC: TXStateMachineLibrary; inline;
    function Sub_008460C8(AClass: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty; inline;
    function Sub_0084610C(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty; inline;
    procedure Sub_0084614C(AProperty: TXBaseProperty); inline;
    procedure Sub_00846160; inline;
    procedure Sub_008462AC(Source: TXProperties); inline;
    procedure Sub_008462BC(const FileName: AnsiString); inline;
    procedure Sub_0084631C(Stream: TStream); inline;
    function Sub_00846754(AProperty: TXBaseProperty): Boolean; inline;
    function Sub_00846764(AProperty: TXBaseProperty): Boolean; inline;
  end;

{ 0x846754 / 0x846764 called in procedure form (the TXProperties in EAX is not used) }
function Sub_00846754(AProperties: TXProperties; AProperty: TXBaseProperty): Boolean;
function Sub_00846764(AProperties: TXProperties; AProperty: TXBaseProperty): Boolean;

const
  { typed constant 0x8FA7C4 }
  cTXMiniMapOption: array[TXMiniMapOption] of AnsiString = ('mmvoNone', 'mmvoObject', 'mmvoPoint', 'mmvoBox',
    'mmvoCircle', 'mmvoFillBox', 'mmvoFillCircle', 'mmvoMiniMapIcon');

var
  { 0x8FA7E4: created by the initialization section, freed by the finalization }
  _NullProperties: TXProperties = nil;

implementation

{ name tables (GameUnit352): G008F5EA0 TXCollidedExecRQ, G008F5E4C/G008F5E5C state machine progress options,
  G008F5D44 TActorAnimationMode, G008F5E2C TXFrameAnimationSynchronizeOption, G008F5E20 child option, G008F5E14 selection option;
  vector constants XVector, YVector, XYZVector, NullVector, YHmgVector, ZHmgVector, NullHmgVector: OSWGeometry }
uses OSWApplicationFileIO, XDMScript, XGameObject, ValueReader, GameUnit352, OSWGeometry, DSProgram;

function AffineVectorMake(X, Y, Z: Single): TAffineVector; inline;
begin
  Result[0] := X; Result[1] := Y; Result[2] := Z;
end;

{ the code pointer of a compiled script function (field +$14 of the record the script engine returns) }
function ScriptFunctionCode(F: Pointer): Pointer; inline;
begin
  Result := PPointer(PByte(F) + $14)^;  { PORT: 32-bit offset of the script engine's record }
end;

procedure WriteStringList(Stream: TStream; L: TStrings);
var
  N, I: Integer;
begin
  N := L.Count;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_00846A88(Stream, L[I]);
end;

procedure ReadStringList(Stream: TStream; L: TStrings);
var
  N, I: Integer;
begin
  L.Clear;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
    L.Add(Sub_00846A44(Stream));
end;

procedure WriteFlag(Stream: TStream; Value: Boolean);
begin
  Stream.Write(Value, 1);
end;

function ReadFlag(Stream: TStream): Boolean;
begin
  Result := False;
  Stream.Read(Result, 1);
end;

{ ---------------------------------------------------------------- TXBaseProperty }

constructor TXBaseProperty.Create(AOwner: TXProperties);
begin
  FOwner := AOwner;
end;

destructor TXBaseProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXBaseProperty.Assign(Source: TXBaseProperty);
begin
  if Source = nil then Exit;
  FEnabled := Source.FEnabled;
  FStatic := Source.FStatic;
end;

function TXBaseProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  Result := (not FStatic) and (Source <> Self) and (Source <> nil);
end;

function TXBaseProperty.GetClassName: AnsiString;
begin
  Result := '';
end;

procedure TXBaseProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Write(FEnabled, 1);
    Stream.Write(FStatic, 1);
  end;
end;

procedure TXBaseProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Read(FEnabled, 1);
    Stream.Read(FStatic, 1);
  end;
end;

function TXBaseProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if AStruct <> nil then
  begin
    AStruct.Sub_00895DFC(FEnabled, 'Enabled');
    AStruct.Sub_00895DFC(FStatic, 'Static');
    S := GetClassName;
    AStruct.Sub_00895F6C(S, 'ClassName');
    Result := True;
  end;
end;

function TXBaseProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
begin
  Result := False;
  if AStruct <> nil then
  begin
    if AStruct.Sub_00895DFC(B, 'Enabled') then FEnabled := B;
    if AStruct.Sub_00895DFC(B, 'Static') then FStatic := B;
    Result := True;
  end;
end;

{ ---------------------------------------------------------------- TXMainProperty }

function TXMainProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FCustomName, 'CustomName');
    AStruct.Sub_00895F6C(FRaceName, 'RaceName');
    AStruct.Sub_00895F6C(FBaseName, 'BaseName');
    AStruct.Sub_00895F6C(FPlayerName, 'PlayerName');
    AStruct.Sub_00895E58(FPlayerID, 'PlayerID');
    AStruct.Sub_00895E58(FPriority, 'Priority');
    AStruct.Sub_00895DFC(FPlayableObject, 'PlayableObject');
    AStruct.Sub_00895DFC(FStaticObject, 'StaticObject');
    AStruct.Sub_00895DFC(FTargetObject, 'TargetObject');
    Result := True;
  end;
end;

function TXMainProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  I: Integer;
  B: Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    if AStruct.Sub_00895F6C(S, 'CustomName') then FCustomName := S;
    if AStruct.Sub_00895F6C(S, 'RaceName') then FRaceName := S;
    if AStruct.Sub_00895F6C(S, 'BaseName') then FBaseName := S;
    if AStruct.Sub_00895F6C(S, 'PlayerName') then FPlayerName := S;
    if AStruct.Sub_00895E58(I, 'PlayerID') then FPlayerID := I;
    if AStruct.Sub_00895E58(I, 'Priority') then FPriority := I;
    if AStruct.Sub_00895DFC(B, 'PlayableObject') then FPlayableObject := B;
    if AStruct.Sub_00895DFC(B, 'StaticObject') then FStaticObject := B;
    if AStruct.Sub_00895DFC(B, 'TargetObject') then FTargetObject := B;
    Result := True;
  end;
end;

procedure TXMainProperty.Assign(Source: TXBaseProperty);
var
  Src: TXMainProperty;
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXMainProperty) then Exit;
  Src := TXMainProperty(Source);
  FCustomName := Src.FCustomName;
  FRaceName := Src.FRaceName;
  FBaseName := Src.FBaseName;
  FPlayerID := Src.FPlayerID;
  FPlayerName := Src.FPlayerName;
  FPriority := Src.FPriority;
  FPlayableObject := Src.FPlayableObject;
  FStaticObject := Src.FStaticObject;
  FTargetObject := Src.FTargetObject;
end;

function TXMainProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Src: TXMainProperty;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXMainProperty) then
  begin
    Src := TXMainProperty(Source);
    FBaseName := Src.FBaseName;
    FPriority := Src.FPriority;
    FPlayableObject := Src.FPlayableObject;
    FTargetObject := Src.FTargetObject;
    FCustomName := Src.FCustomName;
    Result := True;
  end
  else
    Result := False;
end;

function TXMainProperty.GetClassName: AnsiString;
begin
  Result := 'MainProperty';
end;

procedure TXMainProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FCustomName);
    Sub_00846A88(Stream, FRaceName);
    Sub_00846A88(Stream, FBaseName);
    Stream.Write(FPlayerID, 4);
    Sub_00846A88(Stream, FPlayerName);
    Stream.Write(FPriority, 4);
    Stream.Write(FPlayableObject, 1);
    Stream.Write(FStaticObject, 1);
    Stream.Write(FTargetObject, 1);
  end;
end;

procedure TXMainProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FCustomName := Sub_00846A44(Stream);
    FRaceName := Sub_00846A44(Stream);
    FBaseName := Sub_00846A44(Stream);
    Stream.Read(FPlayerID, 4);
    FPlayerName := Sub_00846A44(Stream);
    Stream.Read(FPriority, 4);
    Stream.Read(FPlayableObject, 1);
    Stream.Read(FStaticObject, 1);
    Stream.Read(FTargetObject, 1);
  end;
end;

{ ---------------------------------------------------------------- TXDebugProperty }

function TXDebugProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895DFC(FDebugShowAxes, 'DebugShowAxes');
    AStruct.Sub_00895DFC(FDebugShowBoundingBox, 'DebugShowBoundingBox');
    Result := True;
  end;
end;

function TXDebugProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    if AStruct.Sub_00895DFC(B, 'DebugShowAxes') then FDebugShowAxes := B;
    if AStruct.Sub_00895DFC(B, 'DebugShowBoundingBox') then FDebugShowBoundingBox := B;
    Result := True;
  end;
end;

procedure TXDebugProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXDebugProperty) then Exit;
  FDebugShowAxes := TXDebugProperty(Source).FDebugShowAxes;
  FDebugShowBoundingBox := TXDebugProperty(Source).FDebugShowBoundingBox;
end;

function TXDebugProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXDebugProperty) then
  begin
    FDebugShowAxes := TXDebugProperty(Source).FDebugShowAxes;
    FDebugShowBoundingBox := TXDebugProperty(Source).FDebugShowBoundingBox;
    Result := True;
  end
  else
    Result := False;
end;

function TXDebugProperty.GetClassName: AnsiString;
begin
  Result := 'DebugProperty';
end;

procedure TXDebugProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDebugShowAxes, 1);
    Stream.Write(FDebugShowBoundingBox, 1);
  end;
end;

procedure TXDebugProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDebugShowAxes, 1);
    Stream.Read(FDebugShowBoundingBox, 1);
  end;
end;

{ ---------------------------------------------------------------- TXDesignProperty }

function TXDesignProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895DFC(FVisibleAtDesignTime, 'VisibleAtDesignTime');
    AStruct.Sub_00895E58(FDesignPriority, 'DesignPriority');
    Result := True;
  end;
end;

function TXDesignProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  B: Boolean;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    if AStruct.Sub_00895DFC(B, 'VisibleAtDesignTime') then FVisibleAtDesignTime := B;
    if AStruct.Sub_00895E58(I, 'DesignPriority') then FDesignPriority := I;
    Result := True;
  end;
end;

procedure TXDesignProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXDesignProperty) then Exit;
  FVisibleAtDesignTime := TXDesignProperty(Source).FVisibleAtDesignTime;
  FDesignPriority := TXDesignProperty(Source).FDesignPriority;
end;

function TXDesignProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXDesignProperty) then
  begin
    FVisibleAtDesignTime := TXDesignProperty(Source).FVisibleAtDesignTime;
    FDesignPriority := TXDesignProperty(Source).FDesignPriority;
    Result := True;
  end
  else
    Result := False;
end;

function TXDesignProperty.GetClassName: AnsiString;
begin
  Result := 'DesignProperty';
end;

procedure TXDesignProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FVisibleAtDesignTime, 1);
  Stream.Write(FDesignPriority, 4);
end;

procedure TXDesignProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FVisibleAtDesignTime, 1);
  Stream.Read(FDesignPriority, 4);
end;

{ ---------------------------------------------------------------- TXStringProperty }

function TXStringProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  L: TStringList;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FCategorieName, 'CategorieName');
    AStruct.Sub_008970B0('StringTag', FStringTag);
    L := TStringList.Create;
    L.Text := FDescription;
    AStruct.Sub_008960F4(L, 'Description', False);
    L.Destroy;
    AStruct.Sub_008960F4(FClassification, 'Classification', False);
    { the original returns False here }
  end;
end;

function TXStringProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  L: TStringList;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FDescription := '';
    FClassification.Clear;
    AStruct.Sub_008960F4(FClassification, 'Classification', False);
    if AStruct.Sub_00895F6C(S, 'CategorieName') then FCategorieName := S;
    FStringTag := AStruct.Sub_00896A8C('StringTag', 0);
    L := TStringList.Create;
    AStruct.Sub_008960F4(L, 'Description', False);
    FDescription := L.Text;
    L.Free;
    Result := True;
  end;
end;

procedure TXStringProperty.SetClassification(Value: TStringList);
begin
  FClassification.Assign(Value);
end;

constructor TXStringProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FClassification := TStringList.Create;
  FClassification.CaseSensitive := False;
end;

destructor TXStringProperty.Destroy;
begin
  FClassification.Destroy;
  inherited Destroy;
end;

procedure TXStringProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXStringProperty) then Exit;
  FCategorieName := TXStringProperty(Source).FCategorieName;
  FDescription := TXStringProperty(Source).FDescription;
  FClassification.Assign(TXStringProperty(Source).FClassification);
end;

function TXStringProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXStringProperty) then
  begin
    FCategorieName := TXStringProperty(Source).FCategorieName;
    FDescription := TXStringProperty(Source).FDescription;
    FClassification.Assign(TXStringProperty(Source).FClassification);
    Result := True;
  end
  else
    Result := False;
end;

function TXStringProperty.GetClassName: AnsiString;
begin
  Result := 'StringProperty';
end;

procedure TXStringProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FCategorieName);
    Sub_00846A88(Stream, FDescription);
    Stream.Write(FStringTag, 4);
    WriteStringList(Stream, FClassification);
  end;
end;

procedure TXStringProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FCategorieName := Sub_00846A44(Stream);
    FDescription := Sub_00846A44(Stream);
    Stream.Read(FStringTag, 4);
    ReadStringList(Stream, FClassification);
  end;
end;

{ ---------------------------------------------------------------- TXCollisionMaskProperty }

function TXCollisionMaskProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  I, J: Integer;
  S: AnsiString;
  B: Boolean;
  N: TOSWParserStruct;
  E1: TXCollisionTransformMaskOption;
  E2: TXCollisionLayerOption;
  E3: TXCollisionOption;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895E58(FPriority, 'Priority');
    AStruct.Sub_00895E58(FNullPriority, 'NullPriority');
    AStruct.Sub_00895E58(FRotate, 'Rotate');
    AStruct.Sub_00895F10(FScaleFactor, 'ScaleFactor');
    AStruct.Sub_00895DFC(FReflect, 'Reflect');
    N := AStruct.Sub_00895430('Mask');
    for I := 0 to FMask.Height - 1 do
    begin
      S := '';
      for J := 0 to FMask.Width - 1 do
        if FMask.Sub_0084A130(I, J) then S := S + '1' else S := S + '0';
      N.Sub_00895F6C(S, IntToStr(I));
    end;
    N := AStruct.Sub_00895430('TransformMaskOptions');
    for E1 := Low(TXCollisionTransformMaskOption) to High(TXCollisionTransformMaskOption) do
    begin
      B := E1 in FTransformMaskOptions;
      N.Sub_00895DFC(B, CollisionTransformMaskOptionNames[E1]);
    end;
    N := AStruct.Sub_00895430('TransformChildrenMaskOptions');
    for E1 := Low(TXCollisionTransformMaskOption) to High(TXCollisionTransformMaskOption) do
    begin
      B := E1 in FTransformChildrenMaskOptions;
      N.Sub_00895DFC(B, CollisionTransformMaskOptionNames[E1]);
    end;
    N := AStruct.Sub_00895430('LayerOptions');
    for E2 := Low(TXCollisionLayerOption) to High(TXCollisionLayerOption) do
    begin
      B := E2 in FLayerOptions;
      N.Sub_00895DFC(B, CollisionLayerOptionNames[E2]);
    end;
    N := AStruct.Sub_00895430('Options');
    for E3 := Low(TXCollisionOption) to High(TXCollisionOption) do
    begin
      B := E3 in FOptions;
      N.Sub_00895DFC(B, CollisionOptionNames[E3]);
    end;
    N := AStruct.Sub_00895430('ChildrenOptions');
    for E3 := Low(TXCollisionOption) to High(TXCollisionOption) do
    begin
      B := E3 in FChildrenOptions;
      N.Sub_00895DFC(B, CollisionOptionNames[E3]);
    end;
    S := CollisionTestTypeOptionNames[FTestTypeOption];
    AStruct.Sub_00895F6C(S, 'TestTypeOption');
    S := CollisionTestPriorityOptionNames[FTestPriorityOption];
    AStruct.Sub_00895F6C(S, 'TestPriorityOption');
    S := CollisionTestUnitOptionNames[FTestClassificationUnitOption];
    AStruct.Sub_00895F6C(S, 'TestClassificationUnitOption');
    AStruct.Sub_008960F4(FTestClassificationUnitList, 'TestClassificationUnitList', False);
    S := CollisionTestUnitOptionNames[FTestBaseNameUnitOption];
    AStruct.Sub_00895F6C(S, 'TestBaseNameUnitOption');
    AStruct.Sub_008960F4(FTestBaseNameUnitList, 'TestBaseNameUnitList', False);
    Result := True;
  end;
end;

function TXCollisionMaskProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  I, J, Index: Integer;
  B: Boolean;
  S: AnsiString;
  N: TOSWParserStruct;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FTestClassificationUnitList.Clear;
    FTestBaseNameUnitList.Clear;
    FTransformMaskOptions := [];
    FTransformChildrenMaskOptions := [];
    FLayerOptions := [];
    FOptions := [];
    FChildrenOptions := [];
    FMask.Sub_0084A188;
    FMask.Sub_0084A1C8(0, 0);
    AStruct.Sub_00895E58(FPriority, 'Priority');
    AStruct.Sub_00895E58(FNullPriority, 'NullPriority');
    AStruct.Sub_00895E58(FRotate, 'Rotate');
    AStruct.Sub_00895F10(FScaleFactor, 'ScaleFactor');
    N := AStruct.Sub_008959F8('Mask');
    if (N <> nil) and (N.Sub_008959B0 > 0) then
    begin
      FMask.SetWidth(Length(N.Sub_00895D5C(0).Value));
      FMask.SetHeight(N.Sub_008959B0);
      for I := 0 to FMask.Height - 1 do
      begin
        S := N.Sub_00895D5C(I).Value;
        { PORT: the width is the length of the first row; a shorter row is read past its end (0x83ABAE). There
          the original reads the #0 behind the string (not '1') and then heap bytes; the port takes every char
          behind the row as not '1'. }
        for J := 0 to FMask.Width - 1 do
          FMask.Sub_0084A150(I, J, (J < Length(S)) and (S[J + 1] = '1'));
      end;
    end;
    B := False;  { PORT: the original passes a never-initialised local here when 'Reflect' is missing }
    AStruct.Sub_00895DFC(B, 'Reflect');
    SetReflect(B);
    N := AStruct.Sub_008959F8('TransformMaskOptions');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        if Sub_00895398(CollisionTransformMaskOptionNames, N.Sub_00895D5C(I), Index) then
          Include(FTransformMaskOptions, TXCollisionTransformMaskOption(Index));
    N := AStruct.Sub_008959F8('TransformChildrenMaskOptions');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        if Sub_00895398(CollisionTransformMaskOptionNames, N.Sub_00895D5C(I), Index) then
          Include(FTransformChildrenMaskOptions, TXCollisionTransformMaskOption(Index));
    N := AStruct.Sub_008959F8('LayerOptions');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        if Sub_00895398(CollisionLayerOptionNames, N.Sub_00895D5C(I), Index) then
          Include(FLayerOptions, TXCollisionLayerOption(Index));
    N := AStruct.Sub_008959F8('Options');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        if Sub_00895398(CollisionOptionNames, N.Sub_00895D5C(I), Index) then
          Include(FOptions, TXCollisionOption(Index));
    N := AStruct.Sub_008959F8('ChildrenOptions');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        if Sub_00895398(CollisionOptionNames, N.Sub_00895D5C(I), Index) then
          Include(FChildrenOptions, TXCollisionOption(Index));
    if AStruct.Sub_00895F6C(S, 'TestTypeOption') then
      FTestTypeOption := TXCollisionTestTypeOption(Sub_00895358(CollisionTestTypeOptionNames, S, Ord(FTestTypeOption)));
    if AStruct.Sub_00895F6C(S, 'TestPriorityOption') then
      FTestPriorityOption := TXCollisionTestPriorityOption(Sub_00895358(CollisionTestPriorityOptionNames, S,
        Ord(FTestPriorityOption)));
    if AStruct.Sub_00895F6C(S, 'TestClassificationUnitOption') then
      FTestClassificationUnitOption := TXCollisionTestUnitOption(Sub_00895358(CollisionTestUnitOptionNames, S,
        Ord(FTestClassificationUnitOption)));
    AStruct.Sub_008960F4(FTestClassificationUnitList, 'TestClassificationUnitList', False);
    if AStruct.Sub_00895F6C(S, 'TestBaseNameUnitOption') then
      FTestBaseNameUnitOption := TXCollisionTestUnitOption(Sub_00895358(CollisionTestUnitOptionNames, S,
        Ord(FTestBaseNameUnitOption)));
    AStruct.Sub_008960F4(FTestBaseNameUnitList, 'TestBaseNameUnitList', False);
    Result := True;
  end;
end;

procedure TXCollisionMaskProperty.SetMask(Value: TXCollisionMask);
begin
  FMask.Sub_0084A05C(Value);
end;

function TXCollisionMaskProperty.GetTestClassificationUnitList: TStrings;
begin
  Result := FTestClassificationUnitList;
end;

procedure TXCollisionMaskProperty.SetTestClassificationUnitList(Value: TStrings);
begin
  FTestClassificationUnitList.Assign(Value);
end;

function TXCollisionMaskProperty.GetTestBaseNameUnitList: TStrings;
begin
  Result := FTestBaseNameUnitList;
end;

procedure TXCollisionMaskProperty.SetTestBaseNameUnitList(Value: TStrings);
begin
  FTestBaseNameUnitList.Assign(Value);
end;

procedure TXCollisionMaskProperty.SetReflect(Value: Boolean);
begin
  FReflect := Value;
  FMask.Reflect := Value;
end;

constructor TXCollisionMaskProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FMask := TXCollisionMask.Create(0, 0);
  FTestClassificationUnitList := TStringList.Create;
  FTestBaseNameUnitList := TStringList.Create;
  SetReflect(True);
end;

destructor TXCollisionMaskProperty.Destroy;
begin
  FMask.Destroy;
  FTestClassificationUnitList.Destroy;
  FTestBaseNameUnitList.Destroy;
  inherited Destroy;
end;

procedure TXCollisionMaskProperty.Assign(Source: TXBaseProperty);
var
  Src: TXCollisionMaskProperty;
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXCollisionMaskProperty) then Exit;
  Src := TXCollisionMaskProperty(Source);
  FPriority := Src.FPriority;
  FNullPriority := Src.FNullPriority;
  FRotate := Src.FRotate;
  FScaleFactor := Src.FScaleFactor;
  FReflect := Src.FReflect;
  FMask.Sub_0084A05C(Src.FMask);
  FTransformMaskOptions := Src.FTransformMaskOptions;
  FTransformChildrenMaskOptions := Src.FTransformChildrenMaskOptions;
  FLayerOptions := Src.FLayerOptions;
  FOptions := Src.FOptions;
  FChildrenOptions := Src.FChildrenOptions;
  FTestTypeOption := Src.FTestTypeOption;
  FTestPriorityOption := Src.FTestPriorityOption;
  FTestClassificationUnitOption := Src.FTestClassificationUnitOption;
  FTestClassificationUnitList.Assign(Src.FTestClassificationUnitList);
  FTestBaseNameUnitOption := Src.FTestBaseNameUnitOption;
  FTestBaseNameUnitList.Assign(Src.FTestBaseNameUnitList);
end;

function TXCollisionMaskProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Src: TXCollisionMaskProperty;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXCollisionMaskProperty) then
  begin
    Src := TXCollisionMaskProperty(Source);
    FPriority := Src.FPriority;
    FNullPriority := Src.FNullPriority;
    FRotate := Src.FRotate;
    FScaleFactor := Src.FScaleFactor;
    FReflect := Src.FReflect;
    FMask.Sub_0084A05C(Src.FMask);
    FTransformMaskOptions := Src.FTransformMaskOptions;
    FTransformChildrenMaskOptions := Src.FTransformChildrenMaskOptions;
    FLayerOptions := Src.FLayerOptions;
    FOptions := Src.FOptions;
    FChildrenOptions := Src.FChildrenOptions;
    FTestTypeOption := Src.FTestTypeOption;
    FTestPriorityOption := Src.FTestPriorityOption;
    FTestClassificationUnitOption := Src.FTestClassificationUnitOption;
    FTestClassificationUnitList.Assign(Src.FTestClassificationUnitList);
    FTestBaseNameUnitOption := Src.FTestBaseNameUnitOption;
    FTestBaseNameUnitList.Assign(Src.FTestBaseNameUnitList);
    Result := True;
  end
  else
    Result := False;
end;

function TXCollisionMaskProperty.GetClassName: AnsiString;
begin
  Result := 'CollisionMaskProperty';
end;

procedure TXCollisionMaskProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FPriority, 4);
    Stream.Write(FNullPriority, 4);
    Stream.Write(FRotate, 4);
    Stream.Write(FScaleFactor, 4);
    Stream.Write(FReflect, 1);
    FMask.Sub_0084A348(Stream);
    { one byte per flag; the original writes two of the three transform flags }
    WriteFlag(Stream, tmoScale in FTransformMaskOptions);
    WriteFlag(Stream, tmoRotate in FTransformMaskOptions);
    WriteFlag(Stream, tmoScale in FTransformChildrenMaskOptions);
    WriteFlag(Stream, tmoRotate in FTransformChildrenMaskOptions);
    WriteFlag(Stream, cloTerrain in FLayerOptions);
    WriteFlag(Stream, cloWater in FLayerOptions);
    WriteFlag(Stream, cloSky in FLayerOptions);
    WriteFlag(Stream, coTest in FOptions);
    WriteFlag(Stream, coWrite in FOptions);
    WriteFlag(Stream, coTest in FChildrenOptions);
    WriteFlag(Stream, coWrite in FChildrenOptions);
    Stream.Write(FTestTypeOption, 1);
    Stream.Write(FTestPriorityOption, 1);
    Stream.Write(FTestClassificationUnitOption, 1);
    WriteStringList(Stream, FTestClassificationUnitList);
    Stream.Write(FTestBaseNameUnitOption, 1);
    WriteStringList(Stream, FTestBaseNameUnitList);
  end;
end;

procedure TXCollisionMaskProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FPriority, 4);
    Stream.Read(FNullPriority, 4);
    Stream.Read(FRotate, 4);
    Stream.Read(FScaleFactor, 4);
    Stream.Read(FReflect, 1);
    FMask.Sub_0084A298(Stream);
    FTransformMaskOptions := [];
    if ReadFlag(Stream) then Include(FTransformMaskOptions, tmoScale);
    if ReadFlag(Stream) then Include(FTransformMaskOptions, tmoRotate);
    FTransformChildrenMaskOptions := [];
    if ReadFlag(Stream) then Include(FTransformChildrenMaskOptions, tmoScale);
    if ReadFlag(Stream) then Include(FTransformChildrenMaskOptions, tmoRotate);
    FLayerOptions := [];
    if ReadFlag(Stream) then Include(FLayerOptions, cloTerrain);
    if ReadFlag(Stream) then Include(FLayerOptions, cloWater);
    if ReadFlag(Stream) then Include(FLayerOptions, cloSky);
    FOptions := [];
    if ReadFlag(Stream) then Include(FOptions, coTest);
    if ReadFlag(Stream) then Include(FOptions, coWrite);
    FChildrenOptions := [];
    if ReadFlag(Stream) then Include(FChildrenOptions, coTest);
    if ReadFlag(Stream) then Include(FChildrenOptions, coWrite);
    Stream.Read(FTestTypeOption, 1);
    Stream.Read(FTestPriorityOption, 1);
    Stream.Read(FTestClassificationUnitOption, 1);
    ReadStringList(Stream, FTestClassificationUnitList);
    Stream.Read(FTestBaseNameUnitOption, 1);
    ReadStringList(Stream, FTestBaseNameUnitList);
  end;
end;

{ ---------------------------------------------------------------- TXCollisionMeshProperty }

procedure TXCollisionMeshProperty.SetCollidedStateName(const Value: AnsiString);
begin
  if SameText(Value, FCollidedStateName) then Exit;
  FCollidedStateCache := nil;
  FCollidedStateName := Value;
end;

procedure TXCollisionMeshProperty.SetUncollidedStateName(const Value: AnsiString);
begin
  if SameText(Value, FUncollidedStateName) then Exit;
  FUncollidedStateCache := nil;
  FUncollidedStateName := Value;
end;

function TXCollisionMeshProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00896E90('Detection', FDetection);
    AStruct.Sub_00896E90('RayCastIntersect', FRayCastIntersect);
    AStruct.Sub_008970B0('Priority', FPriority);
    AStruct.Sub_008971C4('BoundingMode', Sub_00846F74(FBoundingMode));
    AStruct.Sub_008971C4('BoundingData', Sub_00846FCC(FBoundingData));
    AStruct.Sub_008971C4('BoundingSpace', Sub_00847024(FBoundingSpace));
    AStruct.Sub_00897600('CustomBoundingAABBMin', FCustomBoundingAABBMin, 3);
    AStruct.Sub_00897600('CustomBoundingAABBMax', FCustomBoundingAABBMax, 3);
    AStruct.Sub_0089713C('CustomBoundingSphere', FCustomBoundingSphere);
    AStruct.Sub_008971C4('CollidedStateName', FCollidedStateName);
    AStruct.Sub_008971C4('UncollidedStateName', FUncollidedStateName);
    AStruct.Sub_00896E90('UseCustAABBinSP', FUseCustAABBinSP);
    AStruct.Sub_00896E90('UseCameraCollision', FUseCameraCollision);
    AStruct.Sub_00896E90('UseNoSPCull', FUseNoSPCull);
    AStruct.Sub_00896E90('UseCustTransformed', FUseCustTransformed);
    AStruct.Sub_0089713C('UncollideDelta', FUncollideDelta);
    AStruct.Sub_00896E90('RayCastUsingTLF', FRayCastUsingTLF);
    AStruct.Sub_008971C4('RayCastNotifyState', FRayCastNotifyState);
    AStruct.Sub_00896E90('CIEnabled', FCIEnabled);
    AStruct.Sub_00896E90('CIMovable', FCIMovable);
    AStruct.Sub_0089713C('CIMass', FCIMass);
    AStruct.Sub_0089713C('CIIntersectRadius', FCIIntersectRadius);
    AStruct.Sub_0089713C('CIMaxDistKoef', FCIMaxDistKoef);
    AStruct.Sub_0089713C('CIDeltaStep', FCIDeltaStep);
    AStruct.Sub_0089713C('CIRotationSpeed', FCIRotationSpeed);
    AStruct.Sub_0089713C('CIStuckAngle', FCIStuckAngle);
    AStruct.Sub_0089713C('CIEpsilonAngle', FCIEpsilonAngle);
    AStruct.Sub_0089713C('CIEpsilonShift', FCIEpsilonShift);
    AStruct.Sub_0089713C('CIEpsilonMove', FCIEpsilonMove);
    AStruct.Sub_0089713C('CIDistExtPointEpsilon', FCIDistExtPointEpsilon);
    AStruct.Sub_0089713C('CIAvoidPointMaxAngle', FCIAvoidPointMaxAngle);
    AStruct.Sub_008970B0('CIMaxCollideCounter', FCIMaxCollideCounter);
    AStruct.Sub_008970B0('CIMaxProcessObject', FCIMaxProcessObject);
    AStruct.Sub_00896E90('BVTestEnabled', FBVTestEnabled);
    AStruct.Sub_0089713C('BVTestShpereRadius', FBVTestShpereRadius);
    AStruct.Sub_00896E90('BVRayCastIntersect', FBVRayCastIntersect);
    AStruct.Sub_00896E90('BVUseTrackNode', FBVUseTrackNode);
    AStruct.Sub_008971C4('CollidedExecRQFr', G008F5EA0[Ord(FCollidedExecRQFr)]);
    AStruct.Sub_0089713C('CollidedExecRQFOVFr', FCollidedExecRQFOVFr);
    AStruct.Sub_00896E90('CollidedExecMMNoneFr', FCollidedExecMMNoneFr);
    AStruct.Sub_008971C4('CollidedExecRQEn', G008F5EA0[Ord(FCollidedExecRQEn)]);
    AStruct.Sub_0089713C('CollidedExecRQFOVEn', FCollidedExecRQFOVEn);
    AStruct.Sub_00896E90('CollidedExecMMNoneEn', FCollidedExecMMNoneEn);
    AStruct.Sub_008971C4('CollidedExecRQNl', G008F5EA0[Ord(FCollidedExecRQNl)]);
    AStruct.Sub_0089713C('CollidedExecRQFOVNl', FCollidedExecRQFOVNl);
    AStruct.Sub_00896E90('CollidedExecMMNoneNl', FCollidedExecMMNoneNl);
    AStruct.Sub_008971C4('UnCollidedExecRQFr', G008F5EA0[Ord(FUnCollidedExecRQFr)]);
    AStruct.Sub_0089713C('UnCollidedExecRQFOVFr', FUnCollidedExecRQFOVFr);
    AStruct.Sub_00896E90('UnCollidedExecRQTestAllFrontFr', FUnCollidedExecRQTestAllFrontFr);
    AStruct.Sub_00896E90('UnCollidedExecMMNoneFr', FUnCollidedExecMMNoneFr);
    AStruct.Sub_008971C4('UnCollidedExecRQEn', G008F5EA0[Ord(FUnCollidedExecRQEn)]);
    AStruct.Sub_0089713C('UnCollidedExecRQFOVEn', FUnCollidedExecRQFOVEn);
    AStruct.Sub_00896E90('UnCollidedExecMMNoneEn', FUnCollidedExecMMNoneEn);
    AStruct.Sub_008971C4('UnCollidedExecRQNl', G008F5EA0[Ord(FUnCollidedExecRQNl)]);
    AStruct.Sub_0089713C('UnCollidedExecRQFOVNl', FUnCollidedExecRQFOVNl);
    AStruct.Sub_00896E90('UnCollidedExecMMNoneNl', FUnCollidedExecMMNoneNl);
    AStruct.Sub_00896E90('ExecStateAsFunc', FExecStateAsFunc);
    Result := True;
  end;
end;

function RQ(AStruct: TOSWParserStruct; const Name: AnsiString; Current: Byte): Byte;
begin
  Result := Sub_00895358(G008F5EA0, AStruct.Sub_00896BAC(Name, ''), Current);
end;

function TXCollisionMeshProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FDetection := AStruct.Sub_008967B4('Detection', False);
    FRayCastIntersect := AStruct.Sub_008967B4('RayCastIntersect', False);
    FPriority := AStruct.Sub_00896A8C('Priority', 0);
    FBoundingMode := Sub_00846F94(AStruct.Sub_00896BAC('BoundingMode', ''));
    FBoundingData := Sub_00846FEC(AStruct.Sub_00896BAC('BoundingData', ''));
    FBoundingSpace := Sub_00847044(AStruct.Sub_00896BAC('BoundingSpace', ''));
    FCustomBoundingAABBMin := AStruct.Sub_008974F4('CustomBoundingAABBMin', AffineVectorMake(-0.5, -0.5, -0.5), 3);
    FCustomBoundingAABBMax := AStruct.Sub_008974F4('CustomBoundingAABBMax', AffineVectorMake(0.5, 0.5, 0.5), 3);
    FCustomBoundingSphere := AStruct.Sub_00896B1C('CustomBoundingSphere', 0.5);
    SetCollidedStateName(AStruct.Sub_00896BAC('CollidedStateName', ''));
    SetUncollidedStateName(AStruct.Sub_00896BAC('UncollidedStateName', ''));
    FUseCustAABBinSP := AStruct.Sub_008967B4('UseCustAABBinSP', False);
    FUseCameraCollision := AStruct.Sub_008967B4('UseCameraCollision', False);
    FUseNoSPCull := AStruct.Sub_008967B4('UseNoSPCull', False);
    FUseCustTransformed := AStruct.Sub_008967B4('UseCustTransformed', False);
    FUncollideDelta := AStruct.Sub_00896B1C('UncollideDelta', 0.05);
    FRayCastUsingTLF := AStruct.Sub_008967B4('RayCastUsingTLF', False);
    FRayCastNotifyState := AStruct.Sub_00896BAC('RayCastNotifyState', '');
    FCIEnabled := AStruct.Sub_008967B4('CIEnabled', False);
    FCIMovable := AStruct.Sub_008967B4('CIMovable', True);
    FCIMass := AStruct.Sub_00896B1C('CIMass', 1);
    FCIIntersectRadius := AStruct.Sub_00896B1C('CIIntersectRadius', 0.08);
    FCIMaxDistKoef := AStruct.Sub_00896B1C('CIMaxDistKoef', 1.5);
    FCIDeltaStep := AStruct.Sub_00896B1C('CIDeltaStep', 0.01);
    FCIRotationSpeed := AStruct.Sub_00896B1C('CIRotationSpeed', 5);
    FCIStuckAngle := AStruct.Sub_00896B1C('CIStuckAngle', 0.5);
    FCIEpsilonAngle := AStruct.Sub_00896B1C('CIEpsilonAngle', 4);
    FCIEpsilonShift := AStruct.Sub_00896B1C('CIEpsilonShift', 0.01);
    FCIEpsilonMove := AStruct.Sub_00896B1C('CIEpsilonMove', 0.02);
    FCIDistExtPointEpsilon := AStruct.Sub_00896B1C('CIDistExtPointEpsilon', 0.003);
    FCIAvoidPointMaxAngle := AStruct.Sub_00896B1C('CIAvoidPointMaxAngle', 45);
    FCIMaxCollideCounter := AStruct.Sub_00896A8C('CIMaxCollideCounter', 4);
    FCIMaxProcessObject := AStruct.Sub_00896A8C('CIMaxProcessObject', 4);
    FBVTestEnabled := AStruct.Sub_008967B4('BVTestEnabled', False);
    FBVTestShpereRadius := AStruct.Sub_00896B1C('BVTestShpereRadius', 0);
    FBVRayCastIntersect := AStruct.Sub_008967B4('BVRayCastIntersect', False);
    FBVUseTrackNode := AStruct.Sub_008967B4('BVUseTrackNode', False);
    FCollidedExecRQFr := RQ(AStruct, 'CollidedExecRQFr', FCollidedExecRQFr);
    FCollidedExecRQFOVFr := AStruct.Sub_00896B1C('CollidedExecRQFOVFr', FCollidedExecRQFOVFr);
    FCollidedExecMMNoneFr := AStruct.Sub_008967B4('CollidedExecMMNoneFr', FCollidedExecMMNoneFr);
    FCollidedExecRQEn := RQ(AStruct, 'CollidedExecRQEn', FCollidedExecRQEn);
    FCollidedExecRQFOVEn := AStruct.Sub_00896B1C('CollidedExecRQFOVEn', FCollidedExecRQFOVEn);
    FCollidedExecMMNoneEn := AStruct.Sub_008967B4('CollidedExecMMNoneEn', FCollidedExecMMNoneEn);
    FCollidedExecRQNl := RQ(AStruct, 'CollidedExecRQNl', FCollidedExecRQNl);
    FCollidedExecRQFOVNl := AStruct.Sub_00896B1C('CollidedExecRQFOVNl', FCollidedExecRQFOVNl);
    FCollidedExecMMNoneNl := AStruct.Sub_008967B4('CollidedExecMMNoneNl', FCollidedExecMMNoneNl);
    FUnCollidedExecRQFr := RQ(AStruct, 'UnCollidedExecRQFr', FUnCollidedExecRQFr);
    FUnCollidedExecRQFOVFr := AStruct.Sub_00896B1C('UnCollidedExecRQFOVFr', FUnCollidedExecRQFOVFr);
    FUnCollidedExecRQTestAllFrontFr := AStruct.Sub_008967B4('UnCollidedExecRQTestAllFrontFr',
      FUnCollidedExecRQTestAllFrontFr);
    FUnCollidedExecMMNoneFr := AStruct.Sub_008967B4('UnCollidedExecMMNoneFr', FUnCollidedExecMMNoneFr);
    FUnCollidedExecRQEn := RQ(AStruct, 'UnCollidedExecRQEn', FUnCollidedExecRQEn);
    FUnCollidedExecRQFOVEn := AStruct.Sub_00896B1C('UnCollidedExecRQFOVEn', FUnCollidedExecRQFOVEn);
    FUnCollidedExecMMNoneEn := AStruct.Sub_008967B4('UnCollidedExecMMNoneEn', FUnCollidedExecMMNoneEn);
    FUnCollidedExecRQNl := RQ(AStruct, 'UnCollidedExecRQNl', FUnCollidedExecRQNl);
    FUnCollidedExecRQFOVNl := AStruct.Sub_00896B1C('UnCollidedExecRQFOVNl', FUnCollidedExecRQFOVNl);
    FUnCollidedExecMMNoneNl := AStruct.Sub_008967B4('UnCollidedExecMMNoneNl', FUnCollidedExecMMNoneNl);
    FExecStateAsFunc := AStruct.Sub_008967B4('ExecStateAsFunc', FExecStateAsFunc);
    Result := True;
  end;
end;

constructor TXCollisionMeshProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FDetection := False;
  FRayCastIntersect := False;
  FPriority := 0;
  FCollidedStateName := '';
  FUncollidedStateName := '';
  FBoundingMode := 0;
  FBoundingData := 0;
  FBoundingSpace := 0;
  FCustomBoundingAABBMin := AffineVectorMake(-0.5, -0.5, -0.5);
  FCustomBoundingAABBMax := AffineVectorMake(0.5, 0.5, 0.5);
  FCustomBoundingSphere := 0.5;
  FUseCustAABBinSP := False;
  FUseCameraCollision := False;
  FUseNoSPCull := False;
  FUseCustTransformed := False;
  PCardinal(@FUncollideDelta)^ := $3D4CCCCD;        { 0.05 }
  FRayCastUsingTLF := False;
  FRayCastNotifyState := '';
  FCIEnabled := False;
  FCIMovable := True;
  FCIMass := 1;
  PCardinal(@FCIIntersectRadius)^ := $3DA3D70A;     { 0.08 }
  FCIMaxDistKoef := 1.5;
  PCardinal(@FCIDeltaStep)^ := $3C23D70A;           { 0.01 }
  FCIRotationSpeed := 5;
  FCIStuckAngle := 0.5;
  FCIEpsilonAngle := 4;
  PCardinal(@FCIEpsilonShift)^ := $3C23D70A;        { 0.01 }
  PCardinal(@FCIEpsilonMove)^ := $3CA3D70A;         { 0.02 }
  PCardinal(@FCIDistExtPointEpsilon)^ := $3B449BA6; { 0.003 }
  FCIAvoidPointMaxAngle := 45;
  FCIMaxCollideCounter := 4;
  FCIMaxProcessObject := 4;
  FCollidedExecRQFr := 5;
  FCollidedExecRQFOVFr := 35;
  FCollidedExecMMNoneFr := True;
  FCollidedExecRQEn := 5;
  FCollidedExecRQFOVEn := 35;
  FCollidedExecMMNoneEn := False;
  FCollidedExecRQNl := 4;
  FCollidedExecRQFOVNl := 35;
  FCollidedExecMMNoneNl := False;
  FUnCollidedExecRQFr := 5;
  FUnCollidedExecRQFOVFr := 35;
  FUnCollidedExecMMNoneFr := True;
  FUnCollidedExecRQTestAllFrontFr := True;
  FUnCollidedExecRQEn := 5;
  FUnCollidedExecRQFOVEn := 35;
  FUnCollidedExecMMNoneEn := False;
  FUnCollidedExecRQNl := 4;
  FUnCollidedExecRQFOVNl := 35;
  FUnCollidedExecMMNoneNl := False;
  FCollidedStateCache := nil;
  FUncollidedStateCache := nil;
  FExecStateAsFunc := False;
end;

{ 0x83D26C (Assign, after the base fields) and 0x83D4B8 (AssignDynamic) copy the same fields in this order }
procedure CopyCollisionMesh(D, S: TXCollisionMeshProperty);
begin
  D.FDetection := S.FDetection;
  D.FRayCastIntersect := S.FRayCastIntersect;
  D.FPriority := S.FPriority;
  D.SetCollidedStateName(S.FCollidedStateName);
  D.SetUncollidedStateName(S.FUncollidedStateName);
  D.FBoundingMode := S.FBoundingMode;
  D.FBoundingData := S.FBoundingData;
  D.FBoundingSpace := S.FBoundingSpace;
  D.FCustomBoundingAABBMin := S.FCustomBoundingAABBMin;
  D.FCustomBoundingAABBMax := S.FCustomBoundingAABBMax;
  D.FCustomBoundingSphere := S.FCustomBoundingSphere;
  D.FUseCustAABBinSP := S.FUseCustAABBinSP;
  D.FUseCameraCollision := S.FUseCameraCollision;
  D.FUseNoSPCull := S.FUseNoSPCull;
  D.FUseCustTransformed := S.FUseCustTransformed;
  D.FUncollideDelta := S.FUncollideDelta;
  D.FRayCastUsingTLF := S.FRayCastUsingTLF;
  D.FRayCastNotifyState := S.FRayCastNotifyState;
  D.FCIEnabled := S.FCIEnabled;
  D.FCIMovable := S.FCIMovable;
  D.FCIMass := S.FCIMass;
  D.FCIIntersectRadius := S.FCIIntersectRadius;
  D.FCIMaxDistKoef := S.FCIMaxDistKoef;
  D.FCIDeltaStep := S.FCIDeltaStep;
  D.FCIRotationSpeed := S.FCIRotationSpeed;
  D.FCIStuckAngle := S.FCIStuckAngle;
  D.FCIEpsilonAngle := S.FCIEpsilonAngle;
  D.FCIEpsilonShift := S.FCIEpsilonShift;
  D.FCIEpsilonMove := S.FCIEpsilonMove;
  D.FCIDistExtPointEpsilon := S.FCIDistExtPointEpsilon;
  D.FCIAvoidPointMaxAngle := S.FCIAvoidPointMaxAngle;
  D.FCIMaxCollideCounter := S.FCIMaxCollideCounter;
  D.FCIMaxProcessObject := S.FCIMaxProcessObject;
  D.FBVTestEnabled := S.FBVTestEnabled;
  D.FBVTestShpereRadius := S.FBVTestShpereRadius;
  D.FBVRayCastIntersect := S.FBVRayCastIntersect;
  D.FBVUseTrackNode := S.FBVUseTrackNode;
  D.FCollidedExecRQFr := S.FCollidedExecRQFr;
  D.FCollidedExecRQFOVFr := S.FCollidedExecRQFOVFr;
  D.FCollidedExecMMNoneFr := S.FCollidedExecMMNoneFr;
  D.FCollidedExecRQEn := S.FCollidedExecRQEn;
  D.FCollidedExecRQFOVEn := S.FCollidedExecRQFOVEn;
  D.FCollidedExecMMNoneEn := S.FCollidedExecMMNoneEn;
  D.FCollidedExecRQNl := S.FCollidedExecRQNl;
  D.FCollidedExecRQFOVNl := S.FCollidedExecRQFOVNl;
  D.FCollidedExecMMNoneNl := S.FCollidedExecMMNoneNl;
  D.FUnCollidedExecRQFr := S.FUnCollidedExecRQFr;
  D.FUnCollidedExecRQFOVFr := S.FUnCollidedExecRQFOVFr;
  D.FUnCollidedExecRQTestAllFrontFr := S.FUnCollidedExecRQTestAllFrontFr;
  D.FUnCollidedExecMMNoneFr := S.FUnCollidedExecMMNoneFr;
  D.FUnCollidedExecRQEn := S.FUnCollidedExecRQEn;
  D.FUnCollidedExecRQFOVEn := S.FUnCollidedExecRQFOVEn;
  D.FUnCollidedExecMMNoneEn := S.FUnCollidedExecMMNoneEn;
  D.FUnCollidedExecRQNl := S.FUnCollidedExecRQNl;
  D.FUnCollidedExecRQFOVNl := S.FUnCollidedExecRQFOVNl;
  D.FUnCollidedExecMMNoneNl := S.FUnCollidedExecMMNoneNl;
  D.FCollidedStateCache := S.FCollidedStateCache;
  D.FUncollidedStateCache := S.FUncollidedStateCache;
  D.FExecStateAsFunc := S.FExecStateAsFunc;
end;

procedure TXCollisionMeshProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXCollisionMeshProperty) then Exit;
  CopyCollisionMesh(Self, TXCollisionMeshProperty(Source));
end;

function TXCollisionMeshProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXCollisionMeshProperty) then
  begin
    CopyCollisionMesh(Self, TXCollisionMeshProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXCollisionMeshProperty.GetClassName: AnsiString;
begin
  Result := 'CollisionMeshProperty';
end;

procedure TXCollisionMeshProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDetection, 1);
    Stream.Write(FRayCastIntersect, 1);
    Stream.Write(FPriority, 4);
    Sub_00846A88(Stream, FCollidedStateName);
    Sub_00846A88(Stream, FUncollidedStateName);
    Stream.Write(FBoundingMode, 1);
    Stream.Write(FBoundingData, 1);
    Stream.Write(FBoundingSpace, 1);
    Stream.Write(FCustomBoundingAABBMin, 24);  { AABBMin and AABBMax in one block }
    Stream.Write(FCustomBoundingSphere, 4);
    Stream.Write(FUseCustAABBinSP, 1);
    Stream.Write(FUseCameraCollision, 1);
    Stream.Write(FUseNoSPCull, 1);
    Stream.Write(FUseCustTransformed, 1);
    Stream.Write(FUncollideDelta, 4);
    Stream.Write(FRayCastUsingTLF, 1);
    Sub_00846A88(Stream, FRayCastNotifyState);
    Stream.Write(FCIEnabled, 1);
    Stream.Write(FCIMovable, 1);
    Stream.Write(FCIMass, 4);
    Stream.Write(FCIIntersectRadius, 4);
    Stream.Write(FCIMaxDistKoef, 4);
    Stream.Write(FCIDeltaStep, 4);
    Stream.Write(FCIRotationSpeed, 4);
    Stream.Write(FCIStuckAngle, 4);
    Stream.Write(FCIEpsilonAngle, 4);
    Stream.Write(FCIEpsilonShift, 4);
    Stream.Write(FCIEpsilonMove, 4);
    Stream.Write(FCIDistExtPointEpsilon, 4);
    Stream.Write(FCIAvoidPointMaxAngle, 4);
    Stream.Write(FCIMaxCollideCounter, 4);
    Stream.Write(FCIMaxProcessObject, 4);
    Stream.Write(FBVTestEnabled, 1);
    Stream.Write(FBVTestShpereRadius, 4);
    Stream.Write(FBVRayCastIntersect, 1);
    Stream.Write(FBVUseTrackNode, 1);
    Stream.Write(FCollidedExecRQFr, 1);
    Stream.Write(FCollidedExecRQFOVFr, 4);
    Stream.Write(FCollidedExecMMNoneFr, 1);
    Stream.Write(FCollidedExecRQEn, 1);
    Stream.Write(FCollidedExecRQFOVEn, 4);
    Stream.Write(FCollidedExecMMNoneEn, 1);
    Stream.Write(FCollidedExecRQNl, 1);
    Stream.Write(FCollidedExecRQFOVNl, 4);
    Stream.Write(FCollidedExecMMNoneNl, 1);
    Stream.Write(FUnCollidedExecRQFr, 1);
    Stream.Write(FUnCollidedExecRQFOVFr, 4);
    Stream.Write(FUnCollidedExecRQTestAllFrontFr, 1);
    Stream.Write(FUnCollidedExecMMNoneFr, 1);
    Stream.Write(FUnCollidedExecRQEn, 1);
    Stream.Write(FUnCollidedExecRQFOVEn, 4);
    Stream.Write(FUnCollidedExecMMNoneEn, 1);
    Stream.Write(FUnCollidedExecRQNl, 1);
    Stream.Write(FUnCollidedExecRQFOVNl, 4);
    Stream.Write(FUnCollidedExecMMNoneNl, 1);
    Stream.Write(FExecStateAsFunc, 1);
  end;
end;

procedure TXCollisionMeshProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDetection, 1);
    Stream.Read(FRayCastIntersect, 1);
    Stream.Read(FPriority, 4);
    SetCollidedStateName(Sub_00846A44(Stream));
    SetUncollidedStateName(Sub_00846A44(Stream));
    Stream.Read(FBoundingMode, 1);
    Stream.Read(FBoundingData, 1);
    Stream.Read(FBoundingSpace, 1);
    Stream.Read(FCustomBoundingAABBMin, 24);
    Stream.Read(FCustomBoundingSphere, 4);
    Stream.Read(FUseCustAABBinSP, 1);
    Stream.Read(FUseCameraCollision, 1);
    Stream.Read(FUseNoSPCull, 1);
    Stream.Read(FUseCustTransformed, 1);
    Stream.Read(FUncollideDelta, 4);
    Stream.Read(FRayCastUsingTLF, 1);
    FRayCastNotifyState := Sub_00846A44(Stream);
    Stream.Read(FCIEnabled, 1);
    Stream.Read(FCIMovable, 1);
    Stream.Read(FCIMass, 4);
    Stream.Read(FCIIntersectRadius, 4);
    Stream.Read(FCIMaxDistKoef, 4);
    Stream.Read(FCIDeltaStep, 4);
    Stream.Read(FCIRotationSpeed, 4);
    Stream.Read(FCIStuckAngle, 4);
    Stream.Read(FCIEpsilonAngle, 4);
    Stream.Read(FCIEpsilonShift, 4);
    Stream.Read(FCIEpsilonMove, 4);
    Stream.Read(FCIDistExtPointEpsilon, 4);
    Stream.Read(FCIAvoidPointMaxAngle, 4);
    Stream.Read(FCIMaxCollideCounter, 4);
    Stream.Read(FCIMaxProcessObject, 4);
    Stream.Read(FBVTestEnabled, 1);
    Stream.Read(FBVTestShpereRadius, 4);
    Stream.Read(FBVRayCastIntersect, 1);
    Stream.Read(FBVUseTrackNode, 1);
    Stream.Read(FCollidedExecRQFr, 1);
    Stream.Read(FCollidedExecRQFOVFr, 4);
    Stream.Read(FCollidedExecMMNoneFr, 1);
    Stream.Read(FCollidedExecRQEn, 1);
    Stream.Read(FCollidedExecRQFOVEn, 4);
    Stream.Read(FCollidedExecMMNoneEn, 1);
    Stream.Read(FCollidedExecRQNl, 1);
    Stream.Read(FCollidedExecRQFOVNl, 4);
    Stream.Read(FCollidedExecMMNoneNl, 1);
    Stream.Read(FUnCollidedExecRQFr, 1);
    Stream.Read(FUnCollidedExecRQFOVFr, 4);
    Stream.Read(FUnCollidedExecRQTestAllFrontFr, 1);
    Stream.Read(FUnCollidedExecMMNoneFr, 1);
    Stream.Read(FUnCollidedExecRQEn, 1);
    Stream.Read(FUnCollidedExecRQFOVEn, 4);
    Stream.Read(FUnCollidedExecMMNoneEn, 1);
    Stream.Read(FUnCollidedExecRQNl, 1);
    Stream.Read(FUnCollidedExecRQFOVNl, 4);
    Stream.Read(FUnCollidedExecMMNoneNl, 1);
    Stream.Read(FExecStateAsFunc, 1);
  end;
end;

procedure TXCollisionMeshProperty.ResetAddress;
begin
  FCollidedStateCache := nil;
  FUncollidedStateCache := nil;
end;

procedure TXCollisionMeshProperty.DoCollide(Sender: TObject);
begin
  if FExecStateAsFunc then
  begin
    if FCollidedStateCache = nil then
      FCollidedStateCache := Sub_0070E9FC(Sub_00705944, FCollidedStateName);
    if FCollidedStateCache <> nil then
      Sub_007059D8(ScriptFunctionCode(FCollidedStateCache), Sender);
  end
  else
    TXGameObject(Sender).Sub_007CA4F8(TXGameObject(Sender).Sub_007CE3FC);
end;

procedure TXCollisionMeshProperty.DoUncollide(Sender: TObject);
begin
  if FExecStateAsFunc then
  begin
    if FUncollidedStateCache = nil then
      FUncollidedStateCache := Sub_0070E9FC(Sub_00705944, FUncollidedStateName);
    if FUncollidedStateCache <> nil then
      Sub_007059D8(ScriptFunctionCode(FUncollidedStateCache), Sender);
  end
  else
    TXGameObject(Sender).Sub_007CA4F8(TXGameObject(Sender).Sub_007CE47C);
end;

procedure TXCollisionMeshProperty.Sub_0083DEEC(Sender: TObject);
begin
  DoCollide(Sender);
end;

procedure TXCollisionMeshProperty.Sub_0083DF44(Sender: TObject);
begin
  DoUncollide(Sender);
end;

procedure TXCollisionMeshProperty.Sub_0083DED8;
begin
  ResetAddress;
end;

{ ---------------------------------------------------------------- TXActorProperty }

function TXActorProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FLODActorName, 'LODActorName');
    AStruct.Sub_00895DFC(FRandomMeshName, 'RandomMeshName');
    AStruct.Sub_00895F6C(FDefaultMeshName, 'DefaultMeshName');
    AStruct.Sub_00896E90('UseParentTLFToPosition', FUseParentTLFToPosition);
    L := AStruct.Sub_00895430('UseableMeshes');
    for I := 0 to GetCountUseableMeshes - 1 do
      L.Sub_00895430(IntToStr(I)).Sub_00895774(GetUseableMesh(I));
    Result := True;
  end;
end;

function TXActorProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  B: Boolean;
  L: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    SetCountUseableMeshes(0);
    if AStruct.Sub_00895F6C(S, 'LODActorName') then FLODActorName := S;
    if AStruct.Sub_00895DFC(B, 'RandomMeshName') then FRandomMeshName := B;
    if AStruct.Sub_00895F6C(S, 'DefaultMeshName') then FDefaultMeshName := S;
    FUseParentTLFToPosition := AStruct.Sub_008967B4('UseParentTLFToPosition', False);
    L := AStruct.Sub_008959F8('UseableMeshes');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        SetUseableMesh(I, L.Sub_00895D5C(I).Sub_0089554C);
    Result := True;
  end;
end;

function TXActorProperty.GetUseableMesh(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < GetCountUseableMeshes) then
    Result := FUseableMeshes[Index]
  else
    Result := False;
end;

procedure TXActorProperty.SetUseableMesh(Index: Integer; Value: Boolean);
begin
  if Index >= 0 then
  begin
    if Index >= GetCountUseableMeshes then SetCountUseableMeshes(Index + 1);
    FUseableMeshes[Index] := Value;
  end;
end;

function TXActorProperty.GetCountUseableMeshes: Integer;
begin
  Result := Length(FUseableMeshes);
end;

procedure TXActorProperty.SetCountUseableMeshes(Value: Integer);
begin
  SetLength(FUseableMeshes, Value);
end;

function TXActorProperty.Sub_0083E290(Index: Integer): Boolean;
begin
  Result := GetUseableMesh(Index);
end;

procedure TXActorProperty.Sub_0083E2B4(Index: Integer; Value: Boolean);
begin
  SetUseableMesh(Index, Value);
end;

constructor TXActorProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  SetCountUseableMeshes(0);
end;

destructor TXActorProperty.Destroy;
begin
  SetCountUseableMeshes(0);
  inherited Destroy;
end;

procedure TXActorProperty.Assign(Source: TXBaseProperty);
var
  Src: TXActorProperty;
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXActorProperty) then Exit;
  Src := TXActorProperty(Source);
  FLODActorName := Src.FLODActorName;
  FRandomMeshName := Src.FRandomMeshName;
  FDefaultMeshName := Src.FDefaultMeshName;
  FUseableMeshes := Copy(Src.FUseableMeshes, 0, Length(Src.FUseableMeshes));
end;

function TXActorProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Src: TXActorProperty;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXActorProperty) then
  begin
    Src := TXActorProperty(Source);
    FLODActorName := Src.FLODActorName;
    FRandomMeshName := Src.FRandomMeshName;
    FDefaultMeshName := Src.FDefaultMeshName;
    FUseableMeshes := Copy(Src.FUseableMeshes, 0, Length(Src.FUseableMeshes));
    Result := True;
  end
  else
    Result := False;
end;

function TXActorProperty.GetClassName: AnsiString;
begin
  Result := 'ActorProperty';
end;

procedure TXActorProperty.SaveToBinStream(Stream: TStream);
var
  I, N: Integer;
  C, Flags: Byte;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FLODActorName);
    Flags := 0;
    if FRandomMeshName then Flags := Flags or 1;
    if FUseParentTLFToPosition then Flags := Flags or 2;
    Stream.Write(Flags, 1);
    Sub_00846A88(Stream, FDefaultMeshName);
    N := GetCountUseableMeshes;
    Stream.Write(N, 4);
    for I := 0 to N - 1 do
    begin
      C := Byte(FUseableMeshes[I]);
      Stream.Write(C, 1);
    end;
  end;
end;

procedure TXActorProperty.LoadFromBinStream(Stream: TStream);
var
  I, N: Integer;
  C, Flags: Byte;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FLODActorName := Sub_00846A44(Stream);
    Stream.Read(Flags, 1);
    FRandomMeshName := Flags and 1 <> 0;
    FUseParentTLFToPosition := Flags and 2 <> 0;
    FDefaultMeshName := Sub_00846A44(Stream);
    Stream.Read(N, 4);
    SetCountUseableMeshes(N);
    for I := 0 to GetCountUseableMeshes - 1 do
    begin
      Stream.Read(C, 1);
      FUseableMeshes[I] := Boolean(C);
    end;
  end;
end;

{ ---------------------------------------------------------------- TXMeshMaterialProperty }

constructor TXMeshMaterialProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FUseableMaterials := TStringList.Create;
  FUseSeasonMaterial := False;
  FUseableSummerMaterials := TStringList.Create;
  FUseableAutumnMaterials := TStringList.Create;
  FUseableWinterMaterials := TStringList.Create;
  FUseableSpringMaterials := TStringList.Create;
end;

destructor TXMeshMaterialProperty.Destroy;
begin
  FUseableMaterials.Destroy;
  FUseableSummerMaterials.Destroy;
  FUseableAutumnMaterials.Destroy;
  FUseableWinterMaterials.Destroy;
  FUseableSpringMaterials.Destroy;
  inherited Destroy;
end;

function TXMeshMaterialProperty.GetUseableMaterials: TStrings;
begin
  Result := FUseableMaterials;
end;

procedure TXMeshMaterialProperty.SetUseableMaterials(Value: TStrings);
begin
  FUseableMaterials.Assign(Value);
end;

procedure TXMeshMaterialProperty.SetUseableSummerMaterials(Value: TStrings);
begin
  FUseableSummerMaterials.Assign(Value);
end;

procedure TXMeshMaterialProperty.SetUseableAutumnMaterials(Value: TStrings);
begin
  FUseableAutumnMaterials.Assign(Value);
end;

procedure TXMeshMaterialProperty.SetUseableWinterMaterials(Value: TStrings);
begin
  FUseableWinterMaterials.Assign(Value);
end;

procedure TXMeshMaterialProperty.SetUseableSpringMaterials(Value: TStrings);
begin
  FUseableSpringMaterials.Assign(Value);
end;

function TXMeshMaterialProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FDefaultMaterialName, 'DefaultMaterialName');
    AStruct.Sub_00895DFC(FRandomMaterialName, 'RandomMaterialName');
    AStruct.Sub_008960F4(GetUseableMaterials, 'UseableMaterials', False);
    AStruct.Sub_00895DFC(FUseSeasonMaterial, 'UseSeasonMaterial');
    AStruct.Sub_008960F4(FUseableSummerMaterials, 'UseableSummerMaterials', False);
    AStruct.Sub_008960F4(FUseableAutumnMaterials, 'UseableAutumnMaterials', False);
    AStruct.Sub_008960F4(FUseableWinterMaterials, 'UseableWinterMaterials', False);
    AStruct.Sub_008960F4(FUseableSpringMaterials, 'UseableSpringMaterials', False);
    Result := True;
  end;
end;

function TXMeshMaterialProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    GetUseableMaterials.Clear;
    FUseableSummerMaterials.Clear;
    FUseableAutumnMaterials.Clear;
    FUseableWinterMaterials.Clear;
    FUseableSpringMaterials.Clear;
    AStruct.Sub_00895F6C(FDefaultMaterialName, 'DefaultMaterialName');
    AStruct.Sub_00895DFC(FRandomMaterialName, 'RandomMaterialName');
    AStruct.Sub_008960F4(GetUseableMaterials, 'UseableMaterials', False);
    AStruct.Sub_00895DFC(FUseSeasonMaterial, 'UseSeasonMaterial');
    AStruct.Sub_008960F4(FUseableSummerMaterials, 'UseableSummerMaterials', False);
    AStruct.Sub_008960F4(FUseableAutumnMaterials, 'UseableAutumnMaterials', False);
    AStruct.Sub_008960F4(FUseableWinterMaterials, 'UseableWinterMaterials', False);
    AStruct.Sub_008960F4(FUseableSpringMaterials, 'UseableSpringMaterials', False);
    Result := True;
  end;
end;

procedure TXMeshMaterialProperty.Assign(Source: TXBaseProperty);
var
  Src: TXMeshMaterialProperty;
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXMeshMaterialProperty) then Exit;
  Src := TXMeshMaterialProperty(Source);
  FDefaultMaterialName := Src.FDefaultMaterialName;
  FRandomMaterialName := Src.FRandomMaterialName;
  FUseableMaterials.Assign(Src.FUseableMaterials);
  FUseSeasonMaterial := Src.FUseSeasonMaterial;
  FUseableSummerMaterials.Assign(Src.FUseableSummerMaterials);
  FUseableAutumnMaterials.Assign(Src.FUseableAutumnMaterials);
  FUseableWinterMaterials.Assign(Src.FUseableWinterMaterials);
  FUseableSpringMaterials.Assign(Src.FUseableSpringMaterials);
end;

function TXMeshMaterialProperty.GetClassName: AnsiString;
begin
  Result := 'MeshMaterialProperty';
end;

procedure TXMeshMaterialProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FDefaultMaterialName);
    Stream.Write(FRandomMaterialName, 1);
    WriteStringList(Stream, FUseableMaterials);
    Stream.Write(FUseSeasonMaterial, 1);
    WriteStringList(Stream, FUseableSummerMaterials);
    WriteStringList(Stream, FUseableAutumnMaterials);
    WriteStringList(Stream, FUseableWinterMaterials);
    WriteStringList(Stream, FUseableSpringMaterials);
  end;
end;

procedure TXMeshMaterialProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  FDefaultMaterialName := Sub_00846A44(Stream);
  Stream.Read(FRandomMaterialName, 1);
  ReadStringList(Stream, FUseableMaterials);
  Stream.Read(FUseSeasonMaterial, 1);
  ReadStringList(Stream, FUseableSummerMaterials);
  ReadStringList(Stream, FUseableAutumnMaterials);
  ReadStringList(Stream, FUseableWinterMaterials);
  ReadStringList(Stream, FUseableSpringMaterials);
end;

{ ---------------------------------------------------------------- TXMaterialProperty }

function TXMaterialProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  N: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    N := AStruct.Sub_00895430('Mesh');
    for I := 0 to GetMeshMaterialsCount - 1 do
      GetMeshMaterial(I).SaveToStruct(N.Sub_00895430(IntToStr(I)));
    Result := True;
  end;
end;

function TXMaterialProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  N: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    MeshMaterialsClear;
    N := AStruct.Sub_008959F8('Mesh');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
        MeshMaterialsAdd.LoadFromStruct(N.Sub_00895D5C(I));
    Result := True;
  end;
end;

function TXMaterialProperty.GetMeshMaterial(Index: Integer): TXMeshMaterialProperty;
begin
  if (Index >= 0) and (Index < GetMeshMaterialsCount) then
    Result := TXMeshMaterialProperty(FMeshMaterials.Sub_0089DF30(Index))
  else
    Result := nil;
end;

function TXMaterialProperty.GetMeshMaterialsCount: Integer;
begin
  Result := FMeshMaterials.Count;
end;

procedure TXMaterialProperty.SetMeshMaterialsCount(Value: Integer);
var
  I: Integer;
begin
  for I := FMeshMaterials.Count to Value - 1 do
    MeshMaterialsAdd;
end;

function TXMaterialProperty.MeshMaterialsAdd: TXMeshMaterialProperty;
begin
  Result := TXMeshMaterialProperty.Create(FOwner);
  FMeshMaterials.Sub_0089DD90(Result);
end;

procedure TXMaterialProperty.MeshMaterialsClear;
var
  I: Integer;
  M: TObject;
begin
  for I := FMeshMaterials.Count - 1 downto 0 do
  begin
    M := FMeshMaterials.Sub_0089DF30(I);
    if M <> nil then
    begin
      M.Destroy;
      FMeshMaterials.Sub_0089E038(M);
    end;
  end;
end;

function TXMaterialProperty.Sub_0083F060(Index: Integer): TXMeshMaterialProperty;
begin
  Result := GetMeshMaterial(Index);
end;

function TXMaterialProperty.Sub_0083F348: TXMeshMaterialProperty;
begin
  Result := MeshMaterialsAdd;
end;

procedure TXMaterialProperty.Sub_0083F36C;
begin
  MeshMaterialsClear;
end;

constructor TXMaterialProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FMeshMaterials := TPersistentObjectList.Create;
end;

destructor TXMaterialProperty.Destroy;
begin
  MeshMaterialsClear;
  FMeshMaterials.Destroy;
  inherited Destroy;
end;

procedure TXMaterialProperty.Assign(Source: TXBaseProperty);
var
  I: Integer;
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMaterialProperty) then
  begin
    MeshMaterialsClear;
    for I := 0 to TXMaterialProperty(Source).GetMeshMaterialsCount - 1 do
      MeshMaterialsAdd.Assign(TXMaterialProperty(Source).GetMeshMaterial(I));
  end;
end;

function TXMaterialProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  I: Integer;
  S, D: TXMeshMaterialProperty;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXMaterialProperty) then
  begin
    MeshMaterialsClear;
    for I := 0 to TXMaterialProperty(Source).GetMeshMaterialsCount - 1 do
    begin
      S := TXMaterialProperty(Source).GetMeshMaterial(I);
      D := MeshMaterialsAdd;
      D.FDefaultMaterialName := S.FDefaultMaterialName;
      D.FRandomMaterialName := S.FRandomMaterialName;
      D.SetUseableMaterials(S.GetUseableMaterials);
      D.FUseSeasonMaterial := S.FUseSeasonMaterial;
      D.SetUseableSummerMaterials(S.FUseableSummerMaterials);
      D.SetUseableAutumnMaterials(S.FUseableAutumnMaterials);
      D.SetUseableWinterMaterials(S.FUseableWinterMaterials);
      D.SetUseableSpringMaterials(S.FUseableSpringMaterials);
    end;
    Result := True;
  end
  else
    Result := False;
end;

function TXMaterialProperty.GetClassName: AnsiString;
begin
  Result := 'MaterialProperty';
end;

procedure TXMaterialProperty.SaveToBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  N := GetMeshMaterialsCount;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    GetMeshMaterial(I).SaveToBinStream(Stream);
end;

procedure TXMaterialProperty.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(N, 4);
    MeshMaterialsClear;
    for I := 0 to N - 1 do
      MeshMaterialsAdd.LoadFromBinStream(Stream);
  end;
end;

{ ---------------------------------------------------------------- TXStateMachineProperty }

function TXStateMachineProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00896E90('Active', FActive);
    AStruct.Sub_008971C4('StateMachine.LoadFromFile', FStateMachine.FileScript);
    AStruct.Sub_008971C4('InitStateName', FInitStateName);
    AStruct.Sub_008971C4('DestroyStateName', FDestroyStateName);
    AStruct.Sub_008971C4('DesignInitStateName', FDesignInitStateName);
    AStruct.Sub_008971C4('AfterLoadStateName', FAfterLoadStateName);
    AStruct.Sub_008971C4('BeforeSaveStateName', FBeforeSaveStateName);
    AStruct.Sub_008971C4('InLoadStateName', FInLoadStateName);
    AStruct.Sub_008971C4('TagChangedStateName', FTagChangedStateName);
    AStruct.Sub_008971C4('ProgressOption', G008F5E4C[Ord(FProgressOption)]);
    AStruct.Sub_008971C4('ProgressChildOption', G008F5E5C[Ord(FProgressChildOption)]);
    AStruct.Sub_008970B0('Interval', FInterval);
    Result := True;
  end;
end;

function TXStateMachineProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FActive := AStruct.Sub_008967B4('Active', FActive);
    if AStruct.Sub_00895F6C(S, 'StateMachine.LoadFromFile') then
      SetStateMachine(FOwner.GetStateMachineLibrary.Sub_0056A838(S));
    if AStruct.Sub_0089847C('DefaultInitStateName') then
      FInitStateName := AStruct.Sub_00896BAC('DefaultInitStateName', FInitStateName)
    else
      FInitStateName := AStruct.Sub_00896BAC('InitStateName', FInitStateName);
    FDestroyStateName := AStruct.Sub_00896BAC('DestroyStateName', FDestroyStateName);
    if AStruct.Sub_0089847C('DesignTimeInitStateName') then
      FDesignInitStateName := AStruct.Sub_00896BAC('DesignTimeInitStateName', FDesignInitStateName)
    else
      FDesignInitStateName := AStruct.Sub_00896BAC('DesignInitStateName', FDesignInitStateName);
    FAfterLoadStateName := AStruct.Sub_00896BAC('AfterLoadStateName', FAfterLoadStateName);
    FBeforeSaveStateName := AStruct.Sub_00896BAC('BeforeSaveStateName', FBeforeSaveStateName);
    FInLoadStateName := AStruct.Sub_00896BAC('InLoadStateName', FInLoadStateName);
    if AStruct.Sub_0089847C('TagStatesChangedStateName') then
      SetTagChangedStateName(AStruct.Sub_00896BAC('TagStatesChangedStateName', FTagChangedStateName))
    else
      SetTagChangedStateName(AStruct.Sub_00896BAC('TagChangedStateName', FTagChangedStateName));
    if AStruct.Sub_0089847C('StateMachineProgressOption') then
      S := AStruct.Sub_00896BAC('StateMachineProgressOption', G008F5E4C[Ord(FProgressOption)])
    else
      S := AStruct.Sub_00896BAC('ProgressOption', G008F5E4C[Ord(FProgressOption)]);
    FProgressOption := TXStateMachineProgressOption(Sub_00895358(G008F5E4C, S,
      Ord(FProgressOption)));
    if AStruct.Sub_0089847C('StateMachineProgressChildrenOption') then
      S := AStruct.Sub_00896BAC('StateMachineProgressChildrenOption',
        G008F5E5C[Ord(FProgressChildOption)])
    else
      S := AStruct.Sub_00896BAC('ProgressChildOption', G008F5E5C[Ord(FProgressChildOption)]);
    FProgressChildOption := TXStateMachineProgressChildrenOption(Sub_00895358(G008F5E5C,
      S, Ord(FProgressChildOption)));
    if AStruct.Sub_0089847C('StateMachineInterval') then
      FInterval := AStruct.Sub_00896A8C('StateMachineInterval', FInterval)
    else
      FInterval := AStruct.Sub_00896A8C('Interval', FInterval);
    Result := True;
  end;
end;

function TXStateMachineProperty.GetAfterLoadStateIndex: Integer;
var
  St: TXBaseState;
begin
  St := FStateMachine.Sub_00863AA0(FAfterLoadStateIndex);
  if (St = nil) or not SameText(St.Name, FAfterLoadStateName) then
    FAfterLoadStateIndex := FStateMachine.Sub_00863C3C(FAfterLoadStateName);
  Result := FAfterLoadStateIndex;
end;

function TXStateMachineProperty.GetInLoadStateIndex: Integer;
var
  St: TXBaseState;
begin
  St := FStateMachine.Sub_00863AA0(FInLoadStateIndex);
  if (St = nil) or not SameText(St.Name, FInLoadStateName) then
    FInLoadStateIndex := FStateMachine.Sub_00863C3C(FInLoadStateName);
  Result := FInLoadStateIndex;
end;

function TXStateMachineProperty.GetTagChangedStateIndex: Integer;
begin
  if FTagChangedStateIndex = -2 then
    FTagChangedStateIndex := FStateMachine.Sub_00863C3C(FTagChangedStateName);
  Result := FTagChangedStateIndex;
end;

procedure TXStateMachineProperty.SetTagChangedStateName(const Value: AnsiString);
begin
  FTagChangedStateName := Value;
  FTagChangedStateIndex := -2;
end;

function TXStateMachineProperty.GetBeforeSaveStateIndex: Integer;
var
  St: TXBaseState;
begin
  St := FStateMachine.Sub_00863AA0(FBeforeSaveStateIndex);
  if (St = nil) or not SameText(St.Name, FBeforeSaveStateName) then
    FBeforeSaveStateIndex := FStateMachine.Sub_00863C3C(FBeforeSaveStateName);
  Result := FBeforeSaveStateIndex;
end;

procedure TXStateMachineProperty.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Sub_00863EB8(Value);
end;

constructor TXStateMachineProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FStateMachine := TXStateMachine.Create;
  FActive := False;
  FInitStateName := '';
  FDestroyStateName := '';
  FDesignInitStateName := '';
  FProgressOption := smpoNever;
  FProgressChildOption := smpcoNever;
  FInterval := 0;
  FBeforeSaveStateName := '';
  FBeforeSaveStateIndex := -1;
  FAfterLoadStateName := '';
  FAfterLoadStateIndex := -1;
  FInLoadStateName := '';
  FInLoadStateIndex := -1;
  FTagChangedStateName := '';
  FTagChangedStateIndex := -2;
end;

destructor TXStateMachineProperty.Destroy;
begin
  FStateMachine.Destroy;
  inherited Destroy;
end;

procedure TXStateMachineProperty.Assign(Source: TXBaseProperty);
var
  Src: TXStateMachineProperty;
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXStateMachineProperty) then Exit;
  Src := TXStateMachineProperty(Source);
  FActive := Src.FActive;
  FStateMachine.Sub_00863EB8(Src.FStateMachine);
  FInitStateName := Src.FInitStateName;
  FDestroyStateName := Src.FDestroyStateName;
  FDesignInitStateName := Src.FDesignInitStateName;
  FProgressOption := Src.FProgressOption;
  FProgressChildOption := Src.FProgressChildOption;
  FInterval := Src.FInterval;
  FAfterLoadStateName := Src.FAfterLoadStateName;
  FAfterLoadStateIndex := Src.FAfterLoadStateIndex;
  FInLoadStateName := Src.FInLoadStateName;
  FInLoadStateIndex := Src.FInLoadStateIndex;
  FTagChangedStateName := Src.FTagChangedStateName;
  FTagChangedStateIndex := Src.FTagChangedStateIndex;
  FBeforeSaveStateName := Src.FBeforeSaveStateName;
  FBeforeSaveStateIndex := Src.FBeforeSaveStateIndex;
end;

function TXStateMachineProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Src: TXStateMachineProperty;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXStateMachineProperty) then
  begin
    Src := TXStateMachineProperty(Source);
    FActive := Src.FActive;
    SetStateMachine(Src.FStateMachine);
    FInitStateName := Src.FInitStateName;
    FDestroyStateName := Src.FDestroyStateName;
    FDesignInitStateName := Src.FDesignInitStateName;
    FProgressOption := Src.FProgressOption;
    FProgressChildOption := Src.FProgressChildOption;
    FInterval := Src.FInterval;
    FAfterLoadStateName := Src.FAfterLoadStateName;
    FBeforeSaveStateName := Src.FBeforeSaveStateName;
    SetTagChangedStateName(Src.FTagChangedStateName);
    Result := True;
  end
  else
    Result := False;
end;

function TXStateMachineProperty.GetClassName: AnsiString;
begin
  Result := 'StateMachineProperty';
end;

procedure TXStateMachineProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FActive, 1);
  FStateMachine.Sub_00863620(Stream);
  Sub_00846A88(Stream, FInitStateName);
  Sub_00846A88(Stream, FDestroyStateName);
  Sub_00846A88(Stream, FDesignInitStateName);
  Sub_00846A88(Stream, FBeforeSaveStateName);
  Sub_00846A88(Stream, FAfterLoadStateName);
  Sub_00846A88(Stream, FInLoadStateName);
  Sub_00846A88(Stream, FTagChangedStateName);
  Stream.Write(FProgressOption, 1);
  Stream.Write(FProgressChildOption, 1);
  Stream.Write(FInterval, 4);
end;

procedure TXStateMachineProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FActive, 1);
  FStateMachine.Sub_00863780(Stream);
  FInitStateName := Sub_00846A44(Stream);
  FDestroyStateName := Sub_00846A44(Stream);
  FDesignInitStateName := Sub_00846A44(Stream);
  FBeforeSaveStateName := Sub_00846A44(Stream);
  FAfterLoadStateName := Sub_00846A44(Stream);
  FInLoadStateName := Sub_00846A44(Stream);
  SetTagChangedStateName(Sub_00846A44(Stream));
  Stream.Read(FProgressOption, 1);
  Stream.Read(FProgressChildOption, 1);
  Stream.Read(FInterval, 4);
end;

{ ---------------------------------------------------------------- TXMoveProperty }

function TXMoveProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F10(FMoveStep, 'MoveStep');
    AStruct.Sub_00895E58(FMoveStepInterval, 'MoveStepInterval');
    AStruct.Sub_00895F10(FEpsilonDistance, 'EpsilonDistance');
    AStruct.Sub_008977B8(@FVirtualDirection, 'VirtualDirection', 3);
    Result := True;
  end;
end;

function TXMoveProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895F10(FMoveStep, 'MoveStep');
    AStruct.Sub_00895E58(FMoveStepInterval, 'MoveStepInterval');
    AStruct.Sub_00895F10(FEpsilonDistance, 'EpsilonDistance');
    AStruct.Sub_008977B8(@FVirtualDirection, 'VirtualDirection', 3);
    Result := True;
  end;
end;

constructor TXMoveProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FVirtualDirection := XVector;
end;

destructor TXMoveProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXMoveProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMoveProperty) then
    with TXMoveProperty(Source) do
    begin
      Self.FMoveStep := FMoveStep;
      Self.FMoveStepInterval := FMoveStepInterval;
      Self.FEpsilonDistance := FEpsilonDistance;
      Self.FVirtualDirection := FVirtualDirection;
    end;
end;

function TXMoveProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXMoveProperty) then
  begin
    with TXMoveProperty(Source) do
    begin
      Self.FMoveStep := FMoveStep;
      Self.FMoveStepInterval := FMoveStepInterval;
      Self.FEpsilonDistance := FEpsilonDistance;
      Self.FVirtualDirection := FVirtualDirection;
    end;
    Result := True;
  end
  else
    Result := False;
end;

function TXMoveProperty.GetClassName: AnsiString;
begin
  Result := 'MoveProperty';
end;

procedure TXMoveProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FMoveStep, 4);
  Stream.Write(FMoveStepInterval, 4);
  Stream.Write(FEpsilonDistance, 4);
  Stream.Write(FVirtualDirection, 12);
end;

procedure TXMoveProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FMoveStep, 4);
  Stream.Read(FMoveStepInterval, 4);
  Stream.Read(FEpsilonDistance, 4);
  Stream.Read(FVirtualDirection, 12);
end;

{ ---------------------------------------------------------------- TXRotateProperty }

function TXRotateProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F10(FTurnStep, 'TurnStep');
    AStruct.Sub_00895E58(FTurnStepInterval, 'TurnStepInterval');
    AStruct.Sub_00895F10(FEpsilonAngle, 'EpsilonAngle');
    AStruct.Sub_008977B8(@FVirtualUp, 'VirtualUp', 3);
    Result := True;
  end;
end;

function TXRotateProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895F10(FTurnStep, 'TurnStep');
    AStruct.Sub_00895E58(FTurnStepInterval, 'TurnStepInterval');
    AStruct.Sub_00895F10(FEpsilonAngle, 'EpsilonAngle');
    AStruct.Sub_008977B8(@FVirtualUp, 'VirtualUp', 3);
    Result := True;
  end;
end;

constructor TXRotateProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FVirtualUp := YVector;
end;

destructor TXRotateProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXRotateProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXRotateProperty) then
    with TXRotateProperty(Source) do
    begin
      Self.FTurnStepInterval := FTurnStepInterval;
      Self.FTurnStep := FTurnStep;
      Self.FEpsilonAngle := FEpsilonAngle;
      Self.FVirtualUp := FVirtualUp;
    end;
end;

function TXRotateProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXRotateProperty) then
  begin
    with TXRotateProperty(Source) do
    begin
      Self.FTurnStepInterval := FTurnStepInterval;
      Self.FTurnStep := FTurnStep;
      Self.FEpsilonAngle := FEpsilonAngle;
      Self.FVirtualUp := FVirtualUp;
    end;
    Result := True;
  end
  else
    Result := False;
end;

function TXRotateProperty.GetClassName: AnsiString;
begin
  Result := 'RotateProperty';
end;

procedure TXRotateProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FTurnStep, 4);
  Stream.Write(FTurnStepInterval, 4);
  Stream.Write(FEpsilonAngle, 4);
  Stream.Write(FVirtualUp, 12);
end;

procedure TXRotateProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FTurnStep, 4);
  Stream.Read(FTurnStepInterval, 4);
  Stream.Read(FEpsilonAngle, 4);
  Stream.Read(FVirtualUp, 12);
end;

{ ---------------------------------------------------------------- TXSoundProperty }

function TXSoundProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FSoundLibraryName, 'SoundLibraryName');
    AStruct.Sub_00895F6C(FSoundSourceName, 'SoundSourceName');
    AStruct.Sub_00895F10(FSoundRadius, 'SoundRadius');
    AStruct.Sub_00895F10(FSoundVolume, 'SoundVolume');
    Result := True;
  end;
end;

function TXSoundProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FSoundLibraryName, 'SoundLibraryName');
    AStruct.Sub_00895F6C(FSoundSourceName, 'SoundSourceName');
    AStruct.Sub_00895F10(FSoundRadius, 'SoundRadius');
    AStruct.Sub_00895F10(FSoundVolume, 'SoundVolume');
    Result := True;
  end;
end;

constructor TXSoundProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FSoundLibraryName := '';
  FSoundSourceName := '';
  FSoundRadius := 1;
  FSoundVolume := 1;
end;

destructor TXSoundProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXSoundProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXSoundProperty) then Exit;
  with TXSoundProperty(Source) do
  begin
    Self.FSoundLibraryName := FSoundLibraryName;
    Self.FSoundSourceName := FSoundSourceName;
    Self.FSoundRadius := FSoundRadius;
    Self.FSoundVolume := FSoundVolume;
  end;
end;

function TXSoundProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXSoundProperty) then
  begin
    with TXSoundProperty(Source) do
    begin
      Self.FSoundLibraryName := FSoundLibraryName;
      Self.FSoundSourceName := FSoundSourceName;
      Self.FSoundRadius := FSoundRadius;
      Self.FSoundVolume := FSoundVolume;
    end;
    Result := True;
  end
  else
    Result := False;
end;

function TXSoundProperty.GetClassName: AnsiString;
begin
  Result := 'SoundProperty';
end;

procedure TXSoundProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Sub_00846A88(Stream, FSoundLibraryName);
  Sub_00846A88(Stream, FSoundSourceName);
  Stream.Write(FSoundRadius, 4);
  Stream.Write(FSoundVolume, 4);
end;

procedure TXSoundProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  FSoundLibraryName := Sub_00846A44(Stream);
  FSoundSourceName := Sub_00846A44(Stream);
  Stream.Read(FSoundRadius, 4);
  Stream.Read(FSoundVolume, 4);
end;

{ ---------------------------------------------------------------- TXPFXProperty }

function TXPFXProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895E58(FLibSourceID, 'LibSourceID');
    AStruct.Sub_00895F6C(FLibSourceName, 'LibSourceName');
    AStruct.Sub_00895F6C(FLibManagerName, 'LibManagerName');
    AStruct.Sub_00895F6C(FBehaviourClass, 'BehaviourClass');
    AStruct.Sub_00895430('BehaviourStruct').Sub_00898270(TOSWParserStruct(FBehaviourStruct), True);
    AStruct.Sub_00895F6C(FEffectClass, 'EffectClass');
    AStruct.Sub_00895430('EffectStruct').Sub_00898270(TOSWParserStruct(FEffectStruct), True);
    AStruct.Sub_00895DFC(FBehavioursStored, 'BehavioursStored');
    AStruct.Sub_00895DFC(FEffectsStored, 'EffectsStored');
    if (FEffects <> nil) and (TOSWParserStruct(FEffects).Sub_008959B0 > 0) then
      AStruct.Sub_00895430('Effects').Sub_00898270(TOSWParserStruct(FEffects), True);
    if (FBehaviours <> nil) and (TOSWParserStruct(FBehaviours).Sub_008959B0 > 0) then
      AStruct.Sub_00895430('Behaviours').Sub_00898270(TOSWParserStruct(FBehaviours), True);
    if FRunCode <> '' then
      AStruct.Sub_0089630C(FRunCode, 'RunCode', True);
    Result := True;
  end;
end;

function TXPFXProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  X: TOSWParserStruct;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895E58(FLibSourceID, 'LibSourceID');
    AStruct.Sub_00895F6C(FLibSourceName, 'LibSourceName');
    AStruct.Sub_00895F6C(FLibManagerName, 'LibManagerName');
    AStruct.Sub_00895F6C(FBehaviourClass, 'BehaviourClass');
    X := AStruct.Sub_008959F8('BehaviourStruct');
    TOSWParserStruct(FBehaviourStruct).Sub_00895878;
    TOSWParserStruct(FBehaviourStruct).Sub_00898270(X, True);
    AStruct.Sub_00895F6C(FEffectClass, 'EffectClass');
    X := AStruct.Sub_008959F8('EffectStruct');
    TOSWParserStruct(FEffectStruct).Sub_00895878;
    TOSWParserStruct(FEffectStruct).Sub_00898270(X, True);
    AStruct.Sub_00895DFC(FBehavioursStored, 'BehavioursStored');
    AStruct.Sub_00895DFC(FEffectsStored, 'EffectsStored');
    X := AStruct.Sub_008959F8('Effects');
    if X <> nil then
    begin
      if FEffects = nil then
        FEffects := TOSWParserStruct.Create(nil);
      TOSWParserStruct(FEffects).Sub_00895878;
      TOSWParserStruct(FEffects).Sub_00898270(X, True);
    end
    else if FEffects <> nil then
    begin
      FEffects.Free;
      FEffects := nil;
    end;
    X := AStruct.Sub_008959F8('Behaviours');
    if X <> nil then
    begin
      if FBehaviours = nil then
        FBehaviours := TOSWParserStruct.Create(nil);
      TOSWParserStruct(FBehaviours).Sub_00895878;
      TOSWParserStruct(FBehaviours).Sub_00898270(X, True);
    end
    else if FBehaviours <> nil then
    begin
      FBehaviours.Free;
      FBehaviours := nil;
    end;
    if FRunProg <> nil then
    begin
      FRunProg.Free;
      FRunProg := nil;
    end;
    AStruct.Sub_0089630C(FRunCode, 'RunCode', True);
    Result := True;
  end;
end;

constructor TXPFXProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FLibSourceID := 0;
  FLibSourceName := '';
  FLibManagerName := '';
  FBehaviourClass := '';
  FBehaviourStruct := TOSWParserStruct.Create(nil);
  FEffectClass := '';
  FEffectStruct := TOSWParserStruct.Create(nil);
  FBehavioursStored := False;
  FEffectsStored := False;
  FEffects := nil;
  FBehaviours := nil;
  FRunProg := nil;
  FRunCode := '';
end;

destructor TXPFXProperty.Destroy;
begin
  FBehaviourStruct.Free;
  FEffectStruct.Free;
  if FEffects <> nil then FEffects.Free;
  if FBehaviours <> nil then FBehaviours.Free;
  if FRunProg <> nil then FRunProg.Free;
  inherited Destroy;
end;

{ 0x841050 (Assign, after the base fields) and 0x841178 (AssignDynamic) copy the same fields }
procedure CopyPFX(D, S: TXPFXProperty);
begin
  D.FLibSourceID := S.FLibSourceID;
  D.FLibSourceName := S.FLibSourceName;
  D.FLibManagerName := S.FLibManagerName;
  D.FBehaviourClass := S.FBehaviourClass;
  TOSWParserStruct(D.FBehaviourStruct).Sub_00895878;
  TOSWParserStruct(D.FBehaviourStruct).Sub_00898270(TOSWParserStruct(S.FBehaviourStruct), True);
  D.FEffectClass := S.FEffectClass;
  TOSWParserStruct(D.FEffectStruct).Sub_00895878;
  TOSWParserStruct(D.FEffectStruct).Sub_00898270(TOSWParserStruct(S.FEffectStruct), True);
  D.FBehavioursStored := S.FBehavioursStored;
  D.FEffectsStored := S.FEffectsStored;
  D.FEffects.Free;
  D.FEffects := nil;
  if S.FEffects <> nil then
  begin
    D.FEffects := TOSWParserStruct.Create(nil);
    TOSWParserStruct(D.FEffects).Sub_00898270(TOSWParserStruct(S.FEffects), True);
  end;
  D.FBehaviours.Free;
  D.FBehaviours := nil;
  if S.FBehaviours <> nil then
  begin
    D.FBehaviours := TOSWParserStruct.Create(nil);
    TOSWParserStruct(D.FBehaviours).Sub_00898270(TOSWParserStruct(S.FBehaviours), True);
  end;
  D.FRunProg.Free;
  D.FRunProg := nil;
  D.FRunCode := S.FRunCode;
end;

procedure TXPFXProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXPFXProperty) then
    CopyPFX(Self, TXPFXProperty(Source));
end;

function TXPFXProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXPFXProperty) then
  begin
    CopyPFX(Self, TXPFXProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXPFXProperty.GetClassName: AnsiString;
begin
  Result := 'PFXProperty';
end;

procedure TXPFXProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FLibSourceID, 4);
    Sub_00846A88(Stream, FLibSourceName);
    Sub_00846A88(Stream, FLibManagerName);
    Sub_00846A88(Stream, FBehaviourClass);
    TOSWParserStruct(FBehaviourStruct).Sub_008982D4(Stream);
    Sub_00846A88(Stream, FEffectClass);
    TOSWParserStruct(FEffectStruct).Sub_008982D4(Stream);
    Stream.Write(FBehavioursStored, 1);
    Stream.Write(FEffectsStored, 1);
    WriteFlag(Stream, FEffects <> nil);
    if FEffects <> nil then TOSWParserStruct(FEffects).Sub_008982D4(Stream);
    WriteFlag(Stream, FBehaviours <> nil);
    if FBehaviours <> nil then TOSWParserStruct(FBehaviours).Sub_008982D4(Stream);
    Sub_00846A88(Stream, FRunCode);
  end;
end;

procedure TXPFXProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FLibSourceID, 4);
    FLibSourceName := Sub_00846A44(Stream);
    FLibManagerName := Sub_00846A44(Stream);
    FBehaviourClass := Sub_00846A44(Stream);
    TOSWParserStruct(FBehaviourStruct).Sub_008983A4(Stream);
    FEffectClass := Sub_00846A44(Stream);
    TOSWParserStruct(FEffectStruct).Sub_008983A4(Stream);
    Stream.Read(FBehavioursStored, 1);
    Stream.Read(FEffectsStored, 1);
    FEffects.Free;
    FEffects := nil;
    if ReadFlag(Stream) then
    begin
      FEffects := TOSWParserStruct.Create(nil);
      TOSWParserStruct(FEffects).Sub_008983A4(Stream);
    end;
    FBehaviours.Free;
    FBehaviours := nil;
    if ReadFlag(Stream) then
    begin
      FBehaviours := TOSWParserStruct.Create(nil);
      TOSWParserStruct(FBehaviours).Sub_008983A4(Stream);
    end;
    if FRunProg <> nil then
    begin
      FRunProg.Free;
      FRunProg := nil;
    end;
    FRunCode := Sub_00846A44(Stream);
  end;
end;

procedure TXPFXProperty.DoRunCode(Sender: TObject);
begin
  if FRunCode = '' then Exit;
  if FRunProg = nil then
    FRunProg := Sub_00705944.Sub_0070AC48(FRunCode);
  if FRunProg <> nil then
    Sub_00705944.Sub_0070AC58(TDSProgram(FRunProg), Sender);
end;

procedure TXPFXProperty.Sub_00841568(Sender: TObject);
begin
  DoRunCode(Sender);
end;

{ ---------------------------------------------------------------- TXFrameAnimationProperty }

function TXFrameAnimationProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FDefaultFrameAnimationName, 'DefaultFrameAnimationName');
    S := G008F5D44[Ord(FDefaultFrameAnimationMode)];
    AStruct.Sub_00895F6C(S, 'DefaultFrameAnimationMode');
    S := G008F5E2C[Ord(FFrameAnimationSynchronizeOption)];
    AStruct.Sub_00895F6C(S, 'FrameAnimationSynchronizeOption');
    AStruct.Sub_00895DFC(FFrameAnimationSwitchChildren, 'FrameAnimationSwitchChildren');
    AStruct.Sub_00895F6C(FDefaultFrameAnimationCycles, 'DefaultFrameAnimationCycles');
    AStruct.Sub_008971C4('FrameAnimationCyclesLibName', FFrameAnimationCyclesLibName);
    AStruct.Sub_008971C4('RandomOffsetFrameAnimationCycles',
      cTXAnimationControllerSwitchAnimation[FRandomOffsetFrameAnimationCycles]);
    AStruct.Sub_008971C4('RandomOffsetFrameAnimation',
      cTXAnimationControllerSwitchAnimation[FRandomOffsetFrameAnimation]);
    Result := True;
  end;
end;

function TXFrameAnimationProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FDefaultFrameAnimationName, 'DefaultFrameAnimationName');
    if AStruct.Sub_00895F6C(S, 'DefaultFrameAnimationMode') then
      FDefaultFrameAnimationMode := TActorAnimationMode(Sub_00895358(G008F5D44, S,
        Ord(FDefaultFrameAnimationMode)));
    if AStruct.Sub_00895F6C(S, 'FrameAnimationSynchronizeOption') then
      FFrameAnimationSynchronizeOption := TXFrameAnimationSynchronizeOption(Sub_00895358(
        G008F5E2C, S, Ord(FFrameAnimationSynchronizeOption)));
    AStruct.Sub_00895DFC(FFrameAnimationSwitchChildren, 'FrameAnimationSwitchChildren');
    AStruct.Sub_00895F6C(FDefaultFrameAnimationCycles, 'DefaultFrameAnimationCycles');
    FFrameAnimationCyclesLibName := AStruct.Sub_00896BAC('FrameAnimationCyclesLibName', FFrameAnimationCyclesLibName);
    FRandomOffsetFrameAnimationCycles := TXAnimationControllerSwitchAnimation(Sub_00895358(
      cTXAnimationControllerSwitchAnimation, AStruct.Sub_00896BAC('RandomOffsetFrameAnimationCycles', ''),
      Ord(FRandomOffsetFrameAnimationCycles)));
    FRandomOffsetFrameAnimation := TXAnimationControllerSwitchAnimation(Sub_00895358(
      cTXAnimationControllerSwitchAnimation, AStruct.Sub_00896BAC('RandomOffsetFrameAnimation', ''),
      Ord(FRandomOffsetFrameAnimation)));
    Result := True;
  end;
end;

constructor TXFrameAnimationProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
end;

destructor TXFrameAnimationProperty.Destroy;
begin
  inherited Destroy;
end;

procedure CopyFrameAnimation(D, S: TXFrameAnimationProperty);
begin
  D.FDefaultFrameAnimationName := S.FDefaultFrameAnimationName;
  D.FDefaultFrameAnimationMode := S.FDefaultFrameAnimationMode;
  D.FFrameAnimationSynchronizeOption := S.FFrameAnimationSynchronizeOption;
  D.FFrameAnimationSwitchChildren := S.FFrameAnimationSwitchChildren;
  D.FDefaultFrameAnimationCycles := S.FDefaultFrameAnimationCycles;
  D.FFrameAnimationCyclesLibName := S.FFrameAnimationCyclesLibName;
  D.FRandomOffsetFrameAnimationCycles := S.FRandomOffsetFrameAnimationCycles;
  D.FRandomOffsetFrameAnimation := S.FRandomOffsetFrameAnimation;
end;

procedure TXFrameAnimationProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXFrameAnimationProperty) then Exit;
  CopyFrameAnimation(Self, TXFrameAnimationProperty(Source));
end;

function TXFrameAnimationProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXFrameAnimationProperty) then
  begin
    CopyFrameAnimation(Self, TXFrameAnimationProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXFrameAnimationProperty.GetClassName: AnsiString;
begin
  Result := 'FrameAnimationProperty';
end;

procedure TXFrameAnimationProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FDefaultFrameAnimationName);
    Stream.Write(FDefaultFrameAnimationMode, 1);
    Stream.Write(FFrameAnimationSynchronizeOption, 1);
    Stream.Write(FFrameAnimationSwitchChildren, 1);
    Sub_00846A88(Stream, FDefaultFrameAnimationCycles);
    Sub_00846A88(Stream, FFrameAnimationCyclesLibName);
    Stream.Write(FRandomOffsetFrameAnimationCycles, 1);
    Stream.Write(FRandomOffsetFrameAnimation, 1);
  end;
end;

procedure TXFrameAnimationProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FDefaultFrameAnimationName := Sub_00846A44(Stream);
    Stream.Read(FDefaultFrameAnimationMode, 1);
    Stream.Read(FFrameAnimationSynchronizeOption, 1);
    Stream.Read(FFrameAnimationSwitchChildren, 1);
    FDefaultFrameAnimationCycles := Sub_00846A44(Stream);
    FFrameAnimationCyclesLibName := Sub_00846A44(Stream);
    Stream.Read(FRandomOffsetFrameAnimationCycles, 1);
    Stream.Read(FRandomOffsetFrameAnimation, 1);
  end;
end;

{ ---------------------------------------------------------------- TXScaleProperty }

function TXScaleProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_008977B8(@FDefaultScale, 'DefaultScale', 3);
    AStruct.Sub_00895DFC(FRandomScale, 'RandomScale');
    AStruct.Sub_00895F10(FMinScaleFactor, 'MinScaleFactor');
    AStruct.Sub_00895F10(FMaxScaleFactor, 'MaxScaleFactor');
    AStruct.Sub_00895F10(FDefaultScaleFactor, 'DefaultScaleFactor');
    Result := True;
  end;
end;

function TXScaleProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_008977B8(@FDefaultScale, 'DefaultScale', 3);
    AStruct.Sub_00895DFC(FRandomScale, 'RandomScale');
    AStruct.Sub_00895F10(FMinScaleFactor, 'MinScaleFactor');
    AStruct.Sub_00895F10(FMaxScaleFactor, 'MaxScaleFactor');
    AStruct.Sub_00895F10(FDefaultScaleFactor, 'DefaultScaleFactor');
    Result := True;
  end;
end;

constructor TXScaleProperty.Create(AOwner: TXProperties);
begin
  FDefaultScale := XYZVector;
  inherited Create(AOwner);
end;

destructor TXScaleProperty.Destroy;
begin
  inherited Destroy;
end;

procedure CopyScale(D, S: TXScaleProperty);
begin
  D.FDefaultScale := S.FDefaultScale;
  D.FRandomScale := S.FRandomScale;
  D.FMinScaleFactor := S.FMinScaleFactor;
  D.FMaxScaleFactor := S.FMaxScaleFactor;
  D.FDefaultScaleFactor := S.FDefaultScaleFactor;
end;

procedure TXScaleProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXScaleProperty) then Exit;
  CopyScale(Self, TXScaleProperty(Source));
end;

function TXScaleProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXScaleProperty) then
  begin
    CopyScale(Self, TXScaleProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXScaleProperty.GetClassName: AnsiString;
begin
  Result := 'ScaleProperty';
end;

procedure TXScaleProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FDefaultScale, 12);
  Stream.Write(FRandomScale, 1);
  Stream.Write(FMinScaleFactor, 4);
  Stream.Write(FMaxScaleFactor, 4);
  Stream.Write(FDefaultScaleFactor, 4);
end;

procedure TXScaleProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FDefaultScale, 12);
  Stream.Read(FRandomScale, 1);
  Stream.Read(FMinScaleFactor, 4);
  Stream.Read(FMaxScaleFactor, 4);
  Stream.Read(FDefaultScaleFactor, 4);
end;

{ ---------------------------------------------------------------- TXDirectionUpProperty }

function TXDirectionUpProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00896550(FDefaultDirection, 'DefaultDirection', 3);
    AStruct.Sub_00896550(FDefaultUp, 'DefaultUp', 3);
    AStruct.Sub_00895DFC(FRandomPitchAngle, 'RandomPitchAngle');
    AStruct.Sub_00895F10(FDefaultPitchAngle, 'DefaultPitchAngle');
    AStruct.Sub_00895F10(FDeltaPitchAngle, 'DeltaPitchAngle');
    AStruct.Sub_00895DFC(FRandomRollAngle, 'RandomRollAngle');
    AStruct.Sub_00895F10(FDefaultRollAngle, 'DefaultRollAngle');
    AStruct.Sub_00895F10(FDeltaRollAngle, 'DeltaRollAngle');
    AStruct.Sub_00895DFC(FRandomTurnAngle, 'RandomTurnAngle');
    AStruct.Sub_00895F10(FDefaultTurnAngle, 'DefaultTurnAngle');
    AStruct.Sub_00895F10(FDeltaTurnAngle, 'DeltaTurnAngle');
    Result := True;
  end;
end;

function TXDirectionUpProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00896550(FDefaultDirection, 'DefaultDirection', 3);
    AStruct.Sub_00896550(FDefaultUp, 'DefaultUp', 3);
    AStruct.Sub_00895DFC(FRandomPitchAngle, 'RandomPitchAngle');
    AStruct.Sub_00895F10(FDefaultPitchAngle, 'DefaultPitchAngle');
    AStruct.Sub_00895F10(FDeltaPitchAngle, 'DeltaPitchAngle');
    AStruct.Sub_00895DFC(FRandomRollAngle, 'RandomRollAngle');
    AStruct.Sub_00895F10(FDefaultRollAngle, 'DefaultRollAngle');
    AStruct.Sub_00895F10(FDeltaRollAngle, 'DeltaRollAngle');
    AStruct.Sub_00895DFC(FRandomTurnAngle, 'RandomTurnAngle');
    AStruct.Sub_00895F10(FDefaultTurnAngle, 'DefaultTurnAngle');
    AStruct.Sub_00895F10(FDeltaTurnAngle, 'DeltaTurnAngle');
    Result := True;
  end;
end;

constructor TXDirectionUpProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FDefaultDirection := ZHmgVector;
  FDefaultUp := YHmgVector;
end;

destructor TXDirectionUpProperty.Destroy;
begin
  inherited Destroy;
end;

procedure CopyDirectionUp(D, S: TXDirectionUpProperty);
begin
  D.FDefaultDirection := S.FDefaultDirection;
  D.FDefaultUp := S.FDefaultUp;
  D.FRandomPitchAngle := S.FRandomPitchAngle;
  D.FDefaultPitchAngle := S.FDefaultPitchAngle;
  D.FDeltaPitchAngle := S.FDeltaPitchAngle;
  D.FRandomRollAngle := S.FRandomRollAngle;
  D.FDefaultRollAngle := S.FDefaultRollAngle;
  D.FDeltaRollAngle := S.FDeltaRollAngle;
  D.FRandomTurnAngle := S.FRandomTurnAngle;
  D.FDefaultTurnAngle := S.FDefaultTurnAngle;
  D.FDeltaTurnAngle := S.FDeltaTurnAngle;
end;

procedure TXDirectionUpProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXDirectionUpProperty) then Exit;
  CopyDirectionUp(Self, TXDirectionUpProperty(Source));
end;

function TXDirectionUpProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXDirectionUpProperty) then
  begin
    CopyDirectionUp(Self, TXDirectionUpProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXDirectionUpProperty.GetClassName: AnsiString;
begin
  Result := 'DirectionUpProperty';
end;

procedure TXDirectionUpProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FDefaultDirection, 16);
  Stream.Write(FDefaultUp, 16);
  Stream.Write(FRandomPitchAngle, 1);
  Stream.Write(FDefaultPitchAngle, 4);
  Stream.Write(FDeltaPitchAngle, 4);
  Stream.Write(FRandomRollAngle, 1);
  Stream.Write(FDefaultRollAngle, 4);
  Stream.Write(FDeltaRollAngle, 4);
  Stream.Write(FRandomTurnAngle, 1);
  Stream.Write(FDefaultTurnAngle, 4);
  Stream.Write(FDeltaTurnAngle, 4);
end;

procedure TXDirectionUpProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FDefaultDirection, 16);
  Stream.Read(FDefaultUp, 16);
  Stream.Read(FRandomPitchAngle, 1);
  Stream.Read(FDefaultPitchAngle, 4);
  Stream.Read(FDeltaPitchAngle, 4);
  Stream.Read(FRandomRollAngle, 1);
  Stream.Read(FDefaultRollAngle, 4);
  Stream.Read(FDeltaRollAngle, 4);
  Stream.Read(FRandomTurnAngle, 1);
  Stream.Read(FDefaultTurnAngle, 4);
  Stream.Read(FDeltaTurnAngle, 4);
end;

{ ---------------------------------------------------------------- TXDispersitionProperty }

function TXDispersitionProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895DFC(FRandomDispersition, 'RandomDispersition');
    AStruct.Sub_00895F10(FDefaultDispersition, 'DefaultDispersition');
    AStruct.Sub_00895F10(FMaxDispersition, 'MaxDispersition');
    Result := True;
  end;
end;

function TXDispersitionProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    AStruct.Sub_00895DFC(FRandomDispersition, 'RandomDispersition');
    AStruct.Sub_00895F10(FDefaultDispersition, 'DefaultDispersition');
    AStruct.Sub_00895F10(FMaxDispersition, 'MaxDispersition');
    Result := True;
  end;
end;

constructor TXDispersitionProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
end;

destructor TXDispersitionProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXDispersitionProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXDispersitionProperty) then Exit;
  FRandomDispersition := TXDispersitionProperty(Source).FRandomDispersition;
  FDefaultDispersition := TXDispersitionProperty(Source).FDefaultDispersition;
  FMaxDispersition := TXDispersitionProperty(Source).FMaxDispersition;
end;

function TXDispersitionProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXDispersitionProperty) then
  begin
    FRandomDispersition := TXDispersitionProperty(Source).FRandomDispersition;
    FDefaultDispersition := TXDispersitionProperty(Source).FDefaultDispersition;
    FMaxDispersition := TXDispersitionProperty(Source).FMaxDispersition;
    Result := True;
  end
  else
    Result := False;
end;

function TXDispersitionProperty.GetClassName: AnsiString;
begin
  Result := 'DispersitionProperty';
end;

procedure TXDispersitionProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FRandomDispersition, 1);
  Stream.Write(FDefaultDispersition, 4);
  Stream.Write(FMaxDispersition, 4);
end;

procedure TXDispersitionProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FRandomDispersition, 1);
  Stream.Read(FDefaultDispersition, 4);
  Stream.Read(FMaxDispersition, 4);
end;

{ ---------------------------------------------------------------- TXOffsetProperty }

function TXOffsetProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_008977B8(@FOffset, 'Offset', 3);
    AStruct.Sub_00895DFC(FAutoOffset, 'AutoOffset');
    S := Sub_00847234(FOffsetCollideOption);
    AStruct.Sub_00895F6C(S, 'OffsetCollideOption');
    AStruct.Sub_00895DFC(FAutoExt, 'AutoExt');
    AStruct.Sub_00895DFC(FAutoPlateauTerrain, 'AutoPlateauTerrain');
    AStruct.Sub_00895F10(FAutoPlateauTerrainRadius, 'AutoPlateauTerrainRadius');
    AStruct.Sub_00895DFC(FAutoNormalizeTerrain, 'AutoNormalizeTerrain');
    AStruct.Sub_00895DFC(FAutoDirectToCenter, 'AutoDirectToCenter');
    Result := True;
  end;
end;

function TXOffsetProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FOffsetCollideOption := 0;
    AStruct.Sub_008977B8(@FOffset, 'Offset', 3);
    AStruct.Sub_00895DFC(FAutoOffset, 'AutoOffset');
    if AStruct.Sub_00895F6C(S, 'OffsetCollideOption') then
      FOffsetCollideOption := Sub_00847254(S);
    AStruct.Sub_00895DFC(FAutoPlateauTerrain, 'AutoPlateauTerrain');
    AStruct.Sub_00895F10(FAutoPlateauTerrainRadius, 'AutoPlateauTerrainRadius');
    AStruct.Sub_00895DFC(FAutoNormalizeTerrain, 'AutoNormalizeTerrain');
    AStruct.Sub_00895DFC(FAutoDirectToCenter, 'AutoDirectToCenter');
    if not AStruct.Sub_00895DFC(FAutoExt, 'AutoExt') then
      FAutoExt := FAutoPlateauTerrain or FAutoNormalizeTerrain or FAutoDirectToCenter;
    Result := True;
  end;
end;

constructor TXOffsetProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FOffset := NullVector;
  FAutoOffset := False;
  FOffsetCollideOption := 3;
  FAutoExt := False;
  FAutoPlateauTerrain := False;
  FAutoPlateauTerrainRadius := 1;
  FAutoNormalizeTerrain := False;
  FAutoDirectToCenter := False;
end;

destructor TXOffsetProperty.Destroy;
begin
  inherited Destroy;
end;

procedure CopyOffset(D, S: TXOffsetProperty);
begin
  D.FOffset := S.FOffset;
  D.FAutoOffset := S.FAutoOffset;
  D.FOffsetCollideOption := S.FOffsetCollideOption;
  D.FAutoPlateauTerrain := S.FAutoPlateauTerrain;
  D.FAutoPlateauTerrainRadius := S.FAutoPlateauTerrainRadius;
  D.FAutoNormalizeTerrain := S.FAutoNormalizeTerrain;
  D.FAutoDirectToCenter := S.FAutoDirectToCenter;
  D.FAutoExt := S.FAutoExt;
end;

procedure TXOffsetProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXOffsetProperty) then Exit;
  CopyOffset(Self, TXOffsetProperty(Source));
end;

function TXOffsetProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXOffsetProperty) then
  begin
    CopyOffset(Self, TXOffsetProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXOffsetProperty.GetClassName: AnsiString;
begin
  Result := 'OffsetProperty';
end;

procedure TXOffsetProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FOffset, 12);
    Stream.Write(FAutoOffset, 1);
    Stream.Write(FOffsetCollideOption, 1);
    Stream.Write(FAutoPlateauTerrain, 1);
    Stream.Write(FAutoPlateauTerrainRadius, 4);
    Stream.Write(FAutoNormalizeTerrain, 1);
    Stream.Write(FAutoDirectToCenter, 1);
    Stream.Write(FAutoExt, 1);
  end;
end;

procedure TXOffsetProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FOffset, 12);
    Stream.Read(FAutoOffset, 1);
    Stream.Read(FOffsetCollideOption, 1);
    Stream.Read(FAutoPlateauTerrain, 1);
    Stream.Read(FAutoPlateauTerrainRadius, 4);
    Stream.Read(FAutoNormalizeTerrain, 1);
    Stream.Read(FAutoDirectToCenter, 1);
    Stream.Read(FAutoExt, 1);
  end;
end;

{ ---------------------------------------------------------------- TXChildProperty }

function TXChildProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895F6C(FBaseName, 'BaseName');
    AStruct.Sub_00895F6C(FRaceName, 'RaceName');
    AStruct.Sub_00895F6C(FDefaultMeshName, 'DefaultMeshName');
    AStruct.Sub_00895DFC(FRandomMeshName, 'RandomMeshName');
    AStruct.Sub_008960F4(FMesh, 'Mesh', False);
    AStruct.Sub_00895F6C(FDefaultMaterialName, 'DefaultMaterialName');
    AStruct.Sub_00895DFC(FRandomMaterialName, 'RandomMaterialName');
    AStruct.Sub_008960F4(FMaterials, 'Materials', False);
    S := G008F5E20[Ord(FOption)];
    AStruct.Sub_00895F6C(S, 'Option');
    AStruct.Sub_00895F6C(FStartStateName, 'StartStateName');
    AStruct.Sub_00895DFC(FUseable, 'Useable');
    Result := True;
  end;
end;

function TXChildProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  B: Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    if AStruct.Sub_00895F6C(S, 'BaseName') then FBaseName := S;
    if AStruct.Sub_00895F6C(S, 'RaceName') then FRaceName := S;
    if AStruct.Sub_00895F6C(S, 'DefaultMeshName') then FDefaultMeshName := S else FDefaultMeshName := '';
    if AStruct.Sub_00895DFC(B, 'RandomMeshName') then FRandomMeshName := B else FRandomMeshName := False;
    AStruct.Sub_008960F4(FMesh, 'Mesh', False);
    if AStruct.Sub_00895F6C(S, 'DefaultMaterialName') then FDefaultMaterialName := S else FDefaultMaterialName := '';
    if AStruct.Sub_00895DFC(B, 'RandomMaterialName') then FRandomMaterialName := B else FRandomMaterialName := False;
    AStruct.Sub_008960F4(FMaterials, 'Materials', False);
    if AStruct.Sub_00895F6C(S, 'Option') then
      FOption := Sub_00895358(G008F5E20, S, FOption);
    if AStruct.Sub_00895F6C(S, 'StartStateName') then FStartStateName := S;
    if AStruct.Sub_00895DFC(B, 'Useable') then FUseable := B;
    Result := True;
  end;
end;

constructor TXChildProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FMesh := TStringList.Create;
  FMaterials := TStringList.Create;
end;

destructor TXChildProperty.Destroy;
begin
  FMesh.Destroy;
  FMaterials.Destroy;
  inherited Destroy;
end;

procedure CopyChild(D, S: TXChildProperty);
begin
  D.FBaseName := S.FBaseName;
  D.FRaceName := S.FRaceName;
  D.FDefaultMeshName := S.FDefaultMeshName;
  D.FRandomMeshName := S.FRandomMeshName;
  D.FMesh.Assign(S.FMesh);
  D.FDefaultMaterialName := S.FDefaultMaterialName;
  D.FRandomMaterialName := S.FRandomMaterialName;
  D.FMaterials.Assign(S.FMaterials);
  D.FOption := S.FOption;
  D.FStartStateName := S.FStartStateName;
  D.FUseable := S.FUseable;
end;

procedure TXChildProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXChildProperty) then Exit;
  CopyChild(Self, TXChildProperty(Source));
end;

function TXChildProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXChildProperty) then
  begin
    CopyChild(Self, TXChildProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXChildProperty.GetClassName: AnsiString;
begin
  Result := 'ChildProperty';
end;

procedure TXChildProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Sub_00846A88(Stream, FBaseName);
    Sub_00846A88(Stream, FRaceName);
    Sub_00846A88(Stream, FDefaultMeshName);
    Stream.Write(FRandomMeshName, 1);
    WriteStringList(Stream, FMesh);
    Sub_00846A88(Stream, FDefaultMaterialName);
    Stream.Write(FRandomMaterialName, 1);
    WriteStringList(Stream, FMaterials);
    Stream.Write(FOption, 1);
    Sub_00846A88(Stream, FStartStateName);
    Stream.Write(FUseable, 1);
  end;
end;

procedure TXChildProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  FBaseName := Sub_00846A44(Stream);
  FRaceName := Sub_00846A44(Stream);
  FDefaultMeshName := Sub_00846A44(Stream);
  Stream.Read(FRandomMeshName, 1);
  ReadStringList(Stream, FMesh);
  FDefaultMaterialName := Sub_00846A44(Stream);
  Stream.Read(FRandomMaterialName, 1);
  ReadStringList(Stream, FMaterials);
  Stream.Read(FOption, 1);
  FStartStateName := Sub_00846A44(Stream);
  Stream.Read(FUseable, 1);
end;

{ ---------------------------------------------------------------- TXMeshChildrenProperty }

function TXMeshChildrenProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    L := AStruct.Sub_00895430('Children');
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(L.Sub_00895430(IntToStr(I)));
    Result := True;
  end;
end;

function TXMeshChildrenProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    Clear;
    L := AStruct.Sub_008959F8('Children');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        Add.LoadFromStruct(L.Sub_00895D5C(I));
    Result := True;
  end;
end;

procedure TXMeshChildrenProperty.SetChildren(Value: TPersistentObjectList);
var
  I: Integer;
begin
  if Value = nil then Exit;
  Clear;
  for I := 0 to Value.Count - 1 do
    if Value.Sub_0089DF30(I) <> nil then
      Add.Assign(TXBaseProperty(Value.Sub_0089DF30(I)));
end;

function TXMeshChildrenProperty.Add: TXChildProperty;
begin
  Result := TXChildProperty.Create(FOwner);
  FChildren.Sub_0089DD90(Result);
end;

function TXMeshChildrenProperty.Get(Index: Integer): TXChildProperty;
begin
  if (Index >= 0) and (Index < FChildren.Count) then
    Result := TXChildProperty(FChildren.Sub_0089DF30(Index))
  else
    Result := nil;
end;

procedure TXMeshChildrenProperty.Clear;
var
  I: Integer;
begin
  for I := 0 to FChildren.Count - 1 do
    Get(I).Free;
  FChildren.Clear;
end;

function TXMeshChildrenProperty.Count: Integer;
begin
  Result := FChildren.Count;
end;

procedure TXMeshChildrenProperty.Sub_00843BAC(Value: TPersistentObjectList);
begin
  SetChildren(Value);
end;

function TXMeshChildrenProperty.Sub_00843DE0: TXChildProperty;
begin
  Result := Add;
end;

function TXMeshChildrenProperty.Sub_00843E04(Index: Integer): TXChildProperty;
begin
  Result := Get(Index);
end;

procedure TXMeshChildrenProperty.Sub_00843E28;
begin
  Clear;
end;

function TXMeshChildrenProperty.Sub_00843E5C: Integer;
begin
  Result := Count;
end;

constructor TXMeshChildrenProperty.Create(AOwner: TXProperties);
begin
  FChildren := TPersistentObjectList.Create;
  inherited Create(AOwner);
end;

destructor TXMeshChildrenProperty.Destroy;
begin
  Clear;
  FChildren.Destroy;
  inherited Destroy;
end;

procedure TXMeshChildrenProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXMeshChildrenProperty) then Exit;
  SetChildren(TXMeshChildrenProperty(Source).FChildren);
end;

function TXMeshChildrenProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXMeshChildrenProperty) then
  begin
    SetChildren(TXMeshChildrenProperty(Source).FChildren);
    Result := True;
  end
  else
    Result := False;
end;

function TXMeshChildrenProperty.GetClassName: AnsiString;
begin
  Result := 'MeshChildrenProperty';
end;

procedure TXMeshChildrenProperty.SaveToBinStream(Stream: TStream);
var
  N, I: Integer;
  C: TXChildProperty;
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to Count - 1 do
  begin
    C := Get(I);
    if C <> nil then
      C.SaveToBinStream(Stream);
  end;
end;

procedure TXMeshChildrenProperty.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Clear;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
    Add.LoadFromBinStream(Stream);
end;

{ ---------------------------------------------------------------- TXAutoChildrenProperty }

function TXAutoChildrenProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  N: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    N := AStruct.Sub_00895430('Mesh');
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(N.Sub_00895430(IntToStr(I)));
    AStruct.Sub_00896E90('Custom', FCustom);
    Result := True;
  end;
end;

function TXAutoChildrenProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    Clear;
    L := AStruct.Sub_008959F8('Mesh');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        Add.LoadFromStruct(L.Sub_00895D5C(I));
    FCustom := AStruct.Sub_008967B4('Custom', FCustom);
    Result := True;
  end;
end;

procedure TXAutoChildrenProperty.SetMeshList(Value: TPersistentObjectList);
var
  I: Integer;
begin
  if Value = nil then Exit;
  Clear;
  for I := 0 to Value.Count - 1 do
    if Value.Sub_0089DF30(I) <> nil then
      Add.Assign(TXBaseProperty(Value.Sub_0089DF30(I)));
end;

function TXAutoChildrenProperty.Add: TXMeshChildrenProperty;
begin
  Result := TXMeshChildrenProperty.Create(FOwner);
  FMeshList.Sub_0089DD90(Result);
end;

function TXAutoChildrenProperty.Get(Index: Integer): TXMeshChildrenProperty;
begin
  if (Index >= 0) and (Index < FMeshList.Count) then
    Result := TXMeshChildrenProperty(FMeshList.Sub_0089DF30(Index))
  else
    Result := nil;
end;

procedure TXAutoChildrenProperty.Clear;
var
  I: Integer;
begin
  for I := 0 to FMeshList.Count - 1 do
    Get(I).Free;
  FMeshList.Clear;
end;

function TXAutoChildrenProperty.Count: Integer;
begin
  Result := FMeshList.Count;
end;

procedure TXAutoChildrenProperty.Sub_008441E0(Value: TPersistentObjectList);
begin
  SetMeshList(Value);
end;

function TXAutoChildrenProperty.Sub_00844234: TXMeshChildrenProperty;
begin
  Result := Add;
end;

function TXAutoChildrenProperty.Sub_00844258(Index: Integer): TXMeshChildrenProperty;
begin
  Result := Get(Index);
end;

procedure TXAutoChildrenProperty.Sub_0084427C;
begin
  Clear;
end;

function TXAutoChildrenProperty.Sub_008442B0: Integer;
begin
  Result := Count;
end;

constructor TXAutoChildrenProperty.Create(AOwner: TXProperties);
begin
  FMeshList := TPersistentObjectList.Create;
  FCustom := False;
  inherited Create(AOwner);
end;

destructor TXAutoChildrenProperty.Destroy;
begin
  Clear;
  FMeshList.Destroy;
  inherited Destroy;
end;

procedure TXAutoChildrenProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXAutoChildrenProperty) then Exit;
  SetMeshList(TXAutoChildrenProperty(Source).FMeshList);
  FCustom := TXAutoChildrenProperty(Source).FCustom;
end;

function TXAutoChildrenProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXAutoChildrenProperty) then
  begin
    SetMeshList(TXAutoChildrenProperty(Source).FMeshList);
    FCustom := TXAutoChildrenProperty(Source).FCustom;
    Result := True;
  end
  else
    Result := False;
end;

function TXAutoChildrenProperty.GetClassName: AnsiString;
begin
  Result := 'AutoChildrenProperty';
end;

procedure TXAutoChildrenProperty.SaveToBinStream(Stream: TStream);
var
  N, I: Integer;
  C: TXMeshChildrenProperty;
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to Count - 1 do
  begin
    C := Get(I);
    if C <> nil then
      C.SaveToBinStream(Stream);
  end;
  Stream.Write(FCustom, 1);
end;

procedure TXAutoChildrenProperty.LoadFromBinStream(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Clear;
  Stream.Read(N, 4);
  for I := 0 to N - 1 do
    Add.LoadFromBinStream(Stream);
  Stream.Read(FCustom, 1);
end;

{ ---------------------------------------------------------------- TXSelectionProperty }

function TXSelectionProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  V: TVector;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    S := G008F5E14[Ord(FSelectionOption)];
    AStruct.Sub_00895F6C(S, 'SelectionOption');
    AStruct.Sub_00895F10(FSelectionSize, 'SelectionSize');
    AStruct.Sub_00895F10(FSelectionOffsetY, 'SelectionOffsetY');
    AStruct.Sub_00895DFC(FSelectionAutoScale, 'SelectionAutoScale');
    AStruct.Sub_00895DFC(FSelectionTerrainCollide, 'SelectionTerrainCollide');
    AStruct.Sub_00895F10(FSelectionWidth, 'SelectionWidth');
    V := FSelectionColor.Color;
    AStruct.Sub_0089667C(V, 'SelectionColor', 4);
    AStruct.Sub_008971C4('MaterialName', FMaterialName);
    AStruct.Sub_008971C4('MaterialLibraryName', FMaterialLibraryName);
    Result := True;
  end;
end;

function TXSelectionProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    if AStruct.Sub_00895F6C(S, 'SelectionOption') then
      FSelectionOption := TXSelectionOption(Sub_00895358(G008F5E14, S, Ord(FSelectionOption)));
    AStruct.Sub_00895F10(FSelectionSize, 'SelectionSize');
    AStruct.Sub_00895F10(FSelectionOffsetY, 'SelectionOffsetY');
    AStruct.Sub_00895DFC(FSelectionAutoScale, 'SelectionAutoScale');
    AStruct.Sub_00895DFC(FSelectionTerrainCollide, 'SelectionTerrainCollide');
    AStruct.Sub_00895F10(FSelectionWidth, 'SelectionWidth');
    FSelectionColor.Sub_004E9A90(AStruct.Sub_008968D4('SelectionColor', NullHmgVector, 4));
    FMaterialName := AStruct.Sub_00896BAC('MaterialName', '');
    FMaterialLibraryName := AStruct.Sub_00896BAC('MaterialLibraryName', '');
    Result := True;
  end;
end;

procedure TXSelectionProperty.SetSelectionColor(Value: TOSWColor);
begin
  FSelectionColor.Assign(Value);
end;

constructor TXSelectionProperty.Create(AOwner: TXProperties);
begin
  inherited Create(AOwner);
  FSelectionColor := TOSWColor.Create(nil);
  FMaterial := TOSWMaterial.Create(nil);
end;

destructor TXSelectionProperty.Destroy;
begin
  FSelectionColor.Destroy;
  FMaterial.Destroy;
  inherited Destroy;
end;

procedure CopySelection(D, S: TXSelectionProperty);
begin
  D.FSelectionOption := S.FSelectionOption;
  D.FSelectionSize := S.FSelectionSize;
  D.FSelectionOffsetY := S.FSelectionOffsetY;
  D.FSelectionAutoScale := S.FSelectionAutoScale;
  D.FSelectionTerrainCollide := S.FSelectionTerrainCollide;
  D.FSelectionWidth := S.FSelectionWidth;
  D.FSelectionColor.Assign(S.FSelectionColor);
  D.FMaterialName := S.FMaterialName;
  D.FMaterialLibraryName := S.FMaterialLibraryName;
  D.FMaterial.Assign(S.FMaterial);
end;

procedure TXSelectionProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXSelectionProperty) then Exit;
  CopySelection(Self, TXSelectionProperty(Source));
end;

function TXSelectionProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXSelectionProperty) then
  begin
    CopySelection(Self, TXSelectionProperty(Source));
    Result := True;
  end
  else
    Result := False;
end;

function TXSelectionProperty.GetClassName: AnsiString;
begin
  Result := 'SelectionProperty';
end;

procedure TXSelectionProperty.SaveToBinStream(Stream: TStream);
var
  C: Single;
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  Stream.Write(FSelectionOption, 1);
  Stream.Write(FSelectionSize, 4);
  Stream.Write(FSelectionOffsetY, 4);
  Stream.Write(FSelectionAutoScale, 1);
  Stream.Write(FSelectionTerrainCollide, 1);
  Stream.Write(FSelectionWidth, 4);
  C := FSelectionColor.Alpha; Stream.Write(C, 4);
  C := FSelectionColor.Blue;  Stream.Write(C, 4);
  C := FSelectionColor.Green; Stream.Write(C, 4);
  C := FSelectionColor.Red;   Stream.Write(C, 4);
  Sub_00846A88(Stream, FMaterialName);
  Sub_00846A88(Stream, FMaterialLibraryName);
end;

procedure TXSelectionProperty.LoadFromBinStream(Stream: TStream);
var
  C: Single;
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  Stream.Read(FSelectionOption, 1);
  Stream.Read(FSelectionSize, 4);
  Stream.Read(FSelectionOffsetY, 4);
  Stream.Read(FSelectionAutoScale, 1);
  Stream.Read(FSelectionTerrainCollide, 1);
  Stream.Read(FSelectionWidth, 4);
  Stream.Read(C, 4); FSelectionColor.Alpha := C;
  Stream.Read(C, 4); FSelectionColor.Blue := C;
  Stream.Read(C, 4); FSelectionColor.Green := C;
  Stream.Read(C, 4); FSelectionColor.Red := C;
  FMaterialName := Sub_00846A44(Stream);
  FMaterialLibraryName := Sub_00846A44(Stream);
end;

{ ---------------------------------------------------------------- TXDecalProperty }

function TXDecalProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    AStruct.Sub_00895DFC(FRandomDecal, 'RandomDecal');
    AStruct.Sub_00895F6C(FDefaultDecalName, 'DefaultDecalName');
    AStruct.Sub_00895DFC(FAutoDestroyDecal, 'AutoDestroyDecal');
    AStruct.Sub_008960F4(FDecalLibraryNames, 'DecalLibraryNames', False);
    Result := True;
  end;
end;

function TXDecalProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FDecalLibraryNames.Clear;
    AStruct.Sub_00895DFC(FRandomDecal, 'RandomDecal');
    AStruct.Sub_00895F6C(FDefaultDecalName, 'DefaultDecalName');
    AStruct.Sub_00895DFC(FAutoDestroyDecal, 'AutoDestroyDecal');
    AStruct.Sub_008960F4(FDecalLibraryNames, 'DecalLibraryNames', False);
    Result := True;
  end;
end;

procedure TXDecalProperty.SetDecalLibraryNames(Value: TStrings);
begin
  FDecalLibraryNames.Assign(Value);
end;

constructor TXDecalProperty.Create(AOwner: TXProperties);
begin
  FDecalLibraryNames := TStringList.Create;
  inherited Create(AOwner);
end;

destructor TXDecalProperty.Destroy;
begin
  FDecalLibraryNames.Destroy;
  inherited Destroy;
end;

procedure TXDecalProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXDecalProperty) then Exit;
  FRandomDecal := TXDecalProperty(Source).FRandomDecal;
  FDefaultDecalName := TXDecalProperty(Source).FDefaultDecalName;
  FAutoDestroyDecal := TXDecalProperty(Source).FAutoDestroyDecal;
  FDecalLibraryNames.Assign(TXDecalProperty(Source).FDecalLibraryNames);
end;

function TXDecalProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXDecalProperty) then
  begin
    FRandomDecal := TXDecalProperty(Source).FRandomDecal;
    FDefaultDecalName := TXDecalProperty(Source).FDefaultDecalName;
    FAutoDestroyDecal := TXDecalProperty(Source).FAutoDestroyDecal;
    FDecalLibraryNames.Assign(TXDecalProperty(Source).FDecalLibraryNames);
    Result := True;
  end
  else
    Result := False;
end;

function TXDecalProperty.GetClassName: AnsiString;
begin
  Result := 'DecalProperty';
end;

procedure TXDecalProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FRandomDecal, 1);
    Sub_00846A88(Stream, FDefaultDecalName);
    Stream.Write(FAutoDestroyDecal, 1);
    WriteStringList(Stream, FDecalLibraryNames);
  end;
end;

procedure TXDecalProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FRandomDecal, 1);
    FDefaultDecalName := Sub_00846A44(Stream);
    Stream.Read(FAutoDestroyDecal, 1);
    ReadStringList(Stream, FDecalLibraryNames);
  end;
end;

{ ---------------------------------------------------------------- TXCmdsProperty }

function TXCmdsProperty.SaveToStruct(AStruct: TOSWParserStruct): Boolean;
var
  S: AnsiString;
  N, J: Integer;
  B: Boolean;
  L, W: TOSWParserStruct;
  C: TXCmd;
begin
  Result := False;
  if inherited SaveToStruct(AStruct) then
  begin
    N := FCmds.DefaultCmdIndex;
    AStruct.Sub_00895E58(N, 'DefaultCmd');
    L := AStruct.Sub_00895430('Cmd');
    for J := 0 to FCmds.Count - 1 do
    begin
      W := L.Sub_00895430('*');
      C := FCmds.Sub_00849334(J);
      S := C.Name; W.Sub_00895F6C(S, 'Name');
      N := C.ID; W.Sub_00895E58(N, 'ID');
      S := C.ButtonName; W.Sub_00895F6C(S, 'ButtonName');
      B := C.Enable; W.Sub_00895DFC(B, 'Enable');
      B := C.Visible; W.Sub_00895DFC(B, 'Visible');
      B := C.NeedTargetArrowLine; W.Sub_00895DFC(B, 'NeedTargetArrowLine');
      B := C.NeedTargetStretchLine; W.Sub_00895DFC(B, 'NeedTargetStretchLine');
      B := C.NeedTargetUnit; W.Sub_00895DFC(B, 'NeedTargetUnit');
      B := C.NeedTargetPlayableUnit; W.Sub_00895DFC(B, 'NeedTargetPlayableUnit');
      B := C.NeedTargetFriendUnit; W.Sub_00895DFC(B, 'NeedTargetFriendUnit');
      B := C.NeedTargetEnemyUnit; W.Sub_00895DFC(B, 'NeedTargetEnemyUnit');
      B := C.NeedTargetTerrain; W.Sub_00895DFC(B, 'NeedTargetTerrain');
      B := C.NeedTargetWater; W.Sub_00895DFC(B, 'NeedTargetWater');
      B := C.NeedTargetSky; W.Sub_00895DFC(B, 'NeedTargetSky');
      { the original writes the three lists to the 'Cmd' node, not to the item node }
      L.Sub_008960F4(C.NeedTargetClassificationUnits, 'NeedTargetClassificationUnits', False);
      L.Sub_008960F4(C.NeedTargetBaseNameUnits, 'NeedTargetBaseNameUnits', False);
      L.Sub_008960F4(C.NeedChildrenBaseNameUnits, 'NeedChildrenBaseNameUnits', False);
      N := C.ParentIndex; W.Sub_00895E58(N, 'ParentIndex');
      N := C.Priority; W.Sub_00895E58(N, 'Priority');
      B := C.HasChildren; W.Sub_00895DFC(B, 'HasChildren');
      W.Sub_00897C50('Hint', C.Hint, True);
      W.Sub_00897C50('Description', C.Description, True);
      S := C.HotKey; W.Sub_00895F6C(S, 'HotKey');
      S := C.StateName; W.Sub_00895F6C(S, 'StateName');
      B := C.StateRun; W.Sub_00895DFC(B, 'StateRun');
    end;
    Result := True;
  end;
end;

function TXCmdsProperty.LoadFromStruct(AStruct: TOSWParserStruct): Boolean;
var
  V, I: Integer;
  N, P: TOSWParserStruct;
  R: TXCmd;
begin
  Result := False;
  if inherited LoadFromStruct(AStruct) then
  begin
    FCmds.Clear;
    if AStruct.Sub_00895E58(V, 'DefaultCmd') then
      FCmds.DefaultCmdIndex := V;
    N := AStruct.Sub_008959F8('Cmd');
    if N <> nil then
      for I := 0 to N.Sub_008959B0 - 1 do
      begin
        P := N.Sub_00895D5C(I);
        R := FCmds.Sub_0084935C;
        R.Name := P.Sub_00896BAC('Name', R.Name);
        R.ID := P.Sub_00896A8C('ID', R.ID);
        R.ButtonName := P.Sub_00896BAC('ButtonName', R.ButtonName);
        R.Enable := P.Sub_008967B4('Enable', R.Enable);
        R.Visible := P.Sub_008967B4('Visible', R.Visible);
        R.NeedTargetArrowLine := P.Sub_008967B4('NeedTargetArrowLine', R.NeedTargetArrowLine);
        R.NeedTargetStretchLine := P.Sub_008967B4('NeedTargetStretchLine', R.NeedTargetStretchLine);
        R.NeedTargetUnit := P.Sub_008967B4('NeedTargetUnit', R.NeedTargetUnit);
        R.NeedTargetPlayableUnit := P.Sub_008967B4('NeedTargetPlayableUnit', R.NeedTargetPlayableUnit);
        R.NeedTargetFriendUnit := P.Sub_008967B4('NeedTargetFriendUnit', R.NeedTargetFriendUnit);
        R.NeedTargetEnemyUnit := P.Sub_008967B4('NeedTargetEnemyUnit', R.NeedTargetEnemyUnit);
        R.NeedTargetTerrain := P.Sub_008967B4('NeedTargetTerrain', R.NeedTargetTerrain);
        R.NeedTargetWater := P.Sub_008967B4('NeedTargetWater', R.NeedTargetWater);
        R.NeedTargetSky := P.Sub_008967B4('NeedTargetSky', R.NeedTargetSky);
        R.ParentIndex := P.Sub_00896A8C('ParentIndex', R.ParentIndex);
        R.Priority := P.Sub_00896A8C('Priority', R.Priority);
        R.HasChildren := P.Sub_008967B4('HasChildren', R.HasChildren);
        R.HotKey := P.Sub_00896BAC('HotKey', R.HotKey);
        R.StateName := P.Sub_00896BAC('StateName', R.StateName);
        R.StateRun := P.Sub_008967B4('StateRun', R.StateRun);
        R.Hint := P.Sub_00897A90('Hint', '', True);
        R.Description := P.Sub_00897A90('Description', '', True);
        R.NeedTargetClassificationUnits.Clear;
        N.Sub_008960F4(R.NeedTargetClassificationUnits, 'NeedTargetClassificationUnits', False);
        R.NeedTargetBaseNameUnits.Clear;
        N.Sub_008960F4(R.NeedTargetBaseNameUnits, 'NeedTargetBaseNameUnits', False);
        R.NeedChildrenBaseNameUnits.Clear;
        N.Sub_008960F4(R.NeedChildrenBaseNameUnits, 'NeedChildrenBaseNameUnits', False);
      end;
    Result := True;
  end;
end;

constructor TXCmdsProperty.Create(AOwner: TXProperties);
begin
  FCmds := TXCmds.Create;
  inherited Create(AOwner);
end;

destructor TXCmdsProperty.Destroy;
begin
  FCmds.Destroy;
  inherited Destroy;
end;

procedure TXCmdsProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if Source = nil then Exit;
  if not (Source is TXCmdsProperty) then Exit;
  FCmds.Assign(TXCmdsProperty(Source).FCmds);
end;

function TXCmdsProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if (not FStatic) and (Source <> Self) and (Source is TXCmdsProperty) then
  begin
    FCmds.Assign(TXCmdsProperty(Source).FCmds);
    Result := True;
  end
  else
    Result := False;
end;

function TXCmdsProperty.GetClassName: AnsiString;
begin
  Result := 'CmdsProperty';
end;

procedure TXCmdsProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited SaveToBinStream(Stream);
  FCmds.Sub_00849440(Stream);
end;

procedure TXCmdsProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream = nil then Exit;
  inherited LoadFromBinStream(Stream);
  FCmds.Sub_008494A4(Stream);
end;

{ ---------------------------------------------------------------- TXProperties }

function TXProperties.AssignBaseProperty(AClass: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty;
begin
  if (Current <> nil) and (Value <> nil) and (Current <> Value) then
  begin
    if Current.FOwner = Self then
    begin
      Current.Assign(Value);
      Result := Current;
    end
    else
      Result := CreateBaseProperty(AClass, Value);
  end
  else
    Result := nil;
end;

function TXProperties.CreateBaseProperty(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty;
begin
  if Source <> nil then
  begin
    if (not Source.FStatic) and (Byte(Source.FEnabled) = 1) then
    begin
      Result := AClass.Create(Self);
      Result.Assign(Source);
    end
    else
      Result := Source;
  end
  else
    Result := AClass.Create(Self);
end;

procedure TXProperties.DestroyBaseProperty(AProperty: TXBaseProperty);
begin
  if (AProperty <> nil) and (AProperty.FOwner = Self) then
    AProperty.Free;
end;

procedure TXProperties.DestroyBaseProperties;
begin
  DestroyBaseProperty(FMainProperty);
  DestroyBaseProperty(FDebugProperty);
  DestroyBaseProperty(FDesignProperty);
  DestroyBaseProperty(FStringProperty);
  DestroyBaseProperty(FCollisionMaskProperty);
  DestroyBaseProperty(FCollisionMeshProperty);
  DestroyBaseProperty(FActorProperty);
  DestroyBaseProperty(FMaterialProperty);
  DestroyBaseProperty(FStateMachineProperty);
  DestroyBaseProperty(FMoveProperty);
  DestroyBaseProperty(FRotateProperty);
  DestroyBaseProperty(FSoundProperty);
  DestroyBaseProperty(FPFXProperty);
  DestroyBaseProperty(FFrameAnimationProperty);
  DestroyBaseProperty(FScaleProperty);
  DestroyBaseProperty(FDirectionUpProperty);
  DestroyBaseProperty(FDispersitionProperty);
  DestroyBaseProperty(FOffsetProperty);
  DestroyBaseProperty(FAutoChildrenProperty);
  DestroyBaseProperty(FSelectionProperty);
  DestroyBaseProperty(FDecalProperty);
  DestroyBaseProperty(FCmdsProperty);
end;

procedure TXProperties.SetMainProperty(Value: TXMainProperty);
begin
  FMainProperty := TXMainProperty(AssignBaseProperty(TXMainProperty, FMainProperty, Value));
end;

procedure TXProperties.SetDebugProperty(Value: TXDebugProperty);
begin
  FDebugProperty := TXDebugProperty(AssignBaseProperty(TXDebugProperty, FDebugProperty, Value));
end;

procedure TXProperties.SetDesignProperty(Value: TXDesignProperty);
begin
  FDesignProperty := TXDesignProperty(AssignBaseProperty(TXDesignProperty, FDesignProperty, Value));
end;

procedure TXProperties.SetStringProperty(Value: TXStringProperty);
begin
  FStringProperty := TXStringProperty(AssignBaseProperty(TXStringProperty, FStringProperty, Value));
end;

procedure TXProperties.SetCollisionMaskProperty(Value: TXCollisionMaskProperty);
begin
  FCollisionMaskProperty := TXCollisionMaskProperty(AssignBaseProperty(TXCollisionMaskProperty,
    FCollisionMaskProperty, Value));
end;

procedure TXProperties.SetCollisionMeshProperty(Value: TXCollisionMeshProperty);
begin
  FCollisionMeshProperty := TXCollisionMeshProperty(AssignBaseProperty(TXCollisionMeshProperty,
    FCollisionMeshProperty, Value));
end;

procedure TXProperties.SetActorProperty(Value: TXActorProperty);
begin
  FActorProperty := TXActorProperty(AssignBaseProperty(TXActorProperty, FActorProperty, Value));
end;

procedure TXProperties.SetMaterialProperty(Value: TXMaterialProperty);
begin
  FMaterialProperty := TXMaterialProperty(AssignBaseProperty(TXMaterialProperty, FMaterialProperty, Value));
end;

procedure TXProperties.SetStateMachineProperty(Value: TXStateMachineProperty);
begin
  FStateMachineProperty := TXStateMachineProperty(AssignBaseProperty(TXStateMachineProperty,
    FStateMachineProperty, Value));
end;

procedure TXProperties.SetMoveProperty(Value: TXMoveProperty);
begin
  FMoveProperty := TXMoveProperty(AssignBaseProperty(TXMoveProperty, FMoveProperty, Value));
end;

procedure TXProperties.SetRotateProperty(Value: TXRotateProperty);
begin
  FRotateProperty := TXRotateProperty(AssignBaseProperty(TXRotateProperty, FRotateProperty, Value));
end;

procedure TXProperties.SetSoundProperty(Value: TXSoundProperty);
begin
  FSoundProperty := TXSoundProperty(AssignBaseProperty(TXSoundProperty, FSoundProperty, Value));
end;

procedure TXProperties.SetPFXProperty(Value: TXPFXProperty);
begin
  FPFXProperty := TXPFXProperty(AssignBaseProperty(TXPFXProperty, FPFXProperty, Value));
end;

procedure TXProperties.SetFrameAnimationProperty(Value: TXFrameAnimationProperty);
begin
  FFrameAnimationProperty := TXFrameAnimationProperty(AssignBaseProperty(TXFrameAnimationProperty,
    FFrameAnimationProperty, Value));
end;

procedure TXProperties.SetScaleProperty(Value: TXScaleProperty);
begin
  FScaleProperty := TXScaleProperty(AssignBaseProperty(TXScaleProperty, FScaleProperty, Value));
end;

procedure TXProperties.SetDirectionUpProperty(Value: TXDirectionUpProperty);
begin
  FDirectionUpProperty := TXDirectionUpProperty(AssignBaseProperty(TXDirectionUpProperty,
    FDirectionUpProperty, Value));
end;

procedure TXProperties.SetDispersitionProperty(Value: TXDispersitionProperty);
begin
  FDispersitionProperty := TXDispersitionProperty(AssignBaseProperty(TXDispersitionProperty,
    FDispersitionProperty, Value));
end;

procedure TXProperties.SetOffsetProperty(Value: TXOffsetProperty);
begin
  FOffsetProperty := TXOffsetProperty(AssignBaseProperty(TXOffsetProperty, FOffsetProperty, Value));
end;

procedure TXProperties.SetAutoChildrenProperty(Value: TXAutoChildrenProperty);
begin
  FAutoChildrenProperty := TXAutoChildrenProperty(AssignBaseProperty(TXAutoChildrenProperty,
    FAutoChildrenProperty, Value));
end;

procedure TXProperties.SetSelectionProperty(Value: TXSelectionProperty);
begin
  FSelectionProperty := TXSelectionProperty(AssignBaseProperty(TXSelectionProperty, FSelectionProperty, Value));
end;

procedure TXProperties.SetDecalProperty(Value: TXDecalProperty);
begin
  FDecalProperty := TXDecalProperty(AssignBaseProperty(TXDecalProperty, FDecalProperty, Value));
end;

procedure TXProperties.SetCmdsProperty(Value: TXCmdsProperty);
begin
  FCmdsProperty := TXCmdsProperty(AssignBaseProperty(TXCmdsProperty, FCmdsProperty, Value));
end;

procedure TXProperties.SetOwner(AOwner: TXProperties);
var
  Src: TXProperties;

  function Pick(Own: TXBaseProperty): TXBaseProperty;
  begin
    if Src <> Self then Result := Own else Result := nil;
  end;

begin
  Src := AOwner;
  if Src = nil then Src := Self;
  try
    DestroyBaseProperties;
    FMainProperty := TXMainProperty(CreateBaseProperty(TXMainProperty, Pick(Src.FMainProperty)));
    FDebugProperty := TXDebugProperty(CreateBaseProperty(TXDebugProperty, Pick(Src.FDebugProperty)));
    FDesignProperty := TXDesignProperty(CreateBaseProperty(TXDesignProperty, Pick(Src.FDesignProperty)));
    FStringProperty := TXStringProperty(CreateBaseProperty(TXStringProperty, Pick(Src.FStringProperty)));
    FCollisionMaskProperty := TXCollisionMaskProperty(CreateBaseProperty(TXCollisionMaskProperty,
      Pick(Src.FCollisionMaskProperty)));
    FCollisionMeshProperty := TXCollisionMeshProperty(CreateBaseProperty(TXCollisionMeshProperty,
      Pick(Src.FCollisionMeshProperty)));
    FActorProperty := TXActorProperty(CreateBaseProperty(TXActorProperty, Pick(Src.FActorProperty)));
    FMaterialProperty := TXMaterialProperty(CreateBaseProperty(TXMaterialProperty, Pick(Src.FMaterialProperty)));
    FStateMachineProperty := TXStateMachineProperty(CreateBaseProperty(TXStateMachineProperty,
      Pick(Src.FStateMachineProperty)));
    FMoveProperty := TXMoveProperty(CreateBaseProperty(TXMoveProperty, Pick(Src.FMoveProperty)));
    FRotateProperty := TXRotateProperty(CreateBaseProperty(TXRotateProperty, Pick(Src.FRotateProperty)));
    FSoundProperty := TXSoundProperty(CreateBaseProperty(TXSoundProperty, Pick(Src.FSoundProperty)));
    FPFXProperty := TXPFXProperty(CreateBaseProperty(TXPFXProperty, Pick(Src.FPFXProperty)));
    FFrameAnimationProperty := TXFrameAnimationProperty(CreateBaseProperty(TXFrameAnimationProperty,
      Pick(Src.FFrameAnimationProperty)));
    FScaleProperty := TXScaleProperty(CreateBaseProperty(TXScaleProperty, Pick(Src.FScaleProperty)));
    FDirectionUpProperty := TXDirectionUpProperty(CreateBaseProperty(TXDirectionUpProperty,
      Pick(Src.FDirectionUpProperty)));
    FDispersitionProperty := TXDispersitionProperty(CreateBaseProperty(TXDispersitionProperty,
      Pick(Src.FDispersitionProperty)));
    FOffsetProperty := TXOffsetProperty(CreateBaseProperty(TXOffsetProperty, Pick(Src.FOffsetProperty)));
    FAutoChildrenProperty := TXAutoChildrenProperty(CreateBaseProperty(TXAutoChildrenProperty,
      Pick(Src.FAutoChildrenProperty)));
    FSelectionProperty := TXSelectionProperty(CreateBaseProperty(TXSelectionProperty,
      Pick(Src.FSelectionProperty)));
    FDecalProperty := TXDecalProperty(CreateBaseProperty(TXDecalProperty, Pick(Src.FDecalProperty)));
    FCmdsProperty := TXCmdsProperty(CreateBaseProperty(TXCmdsProperty, Pick(Src.FCmdsProperty)));
  finally
    FOwner := AOwner;
  end;
end;

function TXProperties.GetStateMachineLibrary: TXStateMachineLibrary;
begin
  if FOwner = nil then
    Result := FStateMachineLibrary
  else
    Result := FOwner.FStateMachineLibrary;
end;

procedure TXProperties.SetStateMachineLibrary(Value: TXStateMachineLibrary);
begin
  if FOwner = nil then
    FStateMachineLibrary := Value;
end;

constructor TXProperties.Create(AOwner: TXProperties);
begin
  inherited Create;
  FStateMachineLibrary := nil;
  SetOwner(AOwner);
end;

destructor TXProperties.Destroy;
begin
  DestroyBaseProperties;
  inherited Destroy;
end;

procedure TXProperties.Assign(Source: TXProperties);
begin
  if Source <> nil then
    SetOwner(Source.FOwner);
end;

procedure TXProperties.LoadFromFile(const FileName: AnsiString);
var
  S: TStream;
begin
  if Sub_004C3618(FileName) then
  begin
    S := Sub_004C32FC(FileName, $20, False);
    try
      LoadFromStream(S);
    finally
      S.Free;
    end;
  end;
end;

procedure TXProperties.LoadFromStream(Stream: TStream);
var
  Doc: TOSWParserEx;
  Node: TOSWParserStruct;
  I: Integer;
  Name: AnsiString;
begin
  Doc := TOSWParserEx.Create;
  try
    Doc.Sub_0089917C(Stream);
    for I := 0 to Doc.Sub_0089909C - 1 do
    begin
      Node := Doc.Sub_008990A4(I);
      if Node.Sub_00895F6C(Name, 'ClassName') then
      begin
        if SameText(Name, FMainProperty.GetClassName) then FMainProperty.LoadFromStruct(Node)
        else if SameText(Name, FDebugProperty.GetClassName) then FDebugProperty.LoadFromStruct(Node)
        else if SameText(Name, FDesignProperty.GetClassName) then FDesignProperty.LoadFromStruct(Node)
        else if SameText(Name, FStringProperty.GetClassName) then FStringProperty.LoadFromStruct(Node)
        else if SameText(Name, FCollisionMaskProperty.GetClassName) then FCollisionMaskProperty.LoadFromStruct(Node)
        else if SameText(Name, FCollisionMeshProperty.GetClassName) then FCollisionMeshProperty.LoadFromStruct(Node)
        else if SameText(Name, FActorProperty.GetClassName) then FActorProperty.LoadFromStruct(Node)
        else if SameText(Name, FMaterialProperty.GetClassName) then FMaterialProperty.LoadFromStruct(Node)
        else if SameText(Name, FStateMachineProperty.GetClassName) then FStateMachineProperty.LoadFromStruct(Node)
        else if SameText(Name, FMoveProperty.GetClassName) then FMoveProperty.LoadFromStruct(Node)
        else if SameText(Name, FRotateProperty.GetClassName) then FRotateProperty.LoadFromStruct(Node)
        else if SameText(Name, FSoundProperty.GetClassName) then FSoundProperty.LoadFromStruct(Node)
        else if SameText(Name, FPFXProperty.GetClassName) then FPFXProperty.LoadFromStruct(Node)
        else if SameText(Name, FFrameAnimationProperty.GetClassName) then FFrameAnimationProperty.LoadFromStruct(Node)
        else if SameText(Name, FScaleProperty.GetClassName) then FScaleProperty.LoadFromStruct(Node)
        else if SameText(Name, FDirectionUpProperty.GetClassName) then FDirectionUpProperty.LoadFromStruct(Node)
        else if SameText(Name, FDispersitionProperty.GetClassName) then FDispersitionProperty.LoadFromStruct(Node)
        else if SameText(Name, FOffsetProperty.GetClassName) then FOffsetProperty.LoadFromStruct(Node)
        else if SameText(Name, FAutoChildrenProperty.GetClassName) then FAutoChildrenProperty.LoadFromStruct(Node)
        else if SameText(Name, FSelectionProperty.GetClassName) then FSelectionProperty.LoadFromStruct(Node)
        else if SameText(Name, FDecalProperty.GetClassName) then FDecalProperty.LoadFromStruct(Node)
        else if SameText(Name, FCmdsProperty.GetClassName) then FCmdsProperty.LoadFromStruct(Node);
      end;
    end;
  finally
    Doc.Free;
  end;
end;

function TXProperties.GetPropertyEnabled(AProperty: TXBaseProperty): Boolean;
begin
  Result := (AProperty <> nil) and AProperty.FEnabled;
end;

function TXProperties.GetPropertyStatic(AProperty: TXBaseProperty): Boolean;
begin
  Result := (AProperty = nil) or AProperty.FStatic;
end;

function TXProperties.Sub_008460AC: TXStateMachineLibrary;
begin
  Result := GetStateMachineLibrary;
end;

function TXProperties.Sub_008460C8(AClass: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty;
begin
  Result := AssignBaseProperty(AClass, Current, Value);
end;

function TXProperties.Sub_0084610C(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty;
begin
  Result := CreateBaseProperty(AClass, Source);
end;

procedure TXProperties.Sub_0084614C(AProperty: TXBaseProperty);
begin
  DestroyBaseProperty(AProperty);
end;

procedure TXProperties.Sub_00846160;
begin
  DestroyBaseProperties;
end;

procedure TXProperties.Sub_008462AC(Source: TXProperties);
begin
  Assign(Source);
end;

procedure TXProperties.Sub_008462BC(const FileName: AnsiString);
begin
  LoadFromFile(FileName);
end;

procedure TXProperties.Sub_0084631C(Stream: TStream);
begin
  LoadFromStream(Stream);
end;

function TXProperties.Sub_00846754(AProperty: TXBaseProperty): Boolean;
begin
  Result := GetPropertyEnabled(AProperty);
end;

function TXProperties.Sub_00846764(AProperty: TXBaseProperty): Boolean;
begin
  Result := GetPropertyStatic(AProperty);
end;



function Sub_00846754(AProperties: TXProperties; AProperty: TXBaseProperty): Boolean;
begin
  Result := AProperties.Sub_00846754(AProperty);
end;

function Sub_00846764(AProperties: TXProperties; AProperty: TXBaseProperty): Boolean;
begin
  Result := AProperties.Sub_00846764(AProperty);
end;


initialization
  _NullProperties := TXProperties.Create(nil);

finalization
  _NullProperties.Free;

end.
