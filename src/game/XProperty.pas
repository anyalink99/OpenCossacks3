unit XProperty;

interface

uses XMaterialLibraryInterface, Types, Classes, dsProgram, OSWGeometry, OSWPersistentClasses, OSWTexture,
  OSWSerializer, OSWVectorFileObjects, XAnimation, XTypes, XCollisionMask, XCmd, XStateMachine, XStateMachineLibrary;

type
  TXMiniMapOption = (mmvoNone, mmvoObject, mmvoPoint, mmvoBox, mmvoCircle, mmvoFillBox,
    mmvoFillCircle, mmvoMiniMapIcon); // @size $01
  TXMiniMapOptions = set of TXMiniMapOption; // @size $01
  TMeshFlags = TBooleanDynArray;

  TXProperties = class;

  TXBaseProperty = class(TObject) // @size $0C
  public
    FOwner: TXProperties; // @offset $04
    FEnabled: Boolean; // @offset $08
    FStatic: Boolean; // @offset $09
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure LoadFromFile(const FileName: AnsiString); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure LoadFromStream(Stream: TStream); // @unbound
    destructor Destroy; override; // @addr $83942C
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; virtual; // @addr $83959C @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; virtual; // @addr $8394E8 @slot $04
    constructor Create(Owner: TXProperties); virtual; // @addr $839408 @slot $08
    procedure Assign(Source: TXBaseProperty); virtual; // @addr $839454 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; virtual; // @addr $839468 @slot $10
    // The Linux virtual slot receives the class reference. Delphi passes the instance.
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; virtual; // @addr $83947C @slot $14
    procedure SaveToBinStream(Stream: TStream); virtual; // @addr $839488 @slot $18
    procedure LoadFromBinStream(Stream: TStream); virtual; // @addr $8394B8 @slot $1C
  end;

  TXMainProperty = class(TXBaseProperty) // @size $28
  public
    FCustomName: AnsiString; // @offset $0C
    FRaceName: AnsiString; // @offset $10
    FBaseName: AnsiString; // @offset $14
    FPlayerID: Integer; // @offset $18
    FPlayerName: AnsiString; // @offset $1C
    FPriority: Integer; // @offset $20
    FPlayableObject: Boolean; // @offset $24
    FStaticObject: Boolean; // @offset $25
    FTargetObject: Boolean; // @offset $26
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83976C @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $839600 @slot $04
    procedure Assign(Source: TXBaseProperty); override; // @addr $83997C @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8399F4 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $839A4C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $839A78 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $839B04 @slot $1C
  published
    property CustomName: AnsiString read FCustomName write FCustomName;
    property RaceName: AnsiString read FRaceName write FRaceName;
    property BaseName: AnsiString read FBaseName write FBaseName;
    property PlayerID: Integer read FPlayerID write FPlayerID;
    property PlayerName: AnsiString read FPlayerName write FPlayerName;
    property Priority: Integer read FPriority write FPriority;
    property PlayableObject: Boolean read FPlayableObject write FPlayableObject;
    property StaticObject: Boolean read FStaticObject write FStaticObject;
    property TargetObject: Boolean read FTargetObject write FTargetObject;
  end;

  TXDebugProperty = class(TXBaseProperty) // @size $10
  public
    FDebugShowAxes: Boolean; // @offset $0C
    FDebugShowBoundingBox: Boolean; // @offset $0D
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $839C70 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $839BFC @slot $04
    procedure Assign(Source: TXBaseProperty); override; // @addr $839CF8 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $839D30 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $839D6C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $839D98 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $839DD0 @slot $1C
  published
    property DebugShowAxes: Boolean read FDebugShowAxes write FDebugShowAxes;
    property DebugShowBoundingBox: Boolean read FDebugShowBoundingBox write FDebugShowBoundingBox;
  end;

  TXDesignProperty = class(TXBaseProperty) // @size $14
  public
    FVisibleAtDesignTime: Boolean; // @offset $0C
    FDesignPriority: Integer; // @offset $10
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $839E78 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $839E08 @slot $04
    procedure Assign(Source: TXBaseProperty); override; // @addr $839F04 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $839F3C @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $839F78 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $839FA4 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $839FDC @slot $1C
  published
    property VisibleAtDesignTime: Boolean read FVisibleAtDesignTime write FVisibleAtDesignTime default False;
    property DesignPriority: Integer read FDesignPriority write FDesignPriority default 0;
  end;

  TXStringProperty = class(TXBaseProperty) // @size $1C
  public
    constructor Create(Owner: TXProperties); override; // @addr $83A244
    procedure SetClassification(Value: TStringList); // @addr $83A234
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83A014
  public
    FCategorieName: AnsiString; // @offset $0C
    FDescription: AnsiString; // @offset $10
    FClassification: TStringList; // @offset $14
    FStringTag: Integer; // @offset $18
    destructor Destroy; override; // @addr $83A29C
    procedure Assign(Source: TXBaseProperty); override; // @addr $83A2CC @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83A318 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83A368 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83A394 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83A45C @slot $1C
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83A0EC
  published
    property CategorieName: AnsiString read FCategorieName write FCategorieName;
    property Description: AnsiString read FDescription write FDescription;
    property Classification: TStringList read FClassification write SetClassification;
    property StringTag: Integer read FStringTag write FStringTag;
  end;

  TXCollisionMaskProperty = class(TXBaseProperty) // @size $38
  public
    constructor Create(Owner: TXProperties); override; // @addr $83B124
    procedure SetTestBaseNameUnitList(Value: TStrings); // @addr $83B108
    function GetTestBaseNameUnitList: TStrings; // @addr $83B104
    procedure SetTestClassificationUnitList(Value: TStrings); // @addr $83B0F4
    function GetTestClassificationUnitList: TStrings; // @addr $83B0F0
    procedure SetMask(Value: TXCollisionMask); // @addr $83B0E4
  public
    FPriority: Integer; // @offset $0C
    FNullPriority: Integer; // @offset $10
    FRotate: Integer; // @offset $14
    FScaleFactor: Single; // @offset $18
    FReflect: Boolean; // @offset $1C
    FMask: TXCollisionMask; // @offset $20
    FTransformMaskOptions: TXCollisionTransformMaskOptions; // @offset $24
    FTransformChildrenMaskOptions: TXCollisionTransformMaskOptions; // @offset $25
    FLayerOptions: TXCollisionLayerOptions; // @offset $26
    FOptions: TXCollisionOptions; // @offset $27
    FChildrenOptions: TXCollisionOptions; // @offset $28
    FTestTypeOption: TXCollisionTestTypeOption; // @offset $29
    FTestPriorityOption: TXCollisionTestPriorityOption; // @offset $2A
    FTestClassificationUnitOption: TXCollisionTestUnitOption; // @offset $2B
    FTestClassificationUnitList: TStrings; // @offset $2C
    FTestBaseNameUnitOption: TXCollisionTestUnitOption; // @offset $30
    FTestBaseNameUnitList: TStrings; // @offset $34
    destructor Destroy; override; // @addr $83B194
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83B328 @slot $14
    procedure Assign(Source: TXBaseProperty); override; // @addr $83B1D8
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83B27C
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83B35C
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83B61C
    procedure SetReflect(Value: Boolean); // @addr $83B118
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83A524
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83AA54
  published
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

  TXCollisionMeshProperty = class(TXBaseProperty) // @size $C8
  public
    FDetection: Boolean; // @offset $0C
    FRayCastIntersect: Boolean; // @offset $0D
    FPriority: Integer; // @offset $10
    FBoundingMode: TXCollisionBoundingMode; // @offset $14
    FBoundingData: TXCollisionBoundingData; // @offset $15
    FBoundingSpace: TXCollisionBoundingSpace; // @offset $16
    FCustomBounds: TAABB; // @offset $18
    FCustomBoundingSphere: Single; // @offset $30
    FOnEnter: AnsiString; // @offset $34
    FOnExit: AnsiString; // @offset $38
    FUseCustAABBinSP: Boolean; // @offset $3C
    FUseCameraCollision: Boolean; // @offset $3D
    FUseNoSPCull: Boolean; // @offset $3E
    FUseCustTransformed: Boolean; // @offset $3F
    FUncollideDelta: Single; // @offset $40
    FRayCastUsingTLF: Boolean; // @offset $44
    FRayCastNotifyState: AnsiString; // @offset $48
    FCIEnabled: Boolean; // @offset $4C
    FCIMovable: Boolean; // @offset $4D
    FCIMass: Single; // @offset $50
    FCIIntersectRadius: Single; // @offset $54
    FCIMaxDistKoef: Single; // @offset $58
    FCIDeltaStep: Single; // @offset $5C
    FCIRotationSpeed: Single; // @offset $60
    FCIStuckAngle: Single; // @offset $64
    FCIEpsilonAngle: Single; // @offset $68
    FCIEpsilonShift: Single; // @offset $6C
    FCIEpsilonMove: Single; // @offset $70
    FCIDistExtPointEpsilon: Single; // @offset $74
    FCIAvoidPointMaxAngle: Single; // @offset $78
    FCIMaxCollideCounter: Integer; // @offset $7C
    FCIMaxProcessObject: Integer; // @offset $80
    FBVRayCastIntersect: Boolean; // @offset $84
    FAffectGroup: Boolean; // @offset $85
    FBVTestEnabled: Boolean; // @offset $86
    FBVTestShpereRadius: Single; // @offset $88
    FCollidedExecRQFr: TXCollidedExecRQ; // @offset $8C
    FCollidedExecRQFOVFr: Single; // @offset $90
    FCollidedExecMMNoneFr: Boolean; // @offset $94
    FCollidedExecRQEn: TXCollidedExecRQ; // @offset $95
    FCollidedExecRQFOVEn: Single; // @offset $98
    FCollidedExecMMNoneEn: Boolean; // @offset $9C
    FCollidedExecRQNl: TXCollidedExecRQ; // @offset $9D
    FCollidedExecRQFOVNl: Single; // @offset $A0
    FCollidedExecMMNoneNl: Boolean; // @offset $A4
    FUnCollidedExecRQFr: TXCollidedExecRQ; // @offset $A5
    FUnCollidedExecRQFOVFr: Single; // @offset $A8
    FUnCollidedExecRQTestAllFrontFr: Boolean; // @offset $AC
    FUnCollidedExecMMNoneFr: Boolean; // @offset $AD
    FUnCollidedExecRQEn: TXCollidedExecRQ; // @offset $AE
    FUnCollidedExecRQFOVEn: Single; // @offset $B0
    FUnCollidedExecMMNoneEn: Boolean; // @offset $B4
    FUnCollidedExecRQNl: TXCollidedExecRQ; // @offset $B5
    FUnCollidedExecRQFOVNl: Single; // @offset $B8
    FUnCollidedExecMMNoneNl: Boolean; // @offset $BC
    FExecStateAsFunc: Boolean; // @offset $BD
    FEnterState: Pointer; // @offset $C0
    FExitState: Pointer; // @offset $C4
    procedure DoCollide(GameObject: TObject); // @addr $83DEEC
    procedure DoUncollide(GameObject: TObject); // @addr $83DF44
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83C444 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83B9D4 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $83D0A4 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $83D26C @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83D4B8 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83D708 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83D73C @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83DADC @slot $1C
    procedure SetCollidedStateName(Value: AnsiString); // @addr $83B90C
    procedure SetUncollidedStateName(Value: AnsiString); // @addr $83B970
    procedure ResetAddress; // @addr $83DED8
  end;

  TXActorProperty = class(TXBaseProperty) // @size $20
  public
    FLODActorName: AnsiString; // @offset $0C
    FRandomMeshName: Boolean; // @offset $10
    FDefaultMeshName: AnsiString; // @offset $14
    FMeshFlags: TMeshFlags; // @offset $18
    FUseParentTLFToPosition: Boolean; // @offset $1C
    procedure RemoveUseableMesh(Index: Integer); // @unbound
    destructor Destroy; override; // @addr $83E34C
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83E0FC @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83DF9C @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $83E30C @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $83E37C @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83E3F0 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83E468 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83E494 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83E548 @slot $1C
    function GetCountUseableMeshes: Integer; // @addr $83E2E0
    procedure SetCountUseableMeshes(Value: Integer); // @addr $83E2EC
    function GetUseableMesh(Index: Integer): Boolean; // @addr $83E290
    procedure SetUseableMesh(Index: Integer; Value: Boolean); // @addr $83E2B4
  published
    property LODActorName: AnsiString read FLODActorName write FLODActorName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName default False;
    property UseParentTLFToPosition: Boolean read FUseParentTLFToPosition write FUseParentTLFToPosition;
    property DefaultMeshName: AnsiString read FDefaultMeshName write FDefaultMeshName;
    property CountUseableMeshes: Integer read GetCountUseableMeshes write SetCountUseableMeshes;
  end;

  TXMeshMaterialProperty = class(TXBaseProperty) // @size $2C
  public
    FDefaultMaterialName: AnsiString; // @offset $0C
    FRandomMaterialName: Boolean; // @offset $10
    FUseableMaterials: TStringList; // @offset $14
    FUseSeasonMaterial: Boolean; // @offset $18
    FUseableSummerMaterials: TStrings; // @offset $1C
    FUseableAutumnMaterials: TStrings; // @offset $20
    FUseableWinterMaterials: TStrings; // @offset $24
    FUseableSpringMaterials: TStrings; // @offset $28
    destructor Destroy; override; // @addr $83E6CC
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83E914 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83E778 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $83E648 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $83EADC @slot $0C
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83EB58 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83EB8C @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83ED84 @slot $1C
    function GetUseableMaterials: TStrings; // @addr $83E724
    procedure SetUseableMaterials(Value: TStrings); // @addr $83E728
    procedure SetUseableSummerMaterials(Value: TStrings); // @addr $83E738
    procedure SetUseableAutumnMaterials(Value: TStrings); // @addr $83E748
    procedure SetUseableWinterMaterials(Value: TStrings); // @addr $83E758
    procedure SetUseableSpringMaterials(Value: TStrings); // @addr $83E768
  published
    property DefaultMaterialName: AnsiString read FDefaultMaterialName write FDefaultMaterialName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property UseableMaterials: TStrings read GetUseableMaterials write SetUseableMaterials;
    property UseSeasonMaterial: Boolean read FUseSeasonMaterial write FUseSeasonMaterial;
    property UseableSummerMaterials: TStrings read FUseableSummerMaterials write SetUseableSummerMaterials;
    property UseableAutumnMaterials: TStrings read FUseableAutumnMaterials write SetUseableAutumnMaterials;
    property UseableWinterMaterials: TStrings read FUseableWinterMaterials write SetUseableWinterMaterials;
    property UseableSpringMaterials: TStrings read FUseableSpringMaterials write SetUseableSpringMaterials;
  end;

  TXMaterialProperty = class(TXBaseProperty) // @size $10
  public
    procedure MeshMaterialsRemove(Index: Integer); overload; // @unbound
    procedure MeshMaterialsRemove(Item: TXMeshMaterialProperty); overload; // @unbound
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83F194
    procedure SetMeshMaterialsCount(Value: Integer); // @addr $83F090
  public
    FMeshes: TPersistentObjectList; // @offset $0C
    destructor Destroy; override; // @addr $83F0F4
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83EFEC @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83EF3C @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $83F0B0 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $83F12C @slot $0C
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83F264 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83F294 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83F2F4 @slot $1C
    function MeshMaterialsAdd: TXMeshMaterialProperty; // @addr $83F348
    function GetMeshMaterial(Index: Integer): TXMeshMaterialProperty; // @addr $83F060
    function GetMeshMaterialsCount: Integer; // @addr $83F088
    procedure MeshMaterialsClear; // @addr $83F36C
  published
    property MeshMaterialsCount: Integer read GetMeshMaterialsCount write SetMeshMaterialsCount;
  end;

  TXStateMachineProperty = class(TXBaseProperty) // @size $48
  public
    FActive: Boolean; // @offset $0C
    FStateMachine: TXStateMachine; // @offset $10
    FInitStateName: AnsiString; // @offset $14
    FDestroyStateName: AnsiString; // @offset $18
    FDesignInitStateName: AnsiString; // @offset $1C
    FProgressOption: TXStateMachineProgressOption; // @offset $20
    FProgressChildOption: TXStateMachineProgressChildrenOption; // @offset $21
    FInterval: Integer; // @offset $24
    FBeforeSaveStateName: AnsiString; // @offset $28
    FBeforeSaveIndex: Integer; // @offset $2C
    FAfterLoadStateName: AnsiString; // @offset $30
    FAfterLoadIndex: Integer; // @offset $34
    FInLoadStateName: AnsiString; // @offset $38
    FInLoadIndex: Integer; // @offset $3C
    FTagChangedStateName: AnsiString; // @offset $40
    FTagChangedIndex: Integer; // @offset $44
    destructor Destroy; override; // @addr $83FC9C
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83F5D4 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $83F3AC @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $83FBF0 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $83FCCC @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $83FD88 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $83FE1C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $83FE50 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $83FEF8 @slot $1C
    function GetTagChangedStateIndex: Integer; // @addr $83FB6C
    procedure SetTagChangedStateName(const Value: AnsiString); // @addr $83FB88
    procedure SetStateMachine(Value: TXStateMachine); // @addr $83FBE4
    function GetInLoadStateIndex: Integer; // @addr $83FB2C
    function GetAfterLoadStateIndex: Integer; // @addr $83FAEC
    function GetBeforeSaveStateIndex: Integer; // @addr $83FBA4
  published
    property Active: Boolean read FActive write FActive;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property InitStateName: AnsiString read FInitStateName write FInitStateName;
    property DestroyStateName: AnsiString read FDestroyStateName write FDestroyStateName;
    property DesignInitStateName: AnsiString read FDesignInitStateName write FDesignInitStateName;
    property ProgressOption: TXStateMachineProgressOption read FProgressOption write FProgressOption;
    property ProgressChildOption: TXStateMachineProgressChildrenOption read FProgressChildOption write FProgressChildOption;
    property Interval: Integer read FInterval write FInterval;
    property BeforeSaveStateName: AnsiString read FBeforeSaveStateName write FBeforeSaveStateName;
    property BeforeSaveStateIndex: Integer read GetBeforeSaveStateIndex;
    property AfterLoadStateName: AnsiString read FAfterLoadStateName write FAfterLoadStateName;
    property AfterLoadStateIndex: Integer read GetAfterLoadStateIndex;
    property InLoadStateName: AnsiString read FInLoadStateName write FInLoadStateName;
    property InLoadStateIndex: Integer read GetInLoadStateIndex;
    property TagChangedStateName: AnsiString read FTagChangedStateName write SetTagChangedStateName;
    property TagChangedStateIndex: Integer read GetTagChangedStateIndex;
  end;

  TXMoveProperty = class(TXBaseProperty) // @size $24
  public
    FDistanceStep: Single; // @offset $0C
    FDistanceStepInterval: Integer; // @offset $10
    FEpsilonDistance: Single; // @offset $14
    FVirtualDirection: TAffineVector; // @offset $18
    destructor Destroy; override; // @addr $8401F8
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8400EC @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $84002C @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $8401AC @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $840220 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $840270 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $8402C4 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $8402F0 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $840344 @slot $1C
  end;

  TXRotateProperty = class(TXBaseProperty) // @size $24
  public
    FTurnStepInterval: Integer; // @offset $0C
    FTurnStep: Single; // @offset $10
    FEpsilonAngle: Single; // @offset $14
    FVirtualUp: TAffineVector; // @offset $18
    destructor Destroy; override; // @addr $840554
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $840450 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $840398 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $840508 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $84057C @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8405CC @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $840620 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $84064C @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $8406A0 @slot $1C
  end;

  TXSoundProperty = class(TXBaseProperty) // @size $1C
  public
    FSoundLibraryName: AnsiString; // @offset $0C
    FSoundSourceName: AnsiString; // @offset $10
    FSoundRadius: Single; // @offset $14
    FSoundVolume: Single; // @offset $18
    destructor Destroy; override; // @addr $8408B8
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8407AC @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8406F4 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $840864 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $8408E0 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $840930 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $840980 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $8409AC @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $8409F8 @slot $1C
  published
    property SoundLibraryName: AnsiString read FSoundLibraryName write FSoundLibraryName;
    property SoundSourceName: AnsiString read FSoundSourceName write FSoundSourceName;
    property SoundRadius: Single read FSoundRadius write FSoundRadius;
    property SoundVolume: Single read FSoundVolume write FSoundVolume;
  end;

  TXPFXProperty = class(TXBaseProperty) // @size $3C
  public
    FLibSourceID: Integer; // @offset $0C
    FLibSourceName: AnsiString; // @offset $10
    FLibManagerName: AnsiString; // @offset $14
    FBehaviourClass: AnsiString; // @offset $18
    FBehaviourStruct: TOSWParserStruct; // @offset $1C
    FEffectClass: AnsiString; // @offset $20
    FEffectStruct: TOSWParserStruct; // @offset $24
    FBehavioursStored: Boolean; // @offset $28
    FEffectsStored: Boolean; // @offset $29
    FEffects: TOSWParserStruct; // @offset $2C
    FBehaviours: TOSWParserStruct; // @offset $30
    FRunProg: TDSProgram; // @offset $34
    FRunCode: AnsiString; // @offset $38
    procedure DoRunCode(Target: TObject); // @addr $841568
    destructor Destroy; override; // @addr $840FF4
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $8412A4 @slot $14
    procedure Assign(Source: TXBaseProperty); override; // @addr $841050
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $841178
    constructor Create(Owner: TXProperties); override; // @addr $840F58
    procedure SaveToBinStream(Stream: TStream); override; // @addr $8412CC
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $8413CC
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $840A94
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $840CBC
  published
    property LibSourceID: Integer read FLibSourceID write FLibSourceID;
    property LibSourceName: AnsiString read FLibSourceName write FLibSourceName;
    property LibManagerName: AnsiString read FLibManagerName write FLibManagerName;
    property BehaviourClass: AnsiString read FBehaviourClass write FBehaviourClass;
    property BehaviourStruct: TOSWParserStruct read FBehaviourStruct;
    property EffectClass: AnsiString read FEffectClass write FEffectClass;
    property EffectStruct: TOSWParserStruct read FEffectStruct;
    property BehavioursStored: Boolean read FBehavioursStored write FBehavioursStored;
    property EffectsStored: Boolean read FEffectsStored write FEffectsStored;
    property Effects: TOSWParserStruct read FEffects;
    property Behaviours: TOSWParserStruct read FBehaviours;
    property RunProg: TDSProgram read FRunProg;
    property RunCode: AnsiString read FRunCode write FRunCode;
  end;

  TXFrameAnimationProperty = class(TXBaseProperty) // @size $20
  public
    FDefaultFrameAnimationName: AnsiString; // @offset $0C
    FDefaultFrameAnimationMode: TActorAnimationMode; // @offset $10
    FMode: TXFrameAnimationSynchronizeOption; // @offset $11
    FChildren: Boolean; // @offset $12
    FDefaultFrameAnimationCycles: AnsiString; // @offset $14
    FFrameAnimationCyclesLibName: AnsiString; // @offset $18
    FRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation; // @offset $1C
    FRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; // @offset $1D
    destructor Destroy; override; // @addr $841AA4
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8417E4 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8415A4 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $841A6C @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $841ACC @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $841B38 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $841BA8 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $841BDC @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $841C60 @slot $1C
  published
    property DefaultFrameAnimationName: AnsiString read FDefaultFrameAnimationName write FDefaultFrameAnimationName;
    property DefaultFrameAnimationMode: TActorAnimationMode read FDefaultFrameAnimationMode write FDefaultFrameAnimationMode;
    property FrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption read FMode write FMode;
    property FrameAnimationSwitchChildren: Boolean read FChildren write FChildren;
    property DefaultFrameAnimationCycles: AnsiString read FDefaultFrameAnimationCycles write FDefaultFrameAnimationCycles;
    property FrameAnimationCyclesLibName: AnsiString read FFrameAnimationCyclesLibName write FFrameAnimationCyclesLibName;
    property RandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimationCycles write FRandomOffsetFrameAnimationCycles;
    property RandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimation write FRandomOffsetFrameAnimation;
  end;

  TXScaleProperty = class(TXBaseProperty) // @size $28
  public
    FDefaultScale: TAffineVector; // @offset $0C
    FRandomScale: Boolean; // @offset $18
    FMinScaleFactor: Single; // @offset $1C
    FMaxScaleFactor: Single; // @offset $20
    FDefaultScaleFactor: Single; // @offset $24
    destructor Destroy; override; // @addr $841F60
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $841E28 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $841D44 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $841F0C @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $841F88 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $841FDC @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $842034 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $842060 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $8420C4 @slot $1C
  end;

  TXDirectionUpProperty = class(TXBaseProperty) // @size $50
  public
    FDirection: TVector; // @offset $0C
    FUp: TVector; // @offset $1C
    FRandomPitch: Boolean; // @offset $2C
    FPitch: Single; // @offset $30
    FPitchStep: Single; // @offset $34
    FRandomTurn: Boolean; // @offset $38
    FTurn: Single; // @offset $3C
    FTurnStep: Single; // @offset $40
    FRandomRoll: Boolean; // @offset $44
    FRoll: Single; // @offset $48
    FRollStep: Single; // @offset $4C
    destructor Destroy; override; // @addr $842548
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $84230C @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $842128 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $8424F0 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $842570 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8425EC @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $842668 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $842698 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $84275C @slot $1C
  end;

  TXDispersitionProperty = class(TXBaseProperty) // @size $18
  public
    FRandom: Boolean; // @offset $0C
    FAngle: Single; // @offset $10
    FMaximumAngle: Single; // @offset $14
    destructor Destroy; override; // @addr $842990
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8428BC @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $842820 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $842958 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $8429B8 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8429F4 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $842A34 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $842A68 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $842AB0 @slot $1C
  published
    property RandomDispersition: Boolean read FRandom write FRandom;
    property DefaultDispersition: Single read FAngle write FAngle;
    property MaxDispersition: Single read FMaximumAngle write FMaximumAngle;
  end;

  TXOffsetProperty = class(TXBaseProperty) // @size $24
  public
    FOffset: TAffineVector; // @offset $0C
    FAutoOffset: Boolean; // @offset $18
    FCollideOption: TXOffsetCollideOption; // @offset $19
    FAutoExt: Boolean; // @offset $1A
    FAutoPlateauTerrain: Boolean; // @offset $1B
    FAutoPlateauTerrainRadius: Single; // @offset $1C
    FAutoNormalizeTerrain: Boolean; // @offset $20
    FAutoDirectToCenter: Boolean; // @offset $21
    destructor Destroy; override; // @addr $842EDC
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $842CA0 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $842AF8 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $842E70 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $842F04 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $842F6C @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $842FD8 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $843004 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $843098 @slot $1C
  end;

  TXChildProperty = class(TXBaseProperty) // @size $38
  public
    FBaseName: AnsiString; // @offset $0C
    FRaceName: AnsiString; // @offset $10
    FDefaultMeshName: AnsiString; // @offset $14
    FRandomMeshName: Boolean; // @offset $18
    FMesh: TStrings; // @offset $1C
    FDefaultMaterialName: AnsiString; // @offset $20
    FRandomMaterialName: Boolean; // @offset $24
    FMaterials: TStrings; // @offset $28
    FOption: TXChildOption; // @offset $2C
    FStartStateName: AnsiString; // @offset $30
    FUseable: Boolean; // @offset $34
    procedure SetMeshes(Value: TStrings); // @unbound
    procedure SetMaterials(Value: TStrings); // @unbound
    destructor Destroy; override; // @addr $843618
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $84332C @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $84312C @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $8435C4 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $843654 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8436E4 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $84377C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $8437A8 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $843910 @slot $1C
  published
    property BaseName: AnsiString read FBaseName write FBaseName;
    property RaceName: AnsiString read FRaceName write FRaceName;
    property DefaultMeshName: AnsiString read FDefaultMeshName write FDefaultMeshName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName;
    property Meshes: TStrings read FMesh write SetMeshes;
    property DefaultMaterialName: AnsiString read FDefaultMaterialName write FDefaultMaterialName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property Materials: TStrings read FMaterials write SetMaterials;
    property Option: TXChildOption read FOption write FOption;
    property StartStateName: AnsiString read FStartStateName write FStartStateName;
    property Useable: Boolean read FUseable write FUseable;
  end;

  TXMeshChildrenProperty = class(TXBaseProperty) // @size $10
  public
    FChildren: TPersistentObjectList; // @offset $0C
    procedure Delete(Index: Integer); // @unbound
    destructor Destroy; override; // @addr $843C4C
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $843B34 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $843A80 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $843C00 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $843C84 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $843CB8 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $843CF0 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $843D24 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $843D8C @slot $1C
    function Add: TXChildProperty; // @addr $843DE0
    function Get(Index: Integer): TXChildProperty; // @addr $843E04
    function Count: Integer; // @addr $843E5C
    procedure SetChildren(Items: TPersistentObjectList); // @addr $843BAC
    procedure Clear; // @addr $843E28
  published
    property Children: TPersistentObjectList read FChildren write SetChildren;
  end;

  TXAutoChildrenProperty = class(TXBaseProperty) // @size $14
  public
    FMeshList: TPersistentObjectList; // @offset $0C
    FCustom: Boolean; // @offset $10
    procedure Delete(Index: Integer); // @unbound
    destructor Destroy; override; // @addr $844028
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $843F38 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $843E64 @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $843FE0 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $844060 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $84409C @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $8440DC @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $844110 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $844188 @slot $1C
    function Add: TXMeshChildrenProperty; // @addr $844234
    function Get(Index: Integer): TXMeshChildrenProperty; // @addr $844258
    function Count: Integer; // @addr $8442B0
    procedure SetMeshList(Items: TPersistentObjectList); // @addr $8441E0
    procedure Clear; // @addr $84427C
  published
    property MeshList: TPersistentObjectList read FMeshList;
    property Custom: Boolean read FCustom write FCustom;
  end;

  TXSelectionProperty = class(TXBaseProperty) // @size $30
  public
    procedure SetSelectionColor(Value: TOSWColor); // @addr $8446E0
  public
    FSelectionOption: TXSelectionOption; // @offset $0C
    FSelectionSize: Single; // @offset $10
    FSelectionOffsetY: Single; // @offset $14
    FSelectionAutoScale: Boolean; // @offset $18
    FSelectionTerrainCollide: Boolean; // @offset $19
    FSelectionWidth: Single; // @offset $1C
    FSelectionColor: TOSWColor; // @offset $20
    FMaterialName: AnsiString; // @offset $24
    FMaterialLibraryName: AnsiString; // @offset $28
    FMaterial: TOSWMaterial; // @offset $2C
    destructor Destroy; override; // @addr $844744
    constructor Create(Owner: TXProperties); override; // @addr $8446EC @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $844780 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $8447FC @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $84487C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $8448AC @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $844994 @slot $1C
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8442B8
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8444B0
  published
    property SelectionOption: TXSelectionOption read FSelectionOption write FSelectionOption;
    property SelectionSize: Single read FSelectionSize write FSelectionSize;
    property SelectionOffsetY: Single read FSelectionOffsetY write FSelectionOffsetY;
    property SelectionAutoScale: Boolean read FSelectionAutoScale write FSelectionAutoScale;
    property SelectionTerrainCollide: Boolean read FSelectionTerrainCollide write FSelectionTerrainCollide;
    property SelectionWidth: Single read FSelectionWidth write FSelectionWidth;
    property SelectionColor: TOSWColor read FSelectionColor write SetSelectionColor;
    property MaterialName: AnsiString read FMaterialName write FMaterialName;
    property MaterialLibraryName: AnsiString read FMaterialLibraryName write FMaterialLibraryName;
    property Material: TOSWMaterial read FMaterial write FMaterial;
  end;

  TXDecalProperty = class(TXBaseProperty) // @size $1C
  public
    procedure SetDecalLibraryNames(Value: TStrings); // @addr $844C7C
  public
    FRandomDecal: Boolean; // @offset $0C
    FDefaultDecalName: AnsiString; // @offset $10
    FAutoDestroyDecal: Boolean; // @offset $14
    FDecalLibraryNames: TStrings; // @offset $18
    destructor Destroy; override; // @addr $844CD8
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $844BB0 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $844AEC @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $844C8C @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $844D08 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $844D58 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $844DA8 @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $844DD4 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $844E9C @slot $1C
  published
    property RandomDecal: Boolean read FRandomDecal write FRandomDecal;
    property DefaultDecalName: AnsiString read FDefaultDecalName write FDefaultDecalName;
    property AutoDestroyDecal: Boolean read FAutoDestroyDecal write FAutoDestroyDecal;
    property DecalLibraryNames: TStrings read FDecalLibraryNames write SetDecalLibraryNames;
  end;

  TXCmdsProperty = class(TXBaseProperty) // @size $10
  public
    FCmds: TXCmds; // @offset $0C
    procedure SetCmds(Value: TXCmds); // @unbound
    destructor Destroy; override; // @addr $845A70
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @addr $8454A8 @slot $00
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @addr $844F5C @slot $04
    constructor Create(Owner: TXProperties); override; // @addr $845A24 @slot $08
    procedure Assign(Source: TXBaseProperty); override; // @addr $845AA0 @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @addr $845AD4 @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @addr $845B0C @slot $14
    procedure SaveToBinStream(Stream: TStream); override; // @addr $845B38 @slot $18
    procedure LoadFromBinStream(Stream: TStream); override; // @addr $845B58 @slot $1C
  published
    property Cmds: TXCmds read FCmds write FCmds;
  end;

  TXMiniMapProperty = class(TXBaseProperty) // @size $24
  public
    FMiniMapColor: TOSWColor; // @offset $0C
    FMiniMapSize: Integer; // @offset $10
    FMiniMapWidth: Integer; // @offset $14
    FMiniMapIconLibrary: TXMaterialLibraryInterface; // @offset $18
    FMiniMapIconLibraryName: AnsiString; // @offset $1C
    FMiniMapOption: TXMiniMapOption; // @offset $20
    constructor Create(Owner: TXProperties); override; // @unbound @slot $08
    destructor Destroy; override; // @unbound
    procedure SetMiniMapColor(Value: TOSWColor); // @unbound
    procedure Assign(Source: TXBaseProperty); override; // @unbound @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @unbound @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @unbound @slot $14
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @unbound @slot $04
    procedure SaveToBinStream(Stream: TStream); override; // @unbound @slot $18
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @unbound @slot $00
    procedure LoadFromBinStream(Stream: TStream); override; // @unbound @slot $1C
  published
    property MiniMapOption: TXMiniMapOption read FMiniMapOption write FMiniMapOption;
    property MiniMapColor: TOSWColor read FMiniMapColor write SetMiniMapColor;
    property MiniMapSize: Integer read FMiniMapSize write FMiniMapSize;
    property MiniMapWidth: Integer read FMiniMapWidth write FMiniMapWidth;
    property MiniMapIconLibrary: TXMaterialLibraryInterface read FMiniMapIconLibrary write FMiniMapIconLibrary;
    property MiniMapIconLibraryName: AnsiString read FMiniMapIconLibraryName write FMiniMapIconLibraryName;
  end;

  TXInterfaceIconProperty = class(TXBaseProperty) // @size $18
  public
    FInterfaceIconLibraryName: AnsiString; // @offset $0C
    FInterfaceIconLibrary: TXMaterialLibraryInterface; // @offset $10
    FInterfaceIconHint: AnsiString; // @offset $14
    constructor Create(Owner: TXProperties); override; // @unbound @slot $08
    destructor Destroy; override; // @unbound
    procedure Assign(Source: TXBaseProperty); override; // @unbound @slot $0C
    function AssignDynamic(Source: TXBaseProperty): Boolean; override; // @unbound @slot $10
    {$IFDEF LINUX}class {$ENDIF}function GetClassName: AnsiString; override; // @unbound @slot $14
    function SaveToStruct(Data: TOSWParserStruct): Boolean; override; // @unbound @slot $04
    procedure SaveToBinStream(Stream: TStream); override; // @unbound @slot $18
    function LoadFromStruct(Data: TOSWParserStruct): Boolean; override; // @unbound @slot $00
    procedure LoadFromBinStream(Stream: TStream); override; // @unbound @slot $1C
  published
    property InterfaceIconLibraryName: AnsiString read FInterfaceIconLibraryName write FInterfaceIconLibraryName;
    property InterfaceIconLibrary: TXMaterialLibraryInterface read FInterfaceIconLibrary write FInterfaceIconLibrary;
    property InterfaceIconHint: AnsiString read FInterfaceIconHint write FInterfaceIconHint;
  end;

  TXPropertyClass = class of TXBaseProperty;

  TXProperties = class(TObject) // @size $64
  public
    FPrototype: TXProperties; // @offset $04
    FMain: TXMainProperty; // @offset $08
    FDebug: TXDebugProperty; // @offset $0C
    FDesign: TXDesignProperty; // @offset $10
    FString: TXStringProperty; // @offset $14
    FCollisionMask: TXCollisionMaskProperty; // @offset $18
    FCollisionMesh: TXCollisionMeshProperty; // @offset $1C
    FActor: TXActorProperty; // @offset $20
    FMaterial: TXMaterialProperty; // @offset $24
    FStateMachine: TXStateMachineProperty; // @offset $28
    FMove: TXMoveProperty; // @offset $2C
    FRotate: TXRotateProperty; // @offset $30
    FSound: TXSoundProperty; // @offset $34
    FPFX: TXPFXProperty; // @offset $38
    FFrameAnimation: TXFrameAnimationProperty; // @offset $3C
    FScale: TXScaleProperty; // @offset $40
    FDirectionUp: TXDirectionUpProperty; // @offset $44
    FDispersition: TXDispersitionProperty; // @offset $48
    FOffset: TXOffsetProperty; // @offset $4C
    FAutoChildren: TXAutoChildrenProperty; // @offset $50
    FSelection: TXSelectionProperty; // @offset $54
    FDecal: TXDecalProperty; // @offset $58
    FCmds: TXCmdsProperty; // @offset $5C
    FStateMachineLibrary: TXStateMachineLibrary; // @offset $60
    procedure SaveToFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinStream(Stream: TStream); // @unbound
    procedure LoadFromBinStream(Stream: TStream); // @unbound
    procedure SaveToStream(Stream: TStream); // @unbound
    procedure SetMainProperty(Value: TXMainProperty); // @addr $845B78
    procedure SetDebugProperty(Value: TXDebugProperty); // @addr $845B98
    procedure SetDesignProperty(Value: TXDesignProperty); // @addr $845BB8
    procedure SetStringProperty(Value: TXStringProperty); // @addr $845BD8
    procedure SetCollisionMaskProperty(Value: TXCollisionMaskProperty); // @addr $845BF8
    procedure SetCollisionMeshProperty(Value: TXCollisionMeshProperty); // @addr $845C18
    procedure SetActorProperty(Value: TXActorProperty); // @addr $845C38
    procedure SetMaterialProperty(Value: TXMaterialProperty); // @addr $845C58
    procedure SetStateMachineProperty(Value: TXStateMachineProperty); // @addr $845C78
    procedure SetMoveProperty(Value: TXMoveProperty); // @addr $845C98
    procedure SetRotateProperty(Value: TXRotateProperty); // @addr $845CB8
    procedure SetSoundProperty(Value: TXSoundProperty); // @addr $845CD8
    procedure SetPFXProperty(Value: TXPFXProperty); // @addr $845CF8
    procedure SetFrameAnimationProperty(Value: TXFrameAnimationProperty); // @addr $845D18
    procedure SetScaleProperty(Value: TXScaleProperty); // @addr $845D38
    procedure SetDirectionUpProperty(Value: TXDirectionUpProperty); // @addr $845D58
    procedure SetDispersitionProperty(Value: TXDispersitionProperty); // @addr $845D78
    procedure SetOffsetProperty(Value: TXOffsetProperty); // @addr $845D98
    procedure SetAutoChildrenProperty(Value: TXAutoChildrenProperty); // @addr $845DB8
    procedure SetSelectionProperty(Value: TXSelectionProperty); // @addr $845DD8
    procedure SetDecalProperty(Value: TXDecalProperty); // @addr $845DF8
    procedure SetCmdsProperty(Value: TXCmdsProperty); // @addr $845E18
    procedure SetOwner(Value: TXProperties); // @addr $845E38
    function GetStateMachineLibrary: TXStateMachineLibrary; // @addr $8460AC
    procedure SetStateMachineLibrary(Value: TXStateMachineLibrary); // @addr $8460BC
    function AssignBaseProperty(Kind: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty; // @addr $8460C8
    function CreateBaseProperty(Kind: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty; // @addr $84610C
    procedure DestroyBaseProperty(Value: TXBaseProperty); // @addr $84614C
  private
    function LoadBasePropertyFromBinStream(Stream: TStream; Kind: TXPropertyClass;
      Current, Prototype: TXBaseProperty): TXBaseProperty; // @unbound
    procedure SaveBasePropertyToBinStream(Stream: TStream; Value: TXBaseProperty); // @unbound
  public
    procedure DestroyBaseProperties; // @addr $846160
    constructor Create(Prototype: TXProperties); // @addr $846244
    destructor Destroy; override; // @addr $846280
    procedure Assign(Source: TXProperties); // @addr $8462AC
    procedure LoadFromFile(const FileName: AnsiString); // @addr $8462BC
    procedure LoadFromStream(Stream: TStream); // @addr $84631C
    function GetPropertyEnabled(Value: TXBaseProperty): Boolean; // @addr $846754
    function GetPropertyStatic(Value: TXBaseProperty): Boolean; // @addr $846764
  published
    property Owner: TXProperties read FPrototype write SetOwner;
    property MainProperty: TXMainProperty read FMain write SetMainProperty;
    property DebugProperty: TXDebugProperty read FDebug write SetDebugProperty;
    property DesignProperty: TXDesignProperty read FDesign write SetDesignProperty;
    property StringProperty: TXStringProperty read FString write SetStringProperty;
    property CollisionMaskProperty: TXCollisionMaskProperty read FCollisionMask write SetCollisionMaskProperty;
    property CollisionMeshProperty: TXCollisionMeshProperty read FCollisionMesh write SetCollisionMeshProperty;
    property ActorProperty: TXActorProperty read FActor write SetActorProperty;
    property MaterialProperty: TXMaterialProperty read FMaterial write SetMaterialProperty;
    property StateMachineProperty: TXStateMachineProperty read FStateMachine write SetStateMachineProperty;
    property MoveProperty: TXMoveProperty read FMove write SetMoveProperty;
    property RotateProperty: TXRotateProperty read FRotate write SetRotateProperty;
    property SoundProperty: TXSoundProperty read FSound write SetSoundProperty;
    property PFXProperty: TXPFXProperty read FPFX write SetPFXProperty;
    property FrameAnimationProperty: TXFrameAnimationProperty read FFrameAnimation write SetFrameAnimationProperty;
    property ScaleProperty: TXScaleProperty read FScale write SetScaleProperty;
    property DirectionUpProperty: TXDirectionUpProperty read FDirectionUp write SetDirectionUpProperty;
    property DispersitionProperty: TXDispersitionProperty read FDispersition write SetDispersitionProperty;
    property OffsetProperty: TXOffsetProperty read FOffset write SetOffsetProperty;
    property AutoChildrenProperty: TXAutoChildrenProperty read FAutoChildren write SetAutoChildrenProperty;
    property SelectionProperty: TXSelectionProperty read FSelection write SetSelectionProperty;
    property DecalProperty: TXDecalProperty read FDecal write SetDecalProperty;
    property CmdsProperty: TXCmdsProperty read FCmds write SetCmdsProperty;
    property StateMachineLibrary: TXStateMachineLibrary read GetStateMachineLibrary write SetStateMachineLibrary;
  end;


const
  cTXMiniMapOption: array[TXMiniMapOption] of AnsiString = ('mmvoNone', 'mmvoObject', 'mmvoPoint', 'mmvoBox',
    'mmvoCircle', 'mmvoFillBox', 'mmvoFillCircle', 'mmvoMiniMapIcon'); // @addr $8FA7C4

var
  _NullProperties: TXProperties = nil; // @addr $8FA7E4 @indirect $8FC210


implementation

uses XMisc, SysUtils, XDMScript, dsBase, XGameObject, OSWApplicationFileIO{$IFDEF CPUX86_64}, XScriptHandleTable{$ENDIF};

{ @routine $839408 TXBaseProperty_Create }
constructor TXBaseProperty.Create(Owner: TXProperties);
begin
  FOwner := Owner;
end;
{ @end $839408 }

{ @routine $83942C TXBaseProperty_Destroy }
destructor TXBaseProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $83942C }

{ @routine $839454 TXBaseProperty_Assign }
procedure TXBaseProperty.Assign(Source: TXBaseProperty);
begin
  if Source <> nil then
  begin
    FEnabled := Source.FEnabled;
    FStatic := Source.FStatic;
  end;
end;
{ @end $839454 }

{ @routine $839468 TXBaseProperty_AssignDynamic }
function TXBaseProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXBaseProperty) then
    Result := True
  else
    Result := False;
