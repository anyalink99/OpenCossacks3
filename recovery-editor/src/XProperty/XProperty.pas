unit XProperty;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, Types, OSWVectorTypes, OSWPersistentClasses, OSWSerializer, OSWTexture, OSWVectorFileObjects, XTypes,
  XAnimation, XCmd, XCollisionMask, dsBase, XStateMachine, XStateMachineLibrary;

type
  TXBaseProperty = class;
  TXMainProperty = class;
  TXDebugProperty = class;
  TXDesignProperty = class;
  TXStringProperty = class;
  TXCollisionMaskProperty = class;
  TXCollisionMeshProperty = class;
  TXActorProperty = class;
  TXMeshMaterialProperty = class;
  TXMaterialProperty = class;
  TXStateMachineProperty = class;
  TXMoveProperty = class;
  TXRotateProperty = class;
  TXSoundProperty = class;
  TXPFXProperty = class;
  TXFrameAnimationProperty = class;
  TXScaleProperty = class;
  TXDirectionUpProperty = class;
  TXDispersitionProperty = class;
  TXOffsetProperty = class;
  TXChildProperty = class;
  TXMeshChildrenProperty = class;
  TXAutoChildrenProperty = class;
  TXSelectionProperty = class;
  TXDecalProperty = class;
  TXCmdsProperty = class;
  TXProperties = class;
  TXPropertyClass = class of TXBaseProperty;

  { InstanceSize 12 }
  TXBaseProperty = class(TObject)
  public
    FOwner: TXProperties; // +4
    FEnabled: Boolean; // +8
    FStatic: Boolean; // +9
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; virtual; // @009B5464
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; virtual; // @009B53B0
    constructor Create(AOwner: TXProperties); virtual; // @009B52D0
    procedure Assign(P0: TXBaseProperty); virtual; // @009B531C
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; virtual; // @009B5330
    function GetClassName: string; virtual; // @009B5344
    procedure SaveToBinStream(P0: TStream); virtual; // @009B5350
    procedure LoadFromBinStream(P0: TStream); virtual; // @009B5380
    destructor Destroy; override; // @009B52F4
    property ClassName: string read GetClassName; // ?
    property Enabled: Boolean read FEnabled write FEnabled;
    property Owner: TXProperties read FOwner write FOwner;
    property Static: Boolean read FStatic write FStatic;
  end;

  { InstanceSize 40 }
  TXMainProperty = class(TXBaseProperty)
  public
    FCustomName: string; // +C
    FRaceName: string; // +10
    FBaseName: string; // +14
    FPlayerID: Integer; // +18
    FPlayerName: string; // +1C
    FPriority: Integer; // +20
    FPlayableObject: Boolean; // +24
    FStaticObject: Boolean; // +25
    FTargetObject: Boolean; // +26
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5634
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B54C8
    procedure Assign(P0: TXBaseProperty); override; // @009B5844
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B58BC
    function GetClassName: string; override; // @009B5914
    procedure SaveToBinStream(P0: TStream); override; // @009B5940
    procedure LoadFromBinStream(P0: TStream); override; // @009B59CC
    property BaseName: string read FBaseName write FBaseName;
    property CustomName: string read FCustomName write FCustomName;
    property PlayableObject: Boolean read FPlayableObject write FPlayableObject;
    property PlayerID: Integer read FPlayerID write FPlayerID;
    property PlayerName: string read FPlayerName write FPlayerName;
    property Priority: Integer read FPriority write FPriority;
    property RaceName: string read FRaceName write FRaceName;
    property StaticObject: Boolean read FStaticObject write FStaticObject;
    property TargetObject: Boolean read FTargetObject write FTargetObject;
  end;

  { InstanceSize 16 }
  TXDebugProperty = class(TXBaseProperty)
  public
    FDebugShowAxes: Boolean; // +C
    FDebugShowBoundingBox: Boolean; // +D
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5B38
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5AC4
    procedure Assign(P0: TXBaseProperty); override; // @009B5BC0
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B5BF8
    function GetClassName: string; override; // @009B5C34
    procedure SaveToBinStream(P0: TStream); override; // @009B5C60
    procedure LoadFromBinStream(P0: TStream); override; // @009B5C98
    property DebugShowAxes: Boolean read FDebugShowAxes write FDebugShowAxes;
    property DebugShowBoundingBox: Boolean read FDebugShowBoundingBox write FDebugShowBoundingBox;
  end;

  { InstanceSize 20 }
  TXDesignProperty = class(TXBaseProperty)
  public
    FVisibleAtDesignTime: Boolean; // +C
    FDesignPriority: Integer; // +10
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5D40
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5CD0
    procedure Assign(P0: TXBaseProperty); override; // @009B5DCC
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B5E04
    function GetClassName: string; override; // @009B5E40
    procedure SaveToBinStream(P0: TStream); override; // @009B5E6C
    procedure LoadFromBinStream(P0: TStream); override; // @009B5EA4
    property DesignPriority: Integer read FDesignPriority write FDesignPriority;
    property VisibleAtDesignTime: Boolean read FVisibleAtDesignTime write FVisibleAtDesignTime;
  end;

  { InstanceSize 28 }
  TXStringProperty = class(TXBaseProperty)
  public
    FCategorieName: string; // +C
    FDescription: string; // +10
    FClassification: TStringList; // +14
    FStringTag: Integer; // +18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5FB4
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B5EDC
    constructor Create(AOwner: TXProperties); override; // @009B610C
    procedure Assign(P0: TXBaseProperty); override; // @009B6194
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B61E0
    function GetClassName: string; override; // @009B6230
    procedure SaveToBinStream(P0: TStream); override; // @009B625C
    procedure LoadFromBinStream(P0: TStream); override; // @009B6324
    destructor Destroy; override; // @009B6164
    procedure SetClassification(Value: TStringList); // @009B60FC
    property CategorieName: string read FCategorieName write FCategorieName;
    property Classification: TStringList read FClassification write SetClassification;
    property Description: string read FDescription write FDescription;
    property StringTag: Integer read FStringTag write FStringTag;
  end;

  { InstanceSize 56 }
  TXCollisionMaskProperty = class(TXBaseProperty)
  public
    FPriority: Integer; // +C
    FNullPriority: Integer; // +10
    FRotate: Integer; // +14
    FScaleFactor: Single; // +18
    FReflect: Boolean; // +1C
    FMask: TXCollisionMask; // +20
    FTransformMaskOptions: TXCollisionTransformMaskOptions; // +24
    FTransformChildrenMaskOptions: TXCollisionTransformMaskOptions; // +25
    FLayerOptions: TXCollisionLayerOptions; // +26
    FOptions: TXCollisionOptions; // +27
    FChildrenOptions: TXCollisionOptions; // +28
    FTestTypeOption: TXCollisionTestTypeOption; // +29
    FTestPriorityOption: TXCollisionTestPriorityOption; // +2A
    FTestClassificationUnitOption: TXCollisionTestUnitOption; // +2B
    FTestClassificationUnitList: TStrings; // +2C
    FTestBaseNameUnitOption: TXCollisionTestUnitOption; // +30
    FTestBaseNameUnitList: TStrings; // +34
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B691C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B63EC
    constructor Create(AOwner: TXProperties); override; // @009B6FEC
    procedure Assign(P0: TXBaseProperty); override; // @009B70A0
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B7144
    function GetClassName: string; override; // @009B71F0
    procedure SaveToBinStream(P0: TStream); override; // @009B7224
    procedure LoadFromBinStream(P0: TStream); override; // @009B74E4
    destructor Destroy; override; // @009B705C
    procedure SetMask(ACollisionMask: TXCollisionMask); // @009B6FAC
    function GetTestClassificationUnitList: TStrings; // @009B6FB8
    procedure SetTestClassificationUnitList(Value: TStrings); // @009B6FBC
    function GetTestBaseNameUnitList: TStrings; // @009B6FCC
    procedure SetTestBaseNameUnitList(Value: TStrings); // @009B6FD0
    procedure SetReflect(Value: Boolean); // @009B6FE0
    property TestClassificationUnitList: TStrings read GetTestClassificationUnitList write SetTestClassificationUnitList;
    property TestBaseNameUnitList: TStrings read GetTestBaseNameUnitList write SetTestBaseNameUnitList;
    property ChildrenOptions: TXCollisionOptions read FChildrenOptions write FChildrenOptions;
    property LayerOptions: TXCollisionLayerOptions read FLayerOptions write FLayerOptions;
    property Mask: TXCollisionMask read FMask write SetMask;
    property NullPriority: Integer read FNullPriority write FNullPriority;
    property Options: TXCollisionOptions read FOptions write FOptions;
    property Priority: Integer read FPriority write FPriority;
    property Reflect: Boolean read FReflect write SetReflect;
    property Rotate: Integer read FRotate write FRotate;
    property ScaleFactor: Single read FScaleFactor write FScaleFactor;
    property TestBaseNameUnitOption: TXCollisionTestUnitOption read FTestBaseNameUnitOption write FTestBaseNameUnitOption;
    property TestClassificationUnitOption: TXCollisionTestUnitOption read FTestClassificationUnitOption write FTestClassificationUnitOption;
    property TestPriorityOption: TXCollisionTestPriorityOption read FTestPriorityOption write FTestPriorityOption;
    property TestTypeOption: TXCollisionTestTypeOption read FTestTypeOption write FTestTypeOption;
    property TransformChildrenMaskOptions: TXCollisionTransformMaskOptions read FTransformChildrenMaskOptions write FTransformChildrenMaskOptions;
    property TransformMaskOptions: TXCollisionTransformMaskOptions read FTransformMaskOptions write FTransformMaskOptions;
  end;

  { InstanceSize 200 }
  TXCollisionMeshProperty = class(TXBaseProperty)
  public
    FDetection: Boolean; // +C
    FRayCastIntersect: Boolean; // +D
    FPriority: Integer; // +10
    FBoundingMode: Byte; // +14
    FBoundingData: Byte; // +15
    FBoundingSpace: Byte; // +16
    CustomBoundingAABBMin: TAffineVector; // +18
    CustomBoundingAABBMax: TAffineVector; // +24
    FCustomBoundingSphere: Single; // +30
    FCollidedStateName: string; // +34
    FUncollidedStateName: string; // +38
    FUseCustAABBinSP: Boolean; // +3C
    FUseCameraCollision: Boolean; // +3D
    FUseNoSPCull: Boolean; // +3E
    FUseCustTransformed: Boolean; // +3F
    FUncollideDelta: Single; // +40
    FRayCastUsingTLF: Boolean; // +44
    FRayCastNotifyState: string; // +48
    FCIEnabled: Boolean; // +4C
    FCIMovable: Boolean; // +4D
    FCIMass: Single; // +50
    FCIIntersectRadius: Single; // +54
    FCIMaxDistKoef: Single; // +58
    FCIDeltaStep: Single; // +5C
    FCIRotationSpeed: Single; // +60
    FCIStuckAngle: Single; // +64
    FCIEpsilonAngle: Single; // +68
    FCIEpsilonShift: Single; // +6C
    FCIEpsilonMove: Single; // +70
    FCIDistExtPointEpsilon: Single; // +74
    FCIAvoidPointMaxAngle: Single; // +78
    FCIMaxCollideCounter: Integer; // +7C
    FCIMaxProcessObject: Integer; // +80
    FBVRayCastIntersect: Boolean; // +84
    FBVUseTrackNode: Boolean; // +85
    FBVTestEnabled: Boolean; // +86
    FBVTestShpereRadius: Single; // +88
    FCollidedExecRQFr: Byte; // +8C
    FCollidedExecRQFOVFr: Single; // +90
    FCollidedExecMMNoneFr: Boolean; // +94
    FCollidedExecRQEn: Byte; // +95
    FCollidedExecRQFOVEn: Single; // +98
    FCollidedExecMMNoneEn: Boolean; // +9C
    FCollidedExecRQNl: Byte; // +9D
    FCollidedExecRQFOVNl: Single; // +A0
    FCollidedExecMMNoneNl: Boolean; // +A4
    FUnCollidedExecRQFr: Byte; // +A5
    FUnCollidedExecRQFOVFr: Single; // +A8
    FUnCollidedExecRQTestAllFrontFr: Boolean; // +AC
    FUnCollidedExecMMNoneFr: Boolean; // +AD
    FUnCollidedExecRQEn: Byte; // +AE
    FUnCollidedExecRQFOVEn: Single; // +B0
    FUnCollidedExecMMNoneEn: Boolean; // +B4
    FUnCollidedExecRQNl: Byte; // +B5
    FUnCollidedExecRQFOVNl: Single; // +B8
    FUnCollidedExecMMNoneNl: Boolean; // +BC
    FExecStateAsFunc: Boolean; // +BD
    FCollidedStateCache: Pointer; // +C0
    FUncollidedStateCache: Pointer; // +C4
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B830C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B789C
    constructor Create(AOwner: TXProperties); override; // @009B8F6C
    procedure Assign(P0: TXBaseProperty); override; // @009B9134
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009B9380
    function GetClassName: string; override; // @009B95D0
    procedure SaveToBinStream(P0: TStream); override; // @009B9604
    procedure LoadFromBinStream(P0: TStream); override; // @009B99A4
    procedure SetCollidedStateName(Value: string); // @009B77D4
    procedure SetUncollidedStateName(Value: string); // @009B7838
    procedure ResetAddress; // @009B9DA0
    procedure DoCollide(Sender: TObject); // @009B9DB4
    procedure DoUncollide(Sender: TObject); // @009B9E0C
    property BoundingData: Byte read FBoundingData write FBoundingData;
    property BoundingMode: Byte read FBoundingMode write FBoundingMode;
    property BoundingSpace: Byte read FBoundingSpace write FBoundingSpace;
    property BVRayCastIntersect: Boolean read FBVRayCastIntersect write FBVRayCastIntersect;
    property BVTestEnabled: Boolean read FBVTestEnabled write FBVTestEnabled;
    property BVTestShpereRadius: Single read FBVTestShpereRadius write FBVTestShpereRadius;
    property BVUseTrackNode: Boolean read FBVUseTrackNode write FBVUseTrackNode;
    property CIAvoidPointMaxAngle: Single read FCIAvoidPointMaxAngle write FCIAvoidPointMaxAngle;
    property CIDeltaStep: Single read FCIDeltaStep write FCIDeltaStep;
    property CIDistExtPointEpsilon: Single read FCIDistExtPointEpsilon write FCIDistExtPointEpsilon;
    property CIEnabled: Boolean read FCIEnabled write FCIEnabled;
    property CIEpsilonAngle: Single read FCIEpsilonAngle write FCIEpsilonAngle;
    property CIEpsilonMove: Single read FCIEpsilonMove write FCIEpsilonMove;
    property CIEpsilonShift: Single read FCIEpsilonShift write FCIEpsilonShift;
    property CIIntersectRadius: Single read FCIIntersectRadius write FCIIntersectRadius;
    property CIMass: Single read FCIMass write FCIMass;
    property CIMaxCollideCounter: Integer read FCIMaxCollideCounter write FCIMaxCollideCounter;
    property CIMaxDistKoef: Single read FCIMaxDistKoef write FCIMaxDistKoef;
    property CIMaxProcessObject: Integer read FCIMaxProcessObject write FCIMaxProcessObject;
    property CIMovable: Boolean read FCIMovable write FCIMovable;
    property CIRotationSpeed: Single read FCIRotationSpeed write FCIRotationSpeed;
    property CIStuckAngle: Single read FCIStuckAngle write FCIStuckAngle;
    property CollidedExecMMNoneEn: Boolean read FCollidedExecMMNoneEn write FCollidedExecMMNoneEn;
    property CollidedExecMMNoneFr: Boolean read FCollidedExecMMNoneFr write FCollidedExecMMNoneFr;
    property CollidedExecMMNoneNl: Boolean read FCollidedExecMMNoneNl write FCollidedExecMMNoneNl;
    property CollidedExecRQEn: Byte read FCollidedExecRQEn write FCollidedExecRQEn;
    property CollidedExecRQFOVEn: Single read FCollidedExecRQFOVEn write FCollidedExecRQFOVEn;
    property CollidedExecRQFOVFr: Single read FCollidedExecRQFOVFr write FCollidedExecRQFOVFr;
    property CollidedExecRQFOVNl: Single read FCollidedExecRQFOVNl write FCollidedExecRQFOVNl;
    property CollidedExecRQFr: Byte read FCollidedExecRQFr write FCollidedExecRQFr;
    property CollidedExecRQNl: Byte read FCollidedExecRQNl write FCollidedExecRQNl;
    property CollidedStateCache: Pointer read FCollidedStateCache write FCollidedStateCache; // ?
    property CollidedStateName: string read FCollidedStateName write SetCollidedStateName;
    property CustomBoundingSphere: Single read FCustomBoundingSphere write FCustomBoundingSphere;
    property Detection: Boolean read FDetection write FDetection;
    property ExecStateAsFunc: Boolean read FExecStateAsFunc write FExecStateAsFunc;
    property Priority: Integer read FPriority write FPriority;
    property RayCastIntersect: Boolean read FRayCastIntersect write FRayCastIntersect;
    property RayCastNotifyState: string read FRayCastNotifyState write FRayCastNotifyState;
    property RayCastUsingTLF: Boolean read FRayCastUsingTLF write FRayCastUsingTLF;
    property UncollideDelta: Single read FUncollideDelta write FUncollideDelta;
    property UnCollidedExecMMNoneEn: Boolean read FUnCollidedExecMMNoneEn write FUnCollidedExecMMNoneEn;
    property UnCollidedExecMMNoneFr: Boolean read FUnCollidedExecMMNoneFr write FUnCollidedExecMMNoneFr;
    property UnCollidedExecMMNoneNl: Boolean read FUnCollidedExecMMNoneNl write FUnCollidedExecMMNoneNl;
    property UnCollidedExecRQEn: Byte read FUnCollidedExecRQEn write FUnCollidedExecRQEn;
    property UnCollidedExecRQFOVEn: Single read FUnCollidedExecRQFOVEn write FUnCollidedExecRQFOVEn;
    property UnCollidedExecRQFOVFr: Single read FUnCollidedExecRQFOVFr write FUnCollidedExecRQFOVFr;
    property UnCollidedExecRQFOVNl: Single read FUnCollidedExecRQFOVNl write FUnCollidedExecRQFOVNl;
    property UnCollidedExecRQFr: Byte read FUnCollidedExecRQFr write FUnCollidedExecRQFr;
    property UnCollidedExecRQNl: Byte read FUnCollidedExecRQNl write FUnCollidedExecRQNl;
    property UnCollidedExecRQTestAllFrontFr: Boolean read FUnCollidedExecRQTestAllFrontFr write FUnCollidedExecRQTestAllFrontFr;
    property UncollidedStateCache: Pointer read FUncollidedStateCache write FUncollidedStateCache; // ?
    property UncollidedStateName: string read FUncollidedStateName write SetUncollidedStateName;
    property UseCameraCollision: Boolean read FUseCameraCollision write FUseCameraCollision;
    property UseCustAABBinSP: Boolean read FUseCustAABBinSP write FUseCustAABBinSP;
    property UseCustTransformed: Boolean read FUseCustTransformed write FUseCustTransformed;
    property UseNoSPCull: Boolean read FUseNoSPCull write FUseNoSPCull;
  end;

  { InstanceSize 32 }
  TXActorProperty = class(TXBaseProperty)
  public
    FLODActorName: string; // +C
    FRandomMeshName: Boolean; // +10
    FDefaultMeshName: string; // +14
    FUseableMeshes: TBooleanDynArray; // +18
    FUseParentTLFToPosition: Boolean; // +1C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B9FC4
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009B9E64
    constructor Create(AOwner: TXProperties); override; // @009BA224
    procedure Assign(P0: TXBaseProperty); override; // @009BA294
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BA308
    function GetClassName: string; override; // @009BA380
    procedure SaveToBinStream(P0: TStream); override; // @009BA3AC
    procedure LoadFromBinStream(P0: TStream); override; // @009BA460
    destructor Destroy; override; // @009BA264
    function GetUseableMesh(Index: Integer): Boolean; // @009BA158
    procedure SetUseableMesh(Index: Integer; Value: Boolean); // @009BA17C
    procedure RemoveUseableMesh(Index: Integer); // @009BA1A8
    function GetCountUseableMeshes: Integer; // @009BA1F8
    procedure SetCountUseableMeshes(P0: Integer); // @009BA204
    property UseableMesh[Index: Integer]: Boolean read GetUseableMesh write SetUseableMesh;
    property CountUseableMeshes: Integer read GetCountUseableMeshes write SetCountUseableMeshes;
    property DefaultMeshName: string read FDefaultMeshName write FDefaultMeshName;
    property LODActorName: string read FLODActorName write FLODActorName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName;
    property UseableMeshes: TBooleanDynArray read FUseableMeshes write FUseableMeshes; // ?
    property UseParentTLFToPosition: Boolean read FUseParentTLFToPosition write FUseParentTLFToPosition;
  end;

  { InstanceSize 44 }
  TXMeshMaterialProperty = class(TXBaseProperty)
  public
    FDefaultMaterialName: string; // +C
    FRandomMaterialName: Boolean; // +10
    FUseableMaterials: TStringList; // +14
    FUseSeasonMaterial: Boolean; // +18
    FUseableSummerMaterials: TStringList; // +1C
    FUseableAutumnMaterials: TStringList; // +20
    FUseableWinterMaterials: TStringList; // +24
    FUseableSpringMaterials: TStringList; // +28
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BA82C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BA690
    constructor Create(AOwner: TXProperties); override; // @009BA560
    procedure Assign(P0: TXBaseProperty); override; // @009BA9F4
    function GetClassName: string; override; // @009BAA70
    procedure SaveToBinStream(P0: TStream); override; // @009BAAA4
    procedure LoadFromBinStream(P0: TStream); override; // @009BAC9C
    destructor Destroy; override; // @009BA5E4
    function GetUseableMaterials: TStrings; // @009BA63C
    procedure SetUseableMaterials(Value: TStrings); // @009BA640
    procedure SetUseableSummerMaterials(Value: TStrings); // @009BA650
    procedure SetUseableAutumnMaterials(Value: TStrings); // @009BA660
    procedure SetUseableWinterMaterials(Value: TStrings); // @009BA670
    procedure SetUseableSpringMaterials(Value: TStrings); // @009BA680
    property UseableMaterials: TStrings read GetUseableMaterials write SetUseableMaterials;
    property DefaultMaterialName: string read FDefaultMaterialName write FDefaultMaterialName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property UseableAutumnMaterials: TStringList read FUseableAutumnMaterials write FUseableAutumnMaterials;
    property UseableSpringMaterials: TStringList read FUseableSpringMaterials write FUseableSpringMaterials;
    property UseableSummerMaterials: TStringList read FUseableSummerMaterials write FUseableSummerMaterials;
    property UseableWinterMaterials: TStringList read FUseableWinterMaterials write FUseableWinterMaterials;
    property UseSeasonMaterial: Boolean read FUseSeasonMaterial write FUseSeasonMaterial;
  end;

  { InstanceSize 16 }
  TXMaterialProperty = class(TXBaseProperty)
  public
    FMeshMaterials: TPersistentObjectList; // +C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BAF04
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BAE54
    constructor Create(AOwner: TXProperties); override; // @009BAFC8
    procedure Assign(P0: TXBaseProperty); override; // @009BB044
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BB0AC
    function GetClassName: string; override; // @009BB17C
    procedure SaveToBinStream(P0: TStream); override; // @009BB1AC
    procedure LoadFromBinStream(P0: TStream); override; // @009BB20C
    destructor Destroy; override; // @009BB00C
    function GetMeshMaterial(Index: Integer): TXMeshMaterialProperty; // @009BAF78
    function GetMeshMaterialsCount: Integer; // @009BAFA0
    procedure SetMeshMaterialsCount(Value: Integer); // @009BAFA8
    function MeshMaterialsAdd: TXMeshMaterialProperty; // @009BB260
    procedure MeshMaterialsRemove(Index: Integer); // @009BB284
    procedure MeshMaterialsClear; // @009BB2AC
    property MeshMaterial[Index: Integer]: TXMeshMaterialProperty read GetMeshMaterial; // ?
    property MeshMaterialsCount: Integer read GetMeshMaterialsCount write SetMeshMaterialsCount;
    property MeshMaterials: TPersistentObjectList read FMeshMaterials write FMeshMaterials; // ?
  end;

  { InstanceSize 72 }
  TXStateMachineProperty = class(TXBaseProperty)
  public
    FActive: Boolean; // +C
    FStateMachine: TXStateMachine; // +10
    FInitStateName: string; // +14
    FDestroyStateName: string; // +18
    FDesignInitStateName: string; // +1C
    FProgressOption: TXStateMachineProgressOption; // +20
    FProgressChildOption: TXStateMachineProgressChildrenOption; // +21
    FInterval: Integer; // +24
    FBeforeSaveStateName: string; // +28
    FBeforeSaveStateIndex: Integer; // +2C
    FAfterLoadStateName: string; // +30
    FAfterLoadStateIndex: Integer; // +34
    FInLoadStateName: string; // +38
    FInLoadStateIndex: Integer; // +3C
    FTagChangedStateName: string; // +40
    FTagChangedStateIndex: Integer; // +44
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BB514
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BB2EC
    constructor Create(AOwner: TXProperties); override; // @009BBB30
    procedure Assign(P0: TXBaseProperty); override; // @009BBC0C
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BBCC8
    function GetClassName: string; override; // @009BBD5C
    procedure SaveToBinStream(P0: TStream); override; // @009BBD90
    procedure LoadFromBinStream(P0: TStream); override; // @009BBE38
    destructor Destroy; override; // @009BBBDC
    function GetAfterLoadStateIndex: Integer; // @009BBA2C
    function GetInLoadStateIndex: Integer; // @009BBA6C
    function GetTagChangedStateIndex: Integer; // @009BBAAC
    procedure SetTagChangedStateName(const P0: string); // @009BBAC8
    function GetBeforeSaveStateIndex: Integer; // @009BBAE4
    procedure SetStateMachine(AStateMachine: TXStateMachine); // @009BBB24
    property AfterLoadStateIndex: Integer read GetAfterLoadStateIndex; // ?
    property InLoadStateIndex: Integer read GetInLoadStateIndex; // ?
    property TagChangedStateIndex: Integer read GetTagChangedStateIndex; // ?
    property BeforeSaveStateIndex: Integer read GetBeforeSaveStateIndex; // ?
    property Active: Boolean read FActive write FActive;
    property AfterLoadStateName: string read FAfterLoadStateName write FAfterLoadStateName;
    property BeforeSaveStateName: string read FBeforeSaveStateName write FBeforeSaveStateName;
    property DesignInitStateName: string read FDesignInitStateName write FDesignInitStateName;
    property DestroyStateName: string read FDestroyStateName write FDestroyStateName;
    property InitStateName: string read FInitStateName write FInitStateName;
    property InLoadStateName: string read FInLoadStateName write FInLoadStateName;
    property Interval: Integer read FInterval write FInterval;
    property ProgressChildOption: TXStateMachineProgressChildrenOption read FProgressChildOption write FProgressChildOption;
    property ProgressOption: TXStateMachineProgressOption read FProgressOption write FProgressOption;
    property StateMachine: TXStateMachine read FStateMachine write SetStateMachine;
    property TagChangedStateName: string read FTagChangedStateName write SetTagChangedStateName;
  end;

  { InstanceSize 36 }
  TXMoveProperty = class(TXBaseProperty)
  public
    FMoveStep: Single; // +C
    FMoveStepInterval: Integer; // +10
    FEpsilonDistance: Single; // +14
    VirtualDirection: TAffineVector; // +18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC02C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BBF6C
    constructor Create(AOwner: TXProperties); override; // @009BC0EC
    procedure Assign(P0: TXBaseProperty); override; // @009BC160
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BC1B0
    function GetClassName: string; override; // @009BC204
    procedure SaveToBinStream(P0: TStream); override; // @009BC230
    procedure LoadFromBinStream(P0: TStream); override; // @009BC284
    destructor Destroy; override; // @009BC138
    property EpsilonDistance: Single read FEpsilonDistance write FEpsilonDistance;
    property MoveStep: Single read FMoveStep write FMoveStep;
    property MoveStepInterval: Integer read FMoveStepInterval write FMoveStepInterval;
  end;

  { InstanceSize 36 }
  TXRotateProperty = class(TXBaseProperty)
  public
    FTurnStepInterval: Integer; // +C
    FTurnStep: Single; // +10
    FEpsilonAngle: Single; // +14
    VirtualUp: TAffineVector; // +18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC390
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC2D8
    constructor Create(AOwner: TXProperties); override; // @009BC448
    procedure Assign(P0: TXBaseProperty); override; // @009BC4BC
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BC50C
    function GetClassName: string; override; // @009BC560
    procedure SaveToBinStream(P0: TStream); override; // @009BC58C
    procedure LoadFromBinStream(P0: TStream); override; // @009BC5E0
    destructor Destroy; override; // @009BC494
    property EpsilonAngle: Single read FEpsilonAngle write FEpsilonAngle;
    property TurnStep: Single read FTurnStep write FTurnStep;
    property TurnStepInterval: Integer read FTurnStepInterval write FTurnStepInterval;
  end;

  { InstanceSize 28 }
  TXSoundProperty = class(TXBaseProperty)
  public
    FSoundLibraryName: string; // +C
    FSoundSourceName: string; // +10
    FSoundRadius: Single; // +14
    FSoundVolume: Single; // +18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC6EC
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC634
    constructor Create(AOwner: TXProperties); override; // @009BC7A4
    procedure Assign(P0: TXBaseProperty); override; // @009BC820
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BC870
    function GetClassName: string; override; // @009BC8C0
    procedure SaveToBinStream(P0: TStream); override; // @009BC8EC
    procedure LoadFromBinStream(P0: TStream); override; // @009BC938
    destructor Destroy; override; // @009BC7F8
    property SoundLibraryName: string read FSoundLibraryName write FSoundLibraryName;
    property SoundRadius: Single read FSoundRadius write FSoundRadius;
    property SoundSourceName: string read FSoundSourceName write FSoundSourceName;
    property SoundVolume: Single read FSoundVolume write FSoundVolume;
  end;

  { InstanceSize 60 }
  TXPFXProperty = class(TXBaseProperty)
  public
    FLibSourceID: Integer; // +C
    FLibSourceName: string; // +10
    FLibManagerName: string; // +14
    FBehaviourClass: string; // +18
    FBehaviourStruct: TObject; // +1C
    FEffectClass: string; // +20
    FEffectStruct: TObject; // +24
    FBehavioursStored: Boolean; // +28
    FEffectsStored: Boolean; // +29
    FEffects: TObject; // +2C
    FBehaviours: TObject; // +30
    FRunProg: TDSBaseObject; // +34
    FRunCode: string; // +38
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BCBFC
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BC9D4
    constructor Create(AOwner: TXProperties); override; // @009BCE98
    procedure Assign(P0: TXBaseProperty); override; // @009BCF90
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BD0B8
    function GetClassName: string; override; // @009BD1E4
    procedure SaveToBinStream(P0: TStream); override; // @009BD20C
    procedure LoadFromBinStream(P0: TStream); override; // @009BD30C
    destructor Destroy; override; // @009BCF34
    procedure DoRunCode(Sender: TObject); // @009BD4A8
    property BehaviourClass: string read FBehaviourClass write FBehaviourClass;
    property Behaviours: TObject read FBehaviours write FBehaviours;
    property BehavioursStored: Boolean read FBehavioursStored write FBehavioursStored;
    property BehaviourStruct: TObject read FBehaviourStruct write FBehaviourStruct;
    property EffectClass: string read FEffectClass write FEffectClass;
    property Effects: TObject read FEffects write FEffects;
    property EffectsStored: Boolean read FEffectsStored write FEffectsStored;
    property EffectStruct: TObject read FEffectStruct write FEffectStruct;
    property LibManagerName: string read FLibManagerName write FLibManagerName;
    property LibSourceID: Integer read FLibSourceID write FLibSourceID;
    property LibSourceName: string read FLibSourceName write FLibSourceName;
    property RunCode: string read FRunCode write FRunCode;
    property RunProg: TDSBaseObject read FRunProg write FRunProg; // ?
  end;

  { InstanceSize 32 }
  TXFrameAnimationProperty = class(TXBaseProperty)
  public
    FDefaultFrameAnimationName: string; // +C
    FDefaultFrameAnimationMode: TActorAnimationMode; // +10
    FFrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption; // +11
    FFrameAnimationSwitchChildren: Boolean; // +12
    FDefaultFrameAnimationCycles: string; // +14
    FFrameAnimationCyclesLibName: string; // +18
    FRandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation; // +1C
    FRandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation; // +1D
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BD724
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BD4E4
    constructor Create(AOwner: TXProperties); override; // @009BD9AC
    procedure Assign(P0: TXBaseProperty); override; // @009BDA0C
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BDA78
    function GetClassName: string; override; // @009BDAE8
    procedure SaveToBinStream(P0: TStream); override; // @009BDB1C
    procedure LoadFromBinStream(P0: TStream); override; // @009BDBA0
    destructor Destroy; override; // @009BD9E4
    property DefaultFrameAnimationCycles: string read FDefaultFrameAnimationCycles write FDefaultFrameAnimationCycles;
    property DefaultFrameAnimationMode: TActorAnimationMode read FDefaultFrameAnimationMode write FDefaultFrameAnimationMode;
    property DefaultFrameAnimationName: string read FDefaultFrameAnimationName write FDefaultFrameAnimationName;
    property FrameAnimationCyclesLibName: string read FFrameAnimationCyclesLibName write FFrameAnimationCyclesLibName;
    property FrameAnimationSwitchChildren: Boolean read FFrameAnimationSwitchChildren write FFrameAnimationSwitchChildren;
    property FrameAnimationSynchronizeOption: TXFrameAnimationSynchronizeOption read FFrameAnimationSynchronizeOption write FFrameAnimationSynchronizeOption;
    property RandomOffsetFrameAnimation: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimation write FRandomOffsetFrameAnimation;
    property RandomOffsetFrameAnimationCycles: TXAnimationControllerSwitchAnimation read FRandomOffsetFrameAnimationCycles write FRandomOffsetFrameAnimationCycles;
  end;

  { InstanceSize 40 }
  TXScaleProperty = class(TXBaseProperty)
  public
    DefaultScale: TAffineVector; // +C
    FRandomScale: Boolean; // +18
    FMinScaleFactor: Single; // +1C
    FMaxScaleFactor: Single; // +20
    FDefaultScaleFactor: Single; // +24
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BDD68
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BDC84
    constructor Create(AOwner: TXProperties); override; // @009BDE4C
    procedure Assign(P0: TXBaseProperty); override; // @009BDEC8
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BDF1C
    function GetClassName: string; override; // @009BDF74
    procedure SaveToBinStream(P0: TStream); override; // @009BDFA0
    procedure LoadFromBinStream(P0: TStream); override; // @009BE004
    destructor Destroy; override; // @009BDEA0
    property DefaultScaleFactor: Single read FDefaultScaleFactor write FDefaultScaleFactor;
    property MaxScaleFactor: Single read FMaxScaleFactor write FMaxScaleFactor;
    property MinScaleFactor: Single read FMinScaleFactor write FMinScaleFactor;
    property RandomScale: Boolean read FRandomScale write FRandomScale;
  end;

  { InstanceSize 80 }
  TXDirectionUpProperty = class(TXBaseProperty)
  public
    DefaultDirection: TVector; // +C
    DefaultUp: TVector; // +1C
    FRandomPitchAngle: Boolean; // +2C
    FDefaultPitchAngle: Single; // +30
    FDeltaPitchAngle: Single; // +34
    FRandomRollAngle: Boolean; // +38
    FDefaultRollAngle: Single; // +3C
    FDeltaRollAngle: Single; // +40
    FRandomTurnAngle: Boolean; // +44
    FDefaultTurnAngle: Single; // +48
    FDeltaTurnAngle: Single; // +4C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BE24C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BE068
    constructor Create(AOwner: TXProperties); override; // @009BE430
    procedure Assign(P0: TXBaseProperty); override; // @009BE4B0
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BE52C
    function GetClassName: string; override; // @009BE5A8
    procedure SaveToBinStream(P0: TStream); override; // @009BE5D8
    procedure LoadFromBinStream(P0: TStream); override; // @009BE69C
    destructor Destroy; override; // @009BE488
    property DefaultPitchAngle: Single read FDefaultPitchAngle write FDefaultPitchAngle;
    property DefaultRollAngle: Single read FDefaultRollAngle write FDefaultRollAngle;
    property DefaultTurnAngle: Single read FDefaultTurnAngle write FDefaultTurnAngle;
    property DeltaPitchAngle: Single read FDeltaPitchAngle write FDeltaPitchAngle;
    property DeltaRollAngle: Single read FDeltaRollAngle write FDeltaRollAngle;
    property DeltaTurnAngle: Single read FDeltaTurnAngle write FDeltaTurnAngle;
    property RandomPitchAngle: Boolean read FRandomPitchAngle write FRandomPitchAngle;
    property RandomRollAngle: Boolean read FRandomRollAngle write FRandomRollAngle;
    property RandomTurnAngle: Boolean read FRandomTurnAngle write FRandomTurnAngle;
  end;

  { InstanceSize 24 }
  TXDispersitionProperty = class(TXBaseProperty)
  public
    FRandomDispersition: Boolean; // +C
    FDefaultDispersition: Single; // +10
    FMaxDispersition: Single; // +14
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BE7FC
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BE760
    constructor Create(AOwner: TXProperties); override; // @009BE898
    procedure Assign(P0: TXBaseProperty); override; // @009BE8F8
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BE934
    function GetClassName: string; override; // @009BE974
    procedure SaveToBinStream(P0: TStream); override; // @009BE9A8
    procedure LoadFromBinStream(P0: TStream); override; // @009BE9F0
    destructor Destroy; override; // @009BE8D0
    property DefaultDispersition: Single read FDefaultDispersition write FDefaultDispersition;
    property MaxDispersition: Single read FMaxDispersition write FMaxDispersition;
    property RandomDispersition: Boolean read FRandomDispersition write FRandomDispersition;
  end;

  { InstanceSize 36 }
  TXOffsetProperty = class(TXBaseProperty)
  public
    Offset: TAffineVector; // +C
    FAutoOffset: Boolean; // +18
    FOffsetCollideOption: Byte; // +19
    FAutoExt: Boolean; // +1A
    FAutoPlateauTerrain: Boolean; // +1B
    FAutoPlateauTerrainRadius: Single; // +1C
    FAutoNormalizeTerrain: Boolean; // +20
    FAutoDirectToCenter: Boolean; // +21
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BEBE0
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BEA38
    constructor Create(AOwner: TXProperties); override; // @009BEDB0
    procedure Assign(P0: TXBaseProperty); override; // @009BEE44
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BEEAC
    function GetClassName: string; override; // @009BEF18
    procedure SaveToBinStream(P0: TStream); override; // @009BEF44
    procedure LoadFromBinStream(P0: TStream); override; // @009BEFD8
    destructor Destroy; override; // @009BEE1C
    property AutoDirectToCenter: Boolean read FAutoDirectToCenter write FAutoDirectToCenter;
    property AutoExt: Boolean read FAutoExt write FAutoExt;
    property AutoNormalizeTerrain: Boolean read FAutoNormalizeTerrain write FAutoNormalizeTerrain;
    property AutoOffset: Boolean read FAutoOffset write FAutoOffset;
    property AutoPlateauTerrain: Boolean read FAutoPlateauTerrain write FAutoPlateauTerrain;
    property AutoPlateauTerrainRadius: Single read FAutoPlateauTerrainRadius write FAutoPlateauTerrainRadius;
    property OffsetCollideOption: Byte read FOffsetCollideOption write FOffsetCollideOption;
  end;

  { InstanceSize 56 }
  TXChildProperty = class(TXBaseProperty)
  public
    FBaseName: string; // +C
    FRaceName: string; // +10
    FDefaultMeshName: string; // +14
    FRandomMeshName: Boolean; // +18
    FMesh: TStringList; // +1C
    FDefaultMaterialName: string; // +20
    FRandomMaterialName: Boolean; // +24
    FMaterials: TStringList; // +28
    FOption: Byte; // +2C
    FStartStateName: string; // +30
    FUseable: Boolean; // +34
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BF26C
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BF06C
    constructor Create(AOwner: TXProperties); override; // @009BF504
    procedure Assign(P0: TXBaseProperty); override; // @009BF594
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BF624
    function GetClassName: string; override; // @009BF6BC
    procedure SaveToBinStream(P0: TStream); override; // @009BF6E8
    procedure LoadFromBinStream(P0: TStream); override; // @009BF850
    destructor Destroy; override; // @009BF558
    property BaseName: string read FBaseName write FBaseName;
    property DefaultMaterialName: string read FDefaultMaterialName write FDefaultMaterialName;
    property DefaultMeshName: string read FDefaultMeshName write FDefaultMeshName;
    property Materials: TStringList read FMaterials write FMaterials;
    property Mesh: TStringList read FMesh write FMesh;
    property Option: Byte read FOption write FOption;
    property RaceName: string read FRaceName write FRaceName;
    property RandomMaterialName: Boolean read FRandomMaterialName write FRandomMaterialName;
    property RandomMeshName: Boolean read FRandomMeshName write FRandomMeshName;
    property StartStateName: string read FStartStateName write FStartStateName;
    property Useable: Boolean read FUseable write FUseable;
  end;

  { InstanceSize 16 }
  TXMeshChildrenProperty = class(TXBaseProperty)
  public
    FChildren: TPersistentObjectList; // +C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BFA74
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BF9C0
    constructor Create(AOwner: TXProperties); override; // @009BFB40
    procedure Assign(P0: TXBaseProperty); override; // @009BFBC4
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009BFBF8
    function GetClassName: string; override; // @009BFC30
    procedure SaveToBinStream(P0: TStream); override; // @009BFC64
    procedure LoadFromBinStream(P0: TStream); override; // @009BFCCC
    destructor Destroy; override; // @009BFB8C
    procedure SetChildren(Value: TPersistentObjectList); // @009BFAEC
    function Add: TXChildProperty; // @009BFD20
    function Get(Index: Integer): TXChildProperty; // @009BFD44
    procedure Delete(Index: Integer); // @009BFD68
    procedure Clear; // @009BFD90
    function Count: Integer; // @009BFDC4
    property Children: TPersistentObjectList read FChildren write SetChildren;
  end;

  { InstanceSize 20 }
  TXAutoChildrenProperty = class(TXBaseProperty)
  public
    FMeshList: TPersistentObjectList; // +C
    FCustom: Boolean; // +10
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BFEA0
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009BFDCC
    constructor Create(AOwner: TXProperties); override; // @009BFF48
    procedure Assign(P0: TXBaseProperty); override; // @009BFFC8
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009C0004
    function GetClassName: string; override; // @009C0044
    procedure SaveToBinStream(P0: TStream); override; // @009C0078
    procedure LoadFromBinStream(P0: TStream); override; // @009C00F0
    destructor Destroy; override; // @009BFF90
    procedure SetMeshList(Value: TPersistentObjectList); // @009C0148
    function Add: TXMeshChildrenProperty; // @009C019C
    function Get(Index: Integer): TXMeshChildrenProperty; // @009C01C0
    procedure Delete(Index: Integer); // @009C01E4
    procedure Clear; // @009C020C
    function Count: Integer; // @009C0240
    property Custom: Boolean read FCustom write FCustom;
    property MeshList: TPersistentObjectList read FMeshList write SetMeshList;
  end;

  { InstanceSize 48 }
  TXSelectionProperty = class(TXBaseProperty)
  public
    FSelectionOption: TXSelectionOption; // +C
    FSelectionSize: Single; // +10
    FSelectionOffsetY: Single; // +14
    FSelectionAutoScale: Boolean; // +18
    FSelectionTerrainCollide: Boolean; // +19
    FSelectionWidth: Single; // +1C
    FSelectionColor: TOSWColor; // +20
    FMaterialName: string; // +24
    FMaterialLibraryName: string; // +28
    FMaterial: TOSWMaterial; // +2C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C0440
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C0248
    constructor Create(AOwner: TXProperties); override; // @009C067C
    procedure Assign(P0: TXBaseProperty); override; // @009C0710
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009C078C
    function GetClassName: string; override; // @009C080C
    procedure SaveToBinStream(P0: TStream); override; // @009C083C
    procedure LoadFromBinStream(P0: TStream); override; // @009C0924
    destructor Destroy; override; // @009C06D4
    procedure SetSelectionColor(AColor: TOSWColor); // @009C0670
    property Material: TOSWMaterial read FMaterial write FMaterial;
    property MaterialLibraryName: string read FMaterialLibraryName write FMaterialLibraryName;
    property MaterialName: string read FMaterialName write FMaterialName;
    property SelectionAutoScale: Boolean read FSelectionAutoScale write FSelectionAutoScale;
    property SelectionColor: TOSWColor read FSelectionColor write SetSelectionColor;
    property SelectionOffsetY: Single read FSelectionOffsetY write FSelectionOffsetY;
    property SelectionOption: TXSelectionOption read FSelectionOption write FSelectionOption;
    property SelectionSize: Single read FSelectionSize write FSelectionSize;
    property SelectionTerrainCollide: Boolean read FSelectionTerrainCollide write FSelectionTerrainCollide;
    property SelectionWidth: Single read FSelectionWidth write FSelectionWidth;
  end;

  { InstanceSize 28 }
  TXDecalProperty = class(TXBaseProperty)
  public
    FRandomDecal: Boolean; // +C
    FDefaultDecalName: string; // +10
    FAutoDestroyDecal: Boolean; // +14
    FDecalLibraryNames: TStrings; // +18
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C0B40
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C0A7C
    constructor Create(AOwner: TXProperties); override; // @009C0C1C
    procedure Assign(P0: TXBaseProperty); override; // @009C0C98
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009C0CE8
    function GetClassName: string; override; // @009C0D38
    procedure SaveToBinStream(P0: TStream); override; // @009C0D64
    procedure LoadFromBinStream(P0: TStream); override; // @009C0E2C
    destructor Destroy; override; // @009C0C68
    procedure SetDecalLibraryNames(Value: TStrings); // @009C0C0C
    property AutoDestroyDecal: Boolean read FAutoDestroyDecal write FAutoDestroyDecal;
    property DecalLibraryNames: TStrings read FDecalLibraryNames write SetDecalLibraryNames;
    property DefaultDecalName: string read FDefaultDecalName write FDefaultDecalName;
    property RandomDecal: Boolean read FRandomDecal write FRandomDecal;
  end;

  { InstanceSize 16 }
  TXCmdsProperty = class(TXBaseProperty)
  public
    FCmds: TXCmds; // +C
    function LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C1438
    function SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; override; // @009C0EEC
    constructor Create(AOwner: TXProperties); override; // @009C19B4
    procedure Assign(P0: TXBaseProperty); override; // @009C1A30
    function AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; override; // @009C1A64
    function GetClassName: string; override; // @009C1A9C
    procedure SaveToBinStream(P0: TStream); override; // @009C1AC8
    procedure LoadFromBinStream(P0: TStream); override; // @009C1AE8
    destructor Destroy; override; // @009C1A00
    property Cmds: TXCmds read FCmds write FCmds;
  end;

  { InstanceSize 100 }
  TXProperties = class(TObject)
  public
    FOwner: TXProperties; // +4
    FMainProperty: TXMainProperty; // +8
    FDebugProperty: TXDebugProperty; // +C
    FDesignProperty: TXDesignProperty; // +10
    FStringProperty: TXStringProperty; // +14
    FCollisionMaskProperty: TXCollisionMaskProperty; // +18
    FCollisionMeshProperty: TXCollisionMeshProperty; // +1C
    FActorProperty: TXActorProperty; // +20
    FMaterialProperty: TXMaterialProperty; // +24
    FStateMachineProperty: TXStateMachineProperty; // +28
    FMoveProperty: TXMoveProperty; // +2C
    FRotateProperty: TXRotateProperty; // +30
    FSoundProperty: TXSoundProperty; // +34
    FPFXProperty: TXPFXProperty; // +38
    FFrameAnimationProperty: TXFrameAnimationProperty; // +3C
    FScaleProperty: TXScaleProperty; // +40
    FDirectionUpProperty: TXDirectionUpProperty; // +44
    FDispersitionProperty: TXDispersitionProperty; // +48
    FOffsetProperty: TXOffsetProperty; // +4C
    FAutoChildrenProperty: TXAutoChildrenProperty; // +50
    FSelectionProperty: TXSelectionProperty; // +54
    FDecalProperty: TXDecalProperty; // +58
    FCmdsProperty: TXCmdsProperty; // +5C
    FStateMachineLibrary: TXStateMachineLibrary; // +60
    destructor Destroy; override; // @009C2210
    procedure SetMainProperty(AMainProperty: TXMainProperty); // @009C1B08
    procedure SetDebugProperty(ADebugProperty: TXDebugProperty); // @009C1B28
    procedure SetDesignProperty(ADesignProperty: TXDesignProperty); // @009C1B48
    procedure SetStringProperty(AStringProperty: TXStringProperty); // @009C1B68
    procedure SetCollisionMaskProperty(ACollisionMaskProperty: TXCollisionMaskProperty); // @009C1B88
    procedure SetCollisionMeshProperty(ACollisionMeshProperty: TXCollisionMeshProperty); // @009C1BA8
    procedure SetActorProperty(AActorProperty: TXActorProperty); // @009C1BC8
    procedure SetMaterialProperty(AMaterialProperty: TXMaterialProperty); // @009C1BE8
    procedure SetStateMachineProperty(AStateMachineProperty: TXStateMachineProperty); // @009C1C08
    procedure SetMoveProperty(AMoveProperty: TXMoveProperty); // @009C1C28
    procedure SetRotateProperty(ARotateProperty: TXRotateProperty); // @009C1C48
    procedure SetSoundProperty(ASoundProperty: TXSoundProperty); // @009C1C68
    procedure SetPFXProperty(APFXProperty: TXPFXProperty); // @009C1C88
    procedure SetFrameAnimationProperty(AFrameAnimationProperty: TXFrameAnimationProperty); // @009C1CA8
    procedure SetScaleProperty(AScaleProperty: TXScaleProperty); // @009C1CC8
    procedure SetDirectionUpProperty(ADirectionUpProperty: TXDirectionUpProperty); // @009C1CE8
    procedure SetDispersitionProperty(ADispersitionProperty: TXDispersitionProperty); // @009C1D08
    procedure SetOffsetProperty(AOffsetProperty: TXOffsetProperty); // @009C1D28
    procedure SetAutoChildrenProperty(AAutoChildrenProperty: TXAutoChildrenProperty); // @009C1D48
    procedure SetSelectionProperty(ASelectionProperty: TXSelectionProperty); // @009C1D68
    procedure SetDecalProperty(ADecalProperty: TXDecalProperty); // @009C1D88
    procedure SetCmdsProperty(ACmdsProperty: TXCmdsProperty); // @009C1DA8
    procedure SetOwner(P0: TXProperties); // @009C1DC8
    function GetStateMachineLibrary: TXStateMachineLibrary; // @009C203C
    procedure SetStateMachineLibrary(AStateMachineLibrary: TXStateMachineLibrary); // @009C204C
    function AssignBaseProperty(AClass: TClass; var Current: Integer; Value: Integer): Integer; // @009C2058
    function CreateBaseProperty(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty; // @009C209C
    procedure DestroyBaseProperty(AProperty: TXBaseProperty); // @009C20DC
    procedure DestroyBaseProperties; // @009C20F0
    constructor Create(P0: TXProperties); // @009C21D4
    procedure Assign(Source: TXProperties); // @009C223C
    procedure SaveToFile(const S: string); // @009C224C
    procedure SaveToStream(Stream: TStream); // @009C22AC
    procedure LoadFromFile(const FileName: string); // @009C258C
    procedure LoadFromStream(Stream: TStream); // @009C25EC
    function GetPropertyEnabled(P0: TXBaseProperty): Boolean; // @009C2A24
    function GetPropertyStatic(P0: TXBaseProperty): Boolean; // @009C2A34
    property StateMachineLibrary: TXStateMachineLibrary read GetStateMachineLibrary write SetStateMachineLibrary;
    property PropertyEnabled[P0: TXBaseProperty]: Boolean read GetPropertyEnabled; // ?
    property PropertyStatic[P0: TXBaseProperty]: Boolean read GetPropertyStatic; // ?
    property ActorProperty: TXActorProperty read FActorProperty write SetActorProperty;
    property AutoChildrenProperty: TXAutoChildrenProperty read FAutoChildrenProperty write SetAutoChildrenProperty;
    property CmdsProperty: TXCmdsProperty read FCmdsProperty write SetCmdsProperty;
    property CollisionMaskProperty: TXCollisionMaskProperty read FCollisionMaskProperty write SetCollisionMaskProperty;
    property CollisionMeshProperty: TXCollisionMeshProperty read FCollisionMeshProperty write SetCollisionMeshProperty;
    property DebugProperty: TXDebugProperty read FDebugProperty write SetDebugProperty;
    property DecalProperty: TXDecalProperty read FDecalProperty write SetDecalProperty;
    property DesignProperty: TXDesignProperty read FDesignProperty write SetDesignProperty;
    property DirectionUpProperty: TXDirectionUpProperty read FDirectionUpProperty write SetDirectionUpProperty;
    property DispersitionProperty: TXDispersitionProperty read FDispersitionProperty write SetDispersitionProperty;
    property FrameAnimationProperty: TXFrameAnimationProperty read FFrameAnimationProperty write SetFrameAnimationProperty;
    property MainProperty: TXMainProperty read FMainProperty write SetMainProperty;
    property MaterialProperty: TXMaterialProperty read FMaterialProperty write SetMaterialProperty;
    property MoveProperty: TXMoveProperty read FMoveProperty write SetMoveProperty;
    property OffsetProperty: TXOffsetProperty read FOffsetProperty write SetOffsetProperty;
    property Owner: TXProperties read FOwner write SetOwner;
    property PFXProperty: TXPFXProperty read FPFXProperty write SetPFXProperty;
    property RotateProperty: TXRotateProperty read FRotateProperty write SetRotateProperty;
    property ScaleProperty: TXScaleProperty read FScaleProperty write SetScaleProperty;
    property SelectionProperty: TXSelectionProperty read FSelectionProperty write SetSelectionProperty;
    property SoundProperty: TXSoundProperty read FSoundProperty write SetSoundProperty;
    property StateMachineProperty: TXStateMachineProperty read FStateMachineProperty write SetStateMachineProperty;
    property StringProperty: TXStringProperty read FStringProperty write SetStringProperty;
  end;

var
  ctXMiniMapOption: array[0..7] of string; // @00A2EE64
  _NullProperties: TXProperties; // @00A2EE84


implementation

uses
  XMisc, OSWApplicationFileIO;


constructor TXBaseProperty.Create(AOwner: TXProperties); {@009B52D0}
begin
end;

destructor TXBaseProperty.Destroy; {@009B52F4}
begin
end;

procedure TXBaseProperty.Assign(P0: TXBaseProperty); {@009B531C}
begin
end;

function TXBaseProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B5330}
begin
end;

