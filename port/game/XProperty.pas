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
    FEnabled: Boolean;                         { 08 }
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
  private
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
  private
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
  private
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
  private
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
    FActive: Boolean;                            { 0C }
    FStateMachine: TXStateMachine;               { 10 }
    FInitStateName: String;                      { 14 }
    FDestroyStateName: String;                   { 18 }
    FDesignInitStateName: String;                { 1C }
    FProgressOption: TXStateMachineProgressOption; { 20 }
    FProgressChildOption: TXStateMachineProgressChildrenOption; { 21 }
    FInterval: Integer;                          { 24 }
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
  private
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
  private
    FOwner: TXProperties;                        { 04 }
    FMainProperty: TXMainProperty;               { 08 }
    FDebugProperty: TXDebugProperty;             { 0C }
    FDesignProperty: TXDesignProperty;           { 10 }
    FStringProperty: TXStringProperty;           { 14 }
    FCollisionMaskProperty: TXCollisionMaskProperty; { 18 }
    FCollisionMeshProperty: TXCollisionMeshProperty; { 1C }
    FActorProperty: TXActorProperty;             { 20 }
    FMaterialProperty: TXMaterialProperty;       { 24 }
    FStateMachineProperty: TXStateMachineProperty; { 28 }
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

const
  { typed constant 0x8FA7C4 }
  cTXMiniMapOption: array[TXMiniMapOption] of AnsiString = ('mmvoNone', 'mmvoObject', 'mmvoPoint', 'mmvoBox',
    'mmvoCircle', 'mmvoFillBox', 'mmvoFillCircle', 'mmvoMiniMapIcon');

var
  { 0x8FA7E4: created by the initialization section, freed by the finalization }
  _NullProperties: TXProperties = nil;

implementation

{ name tables cTXCollidedExecRQ, cTXStateMachineProgressOption, cTXStateMachineProgressChildrenOption,
  cActorAnimationMode, cTXFrameAnimationSynchronizeOption, cTXChildOption, cTXSelectionOption: GameUnit352;
  vector constants XVector, YVector, XYZVector, NullVector, YHmgVector, ZHmgVector, NullHmgVector: OSWGeometry }
uses OSWApplicationFileIO, XDMScript, XGameObject, ValueReader, GameUnit352, OSWGeometry;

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

{$I XProperty.impl.inc}

initialization
  _NullProperties := TXProperties.Create(nil);

finalization
  _NullProperties.Free;

end.