end;
{ @end $839468 }

{ @routine $83947C TXBaseProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXBaseProperty.GetClassName: AnsiString;
begin
  Result := '';
end;
{ @end $83947C }

procedure TXBaseProperty.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $839488 TXBaseProperty_SaveToBinStream }
procedure TXBaseProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Write(FEnabled, SizeOf(FEnabled));
    Stream.Write(FStatic, SizeOf(FStatic));
  end;
end;
{ @end $839488 }

procedure TXBaseProperty.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $8394B8 TXBaseProperty_LoadFromBinStream }
procedure TXBaseProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    Stream.Read(FEnabled, SizeOf(FEnabled));
    Stream.Read(FStatic, SizeOf(FStatic));
  end;
end;
{ @end $8394B8 }

procedure TXBaseProperty.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TXBaseProperty.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  SaveToStruct(Parser.AddSection(nil, '', '', ''));
  Parser.SaveToStream(Stream);
  Parser.Destroy;
end;

procedure TXBaseProperty.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXBaseProperty.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
begin
  Parser := TOSWParserEx.Create;
  Parser.LoadFromStream(Stream);
  if Parser.GetCount > 0 then LoadFromStruct(Parser.GetSection(0));
  Parser.Destroy;
end;

{ @routine $8394E8 TXBaseProperty_SaveToStruct }
function TXBaseProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Name: AnsiString;
begin
  Result := False;
  if Data <> nil then
  begin
    Data.DoAsBoolean(FEnabled, 'Enabled');
    Data.DoAsBoolean(FStatic, 'Static');
    Name := GetClassName;
    Data.DoAsString(Name, 'ClassName');
    Result := True;
  end;
end;
{ @end $8394E8 }

{ @routine $83959C TXBaseProperty_LoadFromStruct }
function TXBaseProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Value: Boolean;
begin
  Result := False;
  if Data <> nil then
  begin
    if Data.DoAsBoolean(Value, 'Enabled') then FEnabled := Value;
    if Data.DoAsBoolean(Value, 'Static') then FStatic := Value;
    Result := True;
  end;
end;
{ @end $83959C }

{ @routine $839600 TXMainProperty_SaveToStruct }
function TXMainProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FCustomName, 'CustomName');
  Data.DoAsString(FRaceName, 'RaceName');
  Data.DoAsString(FBaseName, 'BaseName');
  Data.DoAsString(FPlayerName, 'PlayerName');
  Data.DoAsInteger(FPlayerID, 'PlayerID');
  Data.DoAsInteger(FPriority, 'Priority');
  Data.DoAsBoolean(FPlayableObject, 'PlayableObject');
  Data.DoAsBoolean(FStaticObject, 'StaticObject');
  Data.DoAsBoolean(FTargetObject, 'TargetObject');
  Result := True;
end;
{ @end $839600 }

{ @routine $83976C TXMainProperty_LoadFromStruct }
function TXMainProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Number: Integer;
  Flag: Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    if Data.DoAsString(Text, 'CustomName') then FCustomName := Text;
    if Data.DoAsString(Text, 'RaceName') then FRaceName := Text;
    if Data.DoAsString(Text, 'BaseName') then FBaseName := Text;
    if Data.DoAsString(Text, 'PlayerName') then FPlayerName := Text;
    if Data.DoAsInteger(Number, 'PlayerID') then FPlayerID := Number;
    if Data.DoAsInteger(Number, 'Priority') then FPriority := Number;
    if Data.DoAsBoolean(Flag, 'PlayableObject') then FPlayableObject := Flag;
    if Data.DoAsBoolean(Flag, 'StaticObject') then FStaticObject := Flag;
    if Data.DoAsBoolean(Flag, 'TargetObject') then FTargetObject := Flag;
    Result := True;
  end;
end;
{ @end $83976C }

{ @routine $83997C TXMainProperty_Assign }
procedure TXMainProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMainProperty) then
    with TXMainProperty(Source) do
  begin
    Self.FCustomName := FCustomName;
    Self.FRaceName := FRaceName;
    Self.FBaseName := FBaseName;
    Self.FPlayerID := FPlayerID;
    Self.FPlayerName := FPlayerName;
    Self.FPriority := FPriority;
    Self.FPlayableObject := FPlayableObject;
    Self.FStaticObject := FStaticObject;
    Self.FTargetObject := FTargetObject;
  end;
end;
{ @end $83997C }

{ @routine $8399F4 TXMainProperty_AssignDynamic }
function TXMainProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXMainProperty) then
    with TXMainProperty(Source) do
  begin
    Self.FBaseName := FBaseName;
    Self.FPriority := FPriority;
    Self.FPlayableObject := FPlayableObject;
    Self.FTargetObject := FTargetObject;
    Self.FCustomName := FCustomName;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8399F4 }

{ @routine $839A4C TXMainProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXMainProperty.GetClassName: AnsiString;
begin
  Result := 'MainProperty';
end;
{ @end $839A4C }

{ @routine $839A78 TXMainProperty_SaveToBinStream }
procedure TXMainProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FCustomName);
    SaveStrStream(Stream, FRaceName);
    SaveStrStream(Stream, FBaseName);
    Stream.Write(FPlayerID, SizeOf(FPlayerID));
    SaveStrStream(Stream, FPlayerName);
    Stream.Write(FPriority, SizeOf(FPriority));
    Stream.Write(FPlayableObject, SizeOf(FPlayableObject));
    Stream.Write(FStaticObject, SizeOf(FStaticObject));
    Stream.Write(FTargetObject, SizeOf(FTargetObject));
  end;
end;
{ @end $839A78 }

{ @routine $839B04 TXMainProperty_LoadFromBinStream }
procedure TXMainProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FCustomName := LoadStrStream(Stream);
    FRaceName := LoadStrStream(Stream);
    FBaseName := LoadStrStream(Stream);
    Stream.Read(FPlayerID, SizeOf(FPlayerID));
    FPlayerName := LoadStrStream(Stream);
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(FPlayableObject, SizeOf(FPlayableObject));
    Stream.Read(FStaticObject, SizeOf(FStaticObject));
    Stream.Read(FTargetObject, SizeOf(FTargetObject));
  end;
end;
{ @end $839B04 }

{ @routine $839BFC TXDebugProperty_SaveToStruct }
function TXDebugProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsBoolean(FDebugShowAxes, 'DebugShowAxes');
  Data.DoAsBoolean(FDebugShowBoundingBox, 'DebugShowBoundingBox');
  Result := True;
end;
{ @end $839BFC }

{ @routine $839C70 TXDebugProperty_LoadFromStruct }
function TXDebugProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  ValueBoolean: Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    if Data.DoAsBoolean(ValueBoolean, 'DebugShowAxes') then FDebugShowAxes := ValueBoolean;
    if Data.DoAsBoolean(ValueBoolean, 'DebugShowBoundingBox') then FDebugShowBoundingBox := ValueBoolean;
    Result := True;
  end;
end;
{ @end $839C70 }

{ @routine $839CF8 TXDebugProperty_Assign }
procedure TXDebugProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXDebugProperty) then
    with TXDebugProperty(Source) do
  begin
    Self.FDebugShowAxes := FDebugShowAxes;
    Self.FDebugShowBoundingBox := FDebugShowBoundingBox;
  end;
end;
{ @end $839CF8 }

{ @routine $839D30 TXDebugProperty_AssignDynamic }
function TXDebugProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXDebugProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXDebugProperty) then
  begin
    Other := TXDebugProperty(Source);
    FDebugShowAxes := Other.FDebugShowAxes;
    FDebugShowBoundingBox := Other.FDebugShowBoundingBox;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $839D30 }

{ @routine $839D6C TXDebugProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXDebugProperty.GetClassName: AnsiString;
begin
  Result := 'DebugProperty';
end;
{ @end $839D6C }

{ @routine $839D98 TXDebugProperty_SaveToBinStream }
procedure TXDebugProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDebugShowAxes, SizeOf(FDebugShowAxes));
    Stream.Write(FDebugShowBoundingBox, SizeOf(FDebugShowBoundingBox));
  end;
end;
{ @end $839D98 }

{ @routine $839DD0 TXDebugProperty_LoadFromBinStream }
procedure TXDebugProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDebugShowAxes, SizeOf(FDebugShowAxes));
    Stream.Read(FDebugShowBoundingBox, SizeOf(FDebugShowBoundingBox));
  end;
end;
{ @end $839DD0 }

{ @routine $839E08 TXDesignProperty_SaveToStruct }
function TXDesignProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsBoolean(FVisibleAtDesignTime, 'VisibleAtDesignTime');
  Data.DoAsInteger(FDesignPriority, 'DesignPriority');
  Result := True;
end;
{ @end $839E08 }

{ @routine $839E78 TXDesignProperty_LoadFromStruct }
function TXDesignProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  ValueBoolean: Boolean;
  ValueInteger: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    if Data.DoAsBoolean(ValueBoolean, 'VisibleAtDesignTime') then FVisibleAtDesignTime := ValueBoolean;
    if Data.DoAsInteger(ValueInteger, 'DesignPriority') then FDesignPriority := ValueInteger;
    Result := True;
  end;
end;
{ @end $839E78 }

{ @routine $839F04 TXDesignProperty_Assign }
procedure TXDesignProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXDesignProperty) then
    with TXDesignProperty(Source) do
  begin
    Self.FVisibleAtDesignTime := FVisibleAtDesignTime;
    Self.FDesignPriority := FDesignPriority;
  end;
end;
{ @end $839F04 }

{ @routine $839F3C TXDesignProperty_AssignDynamic }
function TXDesignProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXDesignProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXDesignProperty) then
  begin
    Other := TXDesignProperty(Source);
    FVisibleAtDesignTime := Other.FVisibleAtDesignTime;
    FDesignPriority := Other.FDesignPriority;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $839F3C }

{ @routine $839F78 TXDesignProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXDesignProperty.GetClassName: AnsiString;
begin
  Result := 'DesignProperty';
end;
{ @end $839F78 }

{ @routine $839FA4 TXDesignProperty_SaveToBinStream }
procedure TXDesignProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FVisibleAtDesignTime, SizeOf(FVisibleAtDesignTime));
    Stream.Write(FDesignPriority, SizeOf(FDesignPriority));
  end;
end;
{ @end $839FA4 }

{ @routine $839FDC TXDesignProperty_LoadFromBinStream }
procedure TXDesignProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FVisibleAtDesignTime, SizeOf(FVisibleAtDesignTime));
    Stream.Read(FDesignPriority, SizeOf(FDesignPriority));
  end;
end;
{ @end $839FDC }

{ @routine $83A014 TXStringProperty_SaveToStruct }
function TXStringProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Description: TStringList;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FCategorieName, 'CategorieName');
  Data.WriteAsInteger('StringTag', FStringTag);
  Description := TStringList.Create;
  Description.Text := FDescription;
  Data.DoAsStrings(Description, 'Description', False);
  Description.Destroy;
  Data.DoAsStrings(FClassification, 'Classification', False);
  Result := False;
end;
{ @end $83A014 }

{ @routine $83A0EC TXStringProperty_LoadFromStruct }
function TXStringProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  List: TStringList;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FDescription := '';
    FClassification.Clear;
    Data.DoAsStrings(FClassification, 'Classification', False);
    if Data.DoAsString(Text, 'CategorieName') then FCategorieName := Text;
    FStringTag := Data.ReadAsInteger('StringTag', 0);
    List := TStringList.Create;
    Data.DoAsStrings(List, 'Description', False);
    FDescription := List.Text;
    List.Free;
    Result := True;
  end;
end;
{ @end $83A0EC }

{ @routine $83A234 TXStringProperty_SetClassification }
procedure TXStringProperty.SetClassification(Value: TStringList);
begin
  FClassification.Assign(Value);
end;
{ @end $83A234 }

{ @routine $83A244 TXStringProperty_Create }
constructor TXStringProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FClassification := TStringList.Create;
  FClassification.CaseSensitive := False;
end;
{ @end $83A244 }

{ @routine $83A29C TXStringProperty_Destroy }
destructor TXStringProperty.Destroy;
begin
  FClassification.Destroy;
  inherited Destroy;
end;
{ @end $83A29C }

{ @routine $83A2CC TXStringProperty_Assign }
procedure TXStringProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXStringProperty) then
    with TXStringProperty(Source) do
  begin
    Self.FCategorieName := FCategorieName;
    Self.FDescription := FDescription;
    Self.FClassification.Assign(FClassification);
  end;
end;
{ @end $83A2CC }

{ @routine $83A318 TXStringProperty_AssignDynamic }
function TXStringProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXStringProperty) then
    with TXStringProperty(Source) do
  begin
    Self.FCategorieName := FCategorieName;
    Self.FDescription := FDescription;
    Self.FClassification.Assign(FClassification);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $83A318 }

{ @routine $83A368 TXStringProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXStringProperty.GetClassName: AnsiString;
begin
  Result := 'StringProperty';
end;
{ @end $83A368 }

{ @routine $83A394 TXStringProperty_SaveToBinStream }
procedure TXStringProperty.SaveToBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FCategorieName);
    SaveStrStream(Stream, FDescription);
    Stream.Write(FStringTag, SizeOf(FStringTag));
    Count := FClassification.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to FClassification.Count - 1 do
    begin
      Text := FClassification[I];
      SaveStrStream(Stream, Text);
    end;
  end;
end;
{ @end $83A394 }

{ @routine $83A45C TXStringProperty_LoadFromBinStream }
procedure TXStringProperty.LoadFromBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FCategorieName := LoadStrStream(Stream);
    FDescription := LoadStrStream(Stream);
    Stream.Read(FStringTag, SizeOf(FStringTag));
    FClassification.Clear;
    Stream.Read(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FClassification.Add(Text);
    end;
  end;
end;
{ @end $83A45C }

{ @routine $83A524 TXCollisionMaskProperty_SaveToStruct }
function TXCollisionMaskProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  X, Y: Integer;
  Text: AnsiString;
  Flag: Boolean;
  Child: TOSWParserStruct;
  Transform: TXCollisionTransformMaskOption;
  Layer: TXCollisionLayerOption;
  Option: TXCollisionOption;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.DoAsInteger(FPriority, 'Priority');
    Data.DoAsInteger(FRotate, 'Rotate');
    Data.DoAsSingle(FScaleFactor, 'ScaleFactor');
    Data.DoAsBoolean(FReflect, 'Reflect');
    SetLength(Text, FMask.Width);
    Child := Data.AddChild('Mask');
    for Y := 0 to FMask.Height - 1 do
    begin
      Text := '';
      for X := 0 to FMask.Width - 1 do
        if FMask.GetItem(Y, X) then
          Text := Text + '1'
        else
          Text := Text + '0';
      Child.DoAsString(Text, IntToStr(Y));
    end;
    Text := '';
    Child := Data.AddChild('TransformMaskOptions');
    for Transform := Low(TXCollisionTransformMaskOption) to High(TXCollisionTransformMaskOption) do
    begin
      Flag := Transform in FTransformMaskOptions;
      Child.DoAsBoolean(Flag, cTXCollisionTransformMaskOption[Transform]);
    end;
    Text := '';
    Child := Data.AddChild('TransformChildrenMaskOptions');
    for Transform := Low(TXCollisionTransformMaskOption) to High(TXCollisionTransformMaskOption) do
    begin
      Flag := Transform in FTransformChildrenMaskOptions;
      Child.DoAsBoolean(Flag, cTXCollisionTransformMaskOption[Transform]);
    end;
    Child := Data.AddChild('LayerOptions');
    for Layer := Low(TXCollisionLayerOption) to High(TXCollisionLayerOption) do
    begin
      Flag := Layer in FLayerOptions;
      Child.DoAsBoolean(Flag, cTXCollisionLayerOption[Layer]);
    end;
    Child := Data.AddChild('Options');
    for Option := Low(TXCollisionOption) to High(TXCollisionOption) do
    begin
      Flag := Option in FOptions;
      Child.DoAsBoolean(Flag, cTXCollisionOption[Option]);
    end;
    Child := Data.AddChild('ChildrenOptions');
    for Option := Low(TXCollisionOption) to High(TXCollisionOption) do
    begin
      Flag := Option in FChildrenOptions;
      Child.DoAsBoolean(Flag, cTXCollisionOption[Option]);
    end;
    Text := cTXCollisionTestTypeOption[FTestTypeOption];
    Data.DoAsString(Text, 'TestTypeOption');
    Text := cTXCollisionTestPriorityOption[FTestPriorityOption];
    Data.DoAsString(Text, 'TestPriorityOption');
    Text := cTXCollisionTestUnitOption[FTestClassificationUnitOption];
    Data.DoAsString(Text, 'TestClassificationUnitOption');
    Data.DoAsStrings(FTestClassificationUnitList, 'TestClassificationUnitList', False);
    Text := cTXCollisionTestUnitOption[FTestBaseNameUnitOption];
    Data.DoAsString(Text, 'TestBaseNameUnitOption');
    Data.DoAsStrings(FTestBaseNameUnitList, 'TestBaseNameUnitList', False);
    Result := True;
  end;
end;
{ @end $83A524 }

{ @routine $83AA54 TXCollisionMaskProperty_LoadFromStruct }
function TXCollisionMaskProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  X, Y, Mode: Integer;
  Flag: Boolean;
  Text: AnsiString;
  Child: TOSWParserStruct;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FTestClassificationUnitList.Clear;
    FTestBaseNameUnitList.Clear;
    FTransformMaskOptions := [];
    FTransformChildrenMaskOptions := [];
    FLayerOptions := [];
    FOptions := [];
    FChildrenOptions := [];
    FMask.Clear;
    FMask.SetSize(0, 0);
    Data.DoAsInteger(FPriority, 'Priority');
    Data.DoAsInteger(FNullPriority, 'NullPriority');
    Data.DoAsInteger(FRotate, 'Rotate');
    Data.DoAsSingle(FScaleFactor, 'ScaleFactor');
    Child := Data.GetChild('Mask');
    if Assigned(Child) and (Child.GetCount > 0) then
    begin
      FMask.SetWidth(Length(Child.GetChildByIndex(0).Value));
      FMask.SetHeight(Child.GetCount);
      for Y := 0 to FMask.Height - 1 do
      begin
        Text := Child.GetChildByIndex(Y).Value;
        for X := 0 to FMask.Width - 1 do
          if Text[X + 1] = '1' then
            FMask.SetItem(Y, X, True)
          else
            FMask.SetItem(Y, X, False);
      end;
    end;
    Data.DoAsBoolean(Flag, 'Reflect');
    SetReflect(Flag);
    Text := '';
    Child := Data.GetChild('TransformMaskOptions');
    if Assigned(Child) then
      for Y := 0 to Child.GetCount - 1 do
        if IsInSetFromStruct(cTXCollisionTransformMaskOption, Child.GetChildByIndex(Y), Mode) then
          FTransformMaskOptions := FTransformMaskOptions + [TXCollisionTransformMaskOption(Mode)];
    Text := '';
    Child := Data.GetChild('TransformChildrenMaskOptions');
    if Assigned(Child) then
      for Y := 0 to Child.GetCount - 1 do
        if IsInSetFromStruct(cTXCollisionTransformMaskOption, Child.GetChildByIndex(Y), Mode) then
          FTransformChildrenMaskOptions := FTransformChildrenMaskOptions + [TXCollisionTransformMaskOption(Mode)];
    Text := '';
    Child := Data.GetChild('LayerOptions');
    if Assigned(Child) then
      for Y := 0 to Child.GetCount - 1 do
        if IsInSetFromStruct(cTXCollisionLayerOption, Child.GetChildByIndex(Y), Mode) then
          FLayerOptions := FLayerOptions + [TXCollisionLayerOption(Mode)];
    Text := '';
    Child := Data.GetChild('Options');
    if Assigned(Child) then
      for Y := 0 to Child.GetCount - 1 do
        if IsInSetFromStruct(cTXCollisionOption, Child.GetChildByIndex(Y), Mode) then
          FOptions := FOptions + [TXCollisionOption(Mode)];
    Text := '';
    Child := Data.GetChild('ChildrenOptions');
    if Assigned(Child) then
      for Y := 0 to Child.GetCount - 1 do
        if IsInSetFromStruct(cTXCollisionOption, Child.GetChildByIndex(Y), Mode) then
          FChildrenOptions := FChildrenOptions + [TXCollisionOption(Mode)];
    if Data.DoAsString(Text, 'TestTypeOption') then
      FTestTypeOption := TXCollisionTestTypeOption(GetEnumByName(cTXCollisionTestTypeOption, Text, Ord(FTestTypeOption)));
    if Data.DoAsString(Text, 'TestPriorityOption') then
      FTestPriorityOption := TXCollisionTestPriorityOption(GetEnumByName(cTXCollisionTestPriorityOption, Text, Ord(FTestPriorityOption)));
    if Data.DoAsString(Text, 'TestClassificationUnitOption') then
      FTestClassificationUnitOption := TXCollisionTestUnitOption(GetEnumByName(cTXCollisionTestUnitOption, Text, Ord(FTestClassificationUnitOption)));
    Data.DoAsStrings(FTestClassificationUnitList, 'TestClassificationUnitList', False);
    if Data.DoAsString(Text, 'TestBaseNameUnitOption') then
      FTestBaseNameUnitOption := TXCollisionTestUnitOption(GetEnumByName(cTXCollisionTestUnitOption, Text, Ord(FTestBaseNameUnitOption)));
    Data.DoAsStrings(FTestBaseNameUnitList, 'TestBaseNameUnitList', False);
    Result := True;
  end;
end;
{ @end $83AA54 }

{ @routine $83B0E4 TXCollisionMaskProperty_SetMask }
procedure TXCollisionMaskProperty.SetMask(Value: TXCollisionMask);
begin
  FMask.Assign(Value);
end;
{ @end $83B0E4 }

{ @routine $83B0F0 TXCollisionMaskProperty_GetTestClassificationUnitList }
function TXCollisionMaskProperty.GetTestClassificationUnitList: TStrings;
begin
  Result := FTestClassificationUnitList;
end;
{ @end $83B0F0 }

{ @routine $83B0F4 TXCollisionMaskProperty_SetTestClassificationUnitList }
procedure TXCollisionMaskProperty.SetTestClassificationUnitList(Value: TStrings);
begin
  FTestClassificationUnitList.Assign(Value);
end;
{ @end $83B0F4 }

{ @routine $83B104 TXCollisionMaskProperty_GetTestBaseNameUnitList }
function TXCollisionMaskProperty.GetTestBaseNameUnitList: TStrings;
begin
  Result := FTestBaseNameUnitList;
end;
{ @end $83B104 }

{ @routine $83B108 TXCollisionMaskProperty_SetTestBaseNameUnitList }
procedure TXCollisionMaskProperty.SetTestBaseNameUnitList(Value: TStrings);
begin
  FTestBaseNameUnitList.Assign(Value);
end;
{ @end $83B108 }

{ @routine $83B118 TXCollisionMaskProperty_SetReflect }
procedure TXCollisionMaskProperty.SetReflect(Value: Boolean);
begin
  FReflect := Value;
  FMask.Mirrored := Value;
end;
{ @end $83B118 }

{ @routine $83B124 TXCollisionMaskProperty_Create }
constructor TXCollisionMaskProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FMask := TXCollisionMask.Create(0, 0);
  FTestClassificationUnitList := TStringList.Create;
  FTestBaseNameUnitList := TStringList.Create;
  SetReflect(True);
end;
{ @end $83B124 }

{ @routine $83B194 TXCollisionMaskProperty_Destroy }
destructor TXCollisionMaskProperty.Destroy;
begin
  FMask.Destroy;
  FTestClassificationUnitList.Destroy;
  FTestBaseNameUnitList.Destroy;
  inherited Destroy;
end;
{ @end $83B194 }

{ @routine $83B1D8 TXCollisionMaskProperty_Assign }
procedure TXCollisionMaskProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXCollisionMaskProperty) then
    with TXCollisionMaskProperty(Source) do
    begin
      Self.FPriority := FPriority;
      Self.FNullPriority := FNullPriority;
      Self.FRotate := FRotate;
      Self.FScaleFactor := FScaleFactor;
      Self.FReflect := FReflect;
      Self.FMask.Assign(FMask);
      Self.FTransformMaskOptions := FTransformMaskOptions;
      Self.FTransformChildrenMaskOptions := FTransformChildrenMaskOptions;
      Self.FLayerOptions := FLayerOptions;
      Self.FOptions := FOptions;
      Self.FChildrenOptions := FChildrenOptions;
      Self.FTestTypeOption := FTestTypeOption;
      Self.FTestPriorityOption := FTestPriorityOption;
      Self.FTestClassificationUnitOption := FTestClassificationUnitOption;
      Self.FTestClassificationUnitList.Assign(FTestClassificationUnitList);
      Self.FTestBaseNameUnitOption := FTestBaseNameUnitOption;
      Self.FTestBaseNameUnitList.Assign(FTestBaseNameUnitList);
    end;