function TXBaseProperty.GetClassName: string; {@009B5344}
begin
end;

procedure TXBaseProperty.SaveToBinStream(P0: TStream); {@009B5350}
begin
end;

procedure TXBaseProperty.LoadFromBinStream(P0: TStream); {@009B5380}
begin
end;

function TXBaseProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B53B0}
begin
end;

function TXBaseProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5464}
begin
end;

function TXMainProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B54C8}
begin
end;

function TXMainProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5634}
begin
end;

procedure TXMainProperty.Assign(P0: TXBaseProperty); {@009B5844}
begin
end;

function TXMainProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B58BC}
begin
end;

function TXMainProperty.GetClassName: string; {@009B5914}
begin
end;

procedure TXMainProperty.SaveToBinStream(P0: TStream); {@009B5940}
begin
end;

procedure TXMainProperty.LoadFromBinStream(P0: TStream); {@009B59CC}
begin
end;

function TXDebugProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5AC4}
begin
end;

function TXDebugProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5B38}
begin
end;

procedure TXDebugProperty.Assign(P0: TXBaseProperty); {@009B5BC0}
begin
end;

function TXDebugProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B5BF8}
begin
end;

function TXDebugProperty.GetClassName: string; {@009B5C34}
begin
end;

procedure TXDebugProperty.SaveToBinStream(P0: TStream); {@009B5C60}
begin
end;

procedure TXDebugProperty.LoadFromBinStream(P0: TStream); {@009B5C98}
begin
end;

function TXDesignProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5CD0}
begin
end;

function TXDesignProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5D40}
begin
end;

procedure TXDesignProperty.Assign(P0: TXBaseProperty); {@009B5DCC}
begin
end;

function TXDesignProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B5E04}
begin
end;

function TXDesignProperty.GetClassName: string; {@009B5E40}
begin
end;

procedure TXDesignProperty.SaveToBinStream(P0: TStream); {@009B5E6C}
begin
end;

procedure TXDesignProperty.LoadFromBinStream(P0: TStream); {@009B5EA4}
begin
end;

function TXStringProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5EDC}
begin
end;

function TXStringProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B5FB4}
begin
end;

procedure TXStringProperty.SetClassification(Value: TStringList); {@009B60FC}
begin
end;

constructor TXStringProperty.Create(AOwner: TXProperties); {@009B610C}
begin
end;

destructor TXStringProperty.Destroy; {@009B6164}
begin
end;

procedure TXStringProperty.Assign(P0: TXBaseProperty); {@009B6194}
begin
end;

function TXStringProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B61E0}
begin
end;

function TXStringProperty.GetClassName: string; {@009B6230}
begin
end;