end;
{ @end $83B1D8 }

{ @routine $83B27C TXCollisionMaskProperty_AssignDynamic }
function TXCollisionMaskProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXCollisionMaskProperty) then
    with TXCollisionMaskProperty(Source) do
    begin
      Self.FPriority := FPriority;
      Self.FNullPriority := FNullPriority;
      Self.FRotate := FRotate;
      Self.FScaleFactor := FScaleFactor;
      Self.FReflect := FReflect;
      Self.FMask.Assign(FMask);
      Self.FTransformMaskOptions := FTransformMaskOptions;
      Self.FTransformChildrenMaskOptions := FTransformChildrenMaskOptions;
      Self.FLayerOptions := FLayerOptions;
      Self.FOptions := FOptions;
      Self.FChildrenOptions := FChildrenOptions;
      Self.FTestTypeOption := FTestTypeOption;
      Self.FTestPriorityOption := FTestPriorityOption;
      Self.FTestClassificationUnitOption := FTestClassificationUnitOption;
      Self.FTestClassificationUnitList.Assign(FTestClassificationUnitList);
      Self.FTestBaseNameUnitOption := FTestBaseNameUnitOption;
      Self.FTestBaseNameUnitList.Assign(FTestBaseNameUnitList);
      Result := True;
    end
  else
    Result := False;
end;
{ @end $83B27C }

{ @routine $83B328 TXCollisionMaskProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXCollisionMaskProperty.GetClassName: AnsiString;
begin
  Result := 'CollisionMaskProperty';
end;
{ @end $83B328 }

{ @routine $83B35C TXCollisionMaskProperty_SaveToBinStream }
procedure TXCollisionMaskProperty.SaveToBinStream(Stream: TStream);
var
  Count, Index: Integer;
  Text: AnsiString;
  Flag: Boolean;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FPriority, SizeOf(FPriority));
    Stream.Write(FNullPriority, SizeOf(FNullPriority));
    Stream.Write(FRotate, SizeOf(FRotate));
    Stream.Write(FScaleFactor, SizeOf(FScaleFactor));
    Stream.Write(FReflect, SizeOf(FReflect));
    FMask.SaveToBinStream(Stream);
    Flag := False;
    if tmoScale in FTransformMaskOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if tmoRotate in FTransformMaskOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if tmoScale in FTransformChildrenMaskOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if tmoRotate in FTransformChildrenMaskOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if cloTerrain in FLayerOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if cloWater in FLayerOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if cloSky in FLayerOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if coTest in FOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if coWrite in FOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if coTest in FChildrenOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Flag := False;
    if coWrite in FChildrenOptions then Flag := True;
    Stream.Write(Flag, SizeOf(Flag));
    Stream.Write(FTestTypeOption, SizeOf(FTestTypeOption));
    Stream.Write(FTestPriorityOption, SizeOf(FTestPriorityOption));
    Stream.Write(FTestClassificationUnitOption, SizeOf(FTestClassificationUnitOption));
    Count := FTestClassificationUnitList.Count;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
    begin
      Text := FTestClassificationUnitList[Index];
      SaveStrStream(Stream, Text);
    end;
    Stream.Write(FTestBaseNameUnitOption, SizeOf(FTestBaseNameUnitOption));
    Count := FTestBaseNameUnitList.Count;
    Stream.Write(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
    begin
      Text := FTestBaseNameUnitList[Index];
      SaveStrStream(Stream, Text);
    end;
  end;
end;
{ @end $83B35C }

{ @routine $83B61C TXCollisionMaskProperty_LoadFromBinStream }
procedure TXCollisionMaskProperty.LoadFromBinStream(Stream: TStream);
var
  Count, Index: Integer;
  Text: AnsiString;
  Flag: Boolean;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(FNullPriority, SizeOf(FNullPriority));
    Stream.Read(FRotate, SizeOf(FRotate));
    Stream.Read(FScaleFactor, SizeOf(FScaleFactor));
    Stream.Read(FReflect, SizeOf(FReflect));
    FMask.LoadFromBinStream(Stream);
    FTransformMaskOptions := [];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FTransformMaskOptions := FTransformMaskOptions + [tmoScale];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FTransformMaskOptions := FTransformMaskOptions + [tmoRotate];
    FTransformChildrenMaskOptions := [];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FTransformChildrenMaskOptions := FTransformChildrenMaskOptions + [tmoScale];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FTransformChildrenMaskOptions := FTransformChildrenMaskOptions + [tmoRotate];
    FLayerOptions := [];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FLayerOptions := FLayerOptions + [cloTerrain];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FLayerOptions := FLayerOptions + [cloWater];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FLayerOptions := FLayerOptions + [cloSky];
    FOptions := [];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FOptions := FOptions + [coTest];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FOptions := FOptions + [coWrite];
    FChildrenOptions := [];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FChildrenOptions := FChildrenOptions + [coTest];
    Stream.Read(Flag, SizeOf(Flag));
    if Flag then FChildrenOptions := FChildrenOptions + [coWrite];
    Stream.Read(FTestTypeOption, SizeOf(FTestTypeOption));
    Stream.Read(FTestPriorityOption, SizeOf(FTestPriorityOption));
    Stream.Read(FTestClassificationUnitOption, SizeOf(FTestClassificationUnitOption));
    FTestClassificationUnitList.Clear;
    Stream.Read(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FTestClassificationUnitList.Add(Text);
    end;
    Stream.Read(FTestBaseNameUnitOption, SizeOf(FTestBaseNameUnitOption));
    FTestBaseNameUnitList.Clear;
    Stream.Read(Count, SizeOf(Count));
    for Index := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FTestBaseNameUnitList.Add(Text);
    end;
  end;
end;
{ @end $83B61C }

{ @routine $83B90C TXCollisionMeshProperty_SetCollidedStateName }
procedure TXCollisionMeshProperty.SetCollidedStateName(Value: AnsiString);
begin
  if not SameText(Value, FOnEnter) then
  begin
    FEnterState := nil;
    FOnEnter := Value;
  end;
end;
{ @end $83B90C }

{ @routine $83B970 TXCollisionMeshProperty_SetUncollidedStateName }
procedure TXCollisionMeshProperty.SetUncollidedStateName(Value: AnsiString);
begin
  if not SameText(Value, FOnExit) then
  begin
    FExitState := nil;
    FOnExit := Value;
  end;
end;
{ @end $83B970 }

{ @routine $83B9D4 TXCollisionMeshProperty_SaveToStruct }
function TXCollisionMeshProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.WriteAsBoolean('Detection', FDetection);
    Data.WriteAsBoolean('RayCastIntersect', FRayCastIntersect);
    Data.WriteAsInteger('Priority', FPriority);
    Data.WriteAsString('BoundingMode', CollisionBoundingModeToString(FBoundingMode));
    Data.WriteAsString('BoundingData', CollisionBoundingDataToString(FBoundingData));
    Data.WriteAsString('BoundingSpace', CollisionBoundingSpaceToString(FBoundingSpace));
    Data.WriteAsAffineVector('CustomBoundingAABBMin', FCustomBounds.Min, 3);
    Data.WriteAsAffineVector('CustomBoundingAABBMax', FCustomBounds.Max, 3);
    Data.WriteAsSingle('CustomBoundingSphere', FCustomBoundingSphere);
    Data.WriteAsString('CollidedStateName', FOnEnter);
    Data.WriteAsString('UncollidedStateName', FOnExit);
    Data.WriteAsBoolean('UseCustAABBinSP', FUseCustAABBinSP);
    Data.WriteAsBoolean('UseCameraCollision', FUseCameraCollision);
    Data.WriteAsBoolean('UseNoSPCull', FUseNoSPCull);
    Data.WriteAsBoolean('UseCustTransformed', FUseCustTransformed);
    Data.WriteAsSingle('UncollideDelta', FUncollideDelta);
    Data.WriteAsBoolean('RayCastUsingTLF', FRayCastUsingTLF);
    Data.WriteAsString('RayCastNotifyState', FRayCastNotifyState);
    Data.WriteAsBoolean('CIEnabled', FCIEnabled);
    Data.WriteAsBoolean('CIMovable', FCIMovable);
    Data.WriteAsSingle('CIMass', FCIMass);
    Data.WriteAsSingle('CIIntersectRadius', FCIIntersectRadius);
    Data.WriteAsSingle('CIMaxDistKoef', FCIMaxDistKoef);
    Data.WriteAsSingle('CIDeltaStep', FCIDeltaStep);
    Data.WriteAsSingle('CIRotationSpeed', FCIRotationSpeed);
    Data.WriteAsSingle('CIStuckAngle', FCIStuckAngle);
    Data.WriteAsSingle('CIEpsilonAngle', FCIEpsilonAngle);
    Data.WriteAsSingle('CIEpsilonShift', FCIEpsilonShift);
    Data.WriteAsSingle('CIEpsilonMove', FCIEpsilonMove);
    Data.WriteAsSingle('CIDistExtPointEpsilon', FCIDistExtPointEpsilon);
    Data.WriteAsSingle('CIAvoidPointMaxAngle', FCIAvoidPointMaxAngle);
    Data.WriteAsInteger('CIMaxCollideCounter', FCIMaxCollideCounter);
    Data.WriteAsInteger('CIMaxProcessObject', FCIMaxProcessObject);
    Data.WriteAsBoolean('BVTestEnabled', FBVTestEnabled);
    Data.WriteAsSingle('BVTestShpereRadius', FBVTestShpereRadius);
    Data.WriteAsBoolean('BVRayCastIntersect', FBVRayCastIntersect);
    Data.WriteAsBoolean('BVUseTrackNode', FAffectGroup);
    Data.WriteAsString('CollidedExecRQFr', cTXCollidedExecRQ[FCollidedExecRQFr]);
    Data.WriteAsSingle('CollidedExecRQFOVFr', FCollidedExecRQFOVFr);
    Data.WriteAsBoolean('CollidedExecMMNoneFr', FCollidedExecMMNoneFr);
    Data.WriteAsString('CollidedExecRQEn', cTXCollidedExecRQ[FCollidedExecRQEn]);
    Data.WriteAsSingle('CollidedExecRQFOVEn', FCollidedExecRQFOVEn);
    Data.WriteAsBoolean('CollidedExecMMNoneEn', FCollidedExecMMNoneEn);
    Data.WriteAsString('CollidedExecRQNl', cTXCollidedExecRQ[FCollidedExecRQNl]);
    Data.WriteAsSingle('CollidedExecRQFOVNl', FCollidedExecRQFOVNl);
    Data.WriteAsBoolean('CollidedExecMMNoneNl', FCollidedExecMMNoneNl);
    Data.WriteAsString('UnCollidedExecRQFr', cTXCollidedExecRQ[FUnCollidedExecRQFr]);
    Data.WriteAsSingle('UnCollidedExecRQFOVFr', FUnCollidedExecRQFOVFr);
    Data.WriteAsBoolean('UnCollidedExecRQTestAllFrontFr', FUnCollidedExecRQTestAllFrontFr);
    Data.WriteAsBoolean('UnCollidedExecMMNoneFr', FUnCollidedExecMMNoneFr);
    Data.WriteAsString('UnCollidedExecRQEn', cTXCollidedExecRQ[FUnCollidedExecRQEn]);
    Data.WriteAsSingle('UnCollidedExecRQFOVEn', FUnCollidedExecRQFOVEn);
    Data.WriteAsBoolean('UnCollidedExecMMNoneEn', FUnCollidedExecMMNoneEn);
    Data.WriteAsString('UnCollidedExecRQNl', cTXCollidedExecRQ[FUnCollidedExecRQNl]);
    Data.WriteAsSingle('UnCollidedExecRQFOVNl', FUnCollidedExecRQFOVNl);
    Data.WriteAsBoolean('UnCollidedExecMMNoneNl', FUnCollidedExecMMNoneNl);
    Data.WriteAsBoolean('ExecStateAsFunc', FExecStateAsFunc);
    Result := True;
  end;
end;
{ @end $83B9D4 }

{ @routine $83C444 TXCollisionMeshProperty_LoadFromStruct }
function TXCollisionMeshProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FDetection := Data.ReadAsBoolean('Detection', False);
    FRayCastIntersect := Data.ReadAsBoolean('RayCastIntersect', False);
    FPriority := Data.ReadAsInteger('Priority', 0);
    FBoundingMode := StringToCollisionBoundingMode(Data.ReadAsString('BoundingMode', ''));
    FBoundingData := StringToCollisionBoundingData(Data.ReadAsString('BoundingData', ''));
    FBoundingSpace := StringToCollisionBoundingSpace(Data.ReadAsString('BoundingSpace', ''));
    FCustomBounds.Min := Data.ReadAsAffineVector('CustomBoundingAABBMin', AffineVectorMake(-0.5, -0.5, -0.5), 3);
    FCustomBounds.Max := Data.ReadAsAffineVector('CustomBoundingAABBMax', AffineVectorMake(0.5, 0.5, 0.5), 3);
    FCustomBoundingSphere := Data.ReadAsSingle('CustomBoundingSphere', 0.5);
    SetCollidedStateName(Data.ReadAsString('CollidedStateName', ''));
    SetUncollidedStateName(Data.ReadAsString('UncollidedStateName', ''));
    FUseCustAABBinSP := Data.ReadAsBoolean('UseCustAABBinSP', False);
    FUseCameraCollision := Data.ReadAsBoolean('UseCameraCollision', False);
    FUseNoSPCull := Data.ReadAsBoolean('UseNoSPCull', False);
    FUseCustTransformed := Data.ReadAsBoolean('UseCustTransformed', False);
    FUncollideDelta := Data.ReadAsSingle('UncollideDelta', 0.05);
    FRayCastUsingTLF := Data.ReadAsBoolean('RayCastUsingTLF', False);
    FRayCastNotifyState := Data.ReadAsString('RayCastNotifyState', '');
    FCIEnabled := Data.ReadAsBoolean('CIEnabled', False);
    FCIMovable := Data.ReadAsBoolean('CIMovable', True);
    FCIMass := Data.ReadAsSingle('CIMass', 1);
    FCIIntersectRadius := Data.ReadAsSingle('CIIntersectRadius', 0.08);
    FCIMaxDistKoef := Data.ReadAsSingle('CIMaxDistKoef', 1.5);
    FCIDeltaStep := Data.ReadAsSingle('CIDeltaStep', 0.01);
    FCIRotationSpeed := Data.ReadAsSingle('CIRotationSpeed', 5);
    FCIStuckAngle := Data.ReadAsSingle('CIStuckAngle', 0.5);
    FCIEpsilonAngle := Data.ReadAsSingle('CIEpsilonAngle', 4);
    FCIEpsilonShift := Data.ReadAsSingle('CIEpsilonShift', 0.01);
    FCIEpsilonMove := Data.ReadAsSingle('CIEpsilonMove', 0.02);
    FCIDistExtPointEpsilon := Data.ReadAsSingle('CIDistExtPointEpsilon', 0.003);
    FCIAvoidPointMaxAngle := Data.ReadAsSingle('CIAvoidPointMaxAngle', 45);
    FCIMaxCollideCounter := Data.ReadAsInteger('CIMaxCollideCounter', 4);
    FCIMaxProcessObject := Data.ReadAsInteger('CIMaxProcessObject', 4);
    FBVTestEnabled := Data.ReadAsBoolean('BVTestEnabled', False);
    FBVTestShpereRadius := Data.ReadAsSingle('BVTestShpereRadius', 0);
    FBVRayCastIntersect := Data.ReadAsBoolean('BVRayCastIntersect', False);
    FAffectGroup := Data.ReadAsBoolean('BVUseTrackNode', False);
    FCollidedExecRQFr := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('CollidedExecRQFr', ''), Ord(FCollidedExecRQFr)));
    FCollidedExecRQFOVFr := Data.ReadAsSingle('CollidedExecRQFOVFr', FCollidedExecRQFOVFr);
    FCollidedExecMMNoneFr := Data.ReadAsBoolean('CollidedExecMMNoneFr', FCollidedExecMMNoneFr);
    FCollidedExecRQEn := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('CollidedExecRQEn', ''), Ord(FCollidedExecRQEn)));
    FCollidedExecRQFOVEn := Data.ReadAsSingle('CollidedExecRQFOVEn', FCollidedExecRQFOVEn);
    FCollidedExecMMNoneEn := Data.ReadAsBoolean('CollidedExecMMNoneEn', FCollidedExecMMNoneEn);
    FCollidedExecRQNl := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('CollidedExecRQNl', ''), Ord(FCollidedExecRQNl)));
    FCollidedExecRQFOVNl := Data.ReadAsSingle('CollidedExecRQFOVNl', FCollidedExecRQFOVNl);
    FCollidedExecMMNoneNl := Data.ReadAsBoolean('CollidedExecMMNoneNl', FCollidedExecMMNoneNl);
    FUnCollidedExecRQFr := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('UnCollidedExecRQFr', ''), Ord(FUnCollidedExecRQFr)));
    FUnCollidedExecRQFOVFr := Data.ReadAsSingle('UnCollidedExecRQFOVFr', FUnCollidedExecRQFOVFr);
    FUnCollidedExecRQTestAllFrontFr := Data.ReadAsBoolean('UnCollidedExecRQTestAllFrontFr', FUnCollidedExecRQTestAllFrontFr);
    FUnCollidedExecMMNoneFr := Data.ReadAsBoolean('UnCollidedExecMMNoneFr', FUnCollidedExecMMNoneFr);
    FUnCollidedExecRQEn := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('UnCollidedExecRQEn', ''), Ord(FUnCollidedExecRQEn)));
    FUnCollidedExecRQFOVEn := Data.ReadAsSingle('UnCollidedExecRQFOVEn', FUnCollidedExecRQFOVEn);
    FUnCollidedExecMMNoneEn := Data.ReadAsBoolean('UnCollidedExecMMNoneEn', FUnCollidedExecMMNoneEn);
    FUnCollidedExecRQNl := TXCollidedExecRQ(GetEnumByName(cTXCollidedExecRQ, Data.ReadAsString('UnCollidedExecRQNl', ''), Ord(FUnCollidedExecRQNl)));
    FUnCollidedExecRQFOVNl := Data.ReadAsSingle('UnCollidedExecRQFOVNl', FUnCollidedExecRQFOVNl);
    FUnCollidedExecMMNoneNl := Data.ReadAsBoolean('UnCollidedExecMMNoneNl', FUnCollidedExecMMNoneNl);
    FExecStateAsFunc := Data.ReadAsBoolean('ExecStateAsFunc', FExecStateAsFunc);
    Result := True;
  end;
end;
{ @end $83C444 }

{ @routine $83D0A4 TXCollisionMeshProperty_Create }
constructor TXCollisionMeshProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FDetection := False;
  FRayCastIntersect := False;
  FPriority := 0;
  FOnEnter := '';
  FOnExit := '';
  FBoundingMode := cbmAABB;
  FBoundingData := cbdGeometry;
  FBoundingSpace := cbsProj;
  FCustomBounds.Min[0] := -0.5;
  FCustomBounds.Min[1] := -0.5;
  FCustomBounds.Min[2] := -0.5;
  FCustomBounds.Max[0] := 0.5;
  FCustomBounds.Max[1] := 0.5;
  FCustomBounds.Max[2] := 0.5;
  FCustomBoundingSphere := 0.5;
  FUseCustAABBinSP := False;
  FUseCameraCollision := False;
  FUseNoSPCull := False;
  FUseCustTransformed := False;
  FUncollideDelta := 0.05;
  FRayCastUsingTLF := False;
  FRayCastNotifyState := '';
  FCIEnabled := False;
  FCIMovable := True;
  FCIMass := 1;
  FCIIntersectRadius := 0.08;
  FCIMaxDistKoef := 1.5;
  FCIDeltaStep := 0.01;
  FCIRotationSpeed := 5;
  FCIStuckAngle := 0.5;
  FCIEpsilonAngle := 4;
  FCIEpsilonShift := 0.01;
  FCIEpsilonMove := 0.02;
  FCIDistExtPointEpsilon := 0.003;
  FCIAvoidPointMaxAngle := 45;
  FCIMaxCollideCounter := 4;
  FCIMaxProcessObject := 4;
  FCollidedExecRQFr := cerqFull;
  FCollidedExecRQFOVFr := 35;
  FCollidedExecMMNoneFr := True;
  FCollidedExecRQEn := cerqFull;
  FCollidedExecRQFOVEn := 35;
  FCollidedExecMMNoneEn := False;
  FCollidedExecRQNl := cerqNone;
  FCollidedExecRQFOVNl := 35;
  FCollidedExecMMNoneNl := False;
  FUnCollidedExecRQFr := cerqFull;
  FUnCollidedExecRQFOVFr := 35;
  FUnCollidedExecMMNoneFr := True;
  FUnCollidedExecRQTestAllFrontFr := True;
  FUnCollidedExecRQEn := cerqFull;
  FUnCollidedExecRQFOVEn := 35;
  FUnCollidedExecMMNoneEn := False;
  FUnCollidedExecRQNl := cerqNone;
  FUnCollidedExecRQFOVNl := 35;
  FUnCollidedExecMMNoneNl := False;
  FEnterState := nil;
  FExitState := nil;
  FExecStateAsFunc := False;
end;
{ @end $83D0A4 }

{ @routine $83D26C TXCollisionMeshProperty_Assign }
procedure TXCollisionMeshProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXCollisionMeshProperty) then
    with TXCollisionMeshProperty(Source) do
  begin
    Self.FDetection := FDetection;
    Self.FRayCastIntersect := FRayCastIntersect;
    Self.FPriority := FPriority;
    Self.SetCollidedStateName(FOnEnter);
    Self.SetUncollidedStateName(FOnExit);
    Self.FBoundingMode := FBoundingMode;
    Self.FBoundingData := FBoundingData;
    Self.FBoundingSpace := FBoundingSpace;
    Self.FCustomBounds := FCustomBounds;
    Self.FCustomBoundingSphere := FCustomBoundingSphere;
    Self.FUseCustAABBinSP := FUseCustAABBinSP;
    Self.FUseCameraCollision := FUseCameraCollision;
    Self.FUseNoSPCull := FUseNoSPCull;
    Self.FUseCustTransformed := FUseCustTransformed;
    Self.FUncollideDelta := FUncollideDelta;
    Self.FRayCastUsingTLF := FRayCastUsingTLF;
    Self.FRayCastNotifyState := FRayCastNotifyState;
    Self.FCIEnabled := FCIEnabled;
    Self.FCIMovable := FCIMovable;
    Self.FCIMass := FCIMass;
    Self.FCIIntersectRadius := FCIIntersectRadius;
    Self.FCIMaxDistKoef := FCIMaxDistKoef;
    Self.FCIDeltaStep := FCIDeltaStep;
    Self.FCIRotationSpeed := FCIRotationSpeed;
    Self.FCIStuckAngle := FCIStuckAngle;
    Self.FCIEpsilonAngle := FCIEpsilonAngle;
    Self.FCIEpsilonShift := FCIEpsilonShift;
    Self.FCIEpsilonMove := FCIEpsilonMove;
    Self.FCIDistExtPointEpsilon := FCIDistExtPointEpsilon;
    Self.FCIAvoidPointMaxAngle := FCIAvoidPointMaxAngle;
    Self.FCIMaxCollideCounter := FCIMaxCollideCounter;
    Self.FCIMaxProcessObject := FCIMaxProcessObject;
    Self.FBVTestEnabled := FBVTestEnabled;
    Self.FBVTestShpereRadius := FBVTestShpereRadius;
    Self.FBVRayCastIntersect := FBVRayCastIntersect;
    Self.FAffectGroup := FAffectGroup;
    Self.FCollidedExecRQFr := FCollidedExecRQFr;
    Self.FCollidedExecRQFOVFr := FCollidedExecRQFOVFr;
    Self.FCollidedExecMMNoneFr := FCollidedExecMMNoneFr;
    Self.FCollidedExecRQEn := FCollidedExecRQEn;
    Self.FCollidedExecRQFOVEn := FCollidedExecRQFOVEn;
    Self.FCollidedExecMMNoneEn := FCollidedExecMMNoneEn;
    Self.FCollidedExecRQNl := FCollidedExecRQNl;
    Self.FCollidedExecRQFOVNl := FCollidedExecRQFOVNl;
    Self.FCollidedExecMMNoneNl := FCollidedExecMMNoneNl;
    Self.FUnCollidedExecRQFr := FUnCollidedExecRQFr;
    Self.FUnCollidedExecRQFOVFr := FUnCollidedExecRQFOVFr;
    Self.FUnCollidedExecRQTestAllFrontFr := FUnCollidedExecRQTestAllFrontFr;
    Self.FUnCollidedExecMMNoneFr := FUnCollidedExecMMNoneFr;
    Self.FUnCollidedExecRQEn := FUnCollidedExecRQEn;
    Self.FUnCollidedExecRQFOVEn := FUnCollidedExecRQFOVEn;
    Self.FUnCollidedExecMMNoneEn := FUnCollidedExecMMNoneEn;
    Self.FUnCollidedExecRQNl := FUnCollidedExecRQNl;
    Self.FUnCollidedExecRQFOVNl := FUnCollidedExecRQFOVNl;
    Self.FUnCollidedExecMMNoneNl := FUnCollidedExecMMNoneNl;
    Self.FEnterState := FEnterState;
    Self.FExitState := FExitState;
    Self.FExecStateAsFunc := FExecStateAsFunc;
  end;
end;
{ @end $83D26C }

{ @routine $83D4B8 TXCollisionMeshProperty_AssignDynamic }
function TXCollisionMeshProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXCollisionMeshProperty) then
    with TXCollisionMeshProperty(Source) do
  begin
    Self.FDetection := FDetection;
    Self.FRayCastIntersect := FRayCastIntersect;
    Self.FPriority := FPriority;
    Self.SetCollidedStateName(FOnEnter);
    Self.SetUncollidedStateName(FOnExit);
    Self.FBoundingMode := FBoundingMode;
    Self.FBoundingData := FBoundingData;
    Self.FBoundingSpace := FBoundingSpace;
    Self.FCustomBounds := FCustomBounds;
    Self.FCustomBoundingSphere := FCustomBoundingSphere;
    Self.FUseCustAABBinSP := FUseCustAABBinSP;
    Self.FUseCameraCollision := FUseCameraCollision;
    Self.FUseNoSPCull := FUseNoSPCull;
    Self.FUseCustTransformed := FUseCustTransformed;
    Self.FUncollideDelta := FUncollideDelta;
    Self.FRayCastUsingTLF := FRayCastUsingTLF;
    Self.FRayCastNotifyState := FRayCastNotifyState;
    Self.FCIEnabled := FCIEnabled;
    Self.FCIMovable := FCIMovable;
    Self.FCIMass := FCIMass;
    Self.FCIIntersectRadius := FCIIntersectRadius;
    Self.FCIMaxDistKoef := FCIMaxDistKoef;
    Self.FCIDeltaStep := FCIDeltaStep;
    Self.FCIRotationSpeed := FCIRotationSpeed;
    Self.FCIStuckAngle := FCIStuckAngle;
    Self.FCIEpsilonAngle := FCIEpsilonAngle;
    Self.FCIEpsilonShift := FCIEpsilonShift;
    Self.FCIEpsilonMove := FCIEpsilonMove;
    Self.FCIDistExtPointEpsilon := FCIDistExtPointEpsilon;
    Self.FCIAvoidPointMaxAngle := FCIAvoidPointMaxAngle;
    Self.FCIMaxCollideCounter := FCIMaxCollideCounter;
    Self.FCIMaxProcessObject := FCIMaxProcessObject;
    Self.FBVTestEnabled := FBVTestEnabled;
    Self.FBVTestShpereRadius := FBVTestShpereRadius;
    Self.FBVRayCastIntersect := FBVRayCastIntersect;
    Self.FAffectGroup := FAffectGroup;
    Self.FCollidedExecRQFr := FCollidedExecRQFr;
    Self.FCollidedExecRQFOVFr := FCollidedExecRQFOVFr;
    Self.FCollidedExecMMNoneFr := FCollidedExecMMNoneFr;
    Self.FCollidedExecRQEn := FCollidedExecRQEn;
    Self.FCollidedExecRQFOVEn := FCollidedExecRQFOVEn;
    Self.FCollidedExecMMNoneEn := FCollidedExecMMNoneEn;
    Self.FCollidedExecRQNl := FCollidedExecRQNl;
    Self.FCollidedExecRQFOVNl := FCollidedExecRQFOVNl;
    Self.FCollidedExecMMNoneNl := FCollidedExecMMNoneNl;
    Self.FUnCollidedExecRQFr := FUnCollidedExecRQFr;
    Self.FUnCollidedExecRQFOVFr := FUnCollidedExecRQFOVFr;
    Self.FUnCollidedExecRQTestAllFrontFr := FUnCollidedExecRQTestAllFrontFr;
    Self.FUnCollidedExecMMNoneFr := FUnCollidedExecMMNoneFr;
    Self.FUnCollidedExecRQEn := FUnCollidedExecRQEn;
    Self.FUnCollidedExecRQFOVEn := FUnCollidedExecRQFOVEn;
    Self.FUnCollidedExecMMNoneEn := FUnCollidedExecMMNoneEn;
    Self.FUnCollidedExecRQNl := FUnCollidedExecRQNl;
    Self.FUnCollidedExecRQFOVNl := FUnCollidedExecRQFOVNl;
    Self.FUnCollidedExecMMNoneNl := FUnCollidedExecMMNoneNl;
    Self.FEnterState := FEnterState;
    Self.FExitState := FExitState;
    Self.FExecStateAsFunc := FExecStateAsFunc;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $83D4B8 }

{ @routine $83D708 TXCollisionMeshProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXCollisionMeshProperty.GetClassName: AnsiString;
begin
  Result := 'CollisionMeshProperty';
end;
{ @end $83D708 }

{ @routine $83D73C TXCollisionMeshProperty_SaveToBinStream }
procedure TXCollisionMeshProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDetection, SizeOf(FDetection));
    Stream.Write(FRayCastIntersect, SizeOf(FRayCastIntersect));
    Stream.Write(FPriority, SizeOf(FPriority));
    SaveStrStream(Stream, FOnEnter);
    SaveStrStream(Stream, FOnExit);
    Stream.Write(FBoundingMode, SizeOf(FBoundingMode));
    Stream.Write(FBoundingData, SizeOf(FBoundingData));
    Stream.Write(FBoundingSpace, SizeOf(FBoundingSpace));
    Stream.Write(FCustomBounds, SizeOf(FCustomBounds));
    Stream.Write(FCustomBoundingSphere, SizeOf(FCustomBoundingSphere));
    Stream.Write(FUseCustAABBinSP, SizeOf(FUseCustAABBinSP));
    Stream.Write(FUseCameraCollision, SizeOf(FUseCameraCollision));
    Stream.Write(FUseNoSPCull, SizeOf(FUseNoSPCull));
    Stream.Write(FUseCustTransformed, SizeOf(FUseCustTransformed));
    Stream.Write(FUncollideDelta, SizeOf(FUncollideDelta));
    Stream.Write(FRayCastUsingTLF, SizeOf(FRayCastUsingTLF));
    SaveStrStream(Stream, FRayCastNotifyState);
    Stream.Write(FCIEnabled, SizeOf(FCIEnabled));
    Stream.Write(FCIMovable, SizeOf(FCIMovable));
    Stream.Write(FCIMass, SizeOf(FCIMass));
    Stream.Write(FCIIntersectRadius, SizeOf(FCIIntersectRadius));
    Stream.Write(FCIMaxDistKoef, SizeOf(FCIMaxDistKoef));
    Stream.Write(FCIDeltaStep, SizeOf(FCIDeltaStep));
    Stream.Write(FCIRotationSpeed, SizeOf(FCIRotationSpeed));
    Stream.Write(FCIStuckAngle, SizeOf(FCIStuckAngle));
    Stream.Write(FCIEpsilonAngle, SizeOf(FCIEpsilonAngle));
    Stream.Write(FCIEpsilonShift, SizeOf(FCIEpsilonShift));
    Stream.Write(FCIEpsilonMove, SizeOf(FCIEpsilonMove));
    Stream.Write(FCIDistExtPointEpsilon, SizeOf(FCIDistExtPointEpsilon));
    Stream.Write(FCIAvoidPointMaxAngle, SizeOf(FCIAvoidPointMaxAngle));
    Stream.Write(FCIMaxCollideCounter, SizeOf(FCIMaxCollideCounter));
    Stream.Write(FCIMaxProcessObject, SizeOf(FCIMaxProcessObject));
    Stream.Write(FBVTestEnabled, SizeOf(FBVTestEnabled));
    Stream.Write(FBVTestShpereRadius, SizeOf(FBVTestShpereRadius));
    Stream.Write(FBVRayCastIntersect, SizeOf(FBVRayCastIntersect));
    Stream.Write(FAffectGroup, SizeOf(FAffectGroup));
    Stream.Write(FCollidedExecRQFr, SizeOf(FCollidedExecRQFr));
    Stream.Write(FCollidedExecRQFOVFr, SizeOf(FCollidedExecRQFOVFr));
    Stream.Write(FCollidedExecMMNoneFr, SizeOf(FCollidedExecMMNoneFr));
    Stream.Write(FCollidedExecRQEn, SizeOf(FCollidedExecRQEn));
    Stream.Write(FCollidedExecRQFOVEn, SizeOf(FCollidedExecRQFOVEn));
    Stream.Write(FCollidedExecMMNoneEn, SizeOf(FCollidedExecMMNoneEn));
    Stream.Write(FCollidedExecRQNl, SizeOf(FCollidedExecRQNl));
    Stream.Write(FCollidedExecRQFOVNl, SizeOf(FCollidedExecRQFOVNl));
    Stream.Write(FCollidedExecMMNoneNl, SizeOf(FCollidedExecMMNoneNl));
    Stream.Write(FUnCollidedExecRQFr, SizeOf(FUnCollidedExecRQFr));
    Stream.Write(FUnCollidedExecRQFOVFr, SizeOf(FUnCollidedExecRQFOVFr));
    Stream.Write(FUnCollidedExecRQTestAllFrontFr, SizeOf(FUnCollidedExecRQTestAllFrontFr));
    Stream.Write(FUnCollidedExecMMNoneFr, SizeOf(FUnCollidedExecMMNoneFr));
    Stream.Write(FUnCollidedExecRQEn, SizeOf(FUnCollidedExecRQEn));
    Stream.Write(FUnCollidedExecRQFOVEn, SizeOf(FUnCollidedExecRQFOVEn));
    Stream.Write(FUnCollidedExecMMNoneEn, SizeOf(FUnCollidedExecMMNoneEn));
    Stream.Write(FUnCollidedExecRQNl, SizeOf(FUnCollidedExecRQNl));
    Stream.Write(FUnCollidedExecRQFOVNl, SizeOf(FUnCollidedExecRQFOVNl));
    Stream.Write(FUnCollidedExecMMNoneNl, SizeOf(FUnCollidedExecMMNoneNl));
    Stream.Write(FExecStateAsFunc, SizeOf(FExecStateAsFunc));
  end;
end;
{ @end $83D73C }

{ @routine $83DADC TXCollisionMeshProperty_LoadFromBinStream }
procedure TXCollisionMeshProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDetection, SizeOf(FDetection));
    Stream.Read(FRayCastIntersect, SizeOf(FRayCastIntersect));
    Stream.Read(FPriority, SizeOf(FPriority));
    SetCollidedStateName(LoadStrStream(Stream));
    SetUncollidedStateName(LoadStrStream(Stream));
    Stream.Read(FBoundingMode, SizeOf(FBoundingMode));
    Stream.Read(FBoundingData, SizeOf(FBoundingData));
    Stream.Read(FBoundingSpace, SizeOf(FBoundingSpace));
    Stream.Read(FCustomBounds, SizeOf(FCustomBounds));
    Stream.Read(FCustomBoundingSphere, SizeOf(FCustomBoundingSphere));
    Stream.Read(FUseCustAABBinSP, SizeOf(FUseCustAABBinSP));
    Stream.Read(FUseCameraCollision, SizeOf(FUseCameraCollision));
    Stream.Read(FUseNoSPCull, SizeOf(FUseNoSPCull));
    Stream.Read(FUseCustTransformed, SizeOf(FUseCustTransformed));
    Stream.Read(FUncollideDelta, SizeOf(FUncollideDelta));
    Stream.Read(FRayCastUsingTLF, SizeOf(FRayCastUsingTLF));
    FRayCastNotifyState := LoadStrStream(Stream);
    Stream.Read(FCIEnabled, SizeOf(FCIEnabled));
    Stream.Read(FCIMovable, SizeOf(FCIMovable));
    Stream.Read(FCIMass, SizeOf(FCIMass));
    Stream.Read(FCIIntersectRadius, SizeOf(FCIIntersectRadius));
    Stream.Read(FCIMaxDistKoef, SizeOf(FCIMaxDistKoef));
    Stream.Read(FCIDeltaStep, SizeOf(FCIDeltaStep));
    Stream.Read(FCIRotationSpeed, SizeOf(FCIRotationSpeed));
    Stream.Read(FCIStuckAngle, SizeOf(FCIStuckAngle));
    Stream.Read(FCIEpsilonAngle, SizeOf(FCIEpsilonAngle));
    Stream.Read(FCIEpsilonShift, SizeOf(FCIEpsilonShift));
    Stream.Read(FCIEpsilonMove, SizeOf(FCIEpsilonMove));
    Stream.Read(FCIDistExtPointEpsilon, SizeOf(FCIDistExtPointEpsilon));
    Stream.Read(FCIAvoidPointMaxAngle, SizeOf(FCIAvoidPointMaxAngle));
    Stream.Read(FCIMaxCollideCounter, SizeOf(FCIMaxCollideCounter));
    Stream.Read(FCIMaxProcessObject, SizeOf(FCIMaxProcessObject));
    Stream.Read(FBVTestEnabled, SizeOf(FBVTestEnabled));
    Stream.Read(FBVTestShpereRadius, SizeOf(FBVTestShpereRadius));
    Stream.Read(FBVRayCastIntersect, SizeOf(FBVRayCastIntersect));
    Stream.Read(FAffectGroup, SizeOf(FAffectGroup));
    Stream.Read(FCollidedExecRQFr, SizeOf(FCollidedExecRQFr));
    Stream.Read(FCollidedExecRQFOVFr, SizeOf(FCollidedExecRQFOVFr));
    Stream.Read(FCollidedExecMMNoneFr, SizeOf(FCollidedExecMMNoneFr));
    Stream.Read(FCollidedExecRQEn, SizeOf(FCollidedExecRQEn));
    Stream.Read(FCollidedExecRQFOVEn, SizeOf(FCollidedExecRQFOVEn));
    Stream.Read(FCollidedExecMMNoneEn, SizeOf(FCollidedExecMMNoneEn));
    Stream.Read(FCollidedExecRQNl, SizeOf(FCollidedExecRQNl));
    Stream.Read(FCollidedExecRQFOVNl, SizeOf(FCollidedExecRQFOVNl));
    Stream.Read(FCollidedExecMMNoneNl, SizeOf(FCollidedExecMMNoneNl));
    Stream.Read(FUnCollidedExecRQFr, SizeOf(FUnCollidedExecRQFr));
    Stream.Read(FUnCollidedExecRQFOVFr, SizeOf(FUnCollidedExecRQFOVFr));
    Stream.Read(FUnCollidedExecRQTestAllFrontFr, SizeOf(FUnCollidedExecRQTestAllFrontFr));
    Stream.Read(FUnCollidedExecMMNoneFr, SizeOf(FUnCollidedExecMMNoneFr));
    Stream.Read(FUnCollidedExecRQEn, SizeOf(FUnCollidedExecRQEn));
    Stream.Read(FUnCollidedExecRQFOVEn, SizeOf(FUnCollidedExecRQFOVEn));
    Stream.Read(FUnCollidedExecMMNoneEn, SizeOf(FUnCollidedExecMMNoneEn));
    Stream.Read(FUnCollidedExecRQNl, SizeOf(FUnCollidedExecRQNl));
    Stream.Read(FUnCollidedExecRQFOVNl, SizeOf(FUnCollidedExecRQFOVNl));
    Stream.Read(FUnCollidedExecMMNoneNl, SizeOf(FUnCollidedExecMMNoneNl));
    Stream.Read(FExecStateAsFunc, SizeOf(FExecStateAsFunc));
  end;
end;
{ @end $83DADC }

{ @routine $83DED8 TXCollisionMeshProperty_ResetAddress }
procedure TXCollisionMeshProperty.ResetAddress;
begin
  FEnterState := nil;
  FExitState := nil;
end;
{ @end $83DED8 }

{ @routine $83DEEC TXCollisionMeshProperty_DoCollide }
procedure TXCollisionMeshProperty.DoCollide(GameObject: TObject);
begin
  if FExecStateAsFunc then
  begin
    if FEnterState = nil then FEnterState := DMScript.GetFunction(FOnEnter);
    if Assigned(TDSFunction(FEnterState)) then
      {$IFDEF CPUX86_64}
      CallScriptProcArg(PtrInt(TDSFunction(FEnterState).Address), Pointer(PtrInt(ScriptObjToHandle(GameObject))));
      {$ELSE}
      CallScriptProcArg(PtrInt(TDSFunction(FEnterState).Address), GameObject);
      {$ENDIF}
  end
  else TXGameObject(GameObject).ExecuteStateByIndex(TXGameObject(GameObject).GetCollidedStateIndex);
end;
{ @end $83DEEC }

{ @routine $83DF44 TXCollisionMeshProperty_DoUncollide }
procedure TXCollisionMeshProperty.DoUncollide(GameObject: TObject);
begin
  if FExecStateAsFunc then
  begin
    if FExitState = nil then FExitState := DMScript.GetFunction(FOnExit);
    if Assigned(TDSFunction(FExitState)) then
      {$IFDEF CPUX86_64}
      CallScriptProcArg(PtrInt(TDSFunction(FExitState).Address), Pointer(PtrInt(ScriptObjToHandle(GameObject))));
      {$ELSE}
      CallScriptProcArg(PtrInt(TDSFunction(FExitState).Address), GameObject);
      {$ENDIF}
  end
  else TXGameObject(GameObject).ExecuteStateByIndex(TXGameObject(GameObject).GetUncollidedStateIndex);
end;
{ @end $83DF44 }

{ @routine $83DF9C TXActorProperty_SaveToStruct }
function TXActorProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FLODActorName, 'LODActorName');
  Data.DoAsBoolean(FRandomMeshName, 'RandomMeshName');
  Data.DoAsString(FDefaultMeshName, 'DefaultMeshName');
  Data.WriteAsBoolean('UseParentTLFToPosition', FUseParentTLFToPosition);
  Children := Data.AddChild('UseableMeshes');
  for I := 0 to GetCountUseableMeshes - 1 do
    Children.AddChild(IntToStr(I)).SetAsBoolean(GetUseableMesh(I));
  Result := True;
end;
{ @end $83DF9C }

{ @routine $83E0FC TXActorProperty_LoadFromStruct }
function TXActorProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Flag: Boolean;
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    SetCountUseableMeshes(0);
    if Data.DoAsString(Text, 'LODActorName') then FLODActorName := Text;
    if Data.DoAsBoolean(Flag, 'RandomMeshName') then FRandomMeshName := Flag;
    if Data.DoAsString(Text, 'DefaultMeshName') then FDefaultMeshName := Text;
    FUseParentTLFToPosition := Data.ReadAsBoolean('UseParentTLFToPosition', False);
    Children := Data.GetChild('UseableMeshes');
    if Children <> nil then
      for I := 0 to Children.GetCount - 1 do
        SetUseableMesh(I, Children.GetChildByIndex(I).GetAsBoolean);
    Result := True;
  end;
end;
{ @end $83E0FC }

{ @routine $83E290 TXActorProperty_GetUseableMesh }
function TXActorProperty.GetUseableMesh(Index: Integer): Boolean;
begin
  if (Index >= 0) and (Index < GetCountUseableMeshes) then
    Result := FMeshFlags[Index]
  else Result := False;
end;
{ @end $83E290 }

{ @routine $83E2B4 TXActorProperty_SetUseableMesh }
procedure TXActorProperty.SetUseableMesh(Index: Integer; Value: Boolean);
begin
  if Index >= 0 then
  begin
    if Index >= GetCountUseableMeshes then SetCountUseableMeshes(Index + 1);
    FMeshFlags[Index] := Value;
  end;
end;
{ @end $83E2B4 }

procedure TXActorProperty.RemoveUseableMesh(Index: Integer);
var
  I: Integer;
begin
  if (Index >= 0) and (Index < GetCountUseableMeshes) then
  begin
    for I := Index to GetCountUseableMeshes - 2 do
      FMeshFlags[I] := FMeshFlags[I + 1];
    SetCountUseableMeshes(GetCountUseableMeshes - 1);
  end;
end;

{ @routine $83E2E0 TXActorProperty_GetCountUseableMeshes }
function TXActorProperty.GetCountUseableMeshes: Integer;
begin
  Result := Length(FMeshFlags);
end;
{ @end $83E2E0 }

{ @routine $83E2EC TXActorProperty_SetCountUseableMeshes }
procedure TXActorProperty.SetCountUseableMeshes(Value: Integer);
begin
  SetLength(FMeshFlags, Value);
end;
{ @end $83E2EC }

{ @routine $83E30C TXActorProperty_Create }
constructor TXActorProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  SetCountUseableMeshes(0);
end;
{ @end $83E30C }

{ @routine $83E34C TXActorProperty_Destroy }
destructor TXActorProperty.Destroy;
begin
  SetCountUseableMeshes(0);
  inherited Destroy;
end;
{ @end $83E34C }

{ @routine $83E37C TXActorProperty_Assign }
procedure TXActorProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXActorProperty) then
    with TXActorProperty(Source) do
    begin
      Self.FLODActorName := FLODActorName;
      Self.FRandomMeshName := FRandomMeshName;
      Self.FDefaultMeshName := FDefaultMeshName;
      Self.FMeshFlags := nil;
      Self.FMeshFlags := Copy(FMeshFlags, 0, Length(TXActorProperty(Source).FMeshFlags));
    end;
end;
{ @end $83E37C }

{ @routine $83E3F0 TXActorProperty_AssignDynamic }
function TXActorProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXActorProperty) then
    with TXActorProperty(Source) do
    begin
      Self.FLODActorName := FLODActorName;
      Self.FRandomMeshName := FRandomMeshName;
      Self.FDefaultMeshName := FDefaultMeshName;
      Self.FMeshFlags := nil;
      Self.FMeshFlags := Copy(FMeshFlags, 0, Length(TXActorProperty(Source).FMeshFlags));
      Result := True;
    end
  else Result := False;
end;
{ @end $83E3F0 }

{ @routine $83E468 TXActorProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXActorProperty.GetClassName: AnsiString;
begin
  Result := 'ActorProperty';
end;
{ @end $83E468 }

{ @routine $83E494 TXActorProperty_SaveToBinStream }
procedure TXActorProperty.SaveToBinStream(Stream: TStream);
var
  I, Count: Integer;
  Value: Boolean;
  Flags: Byte;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FLODActorName);
    Flags := 0;
    if FRandomMeshName then Flags := Flags or 1;
    if FUseParentTLFToPosition then Flags := Flags or 2;
    Stream.Write(Flags, SizeOf(Flags));
    SaveStrStream(Stream, FDefaultMeshName);
    Count := GetCountUseableMeshes;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Value := FMeshFlags[I];
      Stream.Write(Value, SizeOf(Value));
    end;
  end;
end;
{ @end $83E494 }

{ @routine $83E548 TXActorProperty_LoadFromBinStream }
procedure TXActorProperty.LoadFromBinStream(Stream: TStream);
var
  I, Count: Integer;
  Value: Boolean;
  Flags: Byte;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FLODActorName := LoadStrStream(Stream);
    Stream.Read(Flags, SizeOf(Flags));
    FRandomMeshName := (Flags and 1) <> 0;
    FUseParentTLFToPosition := (Flags and 2) <> 0;
    FDefaultMeshName := LoadStrStream(Stream);
    Stream.Read(Count, SizeOf(Count));
    SetCountUseableMeshes(Count);
    for I := 0 to GetCountUseableMeshes - 1 do
    begin
      Stream.Read(Value, SizeOf(Value));
      SetUseableMesh(I, Value);
    end;
  end;
end;
{ @end $83E548 }

{ @routine $83E648 TXMeshMaterialProperty_Create }
constructor TXMeshMaterialProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FUseableMaterials := TStringList.Create;
  FUseSeasonMaterial := False;
  FUseableSummerMaterials := TStringList.Create;
  FUseableAutumnMaterials := TStringList.Create;
  FUseableWinterMaterials := TStringList.Create;
  FUseableSpringMaterials := TStringList.Create;
end;
{ @end $83E648 }

{ @routine $83E6CC TXMeshMaterialProperty_Destroy }
destructor TXMeshMaterialProperty.Destroy;
begin
  FUseableMaterials.Destroy;
  FUseableSummerMaterials.Destroy;
  FUseableAutumnMaterials.Destroy;
  FUseableWinterMaterials.Destroy;
  FUseableSpringMaterials.Destroy;
  inherited Destroy;
end;
{ @end $83E6CC }

{ @routine $83E724 TXMeshMaterialProperty_GetUseableMaterials }
function TXMeshMaterialProperty.GetUseableMaterials: TStrings;
begin
  Result := FUseableMaterials;
end;
{ @end $83E724 }

{ @routine $83E728 TXMeshMaterialProperty_SetUseableMaterials }
procedure TXMeshMaterialProperty.SetUseableMaterials(Value: TStrings);
begin
  FUseableMaterials.Assign(Value);
end;
{ @end $83E728 }

{ @routine $83E738 TXMeshMaterialProperty_SetUseableSummerMaterials }
procedure TXMeshMaterialProperty.SetUseableSummerMaterials(Value: TStrings);
begin
  FUseableSummerMaterials.Assign(Value);
end;
{ @end $83E738 }

{ @routine $83E748 TXMeshMaterialProperty_SetUseableAutumnMaterials }
procedure TXMeshMaterialProperty.SetUseableAutumnMaterials(Value: TStrings);
begin
  FUseableAutumnMaterials.Assign(Value);
end;
{ @end $83E748 }

{ @routine $83E758 TXMeshMaterialProperty_SetUseableWinterMaterials }
procedure TXMeshMaterialProperty.SetUseableWinterMaterials(Value: TStrings);
begin
  FUseableWinterMaterials.Assign(Value);
end;
{ @end $83E758 }

{ @routine $83E768 TXMeshMaterialProperty_SetUseableSpringMaterials }
procedure TXMeshMaterialProperty.SetUseableSpringMaterials(Value: TStrings);
begin
  FUseableSpringMaterials.Assign(Value);
end;
{ @end $83E768 }

{ @routine $83E778 TXMeshMaterialProperty_SaveToStruct }
function TXMeshMaterialProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FDefaultMaterialName, 'DefaultMaterialName');
  Data.DoAsBoolean(FRandomMaterialName, 'RandomMaterialName');
  Data.DoAsStrings(GetUseableMaterials, 'UseableMaterials', False);
  Data.DoAsBoolean(FUseSeasonMaterial, 'UseSeasonMaterial');
  Data.DoAsStrings(FUseableSummerMaterials, 'UseableSummerMaterials', False);
  Data.DoAsStrings(FUseableAutumnMaterials, 'UseableAutumnMaterials', False);
  Data.DoAsStrings(FUseableWinterMaterials, 'UseableWinterMaterials', False);
  Data.DoAsStrings(FUseableSpringMaterials, 'UseableSpringMaterials', False);
  Result := True;
end;
{ @end $83E778 }

{ @routine $83E914 TXMeshMaterialProperty_LoadFromStruct }
function TXMeshMaterialProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  GetUseableMaterials.Clear;
  FUseableSummerMaterials.Clear;
  FUseableAutumnMaterials.Clear;
  FUseableWinterMaterials.Clear;
  FUseableSpringMaterials.Clear;
  Data.DoAsString(FDefaultMaterialName, 'DefaultMaterialName');
  Data.DoAsBoolean(FRandomMaterialName, 'RandomMaterialName');
  Data.DoAsStrings(GetUseableMaterials, 'UseableMaterials', False);
  Data.DoAsBoolean(FUseSeasonMaterial, 'UseSeasonMaterial');
  Data.DoAsStrings(FUseableSummerMaterials, 'UseableSummerMaterials', False);
  Data.DoAsStrings(FUseableAutumnMaterials, 'UseableAutumnMaterials', False);
  Data.DoAsStrings(FUseableWinterMaterials, 'UseableWinterMaterials', False);
  Data.DoAsStrings(FUseableSpringMaterials, 'UseableSpringMaterials', False);
  Result := True;
end;
{ @end $83E914 }

{ @routine $83EADC TXMeshMaterialProperty_Assign }
procedure TXMeshMaterialProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMeshMaterialProperty) then
    with TXMeshMaterialProperty(Source) do
  begin
    Self.FDefaultMaterialName := FDefaultMaterialName;
    Self.FRandomMaterialName := FRandomMaterialName;
    Self.FUseableMaterials.Assign(FUseableMaterials);
    Self.FUseSeasonMaterial := FUseSeasonMaterial;
    Self.FUseableSummerMaterials.Assign(FUseableSummerMaterials);
    Self.FUseableAutumnMaterials.Assign(FUseableAutumnMaterials);
    Self.FUseableWinterMaterials.Assign(FUseableWinterMaterials);
    Self.FUseableSpringMaterials.Assign(FUseableSpringMaterials);
  end;
end;
{ @end $83EADC }

{ @routine $83EB58 TXMeshMaterialProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXMeshMaterialProperty.GetClassName: AnsiString;
begin
  Result := 'MeshMaterialProperty';
end;
{ @end $83EB58 }

{ @routine $83EB8C TXMeshMaterialProperty_SaveToBinStream }
procedure TXMeshMaterialProperty.SaveToBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FDefaultMaterialName);
    Stream.Write(FRandomMaterialName, SizeOf(FRandomMaterialName));
    Count := FUseableMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := FUseableMaterials[I];
      SaveStrStream(Stream, Text);
    end;
    Stream.Write(FUseSeasonMaterial, SizeOf(FUseSeasonMaterial));
    Count := FUseableSummerMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := FUseableSummerMaterials[I];
      SaveStrStream(Stream, Text);
    end;
    Count := FUseableAutumnMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := FUseableAutumnMaterials[I];
      SaveStrStream(Stream, Text);
    end;
    Count := FUseableWinterMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := FUseableWinterMaterials[I];
      SaveStrStream(Stream, Text);
    end;
    Count := FUseableSpringMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := FUseableSpringMaterials[I];
      SaveStrStream(Stream, Text);
    end;
  end;
end;
{ @end $83EB8C }

{ @routine $83ED84 TXMeshMaterialProperty_LoadFromBinStream }
procedure TXMeshMaterialProperty.LoadFromBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FDefaultMaterialName := LoadStrStream(Stream);
    Stream.Read(FRandomMaterialName, SizeOf(FRandomMaterialName));
    Stream.Read(Count, SizeOf(Count));
    FUseableMaterials.Clear;
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FUseableMaterials.Add(Text);
    end;
    Stream.Read(FUseSeasonMaterial, SizeOf(FUseSeasonMaterial));
    Stream.Read(Count, SizeOf(Count));
    FUseableSummerMaterials.Clear;
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FUseableSummerMaterials.Add(Text);
    end;
    Stream.Read(Count, SizeOf(Count));
    FUseableAutumnMaterials.Clear;
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FUseableAutumnMaterials.Add(Text);
    end;
    Stream.Read(Count, SizeOf(Count));
    FUseableWinterMaterials.Clear;
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FUseableWinterMaterials.Add(Text);
    end;
    Stream.Read(Count, SizeOf(Count));
    FUseableSpringMaterials.Clear;
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FUseableSpringMaterials.Add(Text);
    end;
  end;
end;
{ @end $83ED84 }

{ @routine $83EF3C TXMaterialProperty_SaveToStruct }
function TXMaterialProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Children := Data.AddChild('Mesh');
    for I := 0 to GetMeshMaterialsCount - 1 do
      GetMeshMaterial(I).SaveToStruct(Children.AddChild(IntToStr(I)));
    Result := True;
  end;
end;
{ @end $83EF3C }

{ @routine $83EFEC TXMaterialProperty_LoadFromStruct }
function TXMaterialProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  MeshMaterialsClear;
  Children := Data.GetChild('Mesh');
  if Children <> nil then
    for I := 0 to Children.GetCount - 1 do
      MeshMaterialsAdd.LoadFromStruct(Children.GetChildByIndex(I));
  Result := True;
end;
{ @end $83EFEC }

{ @routine $83F060 TXMaterialProperty_GetMeshMaterial }
function TXMaterialProperty.GetMeshMaterial(Index: Integer): TXMeshMaterialProperty;
begin
  if (Index >= 0) and (Index < GetMeshMaterialsCount) then
    Result := TXMeshMaterialProperty(FMeshes[Index])
  else
    Result := nil;
end;
{ @end $83F060 }

{ @routine $83F088 TXMaterialProperty_GetMeshMaterialsCount }
function TXMaterialProperty.GetMeshMaterialsCount: Integer;
begin
  Result := FMeshes.Count;
end;
{ @end $83F088 }

{ @routine $83F090 TXMaterialProperty_SetMeshMaterialsCount }
procedure TXMaterialProperty.SetMeshMaterialsCount(Value: Integer);
var
  I, First: Integer;
begin
  First := FMeshes.Count;
  for I := First to Value - 1 do MeshMaterialsAdd;
end;
{ @end $83F090 }

{ @routine $83F0B0 TXMaterialProperty_Create }
constructor TXMaterialProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FMeshes := TPersistentObjectList.Create;
end;
{ @end $83F0B0 }

{ @routine $83F0F4 TXMaterialProperty_Destroy }
destructor TXMaterialProperty.Destroy;
begin
  MeshMaterialsClear;
  FMeshes.Destroy;
  inherited Destroy;
end;
{ @end $83F0F4 }

{ @routine $83F12C TXMaterialProperty_Assign }
procedure TXMaterialProperty.Assign(Source: TXBaseProperty);
var
  I: Integer;
  Item: TXMeshMaterialProperty;
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMaterialProperty) then
  begin
    MeshMaterialsClear;
    for I := 0 to TXMaterialProperty(Source).GetMeshMaterialsCount - 1 do
      begin
        Item := MeshMaterialsAdd;
        Item.Assign(TXMaterialProperty(Source).GetMeshMaterial(I));
      end;
  end;
end;
{ @end $83F12C }