procedure TXStringProperty.SaveToBinStream(P0: TStream); {@009B625C}
begin
end;

procedure TXStringProperty.LoadFromBinStream(P0: TStream); {@009B6324}
begin
end;

function TXCollisionMaskProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B63EC}
begin
end;

function TXCollisionMaskProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B691C}
begin
end;

procedure TXCollisionMaskProperty.SetMask(ACollisionMask: TXCollisionMask); {@009B6FAC}
begin
end;

function TXCollisionMaskProperty.GetTestClassificationUnitList: TStrings; {@009B6FB8}
begin
end;

procedure TXCollisionMaskProperty.SetTestClassificationUnitList(Value: TStrings); {@009B6FBC}
begin
end;

function TXCollisionMaskProperty.GetTestBaseNameUnitList: TStrings; {@009B6FCC}
begin
end;

procedure TXCollisionMaskProperty.SetTestBaseNameUnitList(Value: TStrings); {@009B6FD0}
begin
end;

procedure TXCollisionMaskProperty.SetReflect(Value: Boolean); {@009B6FE0}
begin
end;

constructor TXCollisionMaskProperty.Create(AOwner: TXProperties); {@009B6FEC}
begin
end;

destructor TXCollisionMaskProperty.Destroy; {@009B705C}
begin
end;