{ @routine $83F194 TXMaterialProperty_AssignDynamic }
function TXMaterialProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  I: Integer;
  Item, Original: TXMeshMaterialProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXMaterialProperty) then
  begin
    MeshMaterialsClear;
    for I := 0 to TXMaterialProperty(Source).GetMeshMaterialsCount - 1 do
    begin
      Original := TXMaterialProperty(Source).GetMeshMaterial(I);
      Item := MeshMaterialsAdd;
      Item.FDefaultMaterialName := Original.FDefaultMaterialName;
      Item.FRandomMaterialName := Original.FRandomMaterialName;
      Item.SetUseableMaterials(Original.GetUseableMaterials);
      Item.FUseSeasonMaterial := Original.FUseSeasonMaterial;
      Item.SetUseableSummerMaterials(Original.FUseableSummerMaterials);
      Item.SetUseableAutumnMaterials(Original.FUseableAutumnMaterials);
      Item.SetUseableWinterMaterials(Original.FUseableWinterMaterials);
      Item.SetUseableSpringMaterials(Original.FUseableSpringMaterials);
    end;
    Result := True;
  end
  else Result := False;
end;
{ @end $83F194 }

{ @routine $83F264 TXMaterialProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXMaterialProperty.GetClassName: AnsiString;
begin
  Result := 'MaterialProperty';
end;
{ @end $83F264 }

{ @routine $83F294 TXMaterialProperty_SaveToBinStream }
procedure TXMaterialProperty.SaveToBinStream(Stream: TStream);
var
  Count, I: Integer;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Count := GetMeshMaterialsCount;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
      GetMeshMaterial(I).SaveToBinStream(Stream);
  end;
end;
{ @end $83F294 }

{ @routine $83F2F4 TXMaterialProperty_LoadFromBinStream }
procedure TXMaterialProperty.LoadFromBinStream(Stream: TStream);
var
  Count, I: Integer;
  Item: TXMeshMaterialProperty;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(Count, SizeOf(Count));
    MeshMaterialsClear;
    for I := 0 to Count - 1 do
    begin
      Item := MeshMaterialsAdd;
      Item.LoadFromBinStream(Stream);
    end;
  end;
end;
{ @end $83F2F4 }

{ @routine $83F348 TXMaterialProperty_MeshMaterialsAdd }
function TXMaterialProperty.MeshMaterialsAdd: TXMeshMaterialProperty;
begin
  Result := TXMeshMaterialProperty.Create(FOwner);
  FMeshes.Add(Result);
end;
{ @end $83F348 }

procedure TXMaterialProperty.MeshMaterialsRemove(Index: Integer);
var
  Item: TXMeshMaterialProperty;
begin
  Item := GetMeshMaterial(Index);
  if Item <> nil then
  begin
    Item.Destroy;
    FMeshes.Remove(Item);
  end;
end;

procedure TXMaterialProperty.MeshMaterialsRemove(Item: TXMeshMaterialProperty);
begin
  if (Item <> nil) and (FMeshes.IndexOf(Item) >= 0) then
  begin
    Item.Destroy;
    FMeshes.Remove(Item);
  end;
end;

{ @routine $83F36C TXMaterialProperty_MeshMaterialsClear }
procedure TXMaterialProperty.MeshMaterialsClear;
var
  I: Integer;
  Item: TXMeshMaterialProperty;
begin
  for I := FMeshes.Count - 1 downto 0 do
  begin
    Item := TXMeshMaterialProperty(FMeshes[I]);
    if Item <> nil then
    begin
      Item.Destroy;
      FMeshes.Remove(Item);
    end;
  end;
end;
{ @end $83F36C }

{ @routine $83F3AC TXStateMachineProperty_SaveToStruct }
function TXStateMachineProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.WriteAsBoolean('Active', FActive);
    Data.WriteAsString('StateMachine.LoadFromFile', FStateMachine.FFileScript);
    Data.WriteAsString('InitStateName', FInitStateName);
    Data.WriteAsString('DestroyStateName', FDestroyStateName);
    Data.WriteAsString('DesignInitStateName', FDesignInitStateName);
    Data.WriteAsString('AfterLoadStateName', FAfterLoadStateName);
    Data.WriteAsString('BeforeSaveStateName', FBeforeSaveStateName);
    Data.WriteAsString('InLoadStateName', FInLoadStateName);
    Data.WriteAsString('TagChangedStateName', FTagChangedStateName);
    Data.WriteAsString('ProgressOption', XTypes.cTXStateMachineProgressOption[FProgressOption]);
    Data.WriteAsString('ProgressChildOption', XTypes.cTXStateMachineProgressChildrenOption[FProgressChildOption]);
    Data.WriteAsInteger('Interval', FInterval);
    Result := True;
  end;
end;
{ @end $83F3AC }

{ @routine $83F5D4 TXStateMachineProperty_LoadFromStruct }
function TXStateMachineProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FActive := Data.ReadAsBoolean('Active', FActive);
    if Data.DoAsString(Text, 'StateMachine.LoadFromFile') then
      SetStateMachine(TXProperties(FOwner).GetStateMachineLibrary.GetOrAdd(Text));
    if Data.IsExists('DefaultInitStateName') then
      FInitStateName := Data.ReadAsString('DefaultInitStateName', FInitStateName)
    else
      FInitStateName := Data.ReadAsString('InitStateName', FInitStateName);
    FDestroyStateName := Data.ReadAsString('DestroyStateName', FDestroyStateName);
    if Data.IsExists('DesignTimeInitStateName') then
      FDesignInitStateName := Data.ReadAsString('DesignTimeInitStateName', FDesignInitStateName)
    else
      FDesignInitStateName := Data.ReadAsString('DesignInitStateName', FDesignInitStateName);
    FAfterLoadStateName := Data.ReadAsString('AfterLoadStateName', FAfterLoadStateName);
    FBeforeSaveStateName := Data.ReadAsString('BeforeSaveStateName', FBeforeSaveStateName);
    FInLoadStateName := Data.ReadAsString('InLoadStateName', FInLoadStateName);
    if Data.IsExists('TagStatesChangedStateName') then
      SetTagChangedStateName(Data.ReadAsString('TagStatesChangedStateName', FTagChangedStateName))
    else
      SetTagChangedStateName(Data.ReadAsString('TagChangedStateName', FTagChangedStateName));
    if Data.IsExists('StateMachineProgressOption') then
      Text := Data.ReadAsString('StateMachineProgressOption', XTypes.cTXStateMachineProgressOption[FProgressOption])
    else
      Text := Data.ReadAsString('ProgressOption', XTypes.cTXStateMachineProgressOption[FProgressOption]);
    FProgressOption := TXStateMachineProgressOption(GetEnumByName(XTypes.cTXStateMachineProgressOption, Text, Ord(FProgressOption)));
    if Data.IsExists('StateMachineProgressChildrenOption') then
      Text := Data.ReadAsString('StateMachineProgressChildrenOption', XTypes.cTXStateMachineProgressChildrenOption[FProgressChildOption])
    else
      Text := Data.ReadAsString('ProgressChildOption', XTypes.cTXStateMachineProgressChildrenOption[FProgressChildOption]);
    FProgressChildOption := TXStateMachineProgressChildrenOption(GetEnumByName(XTypes.cTXStateMachineProgressChildrenOption, Text, Ord(FProgressChildOption)));
    if Data.IsExists('StateMachineInterval') then
      FInterval := Data.ReadAsInteger('StateMachineInterval', FInterval)
    else
      FInterval := Data.ReadAsInteger('Interval', FInterval);
    Result := True;
  end;
end;
{ @end $83F5D4 }

{ @routine $83FAEC TXStateMachineProperty_GetAfterLoadStateIndex }
function TXStateMachineProperty.GetAfterLoadStateIndex: Integer;
begin
  if (FStateMachine.GetStates(FAfterLoadIndex) = nil) or
     not SameText(FStateMachine.GetStates(FAfterLoadIndex).FName, FAfterLoadStateName) then
    FAfterLoadIndex := FStateMachine.IndexOfState(FAfterLoadStateName);
  Result := FAfterLoadIndex;
end;
{ @end $83FAEC }

{ @routine $83FB2C TXStateMachineProperty_GetInLoadStateIndex }
function TXStateMachineProperty.GetInLoadStateIndex: Integer;
begin
  if (FStateMachine.GetStates(FInLoadIndex) = nil) or
     not SameText(FStateMachine.GetStates(FInLoadIndex).FName, FInLoadStateName) then
    FInLoadIndex := FStateMachine.IndexOfState(FInLoadStateName);
  Result := FInLoadIndex;
end;
{ @end $83FB2C }

{ @routine $83FB6C TXStateMachineProperty_GetTagChangedStateIndex }
function TXStateMachineProperty.GetTagChangedStateIndex: Integer;
begin
  if FTagChangedIndex = -2 then
    FTagChangedIndex := FStateMachine.IndexOfState(FTagChangedStateName);
  Result := FTagChangedIndex;
end;
{ @end $83FB6C }

{ @routine $83FB88 TXStateMachineProperty_SetTagChangedStateName }
procedure TXStateMachineProperty.SetTagChangedStateName(const Value: AnsiString);
begin
  FTagChangedStateName := Value;
  FTagChangedIndex := -2;
end;
{ @end $83FB88 }

{ @routine $83FBA4 TXStateMachineProperty_GetBeforeSaveStateIndex }
function TXStateMachineProperty.GetBeforeSaveStateIndex: Integer;
begin
  if (FStateMachine.GetStates(FBeforeSaveIndex) = nil) or
     not SameText(FStateMachine.GetStates(FBeforeSaveIndex).FName, FBeforeSaveStateName) then
    FBeforeSaveIndex := FStateMachine.IndexOfState(FBeforeSaveStateName);
  Result := FBeforeSaveIndex;
end;
{ @end $83FBA4 }

{ @routine $83FBE4 TXStateMachineProperty_SetStateMachine }
procedure TXStateMachineProperty.SetStateMachine(Value: TXStateMachine);
begin
  FStateMachine.Assign(Value);
end;
{ @end $83FBE4 }

{ @routine $83FBF0 TXStateMachineProperty_Create }
constructor TXStateMachineProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FStateMachine := TXStateMachine.Create;
  FActive := False;
  FInitStateName := '';
  FDestroyStateName := '';
  FDesignInitStateName := '';
  FProgressOption := smpoNever;
  FProgressChildOption := smpcoNever;
  FInterval := 0;
  FBeforeSaveStateName := '';
  FBeforeSaveIndex := -1;
  FAfterLoadStateName := '';
  FAfterLoadIndex := -1;
  FInLoadStateName := '';
  FInLoadIndex := -1;
  FTagChangedStateName := '';
  FTagChangedIndex := -2;
end;
{ @end $83FBF0 }

{ @routine $83FC9C TXStateMachineProperty_Destroy }
destructor TXStateMachineProperty.Destroy;
begin
  FStateMachine.Destroy;
  inherited Destroy;
end;
{ @end $83FC9C }

{ @routine $83FCCC TXStateMachineProperty_Assign }
procedure TXStateMachineProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXStateMachineProperty) then
    with TXStateMachineProperty(Source) do
    begin
      Self.FActive := FActive;
      Self.FStateMachine.Assign(FStateMachine);
      Self.FInitStateName := FInitStateName;
      Self.FDestroyStateName := FDestroyStateName;
      Self.FDesignInitStateName := FDesignInitStateName;
      Self.FProgressOption := FProgressOption;
      Self.FProgressChildOption := FProgressChildOption;
      Self.FInterval := FInterval;
      Self.FAfterLoadStateName := FAfterLoadStateName;
      Self.FAfterLoadIndex := FAfterLoadIndex;
      Self.FInLoadStateName := FInLoadStateName;
      Self.FInLoadIndex := FInLoadIndex;
      Self.FTagChangedStateName := FTagChangedStateName;
      Self.FTagChangedIndex := FTagChangedIndex;
      Self.FBeforeSaveStateName := FBeforeSaveStateName;
      Self.FBeforeSaveIndex := FBeforeSaveIndex;
    end;
end;
{ @end $83FCCC }

{ @routine $83FD88 TXStateMachineProperty_AssignDynamic }
function TXStateMachineProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXStateMachineProperty) then
    with TXStateMachineProperty(Source) do
    begin
      Self.FActive := FActive;
      Self.SetStateMachine(FStateMachine);
      Self.FInitStateName := FInitStateName;
      Self.FDestroyStateName := FDestroyStateName;
      Self.FDesignInitStateName := FDesignInitStateName;
      Self.FProgressOption := FProgressOption;
      Self.FProgressChildOption := FProgressChildOption;
      Self.FInterval := FInterval;
      Self.FAfterLoadStateName := FAfterLoadStateName;
      Self.FBeforeSaveStateName := FBeforeSaveStateName;
      Self.SetTagChangedStateName(FTagChangedStateName);
      Result := True;
    end
  else Result := False;
end;
{ @end $83FD88 }

{ @routine $83FE1C TXStateMachineProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXStateMachineProperty.GetClassName: AnsiString;
begin
  Result := 'StateMachineProperty';
end;
{ @end $83FE1C }

{ @routine $83FE50 TXStateMachineProperty_SaveToBinStream }
procedure TXStateMachineProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FActive, SizeOf(FActive));
    FStateMachine.SaveToBinStream(Stream);
    SaveStrStream(Stream, FInitStateName);
    SaveStrStream(Stream, FDestroyStateName);
    SaveStrStream(Stream, FDesignInitStateName);
    SaveStrStream(Stream, FBeforeSaveStateName);
    SaveStrStream(Stream, FAfterLoadStateName);
    SaveStrStream(Stream, FInLoadStateName);
    SaveStrStream(Stream, FTagChangedStateName);
    Stream.Write(FProgressOption, SizeOf(FProgressOption));
    Stream.Write(FProgressChildOption, SizeOf(FProgressChildOption));
    Stream.Write(FInterval, SizeOf(FInterval));
  end;
end;
{ @end $83FE50 }

{ @routine $83FEF8 TXStateMachineProperty_LoadFromBinStream }
procedure TXStateMachineProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FActive, SizeOf(FActive));
    FStateMachine.LoadFromBinStream(Stream);
    FInitStateName := LoadStrStream(Stream);
    FDestroyStateName := LoadStrStream(Stream);
    FDesignInitStateName := LoadStrStream(Stream);
    FBeforeSaveStateName := LoadStrStream(Stream);
    FAfterLoadStateName := LoadStrStream(Stream);
    FInLoadStateName := LoadStrStream(Stream);
    SetTagChangedStateName(LoadStrStream(Stream));
    Stream.Read(FProgressOption, SizeOf(FProgressOption));
    Stream.Read(FProgressChildOption, SizeOf(FProgressChildOption));
    Stream.Read(FInterval, SizeOf(FInterval));
  end;
end;
{ @end $83FEF8 }

function TXMiniMapProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Color: TVector;
  Text: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Text := cTXMiniMapOption[FMiniMapOption];
    Data.DoAsString(Text, 'MiniMapOption');
    Color := FMiniMapColor.Color;
    Data.DoAsColor(Color, 'MiniMapColor', 4);
    Data.DoAsInteger(FMiniMapSize, 'MiniMapSize');
    Data.DoAsInteger(FMiniMapWidth, 'MiniMapWidth');
    Data.DoAsString(FMiniMapIconLibraryName, 'MiniMapIconLibraryName');
    Result := True;
  end;
end;

function TXMiniMapProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Color: TVector;
  Text: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    if Data.DoAsString(Text, 'MiniMapOption') then
      FMiniMapOption := TXMiniMapOption(GetEnumByName(cTXMiniMapOption, Text, Ord(FMiniMapOption)));
    Color := FMiniMapColor.Color;
    Data.DoAsColor(Color, 'MiniMapColor', 4);
    FMiniMapColor.SetColorVector(Color);
    Data.DoAsInteger(FMiniMapSize, 'MiniMapSize');
    Data.DoAsInteger(FMiniMapWidth, 'MiniMapWidth');
    Data.DoAsString(FMiniMapIconLibraryName, 'MiniMapIconLibraryName');
    Result := True;
  end;
end;

procedure TXMiniMapProperty.SetMiniMapColor(Value: TOSWColor);
begin
  FMiniMapColor.Assign(Value);
end;

constructor TXMiniMapProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FMiniMapColor := TOSWColor.Create(nil);
end;

destructor TXMiniMapProperty.Destroy;
begin
  FMiniMapColor.Destroy;
  inherited Destroy;
end;

procedure TXMiniMapProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMiniMapProperty) then
    with TXMiniMapProperty(Source) do
  begin
    Self.FMiniMapOption := FMiniMapOption;
    Self.FMiniMapColor.Assign(FMiniMapColor);
    Self.FMiniMapSize := FMiniMapSize;
    Self.FMiniMapWidth := FMiniMapWidth;
    Self.FMiniMapIconLibrary := FMiniMapIconLibrary;
    Self.FMiniMapIconLibraryName := FMiniMapIconLibraryName;
  end;
end;

function TXMiniMapProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXMiniMapProperty) then
    with TXMiniMapProperty(Source) do
  begin
    Self.FMiniMapOption := FMiniMapOption;
    Self.FMiniMapColor.Assign(FMiniMapColor);
    Self.FMiniMapSize := FMiniMapSize;
    Self.FMiniMapWidth := FMiniMapWidth;
    Self.FMiniMapIconLibrary := FMiniMapIconLibrary;
    Self.FMiniMapIconLibraryName := FMiniMapIconLibraryName;
    Result := True;
  end
  else Result := False;
end;

{$IFDEF LINUX}class {$ENDIF}function TXMiniMapProperty.GetClassName: AnsiString;
begin
  Result := 'MiniMapProperty';
end;

procedure TXMiniMapProperty.SaveToBinStream(Stream: TStream);
var
  Value: Single;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FMiniMapOption, SizeOf(FMiniMapOption));
    Value := FMiniMapColor.Alpha;
    Stream.Write(Value, SizeOf(Value));
    Value := FMiniMapColor.Blue;
    Stream.Write(Value, SizeOf(Value));
    Value := FMiniMapColor.Green;
    Stream.Write(Value, SizeOf(Value));
    Value := FMiniMapColor.Red;
    Stream.Write(Value, SizeOf(Value));
    Stream.Write(FMiniMapSize, SizeOf(FMiniMapSize));
    Stream.Write(FMiniMapWidth, SizeOf(FMiniMapWidth));
    SaveStrStream(Stream, FMiniMapIconLibraryName);
  end;
end;

procedure TXMiniMapProperty.LoadFromBinStream(Stream: TStream);
var
  Value: Single;
  IconLibraryName: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FMiniMapOption, SizeOf(FMiniMapOption));
    Stream.Read(Value, SizeOf(Value));
    FMiniMapColor.Alpha := Value;
    Stream.Read(Value, SizeOf(Value));
    FMiniMapColor.Blue := Value;
    Stream.Read(Value, SizeOf(Value));
    FMiniMapColor.Green := Value;
    Stream.Read(Value, SizeOf(Value));
    FMiniMapColor.Red := Value;
    Stream.Read(FMiniMapSize, SizeOf(FMiniMapSize));
    Stream.Read(FMiniMapWidth, SizeOf(FMiniMapWidth));
    IconLibraryName := LoadStrStream(Stream);
    FMiniMapIconLibraryName := IconLibraryName;
  end;
end;

function TXInterfaceIconProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Lines: TStringList;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FInterfaceIconLibraryName, 'InterfaceIconLibraryName');
  Lines := TStringList.Create;
  Lines.Text := FInterfaceIconHint;
  Data.DoAsStrings(Lines, 'InterfaceIconHint', False);
  Lines.Destroy;
  Result := True;
end;

function TXInterfaceIconProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Lines: TStringList;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    Data.DoAsString(FInterfaceIconLibraryName, 'InterfaceIconLibraryName');
    Lines := TStringList.Create;
    Data.DoAsStrings(Lines, 'InterfaceIconHint', False);
    FInterfaceIconHint := Lines.Text;
    Lines.Destroy;
    Result := True;
  end;
end;

constructor TXInterfaceIconProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
end;

destructor TXInterfaceIconProperty.Destroy;
begin
  inherited Destroy;
end;

procedure TXInterfaceIconProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXInterfaceIconProperty) then
    with TXInterfaceIconProperty(Source) do
  begin
    Self.FInterfaceIconLibraryName := FInterfaceIconLibraryName;
    Self.FInterfaceIconLibrary := FInterfaceIconLibrary;
    Self.FInterfaceIconHint := FInterfaceIconHint;
  end;
end;

function TXInterfaceIconProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXInterfaceIconProperty) then
    with TXInterfaceIconProperty(Source) do
  begin
    Self.FInterfaceIconLibraryName := FInterfaceIconLibraryName;
    Self.FInterfaceIconLibrary := FInterfaceIconLibrary;
    Self.FInterfaceIconHint := FInterfaceIconHint;
    Result := True;
  end
  else Result := False;
end;

{$IFDEF LINUX}class {$ENDIF}function TXInterfaceIconProperty.GetClassName: AnsiString;
begin
  Result := 'InterfaceIconProperty';
end;

procedure TXInterfaceIconProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FInterfaceIconLibraryName);
    SaveStrStream(Stream, FInterfaceIconHint);
  end;
end;

procedure TXInterfaceIconProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FInterfaceIconLibraryName := LoadStrStream(Stream);
    FInterfaceIconHint := LoadStrStream(Stream);
  end;
end;

{ @routine $84002C TXMoveProperty_SaveToStruct }
function TXMoveProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsSingle(FDistanceStep, 'MoveStep');
  Data.DoAsInteger(FDistanceStepInterval, 'MoveStepInterval');
  Data.DoAsSingle(FEpsilonDistance, 'EpsilonDistance');
  Data.DoAsAffineVector(FVirtualDirection, 'VirtualDirection', 3);
  Result := True;
end;
{ @end $84002C }

{ @routine $8400EC TXMoveProperty_LoadFromStruct }
function TXMoveProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsSingle(FDistanceStep, 'MoveStep');
  Data.DoAsInteger(FDistanceStepInterval, 'MoveStepInterval');
  Data.DoAsSingle(FEpsilonDistance, 'EpsilonDistance');
  Data.DoAsAffineVector(FVirtualDirection, 'VirtualDirection', 3);
  Result := True;
end;
{ @end $8400EC }

{ @routine $8401AC TXMoveProperty_Create }
constructor TXMoveProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FVirtualDirection := XVector;
end;
{ @end $8401AC }

{ @routine $8401F8 TXMoveProperty_Destroy }
destructor TXMoveProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $8401F8 }

{ @routine $840220 TXMoveProperty_Assign }
procedure TXMoveProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMoveProperty) then
    with TXMoveProperty(Source) do
  begin
    Self.FDistanceStep := FDistanceStep;
    Self.FDistanceStepInterval := FDistanceStepInterval;
    Self.FEpsilonDistance := FEpsilonDistance;
    Self.FVirtualDirection := FVirtualDirection;
  end;
end;
{ @end $840220 }

{ @routine $840270 TXMoveProperty_AssignDynamic }
function TXMoveProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXMoveProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXMoveProperty) then
  begin
    Other := TXMoveProperty(Source);
    FDistanceStep := Other.FDistanceStep;
    FDistanceStepInterval := Other.FDistanceStepInterval;
    FEpsilonDistance := Other.FEpsilonDistance;
    FVirtualDirection := Other.FVirtualDirection;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $840270 }

{ @routine $8402C4 TXMoveProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXMoveProperty.GetClassName: AnsiString;
begin
  Result := 'MoveProperty';
end;
{ @end $8402C4 }

{ @routine $8402F0 TXMoveProperty_SaveToBinStream }
procedure TXMoveProperty.SaveToBinStream(Stream: TStream);
var
  Unused: Single; // The original frame reserves a four-byte local.
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDistanceStep, SizeOf(FDistanceStep));
    Stream.Write(FDistanceStepInterval, SizeOf(FDistanceStepInterval));
    Stream.Write(FEpsilonDistance, SizeOf(FEpsilonDistance));
    Stream.Write(FVirtualDirection, SizeOf(FVirtualDirection));
  end;
end;
{ @end $8402F0 }

{ @routine $840344 TXMoveProperty_LoadFromBinStream }
procedure TXMoveProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDistanceStep, SizeOf(FDistanceStep));
    Stream.Read(FDistanceStepInterval, SizeOf(FDistanceStepInterval));
    Stream.Read(FEpsilonDistance, SizeOf(FEpsilonDistance));
    Stream.Read(FVirtualDirection, SizeOf(FVirtualDirection));
  end;
end;
{ @end $840344 }

{ @routine $840398 TXRotateProperty_SaveToStruct }
function TXRotateProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsSingle(FTurnStep, 'TurnStep');
  Data.DoAsInteger(FTurnStepInterval, 'TurnStepInterval');
  Data.DoAsSingle(FEpsilonAngle, 'EpsilonAngle');
  Data.DoAsAffineVector(FVirtualUp, 'VirtualUp', 3);
  Result := True;
end;
{ @end $840398 }

{ @routine $840450 TXRotateProperty_LoadFromStruct }
function TXRotateProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsSingle(FTurnStep, 'TurnStep');
  Data.DoAsInteger(FTurnStepInterval, 'TurnStepInterval');
  Data.DoAsSingle(FEpsilonAngle, 'EpsilonAngle');
  Data.DoAsAffineVector(FVirtualUp, 'VirtualUp', 3);
  Result := True;
end;
{ @end $840450 }

{ @routine $840508 TXRotateProperty_Create }
constructor TXRotateProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FVirtualUp := YVector;
end;
{ @end $840508 }

{ @routine $840554 TXRotateProperty_Destroy }
destructor TXRotateProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $840554 }

{ @routine $84057C TXRotateProperty_Assign }
procedure TXRotateProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXRotateProperty) then
    with TXRotateProperty(Source) do
  begin
    Self.FTurnStep := FTurnStep;
    Self.FTurnStepInterval := FTurnStepInterval;
    Self.FEpsilonAngle := FEpsilonAngle;
    Self.FVirtualUp := FVirtualUp;
  end;
end;
{ @end $84057C }

{ @routine $8405CC TXRotateProperty_AssignDynamic }
function TXRotateProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXRotateProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXRotateProperty) then
  begin
    Other := TXRotateProperty(Source);
    FTurnStep := Other.FTurnStep;
    FTurnStepInterval := Other.FTurnStepInterval;
    FEpsilonAngle := Other.FEpsilonAngle;
    FVirtualUp := Other.FVirtualUp;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8405CC }

{ @routine $840620 TXRotateProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXRotateProperty.GetClassName: AnsiString;
begin
  Result := 'RotateProperty';
end;
{ @end $840620 }

{ @routine $84064C TXRotateProperty_SaveToBinStream }
procedure TXRotateProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FTurnStep, SizeOf(FTurnStep));
    Stream.Write(FTurnStepInterval, SizeOf(FTurnStepInterval));
    Stream.Write(FEpsilonAngle, SizeOf(FEpsilonAngle));
    Stream.Write(FVirtualUp, SizeOf(FVirtualUp));
  end;
end;
{ @end $84064C }

{ @routine $8406A0 TXRotateProperty_LoadFromBinStream }
procedure TXRotateProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FTurnStep, SizeOf(FTurnStep));
    Stream.Read(FTurnStepInterval, SizeOf(FTurnStepInterval));
    Stream.Read(FEpsilonAngle, SizeOf(FEpsilonAngle));
    Stream.Read(FVirtualUp, SizeOf(FVirtualUp));
  end;
end;
{ @end $8406A0 }

{ @routine $8406F4 TXSoundProperty_SaveToStruct }
function TXSoundProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsString(FSoundLibraryName, 'SoundLibraryName');
  Data.DoAsString(FSoundSourceName, 'SoundSourceName');
  Data.DoAsSingle(FSoundRadius, 'SoundRadius');
  Data.DoAsSingle(FSoundVolume, 'SoundVolume');
  Result := True;
end;
{ @end $8406F4 }

{ @routine $8407AC TXSoundProperty_LoadFromStruct }
function TXSoundProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsString(FSoundLibraryName, 'SoundLibraryName');
  Data.DoAsString(FSoundSourceName, 'SoundSourceName');
  Data.DoAsSingle(FSoundRadius, 'SoundRadius');
  Data.DoAsSingle(FSoundVolume, 'SoundVolume');
  Result := True;
end;
{ @end $8407AC }

{ @routine $840864 TXSoundProperty_Create }
constructor TXSoundProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FSoundLibraryName := '';
  FSoundSourceName := '';
  FSoundRadius := 1;
  FSoundVolume := 1;
end;
{ @end $840864 }

{ @routine $8408B8 TXSoundProperty_Destroy }
destructor TXSoundProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $8408B8 }

{ @routine $8408E0 TXSoundProperty_Assign }
procedure TXSoundProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXSoundProperty) then
    with TXSoundProperty(Source) do
  begin
    Self.FSoundLibraryName := FSoundLibraryName;
    Self.FSoundSourceName := FSoundSourceName;
    Self.FSoundRadius := FSoundRadius;
    Self.FSoundVolume := FSoundVolume;
  end;
end;
{ @end $8408E0 }

{ @routine $840930 TXSoundProperty_AssignDynamic }
function TXSoundProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXSoundProperty) then
    with TXSoundProperty(Source) do
  begin
    Self.FSoundLibraryName := FSoundLibraryName;
    Self.FSoundSourceName := FSoundSourceName;
    Self.FSoundRadius := FSoundRadius;
    Self.FSoundVolume := FSoundVolume;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $840930 }

{ @routine $840980 TXSoundProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXSoundProperty.GetClassName: AnsiString;
begin
  Result := 'SoundProperty';
end;
{ @end $840980 }

{ @routine $8409AC TXSoundProperty_SaveToBinStream }
procedure TXSoundProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FSoundLibraryName);
    SaveStrStream(Stream, FSoundSourceName);
    Stream.Write(FSoundRadius, SizeOf(FSoundRadius));
    Stream.Write(FSoundVolume, SizeOf(FSoundVolume));
  end;
end;
{ @end $8409AC }

{ @routine $8409F8 TXSoundProperty_LoadFromBinStream }
procedure TXSoundProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FSoundLibraryName := LoadStrStream(Stream);
    FSoundSourceName := LoadStrStream(Stream);
    Stream.Read(FSoundRadius, SizeOf(FSoundRadius));
    Stream.Read(FSoundVolume, SizeOf(FSoundVolume));
  end;
end;
{ @end $8409F8 }

{ @routine $840A94 TXPFXProperty_SaveToStruct }
function TXPFXProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsInteger(FLibSourceID, 'LibSourceID');
  Data.DoAsString(FLibSourceName, 'LibSourceName');
  Data.DoAsString(FLibManagerName, 'LibManagerName');
  Data.DoAsString(FBehaviourClass, 'BehaviourClass');
  Data.AddChild('BehaviourStruct').Assign(FBehaviourStruct, True);
  Data.DoAsString(FEffectClass, 'EffectClass');
  Child := Data.AddChild('EffectStruct');
  Child.Assign(FEffectStruct, True);
  Data.DoAsBoolean(FBehavioursStored, 'BehavioursStored');
  Data.DoAsBoolean(FEffectsStored, 'EffectsStored');
  if Assigned(FEffects) and (FEffects.GetCount > 0) then
  begin
    Child := Data.AddChild('Effects');
    Child.Assign(FEffects, True);
  end;
  if Assigned(FBehaviours) and (FBehaviours.GetCount > 0) then
  begin
    Child := Data.AddChild('Behaviours');
    Child.Assign(FBehaviours, True);
  end;
  if FRunCode <> '' then
    Data.DoAsStrings(FRunCode, 'RunCode', True);
  Result := True;
end;
{ @end $840A94 }

{ @routine $840CBC TXPFXProperty_LoadFromStruct }
function TXPFXProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Child: TOSWParserStruct;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsInteger(FLibSourceID, 'LibSourceID');
  Data.DoAsString(FLibSourceName, 'LibSourceName');
  Data.DoAsString(FLibManagerName, 'LibManagerName');
  Data.DoAsString(FBehaviourClass, 'BehaviourClass');
  Child := Data.GetChild('BehaviourStruct');
  FBehaviourStruct.Clear;
  FBehaviourStruct.Assign(Child, True);
  Data.DoAsString(FEffectClass, 'EffectClass');
  Child := Data.GetChild('EffectStruct');
  FEffectStruct.Clear;
  FEffectStruct.Assign(Child, True);
  Data.DoAsBoolean(FBehavioursStored, 'BehavioursStored');
  Data.DoAsBoolean(FEffectsStored, 'EffectsStored');
  Child := Data.GetChild('Effects');
  if Assigned(Child) then
  begin
    if FEffects = nil then FEffects := TOSWParserStruct.Create(nil);
    FEffects.Clear;
    FEffects.Assign(Child, True);
  end
  else if Assigned(FEffects) then
  begin
    FEffects.Free;
    FEffects := nil;
  end;
  Child := Data.GetChild('Behaviours');
  if Assigned(Child) then
  begin
    if FBehaviours = nil then FBehaviours := TOSWParserStruct.Create(nil);
    FBehaviours.Clear;
    FBehaviours.Assign(Child, True);
  end
  else if Assigned(FBehaviours) then
  begin
    FBehaviours.Free;
    FBehaviours := nil;
  end;
  if Assigned(FRunProg) then
  begin
    FRunProg.Free;
    FRunProg := nil;
  end;
  Data.DoAsStrings(FRunCode, 'RunCode', True);
  Result := True;
end;
{ @end $840CBC }

{ @routine $840F58 TXPFXProperty_Create }
constructor TXPFXProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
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
{ @end $840F58 }

{ @routine $840FF4 TXPFXProperty_Destroy }
destructor TXPFXProperty.Destroy;
begin
  FBehaviourStruct.Free;
  FEffectStruct.Free;
  if FEffects <> nil then FEffects.Free;
  if FBehaviours <> nil then FBehaviours.Free;
  if FRunProg <> nil then FRunProg.Free;
  inherited Destroy;
end;
{ @end $840FF4 }

{ @routine $841050 TXPFXProperty_Assign }
procedure TXPFXProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXPFXProperty) then
    with TXPFXProperty(Source) do
    begin
      Self.FLibSourceID := FLibSourceID;
      Self.FLibSourceName := FLibSourceName;
      Self.FLibManagerName := FLibManagerName;
      Self.FBehaviourClass := FBehaviourClass;
      Self.FBehaviourStruct.Clear;
      Self.FBehaviourStruct.Assign(FBehaviourStruct, True);
      Self.FEffectClass := FEffectClass;
      Self.FEffectStruct.Clear;
      Self.FEffectStruct.Assign(FEffectStruct, True);
      Self.FBehavioursStored := FBehavioursStored;
      Self.FEffectsStored := FEffectsStored;
      if Assigned(Self.FEffects) then Self.FEffects.Free;
      Self.FEffects := nil;
      if Assigned(FEffects) then
      begin
        Self.FEffects := TOSWParserStruct.Create(nil);
        Self.FEffects.Assign(FEffects, True);
      end;
      if Assigned(Self.FBehaviours) then Self.FBehaviours.Free;
      Self.FBehaviours := nil;
      if Assigned(FBehaviours) then
      begin
        Self.FBehaviours := TOSWParserStruct.Create(nil);
        Self.FBehaviours.Assign(FBehaviours, True);
      end;
      if Assigned(Self.FRunProg) then
      begin
        Self.FRunProg.Free;
        Self.FRunProg := nil;
      end;
      Self.FRunCode := FRunCode;
    end;
end;
{ @end $841050 }

{ @routine $841178 TXPFXProperty_AssignDynamic }
function TXPFXProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXPFXProperty) then
    with TXPFXProperty(Source) do
    begin
      Self.FLibSourceID := FLibSourceID;
      Self.FLibSourceName := FLibSourceName;
      Self.FLibManagerName := FLibManagerName;
      Self.FBehaviourClass := FBehaviourClass;
      Self.FBehaviourStruct.Clear;
      Self.FBehaviourStruct.Assign(FBehaviourStruct, True);
      Self.FEffectClass := FEffectClass;
      Self.FEffectStruct.Clear;
      Self.FEffectStruct.Assign(FEffectStruct, True);
      Self.FBehavioursStored := FBehavioursStored;
      Self.FEffectsStored := FEffectsStored;
      if Assigned(Self.FEffects) then Self.FEffects.Free;
      Self.FEffects := nil;
      if Assigned(FEffects) then
      begin
        Self.FEffects := TOSWParserStruct.Create(nil);
        Self.FEffects.Assign(FEffects, True);
      end;
      if Assigned(Self.FBehaviours) then Self.FBehaviours.Free;
      Self.FBehaviours := nil;
      if Assigned(FBehaviours) then
      begin
        Self.FBehaviours := TOSWParserStruct.Create(nil);
        Self.FBehaviours.Assign(FBehaviours, True);
      end;
      if Assigned(Self.FRunProg) then
      begin
        Self.FRunProg.Free;
        Self.FRunProg := nil;
      end;
      Self.FRunCode := FRunCode;
      Result := True;
    end
  else
    Result := False;
end;
{ @end $841178 }

{ @routine $8412A4 TXPFXProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXPFXProperty.GetClassName: AnsiString;
begin
  Result := 'PFXProperty';
end;
{ @end $8412A4 }

{ @routine $8412CC TXPFXProperty_SaveToBinStream }
procedure TXPFXProperty.SaveToBinStream(Stream: TStream);
var
  Flag: Byte;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FLibSourceID, SizeOf(FLibSourceID));
    SaveStrStream(Stream, FLibSourceName);
    SaveStrStream(Stream, FLibManagerName);
    SaveStrStream(Stream, FBehaviourClass);
    FBehaviourStruct.SaveToBinStream(Stream);
    SaveStrStream(Stream, FEffectClass);
    FEffectStruct.SaveToBinStream(Stream);
    Stream.Write(FBehavioursStored, SizeOf(FBehavioursStored));
    Stream.Write(FEffectsStored, SizeOf(FEffectsStored));
    if Assigned(FEffects) then
    begin
      Flag := 1;
      Stream.Write(Flag, SizeOf(Flag));
      FEffects.SaveToBinStream(Stream);
    end
    else
    begin
      Flag := 0;
      Stream.Write(Flag, SizeOf(Flag));
    end;
    if Assigned(FBehaviours) then
    begin
      Flag := 1;
      Stream.Write(Flag, SizeOf(Flag));
      FBehaviours.SaveToBinStream(Stream);
    end
    else
    begin
      Flag := 0;
      Stream.Write(Flag, SizeOf(Flag));
    end;
    SaveStrStream(Stream, FRunCode);
  end;
end;
{ @end $8412CC }

{ @routine $8413CC TXPFXProperty_LoadFromBinStream }
procedure TXPFXProperty.LoadFromBinStream(Stream: TStream);
var
  Flag: Byte;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FLibSourceID, SizeOf(FLibSourceID));
    FLibSourceName := LoadStrStream(Stream);
    FLibManagerName := LoadStrStream(Stream);
    FBehaviourClass := LoadStrStream(Stream);
    FBehaviourStruct.LoadFromBinStream(Stream);
    FEffectClass := LoadStrStream(Stream);
    FEffectStruct.LoadFromBinStream(Stream);
    Stream.Read(FBehavioursStored, SizeOf(FBehavioursStored));
    Stream.Read(FEffectsStored, SizeOf(FEffectsStored));
    if Assigned(FEffects) then FEffects.Free;
    FEffects := nil;
    Stream.Read(Flag, SizeOf(Flag));
    if Flag = 1 then
    begin
      FEffects := TOSWParserStruct.Create(nil);
      FEffects.LoadFromBinStream(Stream);
    end;
    if Assigned(FBehaviours) then FBehaviours.Free;
    FBehaviours := nil;
    Stream.Read(Flag, SizeOf(Flag));
    if Flag = 1 then
    begin
      FBehaviours := TOSWParserStruct.Create(nil);
      FBehaviours.LoadFromBinStream(Stream);
    end;
    if Assigned(FRunProg) then
    begin
      FRunProg.Free;
      FRunProg := nil;
    end;
    FRunCode := LoadStrStream(Stream);
  end;
end;
{ @end $8413CC }

{ @routine $841568 TXPFXProperty_DoRunCode }
procedure TXPFXProperty.DoRunCode(Target: TObject);
begin
  if FRunCode <> '' then
  begin
    if FRunProg = nil then FRunProg := DMScript.CompileProg(FRunCode);
    if FRunProg <> nil then DMScript.EvaluateProg(FRunProg, Target);
  end;
end;
{ @end $841568 }

{ @routine $8415A4 TXFrameAnimationProperty_SaveToStruct }
function TXFrameAnimationProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.DoAsString(FDefaultFrameAnimationName, 'DefaultFrameAnimationName');
    Text := cActorAnimationMode[FDefaultFrameAnimationMode];
    Data.DoAsString(Text, 'DefaultFrameAnimationMode');
    Text := cTXFrameAnimationSynchronizeOption[FMode];
    Data.DoAsString(Text, 'FrameAnimationSynchronizeOption');
    Data.DoAsBoolean(FChildren, 'FrameAnimationSwitchChildren');
    Data.DoAsString(FDefaultFrameAnimationCycles, 'DefaultFrameAnimationCycles');
    Data.WriteAsString('FrameAnimationCyclesLibName', FFrameAnimationCyclesLibName);
    Data.WriteAsString('RandomOffsetFrameAnimationCycles', cTXAnimationControllerSwitchAnimation[FRandomOffsetFrameAnimationCycles]);
    Data.WriteAsString('RandomOffsetFrameAnimation', cTXAnimationControllerSwitchAnimation[FRandomOffsetFrameAnimation]);
    Result := True;
  end;
end;
{ @end $8415A4 }

{ @routine $8417E4 TXFrameAnimationProperty_LoadFromStruct }
function TXFrameAnimationProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    Data.DoAsString(FDefaultFrameAnimationName, 'DefaultFrameAnimationName');
    if Data.DoAsString(Text, 'DefaultFrameAnimationMode') then FDefaultFrameAnimationMode := TActorAnimationMode(GetEnumByName(cActorAnimationMode, Text, Ord(FDefaultFrameAnimationMode)));
    if Data.DoAsString(Text, 'FrameAnimationSynchronizeOption') then FMode := TXFrameAnimationSynchronizeOption(GetEnumByName(cTXFrameAnimationSynchronizeOption, Text, Ord(FMode)));
    Data.DoAsBoolean(FChildren, 'FrameAnimationSwitchChildren');
    Data.DoAsString(FDefaultFrameAnimationCycles, 'DefaultFrameAnimationCycles');
    FFrameAnimationCyclesLibName := Data.ReadAsString('FrameAnimationCyclesLibName', FFrameAnimationCyclesLibName);
    FRandomOffsetFrameAnimationCycles := TXAnimationControllerSwitchAnimation(GetEnumByName(cTXAnimationControllerSwitchAnimation, Data.ReadAsString('RandomOffsetFrameAnimationCycles', ''), 0));
    FRandomOffsetFrameAnimation := TXAnimationControllerSwitchAnimation(GetEnumByName(cTXAnimationControllerSwitchAnimation, Data.ReadAsString('RandomOffsetFrameAnimation', ''), 0));
    Result := True;
  end;
end;
{ @end $8417E4 }

{ @routine $841A6C TXFrameAnimationProperty_Create }
constructor TXFrameAnimationProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
end;
{ @end $841A6C }

{ @routine $841AA4 TXFrameAnimationProperty_Destroy }
destructor TXFrameAnimationProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $841AA4 }

{ @routine $841ACC TXFrameAnimationProperty_Assign }
procedure TXFrameAnimationProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXFrameAnimationProperty) then
    with TXFrameAnimationProperty(Source) do
  begin
    Self.FDefaultFrameAnimationName := FDefaultFrameAnimationName;
    Self.FDefaultFrameAnimationMode := FDefaultFrameAnimationMode;
    Self.FMode := FMode;
    Self.FChildren := FChildren;
    Self.FDefaultFrameAnimationCycles := FDefaultFrameAnimationCycles;
    Self.FFrameAnimationCyclesLibName := FFrameAnimationCyclesLibName;
    Self.FRandomOffsetFrameAnimationCycles := FRandomOffsetFrameAnimationCycles;
    Self.FRandomOffsetFrameAnimation := FRandomOffsetFrameAnimation;
  end;
end;
{ @end $841ACC }

{ @routine $841B38 TXFrameAnimationProperty_AssignDynamic }
function TXFrameAnimationProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXFrameAnimationProperty) then
    with TXFrameAnimationProperty(Source) do
  begin
    Self.FDefaultFrameAnimationName := FDefaultFrameAnimationName;
    Self.FDefaultFrameAnimationMode := FDefaultFrameAnimationMode;
    Self.FMode := FMode;
    Self.FChildren := FChildren;
    Self.FDefaultFrameAnimationCycles := FDefaultFrameAnimationCycles;
    Self.FFrameAnimationCyclesLibName := FFrameAnimationCyclesLibName;
    Self.FRandomOffsetFrameAnimationCycles := FRandomOffsetFrameAnimationCycles;
    Self.FRandomOffsetFrameAnimation := FRandomOffsetFrameAnimation;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $841B38 }

{ @routine $841BA8 TXFrameAnimationProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXFrameAnimationProperty.GetClassName: AnsiString;
begin
  Result := 'FrameAnimationProperty';
end;
{ @end $841BA8 }

{ @routine $841BDC TXFrameAnimationProperty_SaveToBinStream }
procedure TXFrameAnimationProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FDefaultFrameAnimationName);
    Stream.Write(FDefaultFrameAnimationMode, SizeOf(FDefaultFrameAnimationMode));
    Stream.Write(FMode, SizeOf(FMode));
    Stream.Write(FChildren, SizeOf(FChildren));
    SaveStrStream(Stream, FDefaultFrameAnimationCycles);
    SaveStrStream(Stream, FFrameAnimationCyclesLibName);
    Stream.Write(FRandomOffsetFrameAnimationCycles, SizeOf(FRandomOffsetFrameAnimationCycles));
    Stream.Write(FRandomOffsetFrameAnimation, SizeOf(FRandomOffsetFrameAnimation));
  end;
end;
{ @end $841BDC }

{ @routine $841C60 TXFrameAnimationProperty_LoadFromBinStream }
procedure TXFrameAnimationProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FDefaultFrameAnimationName := LoadStrStream(Stream);
    Stream.Read(FDefaultFrameAnimationMode, SizeOf(FDefaultFrameAnimationMode));
    Stream.Read(FMode, SizeOf(FMode));
    Stream.Read(FChildren, SizeOf(FChildren));
    FDefaultFrameAnimationCycles := LoadStrStream(Stream);
    FFrameAnimationCyclesLibName := LoadStrStream(Stream);
    Stream.Read(FRandomOffsetFrameAnimationCycles, SizeOf(FRandomOffsetFrameAnimationCycles));
    Stream.Read(FRandomOffsetFrameAnimation, SizeOf(FRandomOffsetFrameAnimation));
  end;
end;
{ @end $841C60 }

{ @routine $841D44 TXScaleProperty_SaveToStruct }
function TXScaleProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsAffineVector(FDefaultScale, 'DefaultScale', 3);
  Data.DoAsBoolean(FRandomScale, 'RandomScale');
  Data.DoAsSingle(FMinScaleFactor, 'MinScaleFactor');
  Data.DoAsSingle(FMaxScaleFactor, 'MaxScaleFactor');
  Data.DoAsSingle(FDefaultScaleFactor, 'DefaultScaleFactor');
  Result := True;
end;
{ @end $841D44 }

{ @routine $841E28 TXScaleProperty_LoadFromStruct }
function TXScaleProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsAffineVector(FDefaultScale, 'DefaultScale', 3);
  Data.DoAsBoolean(FRandomScale, 'RandomScale');
  Data.DoAsSingle(FMinScaleFactor, 'MinScaleFactor');
  Data.DoAsSingle(FMaxScaleFactor, 'MaxScaleFactor');
  Data.DoAsSingle(FDefaultScaleFactor, 'DefaultScaleFactor');
  Result := True;
end;
{ @end $841E28 }

{ @routine $841F0C TXScaleProperty_Create }
constructor TXScaleProperty.Create(Owner: TXProperties);
begin
  FDefaultScale := XYZVector;
  inherited Create(Owner);
end;
{ @end $841F0C }

{ @routine $841F60 TXScaleProperty_Destroy }
destructor TXScaleProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $841F60 }

{ @routine $841F88 TXScaleProperty_Assign }
procedure TXScaleProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXScaleProperty) then
    with TXScaleProperty(Source) do
  begin
    Self.FDefaultScale := FDefaultScale;
    Self.FRandomScale := FRandomScale;
    Self.FMinScaleFactor := FMinScaleFactor;
    Self.FMaxScaleFactor := FMaxScaleFactor;
    Self.FDefaultScaleFactor := FDefaultScaleFactor;
  end;
end;
{ @end $841F88 }

{ @routine $841FDC TXScaleProperty_AssignDynamic }
function TXScaleProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXScaleProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXScaleProperty) then
  begin
    Other := TXScaleProperty(Source);
    FDefaultScale := Other.FDefaultScale;
    FRandomScale := Other.FRandomScale;
    FMinScaleFactor := Other.FMinScaleFactor;
    FMaxScaleFactor := Other.FMaxScaleFactor;
    FDefaultScaleFactor := Other.FDefaultScaleFactor;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $841FDC }

{ @routine $842034 TXScaleProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXScaleProperty.GetClassName: AnsiString;
begin
  Result := 'ScaleProperty';
end;
{ @end $842034 }

{ @routine $842060 TXScaleProperty_SaveToBinStream }
procedure TXScaleProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDefaultScale, SizeOf(FDefaultScale));
    Stream.Write(FRandomScale, SizeOf(FRandomScale));
    Stream.Write(FMinScaleFactor, SizeOf(FMinScaleFactor));
    Stream.Write(FMaxScaleFactor, SizeOf(FMaxScaleFactor));
    Stream.Write(FDefaultScaleFactor, SizeOf(FDefaultScaleFactor));
  end;
end;
{ @end $842060 }

{ @routine $8420C4 TXScaleProperty_LoadFromBinStream }
procedure TXScaleProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDefaultScale, SizeOf(FDefaultScale));
    Stream.Read(FRandomScale, SizeOf(FRandomScale));
    Stream.Read(FMinScaleFactor, SizeOf(FMinScaleFactor));
    Stream.Read(FMaxScaleFactor, SizeOf(FMaxScaleFactor));
    Stream.Read(FDefaultScaleFactor, SizeOf(FDefaultScaleFactor));
  end;
end;
{ @end $8420C4 }

{ @routine $842128 TXDirectionUpProperty_SaveToStruct }
function TXDirectionUpProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsVector(FDirection, 'DefaultDirection', 3);
  Data.DoAsVector(FUp, 'DefaultUp', 3);
  Data.DoAsBoolean(FRandomPitch, 'RandomPitchAngle');
  Data.DoAsSingle(FPitch, 'DefaultPitchAngle');
  Data.DoAsSingle(FPitchStep, 'DeltaPitchAngle');
  Data.DoAsBoolean(FRandomTurn, 'RandomRollAngle');
  Data.DoAsSingle(FTurn, 'DefaultRollAngle');
  Data.DoAsSingle(FTurnStep, 'DeltaRollAngle');
  Data.DoAsBoolean(FRandomRoll, 'RandomTurnAngle');
  Data.DoAsSingle(FRoll, 'DefaultTurnAngle');
  Data.DoAsSingle(FRollStep, 'DeltaTurnAngle');
  Result := True;
end;
{ @end $842128 }

{ @routine $84230C TXDirectionUpProperty_LoadFromStruct }
function TXDirectionUpProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsVector(FDirection, 'DefaultDirection', 3);
  Data.DoAsVector(FUp, 'DefaultUp', 3);
  Data.DoAsBoolean(FRandomPitch, 'RandomPitchAngle');
  Data.DoAsSingle(FPitch, 'DefaultPitchAngle');
  Data.DoAsSingle(FPitchStep, 'DeltaPitchAngle');
  Data.DoAsBoolean(FRandomTurn, 'RandomRollAngle');
  Data.DoAsSingle(FTurn, 'DefaultRollAngle');
  Data.DoAsSingle(FTurnStep, 'DeltaRollAngle');
  Data.DoAsBoolean(FRandomRoll, 'RandomTurnAngle');
  Data.DoAsSingle(FRoll, 'DefaultTurnAngle');
  Data.DoAsSingle(FRollStep, 'DeltaTurnAngle');
  Result := True;
end;
{ @end $84230C }

{ @routine $8424F0 TXDirectionUpProperty_Create }
constructor TXDirectionUpProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FDirection := ZHmgVector;
  FUp := YHmgVector;
end;
{ @end $8424F0 }

{ @routine $842548 TXDirectionUpProperty_Destroy }
destructor TXDirectionUpProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $842548 }

{ @routine $842570 TXDirectionUpProperty_Assign }
procedure TXDirectionUpProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXDirectionUpProperty) then
    with TXDirectionUpProperty(Source) do
  begin
    Self.FDirection := FDirection;
    Self.FUp := FUp;
    Self.FRandomPitch := FRandomPitch;
    Self.FPitch := FPitch;
    Self.FPitchStep := FPitchStep;
    Self.FRandomTurn := FRandomTurn;
    Self.FTurn := FTurn;
    Self.FTurnStep := FTurnStep;
    Self.FRandomRoll := FRandomRoll;
    Self.FRoll := FRoll;
    Self.FRollStep := FRollStep;
  end;
end;
{ @end $842570 }

{ @routine $8425EC TXDirectionUpProperty_AssignDynamic }
function TXDirectionUpProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXDirectionUpProperty) then
    with TXDirectionUpProperty(Source) do
  begin
    Self.FDirection := FDirection;
    Self.FUp := FUp;
    Self.FRandomPitch := FRandomPitch;
    Self.FPitch := FPitch;
    Self.FPitchStep := FPitchStep;
    Self.FRandomTurn := FRandomTurn;
    Self.FTurn := FTurn;
    Self.FTurnStep := FTurnStep;
    Self.FRandomRoll := FRandomRoll;
    Self.FRoll := FRoll;
    Self.FRollStep := FRollStep;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8425EC }

{ @routine $842668 TXDirectionUpProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXDirectionUpProperty.GetClassName: AnsiString;
begin
  Result := 'DirectionUpProperty';
end;
{ @end $842668 }

{ @routine $842698 TXDirectionUpProperty_SaveToBinStream }
procedure TXDirectionUpProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FDirection, SizeOf(FDirection));
    Stream.Write(FUp, SizeOf(FUp));
    Stream.Write(FRandomPitch, SizeOf(FRandomPitch));
    Stream.Write(FPitch, SizeOf(FPitch));
    Stream.Write(FPitchStep, SizeOf(FPitchStep));
    Stream.Write(FRandomTurn, SizeOf(FRandomTurn));
    Stream.Write(FTurn, SizeOf(FTurn));
    Stream.Write(FTurnStep, SizeOf(FTurnStep));
    Stream.Write(FRandomRoll, SizeOf(FRandomRoll));
    Stream.Write(FRoll, SizeOf(FRoll));
    Stream.Write(FRollStep, SizeOf(FRollStep));
  end;
end;
{ @end $842698 }

{ @routine $84275C TXDirectionUpProperty_LoadFromBinStream }
procedure TXDirectionUpProperty.LoadFromBinStream(Stream: TStream);
var
  Unused: Single; // The original frame reserves a four-byte local.
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FDirection, SizeOf(FDirection));
    Stream.Read(FUp, SizeOf(FUp));
    Stream.Read(FRandomPitch, SizeOf(FRandomPitch));
    Stream.Read(FPitch, SizeOf(FPitch));
    Stream.Read(FPitchStep, SizeOf(FPitchStep));
    Stream.Read(FRandomTurn, SizeOf(FRandomTurn));
    Stream.Read(FTurn, SizeOf(FTurn));
    Stream.Read(FTurnStep, SizeOf(FTurnStep));
    Stream.Read(FRandomRoll, SizeOf(FRandomRoll));
    Stream.Read(FRoll, SizeOf(FRoll));
    Stream.Read(FRollStep, SizeOf(FRollStep));
  end;
end;
{ @end $84275C }

{ @routine $842820 TXDispersitionProperty_SaveToStruct }
function TXDispersitionProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsBoolean(FRandom, 'RandomDispersition');
  Data.DoAsSingle(FAngle, 'DefaultDispersition');
  Data.DoAsSingle(FMaximumAngle, 'MaxDispersition');
  Result := True;
end;
{ @end $842820 }

{ @routine $8428BC TXDispersitionProperty_LoadFromStruct }
function TXDispersitionProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Data.DoAsBoolean(FRandom, 'RandomDispersition');
  Data.DoAsSingle(FAngle, 'DefaultDispersition');
  Data.DoAsSingle(FMaximumAngle, 'MaxDispersition');
  Result := True;
end;
{ @end $8428BC }

{ @routine $842958 TXDispersitionProperty_Create }
constructor TXDispersitionProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
end;
{ @end $842958 }

{ @routine $842990 TXDispersitionProperty_Destroy }
destructor TXDispersitionProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $842990 }

{ @routine $8429B8 TXDispersitionProperty_Assign }
procedure TXDispersitionProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXDispersitionProperty) then
    with TXDispersitionProperty(Source) do
  begin
    Self.FRandom := FRandom;
    Self.FAngle := FAngle;
    Self.FMaximumAngle := FMaximumAngle;
  end;
end;
{ @end $8429B8 }

{ @routine $8429F4 TXDispersitionProperty_AssignDynamic }
function TXDispersitionProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXDispersitionProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXDispersitionProperty) then
  begin
    Other := TXDispersitionProperty(Source);
    FRandom := Other.FRandom;
    FAngle := Other.FAngle;
    FMaximumAngle := Other.FMaximumAngle;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8429F4 }

{ @routine $842A34 TXDispersitionProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXDispersitionProperty.GetClassName: AnsiString;
begin
  Result := 'DispersitionProperty';
end;
{ @end $842A34 }

{ @routine $842A68 TXDispersitionProperty_SaveToBinStream }
procedure TXDispersitionProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FRandom, SizeOf(FRandom));
    Stream.Write(FAngle, SizeOf(FAngle));
    Stream.Write(FMaximumAngle, SizeOf(FMaximumAngle));
  end;
end;
{ @end $842A68 }

{ @routine $842AB0 TXDispersitionProperty_LoadFromBinStream }
procedure TXDispersitionProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FRandom, SizeOf(FRandom));
    Stream.Read(FAngle, SizeOf(FAngle));
    Stream.Read(FMaximumAngle, SizeOf(FMaximumAngle));
  end;
end;
{ @end $842AB0 }

{ @routine $842AF8 TXOffsetProperty_SaveToStruct }
function TXOffsetProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.DoAsAffineVector(FOffset, 'Offset', 3);
    Data.DoAsBoolean(FAutoOffset, 'AutoOffset');
    Text := OffsetCollideOptionToString(FCollideOption);
    Data.DoAsString(Text, 'OffsetCollideOption');
    Data.DoAsBoolean(FAutoExt, 'AutoExt');
    Data.DoAsBoolean(FAutoPlateauTerrain, 'AutoPlateauTerrain');
    Data.DoAsSingle(FAutoPlateauTerrainRadius, 'AutoPlateauTerrainRadius');
    Data.DoAsBoolean(FAutoNormalizeTerrain, 'AutoNormalizeTerrain');
    Data.DoAsBoolean(FAutoDirectToCenter, 'AutoDirectToCenter');
    Result := True;
  end;
end;
{ @end $842AF8 }

{ @routine $842CA0 TXOffsetProperty_LoadFromStruct }
function TXOffsetProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FCollideOption := ocoTerrain;
    Data.DoAsAffineVector(FOffset, 'Offset', 3);
    Data.DoAsBoolean(FAutoOffset, 'AutoOffset');
    if Data.DoAsString(Text, 'OffsetCollideOption') then FCollideOption := StringToOffsetCollideOption(Text);
    Data.DoAsBoolean(FAutoPlateauTerrain, 'AutoPlateauTerrain');
    Data.DoAsSingle(FAutoPlateauTerrainRadius, 'AutoPlateauTerrainRadius');
    Data.DoAsBoolean(FAutoNormalizeTerrain, 'AutoNormalizeTerrain');
    Data.DoAsBoolean(FAutoDirectToCenter, 'AutoDirectToCenter');
    if not Data.DoAsBoolean(FAutoExt, 'AutoExt') then
      if FAutoPlateauTerrain or FAutoNormalizeTerrain or FAutoDirectToCenter then
        FAutoExt := True
      else
        FAutoExt := False;
    Result := True;
  end;
end;
{ @end $842CA0 }

{ @routine $842E70 TXOffsetProperty_Create }
constructor TXOffsetProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FOffset := NullVector;
  FAutoOffset := False;
  FCollideOption := ocoNone;
  FAutoExt := False;
  FAutoPlateauTerrain := False;
  FAutoPlateauTerrainRadius := 1;
  FAutoNormalizeTerrain := False;
  FAutoDirectToCenter := False;
end;
{ @end $842E70 }

{ @routine $842EDC TXOffsetProperty_Destroy }
destructor TXOffsetProperty.Destroy;
begin
  inherited Destroy;
end;
{ @end $842EDC }

{ @routine $842F04 TXOffsetProperty_Assign }
procedure TXOffsetProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXOffsetProperty) then
    with TXOffsetProperty(Source) do
  begin
    Self.FOffset := FOffset;
    Self.FAutoOffset := FAutoOffset;
    Self.FCollideOption := FCollideOption;
    Self.FAutoPlateauTerrain := FAutoPlateauTerrain;
    Self.FAutoPlateauTerrainRadius := FAutoPlateauTerrainRadius;
    Self.FAutoNormalizeTerrain := FAutoNormalizeTerrain;
    Self.FAutoDirectToCenter := FAutoDirectToCenter;
    Self.FAutoExt := FAutoExt;
  end;
end;
{ @end $842F04 }

{ @routine $842F6C TXOffsetProperty_AssignDynamic }
function TXOffsetProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
var
  Other: TXOffsetProperty;
begin
  if not FStatic and (Source <> Self) and (Source is TXOffsetProperty) then
  begin
    Other := TXOffsetProperty(Source);
    FOffset := Other.FOffset;
    FAutoOffset := Other.FAutoOffset;
    FCollideOption := Other.FCollideOption;
    FAutoPlateauTerrain := Other.FAutoPlateauTerrain;
    FAutoPlateauTerrainRadius := Other.FAutoPlateauTerrainRadius;
    FAutoNormalizeTerrain := Other.FAutoNormalizeTerrain;
    FAutoDirectToCenter := Other.FAutoDirectToCenter;
    FAutoExt := Other.FAutoExt;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $842F6C }

{ @routine $842FD8 TXOffsetProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXOffsetProperty.GetClassName: AnsiString;
begin
  Result := 'OffsetProperty';
end;
{ @end $842FD8 }

{ @routine $843004 TXOffsetProperty_SaveToBinStream }
procedure TXOffsetProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FOffset, SizeOf(FOffset));
    Stream.Write(FAutoOffset, SizeOf(FAutoOffset));
    Stream.Write(FCollideOption, SizeOf(FCollideOption));
    Stream.Write(FAutoPlateauTerrain, SizeOf(FAutoPlateauTerrain));
    Stream.Write(FAutoPlateauTerrainRadius, SizeOf(FAutoPlateauTerrainRadius));
    Stream.Write(FAutoNormalizeTerrain, SizeOf(FAutoNormalizeTerrain));
    Stream.Write(FAutoDirectToCenter, SizeOf(FAutoDirectToCenter));
    Stream.Write(FAutoExt, SizeOf(FAutoExt));
  end;
end;
{ @end $843004 }

{ @routine $843098 TXOffsetProperty_LoadFromBinStream }
procedure TXOffsetProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FOffset, SizeOf(FOffset));
    Stream.Read(FAutoOffset, SizeOf(FAutoOffset));
    Stream.Read(FCollideOption, SizeOf(FCollideOption));
    Stream.Read(FAutoPlateauTerrain, SizeOf(FAutoPlateauTerrain));
    Stream.Read(FAutoPlateauTerrainRadius, SizeOf(FAutoPlateauTerrainRadius));
    Stream.Read(FAutoNormalizeTerrain, SizeOf(FAutoNormalizeTerrain));
    Stream.Read(FAutoDirectToCenter, SizeOf(FAutoDirectToCenter));
    Stream.Read(FAutoExt, SizeOf(FAutoExt));
  end;
end;
{ @end $843098 }