procedure TXCollisionMaskProperty.Assign(P0: TXBaseProperty); {@009B70A0}
begin
end;

function TXCollisionMaskProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B7144}
begin
end;

function TXCollisionMaskProperty.GetClassName: string; {@009B71F0}
begin
end;

procedure TXCollisionMaskProperty.SaveToBinStream(P0: TStream); {@009B7224}
begin
end;

procedure TXCollisionMaskProperty.LoadFromBinStream(P0: TStream); {@009B74E4}
begin
end;

procedure TXCollisionMeshProperty.SetCollidedStateName(Value: string); {@009B77D4}
begin
end;

procedure TXCollisionMeshProperty.SetUncollidedStateName(Value: string); {@009B7838}
begin
end;

function TXCollisionMeshProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B789C}
begin
end;

function TXCollisionMeshProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B830C}
begin
end;

constructor TXCollisionMeshProperty.Create(AOwner: TXProperties); {@009B8F6C}
begin
end;

procedure TXCollisionMeshProperty.Assign(P0: TXBaseProperty); {@009B9134}
begin
end;

function TXCollisionMeshProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009B9380}
begin
end;

function TXCollisionMeshProperty.GetClassName: string; {@009B95D0}
begin
end;

procedure TXCollisionMeshProperty.SaveToBinStream(P0: TStream); {@009B9604}
begin
end;