{ @routine $84312C TXChildProperty_SaveToStruct }
function TXChildProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Data.DoAsString(FBaseName, 'BaseName');
    Data.DoAsString(FRaceName, 'RaceName');
    Data.DoAsString(FDefaultMeshName, 'DefaultMeshName');
    Data.DoAsBoolean(FRandomMeshName, 'RandomMeshName');
    Data.DoAsStrings(FMesh, 'Mesh', False);
    Data.DoAsString(FDefaultMaterialName, 'DefaultMaterialName');
    Data.DoAsBoolean(FRandomMaterialName, 'RandomMaterialName');
    Data.DoAsStrings(FMaterials, 'Materials', False);
    Text := cTXChildOption[FOption];
    Data.DoAsString(Text, 'Option');
    Data.DoAsString(FStartStateName, 'StartStateName');
    Data.DoAsBoolean(FUseable, 'Useable');
    Result := True;
  end;
end;
{ @end $84312C }

{ @routine $84332C TXChildProperty_LoadFromStruct }
function TXChildProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Flag: Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  if Data.DoAsString(Text, 'BaseName') then FBaseName := Text;
  if Data.DoAsString(Text, 'RaceName') then FRaceName := Text;
  if Data.DoAsString(Text, 'DefaultMeshName') then FDefaultMeshName := Text
  else FDefaultMeshName := '';
  if Data.DoAsBoolean(Flag, 'RandomMeshName') then FRandomMeshName := Flag
  else FRandomMeshName := False;
  Data.DoAsStrings(FMesh, 'Mesh', False);
  if Data.DoAsString(Text, 'DefaultMaterialName') then FDefaultMaterialName := Text
  else FDefaultMaterialName := '';
  if Data.DoAsBoolean(Flag, 'RandomMaterialName') then FRandomMaterialName := Flag
  else FRandomMaterialName := False;
  Data.DoAsStrings(FMaterials, 'Materials', False);
  if Data.DoAsString(Text, 'Option') then FOption := TXChildOption(GetEnumByName(cTXChildOption, Text, Ord(FOption)));
  if Data.DoAsString(Text, 'StartStateName') then FStartStateName := Text;
  if Data.DoAsBoolean(Flag, 'Useable') then FUseable := Flag;
  Result := True;
end;
{ @end $84332C }

procedure TXChildProperty.SetMeshes(Value: TStrings);
begin
  FMesh.Assign(Value);
end;

procedure TXChildProperty.SetMaterials(Value: TStrings);
begin
  FMaterials.Assign(Value);
end;

{ @routine $8435C4 TXChildProperty_Create }
constructor TXChildProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FMesh := TStringList.Create;
  FMaterials := TStringList.Create;
end;
{ @end $8435C4 }

{ @routine $843618 TXChildProperty_Destroy }
destructor TXChildProperty.Destroy;
begin
  FMesh.Destroy;
  FMaterials.Destroy;
  inherited Destroy;
end;
{ @end $843618 }

{ @routine $843654 TXChildProperty_Assign }
procedure TXChildProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXChildProperty) then
    with TXChildProperty(Source) do
  begin
    Self.FBaseName := FBaseName;
    Self.FRaceName := FRaceName;
    Self.FDefaultMeshName := FDefaultMeshName;
    Self.FRandomMeshName := FRandomMeshName;
    Self.FMesh.Assign(FMesh);
    Self.FDefaultMaterialName := FDefaultMaterialName;
    Self.FRandomMaterialName := FRandomMaterialName;
    Self.FMaterials.Assign(FMaterials);
    Self.FOption := FOption;
    Self.FStartStateName := FStartStateName;
    Self.FUseable := FUseable;
  end;
end;
{ @end $843654 }

{ @routine $8436E4 TXChildProperty_AssignDynamic }
function TXChildProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXChildProperty) then
    with TXChildProperty(Source) do
  begin
    Self.FBaseName := FBaseName;
    Self.FRaceName := FRaceName;
    Self.FDefaultMeshName := FDefaultMeshName;
    Self.FRandomMeshName := FRandomMeshName;
    Self.FMesh.Assign(FMesh);
    Self.FDefaultMaterialName := FDefaultMaterialName;
    Self.FRandomMaterialName := FRandomMaterialName;
    Self.FMaterials.Assign(FMaterials);
    Self.FOption := FOption;
    Self.FStartStateName := FStartStateName;
    Self.FUseable := FUseable;
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8436E4 }

{ @routine $84377C TXChildProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXChildProperty.GetClassName: AnsiString;
begin
  Result := 'ChildProperty';
end;
{ @end $84377C }

{ @routine $8437A8 TXChildProperty_SaveToBinStream }
procedure TXChildProperty.SaveToBinStream(Stream: TStream);
var
  I, Count: Integer;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    SaveStrStream(Stream, FBaseName);
    SaveStrStream(Stream, FRaceName);
    SaveStrStream(Stream, FDefaultMeshName);
    Stream.Write(FRandomMeshName, SizeOf(FRandomMeshName));
    Count := FMesh.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
      SaveStrStream(Stream, FMesh[I]);
    SaveStrStream(Stream, FDefaultMaterialName);
    Stream.Write(FRandomMaterialName, SizeOf(FRandomMaterialName));
    Count := FMaterials.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
      SaveStrStream(Stream, FMaterials[I]);
    Stream.Write(FOption, SizeOf(FOption));
    SaveStrStream(Stream, FStartStateName);
    Stream.Write(FUseable, SizeOf(FUseable));
  end;
end;
{ @end $8437A8 }

{ @routine $843910 TXChildProperty_LoadFromBinStream }
procedure TXChildProperty.LoadFromBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FMesh.Clear;
    FMaterials.Clear;
    FBaseName := LoadStrStream(Stream);
    FRaceName := LoadStrStream(Stream);
    FDefaultMeshName := LoadStrStream(Stream);
    Stream.Read(FRandomMeshName, SizeOf(FRandomMeshName));
    Stream.Read(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FMesh.Add(Text);
    end;
    FDefaultMaterialName := LoadStrStream(Stream);
    Stream.Read(FRandomMaterialName, SizeOf(FRandomMaterialName));
    Stream.Read(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FMaterials.Add(Text);
    end;
    Stream.Read(FOption, SizeOf(FOption));
    FStartStateName := LoadStrStream(Stream);
    Stream.Read(FUseable, SizeOf(FUseable));
  end;
end;
{ @end $843910 }

{ @routine $843A80 TXMeshChildrenProperty_SaveToStruct }
function TXMeshChildrenProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Children := Data.AddChild('Children');
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(Children.AddChild(IntToStr(I)));
    Result := True;
  end;
end;
{ @end $843A80 }

{ @routine $843B34 TXMeshChildrenProperty_LoadFromStruct }
function TXMeshChildrenProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Clear;
  Children := Data.GetChild('Children');
  if Children <> nil then
    for I := 0 to Children.GetCount - 1 do
      Add.LoadFromStruct(Children.GetChildByIndex(I));
  Result := True;
end;
{ @end $843B34 }

{ @routine $843BAC TXMeshChildrenProperty_SetChildren }
procedure TXMeshChildrenProperty.SetChildren(Items: TPersistentObjectList);
var
  I: Integer;
  Item: TXChildProperty;
begin
  if Items <> nil then
  begin
    Clear;
    for I := 0 to Items.Count - 1 do
      if Items[I] <> nil then
        begin
          Item := Add;
          Item.Assign(TXBaseProperty(Items[I]));
        end;
  end;
end;
{ @end $843BAC }

{ @routine $843C00 TXMeshChildrenProperty_Create }
constructor TXMeshChildrenProperty.Create(Owner: TXProperties);
begin
  FChildren := TPersistentObjectList.Create;
  inherited Create(Owner);
end;
{ @end $843C00 }

{ @routine $843C4C TXMeshChildrenProperty_Destroy }
destructor TXMeshChildrenProperty.Destroy;
begin
  Clear;
  FChildren.Destroy;
  inherited Destroy;
end;
{ @end $843C4C }

{ @routine $843C84 TXMeshChildrenProperty_Assign }
procedure TXMeshChildrenProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXMeshChildrenProperty) then
    with TXMeshChildrenProperty(Source) do
    begin
      Self.SetChildren(FChildren);
    end;
end;
{ @end $843C84 }

{ @routine $843CB8 TXMeshChildrenProperty_AssignDynamic }
function TXMeshChildrenProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXMeshChildrenProperty) then
    with TXMeshChildrenProperty(Source) do
    begin
      Self.SetChildren(FChildren);
      Result := True;
    end
  else Result := False;
end;
{ @end $843CB8 }

{ @routine $843CF0 TXMeshChildrenProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXMeshChildrenProperty.GetClassName: AnsiString;
begin
  Result := 'MeshChildrenProperty';
end;
{ @end $843CF0 }

{ @routine $843D24 TXMeshChildrenProperty_SaveToBinStream }
procedure TXMeshChildrenProperty.SaveToBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Item: TXChildProperty;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    ItemCount := Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to Count - 1 do
    begin
      Item := Get(I);
      if Item <> nil then Item.SaveToBinStream(Stream);
    end;
  end;
end;
{ @end $843D24 }

{ @routine $843D8C TXMeshChildrenProperty_LoadFromBinStream }
procedure TXMeshChildrenProperty.LoadFromBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Item: TXChildProperty;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Item := Add;
      Item.LoadFromBinStream(Stream);
    end;
  end;
end;
{ @end $843D8C }

{ @routine $843DE0 TXMeshChildrenProperty_Add }
function TXMeshChildrenProperty.Add: TXChildProperty;
begin
  Result := TXChildProperty.Create(FOwner);
  FChildren.Add(Result);
end;
{ @end $843DE0 }

{ @routine $843E04 TXMeshChildrenProperty_Get }
function TXMeshChildrenProperty.Get(Index: Integer): TXChildProperty;
begin
  if (Index >= 0) and (Index < FChildren.Count) then
    Result := TXChildProperty(FChildren[Index])
  else
    Result := nil;
end;
{ @end $843E04 }

procedure TXMeshChildrenProperty.Delete(Index: Integer);
var
  Item: TXChildProperty;
begin
  Item := Get(Index);
  if Item <> nil then
  begin
    Item.Destroy;
    FChildren.Remove(Item);
  end;
end;

{ @routine $843E28 TXMeshChildrenProperty_Clear }
procedure TXMeshChildrenProperty.Clear;
var
  I: Integer;
  Child: TXChildProperty;
begin
  for I := 0 to FChildren.Count - 1 do
  begin
    Child := Get(I);
    Child.Destroy;
  end;
  FChildren.Clear;
end;
{ @end $843E28 }

{ @routine $843E5C TXMeshChildrenProperty_Count }
function TXMeshChildrenProperty.Count: Integer;
begin
  Result := FChildren.Count;
end;
{ @end $843E5C }

{ @routine $843E64 TXAutoChildrenProperty_SaveToStruct }
function TXAutoChildrenProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Children := Data.AddChild('Mesh');
    for I := 0 to Count - 1 do
      Get(I).SaveToStruct(Children.AddChild(IntToStr(I)));
    Data.WriteAsBoolean('Custom', FCustom);
    Result := True;
  end;
end;
{ @end $843E64 }

{ @routine $843F38 TXAutoChildrenProperty_LoadFromStruct }
function TXAutoChildrenProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Children: TOSWParserStruct;
  I: Integer;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  Clear;
  Children := Data.GetChild('Mesh');
  if Children <> nil then
    for I := 0 to Children.GetCount - 1 do
      Add.LoadFromStruct(Children.GetChildByIndex(I));
  FCustom := Data.ReadAsBoolean('Custom', FCustom);
  Result := True;
end;
{ @end $843F38 }

{ @routine $843FE0 TXAutoChildrenProperty_Create }
constructor TXAutoChildrenProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FMeshList := TPersistentObjectList.Create;
  FCustom := False;
end;
{ @end $843FE0 }

{ @routine $844028 TXAutoChildrenProperty_Destroy }
destructor TXAutoChildrenProperty.Destroy;
begin
  Clear;
  FMeshList.Destroy;
  inherited Destroy;
end;
{ @end $844028 }

{ @routine $844060 TXAutoChildrenProperty_Assign }
procedure TXAutoChildrenProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXAutoChildrenProperty) then
    with TXAutoChildrenProperty(Source) do
    begin
      Self.SetMeshList(FMeshList);
      Self.FCustom := FCustom;
    end;
end;
{ @end $844060 }

{ @routine $84409C TXAutoChildrenProperty_AssignDynamic }
function TXAutoChildrenProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXAutoChildrenProperty) then
    with TXAutoChildrenProperty(Source) do
    begin
      Self.SetMeshList(FMeshList);
      Self.FCustom := FCustom;
      Result := True;
    end
  else Result := False;
end;
{ @end $84409C }

{ @routine $8440DC TXAutoChildrenProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXAutoChildrenProperty.GetClassName: AnsiString;
begin
  Result := 'AutoChildrenProperty';
end;
{ @end $8440DC }

{ @routine $844110 TXAutoChildrenProperty_SaveToBinStream }
procedure TXAutoChildrenProperty.SaveToBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Item: TXMeshChildrenProperty;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    ItemCount := Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to Count - 1 do
    begin
      Item := Get(I);
      if Item <> nil then Item.SaveToBinStream(Stream);
    end;
    Stream.Write(FCustom, SizeOf(FCustom));
  end;
end;
{ @end $844110 }

{ @routine $844188 TXAutoChildrenProperty_LoadFromBinStream }
procedure TXAutoChildrenProperty.LoadFromBinStream(Stream: TStream);
var
  ItemCount, I: Integer;
  Item: TXMeshChildrenProperty;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Item := Add;
      Item.LoadFromBinStream(Stream);
    end;
    Stream.Read(FCustom, SizeOf(FCustom));
  end;
end;
{ @end $844188 }

{ @routine $8441E0 TXAutoChildrenProperty_SetMeshList }
procedure TXAutoChildrenProperty.SetMeshList(Items: TPersistentObjectList);
var
  I: Integer;
  Item: TXMeshChildrenProperty;
begin
  if Items <> nil then
  begin
    Clear;
    for I := 0 to Items.Count - 1 do
      if Items[I] <> nil then
        begin
          Item := Add;
          Item.Assign(TXBaseProperty(Items[I]));
        end;
  end;
end;
{ @end $8441E0 }

{ @routine $844234 TXAutoChildrenProperty_Add }
function TXAutoChildrenProperty.Add: TXMeshChildrenProperty;
begin
  Result := TXMeshChildrenProperty.Create(FOwner);
  FMeshList.Add(Result);
end;
{ @end $844234 }

{ @routine $844258 TXAutoChildrenProperty_Get }
function TXAutoChildrenProperty.Get(Index: Integer): TXMeshChildrenProperty;
begin
  if (Index >= 0) and (Index < FMeshList.Count) then
    Result := TXMeshChildrenProperty(FMeshList[Index])
  else
    Result := nil;
end;
{ @end $844258 }

procedure TXAutoChildrenProperty.Delete(Index: Integer);
var
  Item: TXMeshChildrenProperty;
begin
  Item := Get(Index);
  if Item <> nil then
  begin
    Item.Destroy;
    FMeshList.Remove(Item);
  end;
end;

{ @routine $84427C TXAutoChildrenProperty_Clear }
procedure TXAutoChildrenProperty.Clear;
var
  I: Integer;
  Child: TXMeshChildrenProperty;
begin
  for I := 0 to FMeshList.Count - 1 do
  begin
    Child := Get(I);
    Child.Destroy;
  end;
  FMeshList.Clear;
end;
{ @end $84427C }

{ @routine $8442B0 TXAutoChildrenProperty_Count }
function TXAutoChildrenProperty.Count: Integer;
begin
  Result := FMeshList.Count;
end;
{ @end $8442B0 }

{ @routine $8442B8 TXSelectionProperty_SaveToStruct }
function TXSelectionProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Color: TVector;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Text := cTXSelectionOption[FSelectionOption];
    Data.DoAsString(Text, 'SelectionOption');
    Data.DoAsSingle(FSelectionSize, 'SelectionSize');
    Data.DoAsSingle(FSelectionOffsetY, 'SelectionOffsetY');
    Data.DoAsBoolean(FSelectionAutoScale, 'SelectionAutoScale');
    Data.DoAsBoolean(FSelectionTerrainCollide, 'SelectionTerrainCollide');
    Data.DoAsSingle(FSelectionWidth, 'SelectionWidth');
    Color := FSelectionColor.Channels;
    Data.DoAsColor(Color, 'SelectionColor', 4);
    Data.WriteAsString('MaterialName', FMaterialName);
    Data.WriteAsString('MaterialLibraryName', FMaterialLibraryName);
    Result := True;
  end;
end;
{ @end $8442B8 }

{ @routine $8444B0 TXSelectionProperty_LoadFromStruct }
function TXSelectionProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Color: TVector;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    if Data.DoAsString(Text, 'SelectionOption') then
      FSelectionOption := TXSelectionOption(GetEnumByName(cTXSelectionOption, Text, Ord(FSelectionOption)));
    Data.DoAsSingle(FSelectionSize, 'SelectionSize');
    Data.DoAsSingle(FSelectionOffsetY, 'SelectionOffsetY');
    Data.DoAsBoolean(FSelectionAutoScale, 'SelectionAutoScale');
    Data.DoAsBoolean(FSelectionTerrainCollide, 'SelectionTerrainCollide');
    Data.DoAsSingle(FSelectionWidth, 'SelectionWidth');
    FSelectionColor.SetColorVector(Data.ReadAsColor('SelectionColor', NullHmgVector, 4));
    FMaterialName := Data.ReadAsString('MaterialName', '');
    FMaterialLibraryName := Data.ReadAsString('MaterialLibraryName', '');
    Result := True;
  end;
end;
{ @end $8444B0 }

{ @routine $8446E0 TXSelectionProperty_SetSelectionColor }
procedure TXSelectionProperty.SetSelectionColor(Value: TOSWColor);
begin
  FSelectionColor.Assign(Value);
end;
{ @end $8446E0 }

{ @routine $8446EC TXSelectionProperty_Create }
constructor TXSelectionProperty.Create(Owner: TXProperties);
begin
  inherited Create(Owner);
  FSelectionColor := TOSWColor.Create(nil);
  FMaterial := TOSWMaterial.Create(nil);
end;
{ @end $8446EC }

{ @routine $844744 TXSelectionProperty_Destroy }
destructor TXSelectionProperty.Destroy;
begin
  FSelectionColor.Destroy;
  FMaterial.Destroy;
  inherited Destroy;
end;
{ @end $844744 }

{ @routine $844780 TXSelectionProperty_Assign }
procedure TXSelectionProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXSelectionProperty) then
    with TXSelectionProperty(Source) do
  begin
    Self.FSelectionOption := FSelectionOption;
    Self.FSelectionSize := FSelectionSize;
    Self.FSelectionOffsetY := FSelectionOffsetY;
    Self.FSelectionAutoScale := FSelectionAutoScale;
    Self.FSelectionTerrainCollide := FSelectionTerrainCollide;
    Self.FSelectionWidth := FSelectionWidth;
    Self.FSelectionColor.Assign(FSelectionColor);
    Self.FMaterialName := FMaterialName;
    Self.FMaterialLibraryName := FMaterialLibraryName;
    Self.FMaterial.Assign(FMaterial);
  end;
end;
{ @end $844780 }

{ @routine $8447FC TXSelectionProperty_AssignDynamic }
function TXSelectionProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXSelectionProperty) then
    with TXSelectionProperty(Source) do
  begin
    Self.FSelectionOption := FSelectionOption;
    Self.FSelectionSize := FSelectionSize;
    Self.FSelectionOffsetY := FSelectionOffsetY;
    Self.FSelectionAutoScale := FSelectionAutoScale;
    Self.FSelectionTerrainCollide := FSelectionTerrainCollide;
    Self.FSelectionWidth := FSelectionWidth;
    Self.FSelectionColor.Assign(FSelectionColor);
    Self.FMaterialName := FMaterialName;
    Self.FMaterialLibraryName := FMaterialLibraryName;
    Self.FMaterial.Assign(FMaterial);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $8447FC }

{ @routine $84487C TXSelectionProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXSelectionProperty.GetClassName: AnsiString;
begin
  Result := 'SelectionProperty';
end;
{ @end $84487C }

{ @routine $8448AC TXSelectionProperty_SaveToBinStream }
procedure TXSelectionProperty.SaveToBinStream(Stream: TStream);
var
  Component: Single;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FSelectionOption, SizeOf(FSelectionOption));
    Stream.Write(FSelectionSize, SizeOf(FSelectionSize));
    Stream.Write(FSelectionOffsetY, SizeOf(FSelectionOffsetY));
    Stream.Write(FSelectionAutoScale, SizeOf(FSelectionAutoScale));
    Stream.Write(FSelectionTerrainCollide, SizeOf(FSelectionTerrainCollide));
    Stream.Write(FSelectionWidth, SizeOf(FSelectionWidth));
    Component := FSelectionColor.Channels[3];
    Stream.Write(Component, SizeOf(Component));
    Component := FSelectionColor.Channels[2];
    Stream.Write(Component, SizeOf(Component));
    Component := FSelectionColor.Channels[1];
    Stream.Write(Component, SizeOf(Component));
    Component := FSelectionColor.Channels[0];
    Stream.Write(Component, SizeOf(Component));
    SaveStrStream(Stream, FMaterialName);
    SaveStrStream(Stream, FMaterialLibraryName);
  end;
end;
{ @end $8448AC }

{ @routine $844994 TXSelectionProperty_LoadFromBinStream }
procedure TXSelectionProperty.LoadFromBinStream(Stream: TStream);
var
  Component: Single;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FSelectionOption, SizeOf(FSelectionOption));
    Stream.Read(FSelectionSize, SizeOf(FSelectionSize));
    Stream.Read(FSelectionOffsetY, SizeOf(FSelectionOffsetY));
    Stream.Read(FSelectionAutoScale, SizeOf(FSelectionAutoScale));
    Stream.Read(FSelectionTerrainCollide, SizeOf(FSelectionTerrainCollide));
    Stream.Read(FSelectionWidth, SizeOf(FSelectionWidth));
    Stream.Read(Component, SizeOf(Component));
    FSelectionColor.SetColorComponent(3, Component);
    Stream.Read(Component, SizeOf(Component));
    FSelectionColor.SetColorComponent(2, Component);
    Stream.Read(Component, SizeOf(Component));
    FSelectionColor.SetColorComponent(1, Component);
    Stream.Read(Component, SizeOf(Component));
    FSelectionColor.SetColorComponent(0, Component);
    FMaterialName := LoadStrStream(Stream);
    FMaterialLibraryName := LoadStrStream(Stream);
  end;
end;
{ @end $844994 }

{ @routine $844AEC TXDecalProperty_SaveToStruct }
function TXDecalProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited SaveToStruct(Data) then Exit;
  Data.DoAsBoolean(FRandomDecal, 'RandomDecal');
  Data.DoAsString(FDefaultDecalName, 'DefaultDecalName');
  Data.DoAsBoolean(FAutoDestroyDecal, 'AutoDestroyDecal');
  Data.DoAsStrings(FDecalLibraryNames, 'DecalLibraryNames', False);
  Result := True;
end;
{ @end $844AEC }

{ @routine $844BB0 TXDecalProperty_LoadFromStruct }
function TXDecalProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
begin
  Result := False;
  if not inherited LoadFromStruct(Data) then Exit;
  FDecalLibraryNames.Clear;
  Data.DoAsBoolean(FRandomDecal, 'RandomDecal');
  Data.DoAsString(FDefaultDecalName, 'DefaultDecalName');
  Data.DoAsBoolean(FAutoDestroyDecal, 'AutoDestroyDecal');
  Data.DoAsStrings(FDecalLibraryNames, 'DecalLibraryNames', False);
  Result := True;
end;
{ @end $844BB0 }

{ @routine $844C7C TXDecalProperty_SetDecalLibraryNames }
procedure TXDecalProperty.SetDecalLibraryNames(Value: TStrings);
begin
  FDecalLibraryNames.Assign(Value);
end;
{ @end $844C7C }

{ @routine $844C8C TXDecalProperty_Create }
constructor TXDecalProperty.Create(Owner: TXProperties);
begin
  FDecalLibraryNames := TStringList.Create;
  inherited Create(Owner);
end;
{ @end $844C8C }

{ @routine $844CD8 TXDecalProperty_Destroy }
destructor TXDecalProperty.Destroy;
begin
  FDecalLibraryNames.Destroy;
  inherited Destroy;
end;
{ @end $844CD8 }

{ @routine $844D08 TXDecalProperty_Assign }
procedure TXDecalProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXDecalProperty) then
    with TXDecalProperty(Source) do
  begin
    Self.FRandomDecal := FRandomDecal;
    Self.FDefaultDecalName := FDefaultDecalName;
    Self.FAutoDestroyDecal := FAutoDestroyDecal;
    Self.FDecalLibraryNames.Assign(FDecalLibraryNames);
  end;
end;
{ @end $844D08 }

{ @routine $844D58 TXDecalProperty_AssignDynamic }
function TXDecalProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXDecalProperty) then
    with TXDecalProperty(Source) do
  begin
    Self.FRandomDecal := FRandomDecal;
    Self.FDefaultDecalName := FDefaultDecalName;
    Self.FAutoDestroyDecal := FAutoDestroyDecal;
    Self.FDecalLibraryNames.Assign(FDecalLibraryNames);
    Result := True;
  end
  else
    Result := False;
end;
{ @end $844D58 }

{ @routine $844DA8 TXDecalProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXDecalProperty.GetClassName: AnsiString;
begin
  Result := 'DecalProperty';
end;
{ @end $844DA8 }

{ @routine $844DD4 TXDecalProperty_SaveToBinStream }
procedure TXDecalProperty.SaveToBinStream(Stream: TStream);
var
  I, Count: Integer;
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    Stream.Write(FRandomDecal, SizeOf(FRandomDecal));
    SaveStrStream(Stream, FDefaultDecalName);
    Stream.Write(FAutoDestroyDecal, SizeOf(FAutoDestroyDecal));
    Count := FDecalLibraryNames.Count;
    Stream.Write(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
      SaveStrStream(Stream, FDecalLibraryNames[I]);
  end;
end;
{ @end $844DD4 }

{ @routine $844E9C TXDecalProperty_LoadFromBinStream }
procedure TXDecalProperty.LoadFromBinStream(Stream: TStream);
var
  Count, I: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    Stream.Read(FRandomDecal, SizeOf(FRandomDecal));
    FDefaultDecalName := LoadStrStream(Stream);
    Stream.Read(FAutoDestroyDecal, SizeOf(FAutoDestroyDecal));
    FDecalLibraryNames.Clear;
    Stream.Read(Count, SizeOf(Count));
    for I := 0 to Count - 1 do
    begin
      Text := LoadStrStream(Stream);
      FDecalLibraryNames.Add(Text);
    end;
  end;
end;
{ @end $844E9C }

{ @routine $844F5C TXCmdsProperty_SaveToStruct }
function TXCmdsProperty.SaveToStruct(Data: TOSWParserStruct): Boolean;
var
  Text: AnsiString;
  Number: Integer;
  Flag: Boolean;
  I: Integer;
  Commands, Entry: TOSWParserStruct;
  Cmd: TXCmd;
begin
  Result := False;
  if inherited SaveToStruct(Data) then
  begin
    Number := FCmds.GetDefaultCmdIndex;
    Data.DoAsInteger(Number, 'DefaultCmd');
    Commands := Data.AddChild('Cmd');
    for I := 0 to FCmds.Count - 1 do
    begin
      Entry := Commands.AddChild('*');
      Cmd := FCmds.GetItems(I);
      Text := Cmd.FName;
      Entry.DoAsString(Text, 'Name');
      Number := Cmd.FID;
      Entry.DoAsInteger(Number, 'ID');
      Text := Cmd.FButtonName;
      Entry.DoAsString(Text, 'ButtonName');
      Flag := Cmd.FEnable;
      Entry.DoAsBoolean(Flag, 'Enable');
      Flag := Cmd.FVisible;
      Entry.DoAsBoolean(Flag, 'Visible');
      Flag := Cmd.FNeedTargetArrowLine;
      Entry.DoAsBoolean(Flag, 'NeedTargetArrowLine');
      Flag := Cmd.FNeedTargetStretchLine;
      Entry.DoAsBoolean(Flag, 'NeedTargetStretchLine');
      Flag := Cmd.FNeedTargetUnit;
      Entry.DoAsBoolean(Flag, 'NeedTargetUnit');
      Flag := Cmd.FNeedTargetPlayableUnit;
      Entry.DoAsBoolean(Flag, 'NeedTargetPlayableUnit');
      Flag := Cmd.FNeedTargetFriendUnit;
      Entry.DoAsBoolean(Flag, 'NeedTargetFriendUnit');
      Flag := Cmd.FNeedTargetEnemyUnit;
      Entry.DoAsBoolean(Flag, 'NeedTargetEnemyUnit');
      Flag := Cmd.FNeedTargetTerrain;
      Entry.DoAsBoolean(Flag, 'NeedTargetTerrain');
      Flag := Cmd.FNeedTargetWater;
      Entry.DoAsBoolean(Flag, 'NeedTargetWater');
      Flag := Cmd.FNeedTargetSky;
      Entry.DoAsBoolean(Flag, 'NeedTargetSky');
      Commands.DoAsStrings(Cmd.FNeedTargetClassificationUnits, 'NeedTargetClassificationUnits', False);
      Commands.DoAsStrings(Cmd.FNeedTargetBaseNameUnits, 'NeedTargetBaseNameUnits', False);
      Commands.DoAsStrings(Cmd.FNeedChildrenBaseNameUnits, 'NeedChildrenBaseNameUnits', False);
      Number := Cmd.FParentIndex;
      Entry.DoAsInteger(Number, 'ParentIndex');
      Number := Cmd.FPriority;
      Entry.DoAsInteger(Number, 'Priority');
      Flag := Cmd.FHasChildren;
      Entry.DoAsBoolean(Flag, 'HasChildren');
      Entry.WriteAsStrings('Hint', Cmd.FHint, True);
      Entry.WriteAsStrings('Description', Cmd.FDescription, True);
      Text := Cmd.FHotKey;
      Entry.DoAsString(Text, 'HotKey');
      Text := Cmd.FStateName;
      Entry.DoAsString(Text, 'StateName');
      Flag := Cmd.FStateRun;
      Entry.DoAsBoolean(Flag, 'StateRun');
    end;
  end;
end;
{ @end $844F5C }

{ @routine $8454A8 TXCmdsProperty_LoadFromStruct }
function TXCmdsProperty.LoadFromStruct(Data: TOSWParserStruct): Boolean;
var
  Number, I: Integer;
  Commands, Entry: TOSWParserStruct;
  Cmd: TXCmd;
begin
  Result := False;
  if inherited LoadFromStruct(Data) then
  begin
    FCmds.Clear;
    if Data.DoAsInteger(Number, 'DefaultCmd') then FCmds.SetDefaultCmdIndex(Number);
    Commands := Data.GetChild('Cmd');
    if Commands <> nil then
      for I := 0 to Commands.GetCount - 1 do
      begin
        Entry := Commands.GetChildByIndex(I);
        Cmd := FCmds.Add;
        Cmd.FName := Entry.ReadAsString('Name', Cmd.FName);
        Cmd.FID := Entry.ReadAsInteger('ID', Cmd.FID);
        Cmd.FButtonName := Entry.ReadAsString('ButtonName', Cmd.FButtonName);
        Cmd.FEnable := Entry.ReadAsBoolean('Enable', Cmd.FEnable);
        Cmd.FVisible := Entry.ReadAsBoolean('Visible', Cmd.FVisible);
        Cmd.FNeedTargetArrowLine := Entry.ReadAsBoolean('NeedTargetArrowLine', Cmd.FNeedTargetArrowLine);
        Cmd.FNeedTargetStretchLine := Entry.ReadAsBoolean('NeedTargetStretchLine', Cmd.FNeedTargetStretchLine);
        Cmd.FNeedTargetUnit := Entry.ReadAsBoolean('NeedTargetUnit', Cmd.FNeedTargetUnit);
        Cmd.FNeedTargetPlayableUnit := Entry.ReadAsBoolean('NeedTargetPlayableUnit', Cmd.FNeedTargetPlayableUnit);
        Cmd.FNeedTargetFriendUnit := Entry.ReadAsBoolean('NeedTargetFriendUnit', Cmd.FNeedTargetFriendUnit);
        Cmd.FNeedTargetEnemyUnit := Entry.ReadAsBoolean('NeedTargetEnemyUnit', Cmd.FNeedTargetEnemyUnit);
        Cmd.FNeedTargetTerrain := Entry.ReadAsBoolean('NeedTargetTerrain', Cmd.FNeedTargetTerrain);
        Cmd.FNeedTargetWater := Entry.ReadAsBoolean('NeedTargetWater', Cmd.FNeedTargetWater);
        Cmd.FNeedTargetSky := Entry.ReadAsBoolean('NeedTargetSky', Cmd.FNeedTargetSky);
        Cmd.FParentIndex := Entry.ReadAsInteger('ParentIndex', Cmd.FParentIndex);
        Cmd.FPriority := Entry.ReadAsInteger('Priority', Cmd.FPriority);
        Cmd.FHasChildren := Entry.ReadAsBoolean('HasChildren', Cmd.FHasChildren);
        Cmd.FHotKey := Entry.ReadAsString('HotKey', Cmd.FHotKey);
        Cmd.FStateName := Entry.ReadAsString('StateName', Cmd.FStateName);
        Cmd.FStateRun := Entry.ReadAsBoolean('StateRun', Cmd.FStateRun);
        Cmd.FHint := Entry.ReadAsStrings('Hint', '', True);
        Cmd.FDescription := Entry.ReadAsStrings('Description', '', True);
        Cmd.FNeedTargetClassificationUnits.Clear;
        Commands.DoAsStrings(Cmd.FNeedTargetClassificationUnits, 'NeedTargetClassificationUnits', False);
        Cmd.FNeedTargetBaseNameUnits.Clear;
        Commands.DoAsStrings(Cmd.FNeedTargetBaseNameUnits, 'NeedTargetBaseNameUnits', False);
        Cmd.FNeedChildrenBaseNameUnits.Clear;
        Commands.DoAsStrings(Cmd.FNeedChildrenBaseNameUnits, 'NeedChildrenBaseNameUnits', False);
      end;
    Result := True;
  end;
end;
{ @end $8454A8 }

procedure TXCmdsProperty.SetCmds(Value: TXCmds);
begin
  FCmds.Assign(Value);
end;

{ @routine $845A24 TXCmdsProperty_Create }
constructor TXCmdsProperty.Create(Owner: TXProperties);
begin
  FCmds := TXCmds.Create;
  inherited Create(Owner);
end;
{ @end $845A24 }

{ @routine $845A70 TXCmdsProperty_Destroy }
destructor TXCmdsProperty.Destroy;
begin
  FCmds.Destroy;
  inherited Destroy;
end;
{ @end $845A70 }

{ @routine $845AA0 TXCmdsProperty_Assign }
procedure TXCmdsProperty.Assign(Source: TXBaseProperty);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXCmdsProperty) then
    with TXCmdsProperty(Source) do
  begin
    Self.FCmds.Assign(FCmds);
  end;
end;
{ @end $845AA0 }

{ @routine $845AD4 TXCmdsProperty_AssignDynamic }
function TXCmdsProperty.AssignDynamic(Source: TXBaseProperty): Boolean;
begin
  if not FStatic and (Source <> Self) and (Source is TXCmdsProperty) then
  begin
    FCmds.Assign(TXCmdsProperty(Source).FCmds);
    Result := True;
  end
  else Result := False;
end;
{ @end $845AD4 }

{ @routine $845B0C TXCmdsProperty_GetClassName }
{$IFDEF LINUX}class {$ENDIF}function TXCmdsProperty.GetClassName: AnsiString;
begin
  Result := 'CmdsProperty';
end;
{ @end $845B0C }

{ @routine $845B38 TXCmdsProperty_SaveToBinStream }
procedure TXCmdsProperty.SaveToBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited SaveToBinStream(Stream);
    FCmds.SaveToBinStream(Stream);
  end;
end;
{ @end $845B38 }

{ @routine $845B58 TXCmdsProperty_LoadFromBinStream }
procedure TXCmdsProperty.LoadFromBinStream(Stream: TStream);
begin
  if Stream <> nil then
  begin
    inherited LoadFromBinStream(Stream);
    FCmds.LoadFromBinStream(Stream);
  end;
end;
{ @end $845B58 }

{ @routine $845B78 TXProperties_SetMainProperty }
procedure TXProperties.SetMainProperty(Value: TXMainProperty);
begin
  FMain := TXMainProperty(AssignBaseProperty(TXMainProperty, FMain, Value));
end;
{ @end $845B78 }

{ @routine $845B98 TXProperties_SetDebugProperty }
procedure TXProperties.SetDebugProperty(Value: TXDebugProperty);
begin
  FDebug := TXDebugProperty(AssignBaseProperty(TXDebugProperty, FDebug, Value));
end;
{ @end $845B98 }

{ @routine $845BB8 TXProperties_SetDesignProperty }
procedure TXProperties.SetDesignProperty(Value: TXDesignProperty);
begin
  FDesign := TXDesignProperty(AssignBaseProperty(TXDesignProperty, FDesign, Value));
end;
{ @end $845BB8 }

{ @routine $845BD8 TXProperties_SetStringProperty }
procedure TXProperties.SetStringProperty(Value: TXStringProperty);
begin
  FString := TXStringProperty(AssignBaseProperty(TXStringProperty, FString, Value));
end;
{ @end $845BD8 }

{ @routine $845BF8 TXProperties_SetCollisionMaskProperty }
procedure TXProperties.SetCollisionMaskProperty(Value: TXCollisionMaskProperty);
begin
  FCollisionMask := TXCollisionMaskProperty(AssignBaseProperty(TXCollisionMaskProperty, FCollisionMask, Value));
end;
{ @end $845BF8 }

{ @routine $845C18 TXProperties_SetCollisionMeshProperty }
procedure TXProperties.SetCollisionMeshProperty(Value: TXCollisionMeshProperty);
begin
  FCollisionMesh := TXCollisionMeshProperty(AssignBaseProperty(TXCollisionMeshProperty, FCollisionMesh, Value));
end;
{ @end $845C18 }

{ @routine $845C38 TXProperties_SetActorProperty }
procedure TXProperties.SetActorProperty(Value: TXActorProperty);
begin
  FActor := TXActorProperty(AssignBaseProperty(TXActorProperty, FActor, Value));
end;
{ @end $845C38 }

{ @routine $845C58 TXProperties_SetMaterialProperty }
procedure TXProperties.SetMaterialProperty(Value: TXMaterialProperty);
begin
  FMaterial := TXMaterialProperty(AssignBaseProperty(TXMaterialProperty, FMaterial, Value));
end;
{ @end $845C58 }

{ @routine $845C78 TXProperties_SetStateMachineProperty }
procedure TXProperties.SetStateMachineProperty(Value: TXStateMachineProperty);
begin
  FStateMachine := TXStateMachineProperty(AssignBaseProperty(TXStateMachineProperty, FStateMachine, Value));
end;
{ @end $845C78 }

{ @routine $845C98 TXProperties_SetMoveProperty }
procedure TXProperties.SetMoveProperty(Value: TXMoveProperty);
begin
  FMove := TXMoveProperty(AssignBaseProperty(TXMoveProperty, FMove, Value));
end;
{ @end $845C98 }

{ @routine $845CB8 TXProperties_SetRotateProperty }
procedure TXProperties.SetRotateProperty(Value: TXRotateProperty);
begin
  FRotate := TXRotateProperty(AssignBaseProperty(TXRotateProperty, FRotate, Value));
end;
{ @end $845CB8 }

{ @routine $845CD8 TXProperties_SetSoundProperty }
procedure TXProperties.SetSoundProperty(Value: TXSoundProperty);
begin
  FSound := TXSoundProperty(AssignBaseProperty(TXSoundProperty, FSound, Value));
end;
{ @end $845CD8 }

{ @routine $845CF8 TXProperties_SetPFXProperty }
procedure TXProperties.SetPFXProperty(Value: TXPFXProperty);
begin
  FPFX := TXPFXProperty(AssignBaseProperty(TXPFXProperty, FPFX, Value));
end;
{ @end $845CF8 }

{ @routine $845D18 TXProperties_SetFrameAnimationProperty }
procedure TXProperties.SetFrameAnimationProperty(Value: TXFrameAnimationProperty);
begin
  FFrameAnimation := TXFrameAnimationProperty(AssignBaseProperty(TXFrameAnimationProperty, FFrameAnimation, Value));
end;
{ @end $845D18 }

{ @routine $845D38 TXProperties_SetScaleProperty }
procedure TXProperties.SetScaleProperty(Value: TXScaleProperty);
begin
  FScale := TXScaleProperty(AssignBaseProperty(TXScaleProperty, FScale, Value));
end;
{ @end $845D38 }

{ @routine $845D58 TXProperties_SetDirectionUpProperty }
procedure TXProperties.SetDirectionUpProperty(Value: TXDirectionUpProperty);
begin
  FDirectionUp := TXDirectionUpProperty(AssignBaseProperty(TXDirectionUpProperty, FDirectionUp, Value));
end;
{ @end $845D58 }

{ @routine $845D78 TXProperties_SetDispersitionProperty }
procedure TXProperties.SetDispersitionProperty(Value: TXDispersitionProperty);
begin
  FDispersition := TXDispersitionProperty(AssignBaseProperty(TXDispersitionProperty, FDispersition, Value));
end;
{ @end $845D78 }

{ @routine $845D98 TXProperties_SetOffsetProperty }
procedure TXProperties.SetOffsetProperty(Value: TXOffsetProperty);
begin
  FOffset := TXOffsetProperty(AssignBaseProperty(TXOffsetProperty, FOffset, Value));
end;
{ @end $845D98 }

{ @routine $845DB8 TXProperties_SetAutoChildrenProperty }
procedure TXProperties.SetAutoChildrenProperty(Value: TXAutoChildrenProperty);
begin
  FAutoChildren := TXAutoChildrenProperty(AssignBaseProperty(TXAutoChildrenProperty, FAutoChildren, Value));
end;
{ @end $845DB8 }

{ @routine $845DD8 TXProperties_SetSelectionProperty }
procedure TXProperties.SetSelectionProperty(Value: TXSelectionProperty);
begin
  FSelection := TXSelectionProperty(AssignBaseProperty(TXSelectionProperty, FSelection, Value));
end;
{ @end $845DD8 }

{ @routine $845DF8 TXProperties_SetDecalProperty }
procedure TXProperties.SetDecalProperty(Value: TXDecalProperty);
begin
  FDecal := TXDecalProperty(AssignBaseProperty(TXDecalProperty, FDecal, Value));
end;
{ @end $845DF8 }

{ @routine $845E18 TXProperties_SetCmdsProperty }
procedure TXProperties.SetCmdsProperty(Value: TXCmdsProperty);
begin
  FCmds := TXCmdsProperty(AssignBaseProperty(TXCmdsProperty, FCmds, Value));
end;
{ @end $845E18 }

{ @routine $845E38 TXProperties_SetOwner }
procedure TXProperties.SetOwner(Value: TXProperties);
var
  Parent: TXProperties;
  Source: TXBaseProperty;
begin
  Parent := Value;
  if Parent = nil then Parent := Self;
  DestroyBaseProperties;
  Source := nil;
  if Parent <> Self then Source := Parent.FMain;
  FMain := TXMainProperty(CreateBaseProperty(TXMainProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FDebug;
  FDebug := TXDebugProperty(CreateBaseProperty(TXDebugProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FDesign;
  FDesign := TXDesignProperty(CreateBaseProperty(TXDesignProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FString;
  FString := TXStringProperty(CreateBaseProperty(TXStringProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FCollisionMask;
  FCollisionMask := TXCollisionMaskProperty(CreateBaseProperty(TXCollisionMaskProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FCollisionMesh;
  FCollisionMesh := TXCollisionMeshProperty(CreateBaseProperty(TXCollisionMeshProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FActor;
  FActor := TXActorProperty(CreateBaseProperty(TXActorProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FMaterial;
  FMaterial := TXMaterialProperty(CreateBaseProperty(TXMaterialProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FStateMachine;
  FStateMachine := TXStateMachineProperty(CreateBaseProperty(TXStateMachineProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FMove;
  FMove := TXMoveProperty(CreateBaseProperty(TXMoveProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FRotate;
  FRotate := TXRotateProperty(CreateBaseProperty(TXRotateProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FSound;
  FSound := TXSoundProperty(CreateBaseProperty(TXSoundProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FPFX;
  FPFX := TXPFXProperty(CreateBaseProperty(TXPFXProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FFrameAnimation;
  FFrameAnimation := TXFrameAnimationProperty(CreateBaseProperty(TXFrameAnimationProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FScale;
  FScale := TXScaleProperty(CreateBaseProperty(TXScaleProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FDirectionUp;
  FDirectionUp := TXDirectionUpProperty(CreateBaseProperty(TXDirectionUpProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FDispersition;
  FDispersition := TXDispersitionProperty(CreateBaseProperty(TXDispersitionProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FOffset;
  FOffset := TXOffsetProperty(CreateBaseProperty(TXOffsetProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FAutoChildren;
  FAutoChildren := TXAutoChildrenProperty(CreateBaseProperty(TXAutoChildrenProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FSelection;
  FSelection := TXSelectionProperty(CreateBaseProperty(TXSelectionProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FDecal;
  FDecal := TXDecalProperty(CreateBaseProperty(TXDecalProperty, Source));
  Source := nil;
  if Parent <> Self then Source := Parent.FCmds;
  FCmds := TXCmdsProperty(CreateBaseProperty(TXCmdsProperty, Source));
  FPrototype := Value;
end;
{ @end $845E38 }

{ @routine $8460AC TXProperties_GetStateMachineLibrary }
function TXProperties.GetStateMachineLibrary: TXStateMachineLibrary;
begin
  if FPrototype = nil then Result := FStateMachineLibrary
  else Result := FPrototype.FStateMachineLibrary;
end;
{ @end $8460AC }

{ @routine $8460BC TXProperties_SetStateMachineLibrary }
procedure TXProperties.SetStateMachineLibrary(Value: TXStateMachineLibrary);
begin
  if FPrototype = nil then FStateMachineLibrary := Value;
end;
{ @end $8460BC }

{ @routine $8460C8 TXProperties_AssignBaseProperty }
function TXProperties.AssignBaseProperty(Kind: TXPropertyClass; Current, Value: TXBaseProperty): TXBaseProperty;
begin
  if (Current <> nil) and (Value <> nil) and (Value <> Current) then
  begin
    Result := Current;
    if Result.FOwner = Self then
      Result.Assign(Value)
    else
      Result := CreateBaseProperty(Kind, Value);
  end
  else
    Result := nil;
end;
{ @end $8460C8 }

{ @routine $84610C TXProperties_CreateBaseProperty }
function TXProperties.CreateBaseProperty(Kind: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty;
type
  TPropertyConstructor = class of TXBaseProperty;
begin
  if Source <> nil then
  begin
    if (Source.FStatic = False) and (Source.FEnabled = True) then
    begin
      Result := TPropertyConstructor(Kind).Create(Self);
      Result.Assign(Source);
    end
    else
      Result := Source;
  end
  else
    Result := TPropertyConstructor(Kind).Create(Self);
end;
{ @end $84610C }

{ @routine $84614C TXProperties_DestroyBaseProperty }
procedure TXProperties.DestroyBaseProperty(Value: TXBaseProperty);
begin
  if (Value <> nil) and (Value.FOwner = Self) then
    Value.Destroy;
end;
{ @end $84614C }

{ @scaffold TXProperties_LoadBasePropertyFromBinStream }
function TXProperties.LoadBasePropertyFromBinStream(Stream: TStream; Kind: TXPropertyClass;
  Current, Prototype: TXBaseProperty): TXBaseProperty;
var
  Flag: Integer;
begin
  Result := Current;
  if Stream <> nil then
  begin
    Stream.Read(Flag, SizeOf(Flag));
    if Flag = 1 then
    begin
      Stream.Read(Flag, SizeOf(Flag));
      DestroyBaseProperty(Result);
      if Flag = 0 then
      begin
        Result := Kind.Create(Self);
        Result.LoadFromBinStream(Stream);
      end
      else if Prototype <> nil then Result := Prototype
      else Result := Kind.Create(Self);
    end;
  end;
end;
{ @endscaffold TXProperties_LoadBasePropertyFromBinStream }

{ @scaffold TXProperties_SaveBasePropertyToBinStream }
procedure TXProperties.SaveBasePropertyToBinStream(Stream: TStream; Value: TXBaseProperty);
var
  Flag: Integer;
begin
  if Stream <> nil then
  begin
    Flag := 0;
    if Value <> nil then Flag := 1;
    Stream.Write(Flag, SizeOf(Flag));
    if Value <> nil then
    begin
      if Value.FOwner = Self then Flag := 0 else Flag := 1;
      Stream.Write(Flag, SizeOf(Flag));
      if Value.FOwner = Self then Value.SaveToBinStream(Stream);
    end
    else
    begin
      Flag := 1;
      Stream.Write(Flag, SizeOf(Flag));
    end;
  end;
end;
{ @endscaffold TXProperties_SaveBasePropertyToBinStream }

{ @routine $846160 TXProperties_DestroyBaseProperties }
procedure TXProperties.DestroyBaseProperties;
begin
  DestroyBaseProperty(FMain);
  DestroyBaseProperty(FDebug);
  DestroyBaseProperty(FDesign);
  DestroyBaseProperty(FString);
  DestroyBaseProperty(FCollisionMask);
  DestroyBaseProperty(FCollisionMesh);
  DestroyBaseProperty(FActor);
  DestroyBaseProperty(FMaterial);
  DestroyBaseProperty(FStateMachine);
  DestroyBaseProperty(FMove);
  DestroyBaseProperty(FRotate);
  DestroyBaseProperty(FSound);
  DestroyBaseProperty(FPFX);
  DestroyBaseProperty(FFrameAnimation);
  DestroyBaseProperty(FScale);
  DestroyBaseProperty(FDirectionUp);
  DestroyBaseProperty(FDispersition);
  DestroyBaseProperty(FOffset);
  DestroyBaseProperty(FAutoChildren);
  DestroyBaseProperty(FSelection);
  DestroyBaseProperty(FDecal);
  DestroyBaseProperty(FCmds);
end;
{ @end $846160 }

{ @routine $846244 TXProperties_Create }
constructor TXProperties.Create(Prototype: TXProperties);
begin
  FStateMachineLibrary := nil;
  SetOwner(Prototype);
end;
{ @end $846244 }

{ @routine $846280 TXProperties_Destroy }
destructor TXProperties.Destroy;
begin
  DestroyBaseProperties;
  inherited Destroy;
end;
{ @end $846280 }

{ @routine $8462AC TXProperties_Assign }
procedure TXProperties.Assign(Source: TXProperties);
begin
  if Source <> nil then SetOwner(Source.FPrototype);
end;
{ @end $8462AC }

procedure TXProperties.SaveToBinStream(Stream: TStream);
var
  HasPrototype: Integer;
begin
  if Stream <> nil then
  begin
    HasPrototype := 0;
    if FPrototype <> nil then HasPrototype := 1;
    Stream.Write(HasPrototype, SizeOf(HasPrototype));
    SaveBasePropertyToBinStream(Stream, FMain);
    SaveBasePropertyToBinStream(Stream, FDebug);
    SaveBasePropertyToBinStream(Stream, FDesign);
    SaveBasePropertyToBinStream(Stream, FString);
    SaveBasePropertyToBinStream(Stream, FCollisionMask);
    SaveBasePropertyToBinStream(Stream, FCollisionMesh);
    SaveBasePropertyToBinStream(Stream, FActor);
    SaveBasePropertyToBinStream(Stream, FMaterial);
    SaveBasePropertyToBinStream(Stream, FStateMachine);
    SaveBasePropertyToBinStream(Stream, FMove);
    SaveBasePropertyToBinStream(Stream, FRotate);
    SaveBasePropertyToBinStream(Stream, FSound);
    SaveBasePropertyToBinStream(Stream, FPFX);
    SaveBasePropertyToBinStream(Stream, FFrameAnimation);
    SaveBasePropertyToBinStream(Stream, FScale);
    SaveBasePropertyToBinStream(Stream, FDirectionUp);
    SaveBasePropertyToBinStream(Stream, FDispersition);
    SaveBasePropertyToBinStream(Stream, FOffset);
    SaveBasePropertyToBinStream(Stream, FAutoChildren);
    SaveBasePropertyToBinStream(Stream, FSelection);
    SaveBasePropertyToBinStream(Stream, FDecal);
    SaveBasePropertyToBinStream(Stream, FCmds);
  end;
end;

procedure TXProperties.LoadFromBinStream(Stream: TStream);
var
  HasPrototype: Integer;
begin
  if Stream <> nil then
  begin
    Stream.Read(HasPrototype, SizeOf(HasPrototype));
    if HasPrototype = 0 then SetOwner(nil);
    if FPrototype <> nil then
      FMain := TXMainProperty(LoadBasePropertyFromBinStream(Stream, TXMainProperty, FMain, FPrototype.FMain))
    else
      FMain := TXMainProperty(LoadBasePropertyFromBinStream(Stream, TXMainProperty, FMain, nil));
    if FPrototype <> nil then
      FDebug := TXDebugProperty(LoadBasePropertyFromBinStream(Stream, TXDebugProperty, FDebug, FPrototype.FDebug))
    else
      FDebug := TXDebugProperty(LoadBasePropertyFromBinStream(Stream, TXDebugProperty, FDebug, nil));
    if FPrototype <> nil then
      FDesign := TXDesignProperty(LoadBasePropertyFromBinStream(Stream, TXDesignProperty, FDesign, FPrototype.FDesign))
    else
      FDesign := TXDesignProperty(LoadBasePropertyFromBinStream(Stream, TXDesignProperty, FDesign, nil));
    if FPrototype <> nil then
      FString := TXStringProperty(LoadBasePropertyFromBinStream(Stream, TXStringProperty, FString, FPrototype.FString))
    else
      FString := TXStringProperty(LoadBasePropertyFromBinStream(Stream, TXStringProperty, FString, nil));
    if FPrototype <> nil then
      FCollisionMask := TXCollisionMaskProperty(LoadBasePropertyFromBinStream(Stream, TXCollisionMaskProperty, FCollisionMask, FPrototype.FCollisionMask))
    else
      FCollisionMask := TXCollisionMaskProperty(LoadBasePropertyFromBinStream(Stream, TXCollisionMaskProperty, FCollisionMask, nil));
    if FPrototype <> nil then
      FCollisionMesh := TXCollisionMeshProperty(LoadBasePropertyFromBinStream(Stream, TXCollisionMeshProperty, FCollisionMesh, FPrototype.FCollisionMesh))
    else
      FCollisionMesh := TXCollisionMeshProperty(LoadBasePropertyFromBinStream(Stream, TXCollisionMeshProperty, FCollisionMesh, nil));
    if FPrototype <> nil then
      FActor := TXActorProperty(LoadBasePropertyFromBinStream(Stream, TXActorProperty, FActor, FPrototype.FActor))
    else
      FActor := TXActorProperty(LoadBasePropertyFromBinStream(Stream, TXActorProperty, FActor, nil));
    if FPrototype <> nil then
      FMaterial := TXMaterialProperty(LoadBasePropertyFromBinStream(Stream, TXMaterialProperty, FMaterial, FPrototype.FMaterial))
    else
      FMaterial := TXMaterialProperty(LoadBasePropertyFromBinStream(Stream, TXMaterialProperty, FMaterial, nil));
    if FPrototype <> nil then
      FStateMachine := TXStateMachineProperty(LoadBasePropertyFromBinStream(Stream, TXStateMachineProperty, FStateMachine, FPrototype.FStateMachine))
    else
      FStateMachine := TXStateMachineProperty(LoadBasePropertyFromBinStream(Stream, TXStateMachineProperty, FStateMachine, nil));
    if FPrototype <> nil then
      FMove := TXMoveProperty(LoadBasePropertyFromBinStream(Stream, TXMoveProperty, FMove, FPrototype.FMove))
    else
      FMove := TXMoveProperty(LoadBasePropertyFromBinStream(Stream, TXMoveProperty, FMove, nil));
    if FPrototype <> nil then
      FRotate := TXRotateProperty(LoadBasePropertyFromBinStream(Stream, TXRotateProperty, FRotate, FPrototype.FRotate))
    else
      FRotate := TXRotateProperty(LoadBasePropertyFromBinStream(Stream, TXRotateProperty, FRotate, nil));
    if FPrototype <> nil then
      FSound := TXSoundProperty(LoadBasePropertyFromBinStream(Stream, TXSoundProperty, FSound, FPrototype.FSound))
    else
      FSound := TXSoundProperty(LoadBasePropertyFromBinStream(Stream, TXSoundProperty, FSound, nil));
    if FPrototype <> nil then
      FPFX := TXPFXProperty(LoadBasePropertyFromBinStream(Stream, TXPFXProperty, FPFX, FPrototype.FPFX))
    else
      FPFX := TXPFXProperty(LoadBasePropertyFromBinStream(Stream, TXPFXProperty, FPFX, nil));
    if FPrototype <> nil then
      FFrameAnimation := TXFrameAnimationProperty(LoadBasePropertyFromBinStream(Stream, TXFrameAnimationProperty, FFrameAnimation, FPrototype.FFrameAnimation))
    else
      FFrameAnimation := TXFrameAnimationProperty(LoadBasePropertyFromBinStream(Stream, TXFrameAnimationProperty, FFrameAnimation, nil));
    if FPrototype <> nil then
      FScale := TXScaleProperty(LoadBasePropertyFromBinStream(Stream, TXScaleProperty, FScale, FPrototype.FScale))
    else
      FScale := TXScaleProperty(LoadBasePropertyFromBinStream(Stream, TXScaleProperty, FScale, nil));
    if FPrototype <> nil then
      FDirectionUp := TXDirectionUpProperty(LoadBasePropertyFromBinStream(Stream, TXDirectionUpProperty, FDirectionUp, FPrototype.FDirectionUp))
    else
      FDirectionUp := TXDirectionUpProperty(LoadBasePropertyFromBinStream(Stream, TXDirectionUpProperty, FDirectionUp, nil));
    if FPrototype <> nil then
      FDispersition := TXDispersitionProperty(LoadBasePropertyFromBinStream(Stream, TXDispersitionProperty, FDispersition, FPrototype.FDispersition))
    else
      FDispersition := TXDispersitionProperty(LoadBasePropertyFromBinStream(Stream, TXDispersitionProperty, FDispersition, nil));
    if FPrototype <> nil then
      FOffset := TXOffsetProperty(LoadBasePropertyFromBinStream(Stream, TXOffsetProperty, FOffset, FPrototype.FOffset))
    else
      FOffset := TXOffsetProperty(LoadBasePropertyFromBinStream(Stream, TXOffsetProperty, FOffset, nil));
    if FPrototype <> nil then
      FAutoChildren := TXAutoChildrenProperty(LoadBasePropertyFromBinStream(Stream, TXAutoChildrenProperty, FAutoChildren, FPrototype.FAutoChildren))
    else
      FAutoChildren := TXAutoChildrenProperty(LoadBasePropertyFromBinStream(Stream, TXAutoChildrenProperty, FAutoChildren, nil));
    if FPrototype <> nil then
      FSelection := TXSelectionProperty(LoadBasePropertyFromBinStream(Stream, TXSelectionProperty, FSelection, FPrototype.FSelection))
    else
      FSelection := TXSelectionProperty(LoadBasePropertyFromBinStream(Stream, TXSelectionProperty, FSelection, nil));
    if FPrototype <> nil then
      FDecal := TXDecalProperty(LoadBasePropertyFromBinStream(Stream, TXDecalProperty, FDecal, FPrototype.FDecal))
    else
      FDecal := TXDecalProperty(LoadBasePropertyFromBinStream(Stream, TXDecalProperty, FDecal, nil));
    if FPrototype <> nil then
      FCmds := TXCmdsProperty(LoadBasePropertyFromBinStream(Stream, TXCmdsProperty, FCmds, FPrototype.FCmds))
    else
      FCmds := TXCmdsProperty(LoadBasePropertyFromBinStream(Stream, TXCmdsProperty, FCmds, nil));
  end;
end;

procedure TXProperties.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileCreateValid(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmCreate, False);
    try
      SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TXProperties.SaveToStream(Stream: TStream);
var
  Parser: TOSWParserEx;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    if FMain <> nil then FMain.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDebug <> nil then FDebug.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDesign <> nil then FDesign.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FString <> nil then FString.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCollisionMask <> nil then FCollisionMask.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCollisionMesh <> nil then FCollisionMesh.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FActor <> nil then FActor.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FMaterial <> nil then FMaterial.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FStateMachine <> nil then FStateMachine.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FMove <> nil then FMove.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FRotate <> nil then FRotate.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FSound <> nil then FSound.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FPFX <> nil then FPFX.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FFrameAnimation <> nil then FFrameAnimation.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FScale <> nil then FScale.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDirectionUp <> nil then FDirectionUp.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDispersition <> nil then FDispersition.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FOffset <> nil then FOffset.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FAutoChildren <> nil then FAutoChildren.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FSelection <> nil then FSelection.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDecal <> nil then FDecal.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCmds <> nil then FCmds.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
    Parser.Destroy;
  end;
end;

{ @routine $8462BC TXProperties_LoadFromFile }
procedure TXProperties.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $8462BC }

{ @routine $84631C TXProperties_LoadFromStream }
procedure TXProperties.LoadFromStream(Stream: TStream);
var
  Parser: TOSWParserEx;
  I: Integer;
  Data: TOSWParserStruct;
  Kind: AnsiString;
begin
  if Stream <> nil then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromStream(Stream);
    for I := 0 to Parser.GetCount - 1 do
    begin
      Data := Parser.GetSection(I);
      if Data.DoAsString(Kind, 'ClassName') then
      begin
        if SameText(Kind, FMain.GetClassName) then
        begin
          FMain.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FDebug.GetClassName) then
        begin
          FDebug.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FDesign.GetClassName) then
        begin
          FDesign.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FString.GetClassName) then
        begin
          FString.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FCollisionMask.GetClassName) then
        begin
          FCollisionMask.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FCollisionMesh.GetClassName) then
        begin
          FCollisionMesh.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FActor.GetClassName) then
        begin
          FActor.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FMaterial.GetClassName) then
        begin
          FMaterial.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FStateMachine.GetClassName) then
        begin
          FStateMachine.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FMove.GetClassName) then
        begin
          FMove.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FRotate.GetClassName) then
        begin
          FRotate.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FSound.GetClassName) then
        begin
          FSound.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FPFX.GetClassName) then
        begin
          FPFX.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FFrameAnimation.GetClassName) then
        begin
          FFrameAnimation.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FScale.GetClassName) then
        begin
          FScale.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FDirectionUp.GetClassName) then
        begin
          FDirectionUp.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FDispersition.GetClassName) then
        begin
          FDispersition.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FOffset.GetClassName) then
        begin
          FOffset.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FAutoChildren.GetClassName) then
        begin
          FAutoChildren.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FSelection.GetClassName) then
        begin
          FSelection.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FDecal.GetClassName) then
        begin
          FDecal.LoadFromStruct(Data);
          Continue;
        end;
        if SameText(Kind, FCmds.GetClassName) then
        begin
          FCmds.LoadFromStruct(Data);
          Continue;
        end;
      end;
    end;
    Parser.Destroy;
  end;
end;
{ @end $84631C }

{ @routine $846754 TXProperties_GetPropertyEnabled }
function TXProperties.GetPropertyEnabled(Value: TXBaseProperty): Boolean;
begin
  Result := (Value <> nil) and Value.FEnabled;
end;
{ @end $846754 }

{ @routine $846764 TXProperties_GetPropertyStatic }
function TXProperties.GetPropertyStatic(Value: TXBaseProperty): Boolean;
begin
  Result := (Value = nil) or Value.FStatic;
end;
{ @end $846764 }

// @unit-initialization $8467CC
// @unit-finalization $846774
initialization
  _NullProperties := TXProperties.Create(nil);
finalization
  _NullProperties.Free;
  _NullProperties := nil;
end.