procedure TXCollisionMeshProperty.LoadFromBinStream(P0: TStream); {@009B99A4}
begin
end;

procedure TXCollisionMeshProperty.ResetAddress; {@009B9DA0}
begin
end;

procedure TXCollisionMeshProperty.DoCollide(Sender: TObject); {@009B9DB4}
begin
end;

procedure TXCollisionMeshProperty.DoUncollide(Sender: TObject); {@009B9E0C}
begin
end;

function TXActorProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B9E64}
begin
end;

function TXActorProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009B9FC4}
begin
end;

function TXActorProperty.GetUseableMesh(Index: Integer): Boolean; {@009BA158}
begin
end;

procedure TXActorProperty.SetUseableMesh(Index: Integer; Value: Boolean); {@009BA17C}
begin
end;

procedure TXActorProperty.RemoveUseableMesh(Index: Integer);
var
  I: Integer;
begin
  if (Index >= 0) and (Index < CountUseableMeshes) then
  begin
    for I := Index to CountUseableMeshes - 2 do
      FUseableMeshes[I] := FUseableMeshes[I + 1];
    CountUseableMeshes := CountUseableMeshes - 1;
  end;
end;

function TXActorProperty.GetCountUseableMeshes: Integer; {@009BA1F8}
begin
end;

procedure TXActorProperty.SetCountUseableMeshes(P0: Integer); {@009BA204}
begin
end;

constructor TXActorProperty.Create(AOwner: TXProperties); {@009BA224}
begin
end;

destructor TXActorProperty.Destroy; {@009BA264}
begin
end;

procedure TXActorProperty.Assign(P0: TXBaseProperty); {@009BA294}
begin
end;

function TXActorProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BA308}
begin
end;

function TXActorProperty.GetClassName: string; {@009BA380}
begin
end;

procedure TXActorProperty.SaveToBinStream(P0: TStream); {@009BA3AC}
begin
end;

procedure TXActorProperty.LoadFromBinStream(P0: TStream); {@009BA460}
begin
end;

constructor TXMeshMaterialProperty.Create(AOwner: TXProperties); {@009BA560}
begin
end;

destructor TXMeshMaterialProperty.Destroy; {@009BA5E4}
begin
end;

function TXMeshMaterialProperty.GetUseableMaterials: TStrings; {@009BA63C}
begin
end;

procedure TXMeshMaterialProperty.SetUseableMaterials(Value: TStrings); {@009BA640}
begin
end;

procedure TXMeshMaterialProperty.SetUseableSummerMaterials(Value: TStrings); {@009BA650}
begin
end;

procedure TXMeshMaterialProperty.SetUseableAutumnMaterials(Value: TStrings); {@009BA660}
begin
end;

procedure TXMeshMaterialProperty.SetUseableWinterMaterials(Value: TStrings); {@009BA670}
begin
end;

procedure TXMeshMaterialProperty.SetUseableSpringMaterials(Value: TStrings); {@009BA680}
begin
end;

function TXMeshMaterialProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BA690}
begin
end;

function TXMeshMaterialProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BA82C}
begin
end;

procedure TXMeshMaterialProperty.Assign(P0: TXBaseProperty); {@009BA9F4}
begin
end;

function TXMeshMaterialProperty.GetClassName: string; {@009BAA70}
begin
end;

procedure TXMeshMaterialProperty.SaveToBinStream(P0: TStream); {@009BAAA4}
begin
end;

procedure TXMeshMaterialProperty.LoadFromBinStream(P0: TStream); {@009BAC9C}
begin
end;

function TXMaterialProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BAE54}
begin
end;

function TXMaterialProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BAF04}
begin
end;

function TXMaterialProperty.GetMeshMaterial(Index: Integer): TXMeshMaterialProperty; {@009BAF78}
begin
end;

function TXMaterialProperty.GetMeshMaterialsCount: Integer; {@009BAFA0}
begin
end;

procedure TXMaterialProperty.SetMeshMaterialsCount(Value: Integer); {@009BAFA8}
begin
end;

constructor TXMaterialProperty.Create(AOwner: TXProperties); {@009BAFC8}
begin
end;

destructor TXMaterialProperty.Destroy; {@009BB00C}
begin
end;

procedure TXMaterialProperty.Assign(P0: TXBaseProperty); {@009BB044}
begin
end;

function TXMaterialProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BB0AC}
begin
end;

function TXMaterialProperty.GetClassName: string; {@009BB17C}
begin
end;

procedure TXMaterialProperty.SaveToBinStream(P0: TStream); {@009BB1AC}
begin
end;

procedure TXMaterialProperty.LoadFromBinStream(P0: TStream); {@009BB20C}
begin
end;

function TXMaterialProperty.MeshMaterialsAdd: TXMeshMaterialProperty; {@009BB260}
begin
end;

procedure TXMaterialProperty.MeshMaterialsRemove(Index: Integer);
var
  Item: TXMeshMaterialProperty;
begin
  Item := GetMeshMaterial(Index);
  if Item <> nil then
  begin
    Item.Destroy;
    FMeshMaterials.Remove(Item);
  end;
end;

procedure TXMaterialProperty.MeshMaterialsClear; {@009BB2AC}
begin
end;

function TXStateMachineProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BB2EC}
begin
end;

function TXStateMachineProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BB514}
begin
end;

function TXStateMachineProperty.GetAfterLoadStateIndex: Integer; {@009BBA2C}
begin
end;

function TXStateMachineProperty.GetInLoadStateIndex: Integer; {@009BBA6C}
begin
end;

function TXStateMachineProperty.GetTagChangedStateIndex: Integer; {@009BBAAC}
begin
end;

procedure TXStateMachineProperty.SetTagChangedStateName(const P0: string); {@009BBAC8}
begin
end;

function TXStateMachineProperty.GetBeforeSaveStateIndex: Integer; {@009BBAE4}
begin
end;

procedure TXStateMachineProperty.SetStateMachine(AStateMachine: TXStateMachine); {@009BBB24}
begin
end;

constructor TXStateMachineProperty.Create(AOwner: TXProperties); {@009BBB30}
begin
end;

destructor TXStateMachineProperty.Destroy; {@009BBBDC}
begin
end;

procedure TXStateMachineProperty.Assign(P0: TXBaseProperty); {@009BBC0C}
begin
end;

function TXStateMachineProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BBCC8}
begin
end;

function TXStateMachineProperty.GetClassName: string; {@009BBD5C}
begin
end;

procedure TXStateMachineProperty.SaveToBinStream(P0: TStream); {@009BBD90}
begin
end;

procedure TXStateMachineProperty.LoadFromBinStream(P0: TStream); {@009BBE38}
begin
end;

function TXMoveProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BBF6C}
begin
end;

function TXMoveProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC02C}
begin
end;

constructor TXMoveProperty.Create(AOwner: TXProperties); {@009BC0EC}
begin
end;

destructor TXMoveProperty.Destroy; {@009BC138}
begin
end;

procedure TXMoveProperty.Assign(P0: TXBaseProperty); {@009BC160}
begin
end;

function TXMoveProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BC1B0}
begin
end;

function TXMoveProperty.GetClassName: string; {@009BC204}
begin
end;

procedure TXMoveProperty.SaveToBinStream(P0: TStream); {@009BC230}
begin
end;

procedure TXMoveProperty.LoadFromBinStream(P0: TStream); {@009BC284}
begin
end;

function TXRotateProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC2D8}
begin
end;

function TXRotateProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC390}
begin
end;

constructor TXRotateProperty.Create(AOwner: TXProperties); {@009BC448}
begin
end;

destructor TXRotateProperty.Destroy; {@009BC494}
begin
end;

procedure TXRotateProperty.Assign(P0: TXBaseProperty); {@009BC4BC}
begin
end;

function TXRotateProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BC50C}
begin
end;

function TXRotateProperty.GetClassName: string; {@009BC560}
begin
end;

procedure TXRotateProperty.SaveToBinStream(P0: TStream); {@009BC58C}
begin
end;

procedure TXRotateProperty.LoadFromBinStream(P0: TStream); {@009BC5E0}
begin
end;

function TXSoundProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC634}
begin
end;

function TXSoundProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC6EC}
begin
end;

constructor TXSoundProperty.Create(AOwner: TXProperties); {@009BC7A4}
begin
end;

destructor TXSoundProperty.Destroy; {@009BC7F8}
begin
end;

procedure TXSoundProperty.Assign(P0: TXBaseProperty); {@009BC820}
begin
end;

function TXSoundProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BC870}
begin
end;

function TXSoundProperty.GetClassName: string; {@009BC8C0}
begin
end;

procedure TXSoundProperty.SaveToBinStream(P0: TStream); {@009BC8EC}
begin
end;

procedure TXSoundProperty.LoadFromBinStream(P0: TStream); {@009BC938}
begin
end;

function TXPFXProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BC9D4}
begin
end;

function TXPFXProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BCBFC}
begin
end;

constructor TXPFXProperty.Create(AOwner: TXProperties); {@009BCE98}
begin
end;

destructor TXPFXProperty.Destroy; {@009BCF34}
begin
end;

procedure TXPFXProperty.Assign(P0: TXBaseProperty); {@009BCF90}
begin
end;

function TXPFXProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BD0B8}
begin
end;

function TXPFXProperty.GetClassName: string; {@009BD1E4}
begin
end;

procedure TXPFXProperty.SaveToBinStream(P0: TStream); {@009BD20C}
begin
end;

procedure TXPFXProperty.LoadFromBinStream(P0: TStream); {@009BD30C}
begin
end;

procedure TXPFXProperty.DoRunCode(Sender: TObject); {@009BD4A8}
begin
end;

function TXFrameAnimationProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BD4E4}
begin
end;

function TXFrameAnimationProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BD724}
begin
end;

constructor TXFrameAnimationProperty.Create(AOwner: TXProperties); {@009BD9AC}
begin
end;

destructor TXFrameAnimationProperty.Destroy; {@009BD9E4}
begin
end;

procedure TXFrameAnimationProperty.Assign(P0: TXBaseProperty); {@009BDA0C}
begin
end;

function TXFrameAnimationProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BDA78}
begin
end;

function TXFrameAnimationProperty.GetClassName: string; {@009BDAE8}
begin
end;

procedure TXFrameAnimationProperty.SaveToBinStream(P0: TStream); {@009BDB1C}
begin
end;

procedure TXFrameAnimationProperty.LoadFromBinStream(P0: TStream); {@009BDBA0}
begin
end;

function TXScaleProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BDC84}
begin
end;

function TXScaleProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BDD68}
begin
end;

constructor TXScaleProperty.Create(AOwner: TXProperties); {@009BDE4C}
begin
end;

destructor TXScaleProperty.Destroy; {@009BDEA0}
begin
end;

procedure TXScaleProperty.Assign(P0: TXBaseProperty); {@009BDEC8}
begin
end;

function TXScaleProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BDF1C}
begin
end;

function TXScaleProperty.GetClassName: string; {@009BDF74}
begin
end;

procedure TXScaleProperty.SaveToBinStream(P0: TStream); {@009BDFA0}
begin
end;

procedure TXScaleProperty.LoadFromBinStream(P0: TStream); {@009BE004}
begin
end;

function TXDirectionUpProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BE068}
begin
end;

function TXDirectionUpProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BE24C}
begin
end;

constructor TXDirectionUpProperty.Create(AOwner: TXProperties); {@009BE430}
begin
end;

destructor TXDirectionUpProperty.Destroy; {@009BE488}
begin
end;

procedure TXDirectionUpProperty.Assign(P0: TXBaseProperty); {@009BE4B0}
begin
end;

function TXDirectionUpProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BE52C}
begin
end;

function TXDirectionUpProperty.GetClassName: string; {@009BE5A8}
begin
end;

procedure TXDirectionUpProperty.SaveToBinStream(P0: TStream); {@009BE5D8}
begin
end;

procedure TXDirectionUpProperty.LoadFromBinStream(P0: TStream); {@009BE69C}
begin
end;

function TXDispersitionProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BE760}
begin
end;

function TXDispersitionProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BE7FC}
begin
end;

constructor TXDispersitionProperty.Create(AOwner: TXProperties); {@009BE898}
begin
end;

destructor TXDispersitionProperty.Destroy; {@009BE8D0}
begin
end;

procedure TXDispersitionProperty.Assign(P0: TXBaseProperty); {@009BE8F8}
begin
end;

function TXDispersitionProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BE934}
begin
end;

function TXDispersitionProperty.GetClassName: string; {@009BE974}
begin
end;

procedure TXDispersitionProperty.SaveToBinStream(P0: TStream); {@009BE9A8}
begin
end;

procedure TXDispersitionProperty.LoadFromBinStream(P0: TStream); {@009BE9F0}
begin
end;

function TXOffsetProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BEA38}
begin
end;

function TXOffsetProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BEBE0}
begin
end;

constructor TXOffsetProperty.Create(AOwner: TXProperties); {@009BEDB0}
begin
end;

destructor TXOffsetProperty.Destroy; {@009BEE1C}
begin
end;

procedure TXOffsetProperty.Assign(P0: TXBaseProperty); {@009BEE44}
begin
end;

function TXOffsetProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BEEAC}
begin
end;

function TXOffsetProperty.GetClassName: string; {@009BEF18}
begin
end;

procedure TXOffsetProperty.SaveToBinStream(P0: TStream); {@009BEF44}
begin
end;

procedure TXOffsetProperty.LoadFromBinStream(P0: TStream); {@009BEFD8}
begin
end;

function TXChildProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BF06C}
begin
end;

function TXChildProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BF26C}
begin
end;

constructor TXChildProperty.Create(AOwner: TXProperties); {@009BF504}
begin
end;

destructor TXChildProperty.Destroy; {@009BF558}
begin
end;

procedure TXChildProperty.Assign(P0: TXBaseProperty); {@009BF594}
begin
end;

function TXChildProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BF624}
begin
end;

function TXChildProperty.GetClassName: string; {@009BF6BC}
begin
end;

procedure TXChildProperty.SaveToBinStream(P0: TStream); {@009BF6E8}
begin
end;

procedure TXChildProperty.LoadFromBinStream(P0: TStream); {@009BF850}
begin
end;

function TXMeshChildrenProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BF9C0}
begin
end;

function TXMeshChildrenProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BFA74}
begin
end;

procedure TXMeshChildrenProperty.SetChildren(Value: TPersistentObjectList); {@009BFAEC}
begin
end;

constructor TXMeshChildrenProperty.Create(AOwner: TXProperties); {@009BFB40}
begin
end;

destructor TXMeshChildrenProperty.Destroy; {@009BFB8C}
begin
end;

procedure TXMeshChildrenProperty.Assign(P0: TXBaseProperty); {@009BFBC4}
begin
end;

function TXMeshChildrenProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009BFBF8}
begin
end;

function TXMeshChildrenProperty.GetClassName: string; {@009BFC30}
begin
end;

procedure TXMeshChildrenProperty.SaveToBinStream(P0: TStream); {@009BFC64}
begin
end;

procedure TXMeshChildrenProperty.LoadFromBinStream(P0: TStream); {@009BFCCC}
begin
end;

function TXMeshChildrenProperty.Add: TXChildProperty; {@009BFD20}
begin
end;

function TXMeshChildrenProperty.Get(Index: Integer): TXChildProperty; {@009BFD44}
begin
end;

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

procedure TXMeshChildrenProperty.Clear; {@009BFD90}
begin
end;

function TXMeshChildrenProperty.Count: Integer; {@009BFDC4}
begin
end;

function TXAutoChildrenProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BFDCC}
begin
end;

function TXAutoChildrenProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009BFEA0}
begin
end;

constructor TXAutoChildrenProperty.Create(AOwner: TXProperties); {@009BFF48}
begin
end;

destructor TXAutoChildrenProperty.Destroy; {@009BFF90}
begin
end;

procedure TXAutoChildrenProperty.Assign(P0: TXBaseProperty); {@009BFFC8}
begin
end;

function TXAutoChildrenProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009C0004}
begin
end;

function TXAutoChildrenProperty.GetClassName: string; {@009C0044}
begin
end;

procedure TXAutoChildrenProperty.SaveToBinStream(P0: TStream); {@009C0078}
begin
end;

procedure TXAutoChildrenProperty.LoadFromBinStream(P0: TStream); {@009C00F0}
begin
end;

procedure TXAutoChildrenProperty.SetMeshList(Value: TPersistentObjectList); {@009C0148}
begin
end;

function TXAutoChildrenProperty.Add: TXMeshChildrenProperty; {@009C019C}
begin
end;

function TXAutoChildrenProperty.Get(Index: Integer): TXMeshChildrenProperty; {@009C01C0}
begin
end;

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

procedure TXAutoChildrenProperty.Clear; {@009C020C}
begin
end;

function TXAutoChildrenProperty.Count: Integer; {@009C0240}
begin
end;

function TXSelectionProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C0248}
begin
end;

function TXSelectionProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C0440}
begin
end;

procedure TXSelectionProperty.SetSelectionColor(AColor: TOSWColor); {@009C0670}
begin
end;

constructor TXSelectionProperty.Create(AOwner: TXProperties); {@009C067C}
begin
end;

destructor TXSelectionProperty.Destroy; {@009C06D4}
begin
end;

procedure TXSelectionProperty.Assign(P0: TXBaseProperty); {@009C0710}
begin
end;

function TXSelectionProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009C078C}
begin
end;

function TXSelectionProperty.GetClassName: string; {@009C080C}
begin
end;

procedure TXSelectionProperty.SaveToBinStream(P0: TStream); {@009C083C}
begin
end;

procedure TXSelectionProperty.LoadFromBinStream(P0: TStream); {@009C0924}
begin
end;

function TXDecalProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C0A7C}
begin
end;

function TXDecalProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C0B40}
begin
end;

procedure TXDecalProperty.SetDecalLibraryNames(Value: TStrings); {@009C0C0C}
begin
end;

constructor TXDecalProperty.Create(AOwner: TXProperties); {@009C0C1C}
begin
end;

destructor TXDecalProperty.Destroy; {@009C0C68}
begin
end;

procedure TXDecalProperty.Assign(P0: TXBaseProperty); {@009C0C98}
begin
end;

function TXDecalProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009C0CE8}
begin
end;

function TXDecalProperty.GetClassName: string; {@009C0D38}
begin
end;

procedure TXDecalProperty.SaveToBinStream(P0: TStream); {@009C0D64}
begin
end;

procedure TXDecalProperty.LoadFromBinStream(P0: TStream); {@009C0E2C}
begin
end;

function TXCmdsProperty.SaveToStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C0EEC}
begin
end;

function TXCmdsProperty.LoadFromStruct(AParserStruct: TOSWParserStruct): Boolean; {@009C1438}
begin
end;

constructor TXCmdsProperty.Create(AOwner: TXProperties); {@009C19B4}
begin
end;

destructor TXCmdsProperty.Destroy; {@009C1A00}
begin
end;

procedure TXCmdsProperty.Assign(P0: TXBaseProperty); {@009C1A30}
begin
end;

function TXCmdsProperty.AssignDynamic(ABaseProperty: TXBaseProperty): Boolean; {@009C1A64}
begin
end;

function TXCmdsProperty.GetClassName: string; {@009C1A9C}
begin
end;

procedure TXCmdsProperty.SaveToBinStream(P0: TStream); {@009C1AC8}
begin
end;

procedure TXCmdsProperty.LoadFromBinStream(P0: TStream); {@009C1AE8}
begin
end;

procedure TXProperties.SetMainProperty(AMainProperty: TXMainProperty); {@009C1B08}
begin
end;

procedure TXProperties.SetDebugProperty(ADebugProperty: TXDebugProperty); {@009C1B28}
begin
end;

procedure TXProperties.SetDesignProperty(ADesignProperty: TXDesignProperty); {@009C1B48}
begin
end;

procedure TXProperties.SetStringProperty(AStringProperty: TXStringProperty); {@009C1B68}
begin
end;

procedure TXProperties.SetCollisionMaskProperty(ACollisionMaskProperty: TXCollisionMaskProperty); {@009C1B88}
begin
end;

procedure TXProperties.SetCollisionMeshProperty(ACollisionMeshProperty: TXCollisionMeshProperty); {@009C1BA8}
begin
end;

procedure TXProperties.SetActorProperty(AActorProperty: TXActorProperty); {@009C1BC8}
begin
end;

procedure TXProperties.SetMaterialProperty(AMaterialProperty: TXMaterialProperty); {@009C1BE8}
begin
end;

procedure TXProperties.SetStateMachineProperty(AStateMachineProperty: TXStateMachineProperty); {@009C1C08}
begin
end;

procedure TXProperties.SetMoveProperty(AMoveProperty: TXMoveProperty); {@009C1C28}
begin
end;

procedure TXProperties.SetRotateProperty(ARotateProperty: TXRotateProperty); {@009C1C48}
begin
end;

procedure TXProperties.SetSoundProperty(ASoundProperty: TXSoundProperty); {@009C1C68}
begin
end;

procedure TXProperties.SetPFXProperty(APFXProperty: TXPFXProperty); {@009C1C88}
begin
end;

procedure TXProperties.SetFrameAnimationProperty(AFrameAnimationProperty: TXFrameAnimationProperty); {@009C1CA8}
begin
end;

procedure TXProperties.SetScaleProperty(AScaleProperty: TXScaleProperty); {@009C1CC8}
begin
end;

procedure TXProperties.SetDirectionUpProperty(ADirectionUpProperty: TXDirectionUpProperty); {@009C1CE8}
begin
end;

procedure TXProperties.SetDispersitionProperty(ADispersitionProperty: TXDispersitionProperty); {@009C1D08}
begin
end;

procedure TXProperties.SetOffsetProperty(AOffsetProperty: TXOffsetProperty); {@009C1D28}
begin
end;

procedure TXProperties.SetAutoChildrenProperty(AAutoChildrenProperty: TXAutoChildrenProperty); {@009C1D48}
begin
end;

procedure TXProperties.SetSelectionProperty(ASelectionProperty: TXSelectionProperty); {@009C1D68}
begin
end;

procedure TXProperties.SetDecalProperty(ADecalProperty: TXDecalProperty); {@009C1D88}
begin
end;

procedure TXProperties.SetCmdsProperty(ACmdsProperty: TXCmdsProperty); {@009C1DA8}
begin
end;

procedure TXProperties.SetOwner(P0: TXProperties); {@009C1DC8}
begin
end;

function TXProperties.GetStateMachineLibrary: TXStateMachineLibrary; {@009C203C}
begin
end;

procedure TXProperties.SetStateMachineLibrary(AStateMachineLibrary: TXStateMachineLibrary); {@009C204C}
begin
end;

function TXProperties.AssignBaseProperty(AClass: TClass; var Current: Integer; Value: Integer): Integer; {@009C2058}
begin
end;

function TXProperties.CreateBaseProperty(AClass: TXPropertyClass; Source: TXBaseProperty): TXBaseProperty; {@009C209C}
begin
end;

procedure TXProperties.DestroyBaseProperty(AProperty: TXBaseProperty); {@009C20DC}
begin
end;

procedure TXProperties.DestroyBaseProperties; {@009C20F0}
begin
end;

constructor TXProperties.Create(P0: TXProperties); {@009C21D4}
begin
end;

destructor TXProperties.Destroy; {@009C2210}
begin
end;

procedure TXProperties.Assign(Source: TXProperties); {@009C223C}
begin
end;

procedure TXProperties.SaveToFile(const S: string);
var
  Stream: TStream;
begin
  if FileCreateValid(S) then
  begin
    Stream := CreateFileStream(S, fmCreate);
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
    if FMainProperty <> nil then
      FMainProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDebugProperty <> nil then
      FDebugProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDesignProperty <> nil then
      FDesignProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FStringProperty <> nil then
      FStringProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCollisionMaskProperty <> nil then
      FCollisionMaskProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCollisionMeshProperty <> nil then
      FCollisionMeshProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FActorProperty <> nil then
      FActorProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FMaterialProperty <> nil then
      FMaterialProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FStateMachineProperty <> nil then
      FStateMachineProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FMoveProperty <> nil then
      FMoveProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FRotateProperty <> nil then
      FRotateProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FSoundProperty <> nil then
      FSoundProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FPFXProperty <> nil then
      FPFXProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FFrameAnimationProperty <> nil then
      FFrameAnimationProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FScaleProperty <> nil then
      FScaleProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDirectionUpProperty <> nil then
      FDirectionUpProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDispersitionProperty <> nil then
      FDispersitionProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FOffsetProperty <> nil then
      FOffsetProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FAutoChildrenProperty <> nil then
      FAutoChildrenProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FSelectionProperty <> nil then
      FSelectionProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FDecalProperty <> nil then
      FDecalProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    if FCmdsProperty <> nil then
      FCmdsProperty.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToStream(Stream);
    Parser.Destroy;
  end;
end;

procedure TXProperties.LoadFromFile(const FileName: string); {@009C258C}
begin
end;

procedure TXProperties.LoadFromStream(Stream: TStream); {@009C25EC}
begin
end;

function TXProperties.GetPropertyEnabled(P0: TXBaseProperty): Boolean; {@009C2A24}
begin
end;

function TXProperties.GetPropertyStatic(P0: TXBaseProperty): Boolean; {@009C2A34}
begin
end;

end.
