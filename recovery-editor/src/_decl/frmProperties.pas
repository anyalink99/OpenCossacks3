unit frmProperties;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, ExtCtrls, CheckLst,
  Menus, XProperty, XAnimation;

type
  TFormProperties = class(TForm)
    Properites: TPageControl;
    MainProperty: TTabSheet;
    DebugProperty: TTabSheet;
    DesignProperty: TTabSheet;
    StringProperty: TTabSheet;
    CollisionMaskProperty: TTabSheet;
    ActorProperty: TTabSheet;
    MaterialProperty: TTabSheet;
    StateMachineProperty: TTabSheet;
    MiniMapProperty: TTabSheet;
    InterfaceIconProperty: TTabSheet;
    MoveProperty: TTabSheet;
    RotateProperty: TTabSheet;
    FrameAnimationProperty: TTabSheet;
    ScaleProperty: TTabSheet;
    DirectionUpProperty: TTabSheet;
    DispersitionProperty: TTabSheet;
    OffsetProperty: TTabSheet;
    AutoChildrenProperty: TTabSheet;
    SelectionProperty: TTabSheet;
    DecalProperty: TTabSheet;
    CmdsProperty: TTabSheet;
    CheckBoxMainPropertyEnabled: TCheckBox;
    CheckBoxMainPropertyStatic: TCheckBox;
    LabelMainPropertyCustomName: TLabel;
    EditMainPropertyCustomName: TEdit;
    LabelMainPropertyRaceName: TLabel;
    EditMainPropertyRaceName: TEdit;
    LabelMainPropertyPlayerID: TLabel;
    EditMainPropertyPlayerID: TEdit;
    CheckBoxDebugPropertyEnabled: TCheckBox;
    CheckBoxDebugPropertyStatic: TCheckBox;
    CheckBoxDebugPropertyDebugShowAxes: TCheckBox;
    CheckBoxDebugPropertyDebugShowBoundingBox: TCheckBox;
    CheckBoxDesignPropertyEnabled: TCheckBox;
    CheckBoxDesignPropertyStatic: TCheckBox;
    CheckBoxDesignPropertyVisibleAtDesignTime: TCheckBox;
    EditDesignPropertyDesignPriority: TEdit;
    LabelDesignPropertyDesignPriority: TLabel;
    CheckBoxStringPropertyEnabled: TCheckBox;
    CheckBoxStringPropertyStatic: TCheckBox;
    MemoStringPropertyDescription: TMemo;
    LabelStringPropertyDescription: TLabel;
    ListBoxStringPropertyClassification: TListBox;
    LabelStringPropertyClassification: TLabel;
    ButtonStringPropertyClassificationAdd: TButton;
    ButtonStringPropertyClassificationRemove: TButton;
    CheckBoxCollisionMaskPropertyEnabled: TCheckBox;
    CheckBoxCollisionMaskPropertyStatic: TCheckBox;
    EditCollisionMaskPriority: TEdit;
    LabelCollisionMaskPropertyCollisionPriority: TLabel;
    EditCollisionMaskScaleFactor: TEdit;
    LabelCollisionMaskScaleFactor: TLabel;
    ButtonCollisionMaskMask: TButton;
    LabelCollisionMaskMask: TLabel;
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale: TCheckBox;
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate: TCheckBox;
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale: TCheckBox;
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate: TCheckBox;
    CheckBoxCollisionMaskLayerOptionsCloTerrain: TCheckBox;
    CheckBoxCollisionMaskLayerOptionsCloWater: TCheckBox;
    CheckBoxCollisionMaskLayerOptionsCloSky: TCheckBox;
    CheckBoxCollisionMaskOptionsCoTest: TCheckBox;
    CheckBoxCollisionMaskOptionsCoWrite: TCheckBox;
    CheckBoxCollisionMaskChildrenOptionsCoTest: TCheckBox;
    CheckBoxCollisionMaskChildrenOptionsCoWrite: TCheckBox;
    LabelCollisionMaskTestTypeOption: TLabel;
    ComboBoxCollisionMaskTestTypeOption: TComboBox;
    LabelCollisionMaskTestPriorityOption: TLabel;
    ComboBoxCollisionMaskTestPriorityOption: TComboBox;
    LabelCollisionMaskTestClassificationUnitOption: TLabel;
    ComboBoxCollisionMaskTestClassificationUnitOption: TComboBox;
    ListBoxCollisionMaskTestClassificationUnitList: TListBox;
    LabelCollisionMaskTestClassificationUnitList: TLabel;
    ButtonCollisionMaskTestClassificationUnitListAdd: TButton;
    ButtonCollisionMaskTestClassificationUnitListRemove: TButton;
    ComboBoxCollisionMaskTestBaseNameUnitOption: TComboBox;
    LabelCollisionMaskTestBaseNameUnitOption: TLabel;
    ListBoxCollisionMaskTestBaseNameUnitList: TListBox;
    LabelCollisionMaskTestBaseNameUnitList: TLabel;
    ButtonCollisionMaskTestBaseNameUnitListAdd: TButton;
    ButtonCollisionMaskTestBaseNameUnitListRemove: TButton;
    CheckBoxActorPropertyEnabled: TCheckBox;
    CheckBoxActorPropertyStatic: TCheckBox;
    CheckBoxActorPropertyRandomMeshName: TCheckBox;
    LabelDefaultMeshName: TLabel;
    EditDefaultMeshName: TEdit;
    LabelUseableMeshes: TLabel;
    CheckBoxMaterialPropertyEnabled: TCheckBox;
    CheckBoxMaterialPropertyStatic: TCheckBox;
    LabelMeshMaterials: TLabel;
    LabelUseableMaterials: TLabel;
    CheckBoxStateMachinePropertyEnabled: TCheckBox;
    CheckBoxStateMachinePropertyStatic: TCheckBox;
    LabelStateMachineLoadFromFile: TLabel;
    OpenDialogObjectPropertyStateMachineLoadFromFile: TOpenDialog;
    ButtonStateMachineEdit: TButton;
    LabelInitStateName: TLabel;
    EditInitStateName: TEdit;
    LabelProgressOption: TLabel;
    ComboBoxProgressOption: TComboBox;
    ComboBoxProgressChildOption: TComboBox;
    LabelProgressChildOption: TLabel;
    EditStateMachineInterval: TEdit;
    LabelStateMachineInterval: TLabel;
    CheckBoxMiniMapPropertyStatic: TCheckBox;
    CheckBoxMiniMapPropertyEnabled: TCheckBox;
    LabelMiniMapOption: TLabel;
    ComboBoxMiniMapOption: TComboBox;
    LabelMiniMapColorAlpha: TLabel;
    EditMiniMapColorAlpha: TEdit;
    LabelMiniMapColorRed: TLabel;
    EditMiniMapColorRed: TEdit;
    LabelMiniMapColorGreen: TLabel;
    EditMiniMapColorGreen: TEdit;
    LabelMiniMapColorBlue: TLabel;
    EditMiniMapColorBlue: TEdit;
    LabelMiniMapSize: TLabel;
    EditMiniMapSize: TEdit;
    LabelMiniMapWidth: TLabel;
    EditMiniMapWidth: TEdit;
    LabelMiniMapIconLibraryName: TLabel;
    EditMiniMapIconLibraryName: TEdit;
    CheckBoxInterfaceIconPropertyEnabled: TCheckBox;
    CheckBoxInterfaceIconPropertyStatic: TCheckBox;
    LabelInterfaceIconLibraryName: TLabel;
    EditInterfaceIconLibraryName: TEdit;
    LabelInterfaceIconHint: TLabel;
    CheckBoxMovePropertyEnabled: TCheckBox;
    CheckBoxMovePropertyStatic: TCheckBox;
    LabelMoveStepInterval: TLabel;
    EditMoveStepInterval: TEdit;
    CheckBoxRotatePropertyEnabled: TCheckBox;
    CheckBoxRotatePropertyStatic: TCheckBox;
    LabelTurnStepInterval: TLabel;
    EditTurnStepInterval: TEdit;
    CheckBoxFrameAnimationPropertyEnabled: TCheckBox;
    CheckBoxFrameAnimationPropertyStatic: TCheckBox;
    LabelDefaultFrameAnimationName: TLabel;
    EditDefaultFrameAnimationName: TEdit;
    LabelDefaultFrameAnimationMode: TLabel;
    LabelFrameAnimationSynchronizeOption: TLabel;
    ComboBoxFrameAnimationSynchronizeOption: TComboBox;
    CheckBoxScalePropertyEnabled: TCheckBox;
    CheckBoxScalePropertyStatic: TCheckBox;
    LabelDefaultScaleX: TLabel;
    EditDefaultScaleX: TEdit;
    LabelDefaultScaleY: TLabel;
    EditDefaultScaleY: TEdit;
    LabelDefaultScaleZ: TLabel;
    EditDefaultScaleZ: TEdit;
    CheckBoxRandomScale: TCheckBox;
    LabelMinScaleFactor: TLabel;
    EditMinScaleFactor: TEdit;
    LabelMaxScaleFactor: TLabel;
    EditMaxScaleFactor: TEdit;
    LabelDefaultScaleFactor: TLabel;
    EditDefaultScaleFactor: TEdit;
    CheckBoxDirectionUpPropertyEnabled: TCheckBox;
    CheckBoxDirectionUpPropertyStatic: TCheckBox;
    EditDefaultDirectionX: TEdit;
    LabelDefaultDirectionX: TLabel;
    EditDefaultDirectionY: TEdit;
    LabelDefaultDirectionY: TLabel;
    EditDefaultDirectionZ: TEdit;
    LabelEditDefaultDirectionZ: TLabel;
    EditDefaultUpX: TEdit;
    LabelDefaultUpX: TLabel;
    EditDefaultUpY: TEdit;
    EditDefaultUpZ: TEdit;
    LabelDefaultUpY: TLabel;
    LabelDefaultUpZ: TLabel;
    CheckBoxDispersitionPropertyEnabled: TCheckBox;
    CheckBoxDispersitionPropertyStatic: TCheckBox;
    CheckBoxRandomDispersition: TCheckBox;
    EditDefaultDispersition: TEdit;
    LabelDefaultDispersition: TLabel;
    LabelMaxDispersition: TLabel;
    EditMaxDispersition: TEdit;
    CheckBoxOffsetPropertyEnabled: TCheckBox;
    CheckBoxOffsetPropertyStatic: TCheckBox;
    LabelOffsetX: TLabel;
    EditOffsetX: TEdit;
    LabelOffsetY: TLabel;
    EditOffsetY: TEdit;
    LabelOffsetZ: TLabel;
    EditOffsetZ: TEdit;
    CheckBoxAutoOffset: TCheckBox;
    CheckBoxAutoChildrenPropertyEnabled: TCheckBox;
    CheckBoxAutoChildrenPropertyStatic: TCheckBox;
    LabelMesh: TLabel;
    LabelChildrenBaseName: TLabel;
    LabelChildrenDefaultMeshName: TLabel;
    LabelChildren: TLabel;
    LabelChildrenMesh: TLabel;
    ListBoxMeshChildrenMesh: TListBox;
    ButtonMeshChildrenMeshAdd: TButton;
    ButtonMeshChildrenMeshRemove: TButton;
    ComboBoxChildrenOption: TComboBox;
    LabelChildrenStartStateName: TLabel;
    CheckBoxSelectionPropertyEnabled: TCheckBox;
    CheckBoxSelectionPropertyStatic: TCheckBox;
    LabelSelectionOption: TLabel;
    ComboBoxSelectionOption: TComboBox;
    LabelSelectionSize: TLabel;
    EditSelectionSize: TEdit;
    LabelSelectionOffsetY: TLabel;
    EditSelectionOffsetY: TEdit;
    CheckBoxSelectionAutoScale: TCheckBox;
    CheckBoxSelectionTerrainCollide: TCheckBox;
    LabelSelectionWidth: TLabel;
    EditSelectionWidth: TEdit;
    LabelSelectionColorAlpha: TLabel;
    EditSelectionColorAlpha: TEdit;
    LabelSelectionColorBlue: TLabel;
    EditSelectionColorBlue: TEdit;
    LabelSelectionColorRed: TLabel;
    EditSelectionColorRed: TEdit;
    LabelSelectionColorGreen: TLabel;
    EditSelectionColorGreen: TEdit;
    CheckBoxDecalPropertyEnabled: TCheckBox;
    CheckBoxDecalPropertyStatic: TCheckBox;
    CheckBoxRandomDecal: TCheckBox;
    LabelDefaultDecalName: TLabel;
    EditDefaultDecalName: TEdit;
    LabelDecalLibraryNames: TLabel;
    ListBoxDecalLibraryNames: TListBox;
    ButtonDecalLibraryNamesAdd: TButton;
    ButtonDecalLibraryNamesRemove: TButton;
    CheckBoxCmdsPropertyEnabled: TCheckBox;
    CheckBoxCmdsPropertyStatic: TCheckBox;
    LabelDefaultCmd: TLabel;
    EditDefaultCmd: TEdit;
    LabelCmd: TLabel;
    LabelCmdName: TLabel;
    EditCmdName: TEdit;
    LabelCmdID: TLabel;
    EditCmdID: TEdit;
    LabelButtonName: TLabel;
    EditButtonName: TEdit;
    CheckBoxCmdEnable: TCheckBox;
    CheckBoxCmdVisible: TCheckBox;
    CheckBoxCmdNeedTargetFriendUnit: TCheckBox;
    CheckBoxCmdNeedTargetEnemyUnit: TCheckBox;
    CheckBoxCmdNeedTargetTerrain: TCheckBox;
    CheckBoxCmdNeedTargetWater: TCheckBox;
    CheckBoxCmdNeedTargetSky: TCheckBox;
    LabelCmdNeedTargetClassificationUnits: TLabel;
    ListBoxCmdNeedTargetClassificationUnits: TListBox;
    ButtonCmdNeedTargetClassificationUnitsAdd: TButton;
    ButtonCmdNeedTargetClassificationUnitsRemove: TButton;
    LabelCmdNeedTargetBaseNameUnits: TLabel;
    ListBoxCmdNeedTargetBaseNameUnits: TListBox;
    ButtonCmdNeedTargetBaseNameUnitsAdd: TButton;
    ButtonCmdNeedTargetBaseNameUnitsRemove: TButton;
    LabelCmdNeedChildrenBaseNameUnits: TLabel;
    ListBoxCmdNeedChildrenBaseNameUnits: TListBox;
    ButtonCmdNeedChildrenBaseNameUnitsAdd: TButton;
    ButtonCmdNeedChildrenBaseNameUnitsRemove: TButton;
    LabelCmdParentIndex: TLabel;
    EditCmdParentIndex: TEdit;
    LabelCmdPriority: TLabel;
    EditCmdPriority: TEdit;
    CheckBoxCmdHasChildren: TCheckBox;
    LabelCmdHint: TLabel;
    MemoCmdHint: TMemo;
    MemoCmdDescription: TMemo;
    LabelCmdDescription: TLabel;
    LabelCmdHotKey: TLabel;
    EditCmdHotKey: TEdit;
    LabelCmdStateName: TLabel;
    EditCmdStateName: TEdit;
    LabelMainPropertyPriority: TLabel;
    EditMainPropertyPriority: TEdit;
    ListBoxMeshMaterials: TListBox;
    ListBoxMesh: TListBox;
    ListBoxMeshChildren: TListBox;
    ListBoxCmd: TListBox;
    CheckListBoxActorPropertyUseableMeshes: TCheckListBox;
    CheckBoxRandomMaterialName: TCheckBox;
    EditDefaultMaterialName: TEdit;
    LabelDefaultMaterialName: TLabel;
    MemoInterfaceIconHint: TMemo;
    ComboBoxDefaultFrameAnimationMode: TComboBox;
    CheckBoxChildrenRandomMeshName: TCheckBox;
    LabelOption: TLabel;
    ButtonCmdAdd: TButton;
    ButtonCmdRemove: TButton;
    CheckBoxChildrenUseable: TCheckBox;
    ButtonMeshChildrenAdd: TButton;
    ButtonMeshChildrenRemove: TButton;
    EditChildrenBaseName: TEdit;
    EditChildrenDefaultMeshName: TEdit;
    EditChildrenStartStateName: TEdit;
    ButtonMaterialUseableMaterialsAdd: TButton;
    ButtonMaterialUseableMaterialsRemove: TButton;
    ListBoxUseableMaterials: TListBox;
    EditStateMachineLoadFromFile: TEdit;
    CheckBoxStateMachinePropertyActive: TCheckBox;
    ObjectPropertyMainMenu: TMainMenu;
    ObjectItemProperty: TMenuItem;
    ObjectItemPropertyOpenFile: TMenuItem;
    ObjectItemPropertySaveAs: TMenuItem;
    OpenDialogProperty: TOpenDialog;
    SaveDialogProperty: TSaveDialog;
    LabelMainPropertyBaseName: TLabel;
    EditMainPropertyBaseName: TEdit;
    LabelMainPropertyPlayerName: TLabel;
    EditMainPropertyPlayerName: TEdit;
    CheckBoxMainPropertyPlayableObject: TCheckBox;
    LabelStringPropertyCategorieName: TLabel;
    EditStringPropertyCategorieName: TEdit;
    CheckBoxRandomPitchAngle: TCheckBox;
    LabelDirectionUpPropertyDefaultPitchAngle: TLabel;
    EditDirectionUpPropertyDefaultPitchAngle: TEdit;
    LabelDirectionUpPropertyDeltaPitchAngle: TLabel;
    EditDefaultDirectionPropertyDeltaPitchAngle: TEdit;
    CheckBoxDirectionUpPropertyRandomRollAngle: TCheckBox;
    LabelDirectionUpPropertyDefaultRollAngle: TLabel;
    EditDirectionUpPropertyDefaultRollAngle: TEdit;
    LabelDirectionUpPropertyDeltaRollAngle: TLabel;
    EditDirectionUpPropertyDeltaRollAngle: TEdit;
    CheckBoxDirectionUpPropertyRandomTurnAngle: TCheckBox;
    LabelDirectionUpPropertyDefaultTurnAngle: TLabel;
    EditDirectionUpPropertyDefaultTurnAngle: TEdit;
    EditDirectionUpPropertyDeltaTurnAngle: TEdit;
    LabelDirectionUpPropertyDeltaTurnAngle: TLabel;
    CheckBoxAutoPlateauTerrain: TCheckBox;
    LabelChildrenRaceName: TLabel;
    EditChildrenRaceName: TEdit;
    CheckBoxCmdNeedTargetUnit: TCheckBox;
    CheckBoxCmdNeedTargetPlayableUnit: TCheckBox;
    LabelMoveStep: TLabel;
    EditMoveStep: TEdit;
    LabelTurnStep: TLabel;
    EditTurnStep: TEdit;
    LabelPropertyDesignInitStateName: TLabel;
    EditPropertyDesignInitStateName: TEdit;
    EditAutoPlateauTerrainRadius: TEdit;
    LabelAutoPlateauTerrainRadius: TLabel;
    ButtonAutoChildrenPropertyAddMesh: TButton;
    ButtonAutoChildrenPropertyRemoveMesh: TButton;
    ButtonMaterialPropertyMeshMaterialsAdd: TButton;
    ButtonMaterialPropertyMeshMaterialsRemove: TButton;
    ButtonActorPropertyAddMesh: TButton;
    ButtonActorPropertyRemoveMesh: TButton;
    LabelCollisionMaskRotate: TLabel;
    EditCollisionMaskRotate: TEdit;
    CheckBoxDecalPropertyAutoDestroyDecal: TCheckBox;
    CheckBoxCmdsPropertyStateRun: TCheckBox;
    CheckBoxFrameAnimationSwitchChildren: TCheckBox;
    EditDefaultFrameAnimationCycles: TEdit;
    LabelDefaultFrameAnimationCycles: TLabel;
    LabelEpsilonDistance: TLabel;
    EditEpsilonDistance: TEdit;
    LabelEpsilonAngle: TLabel;
    EditEpsilonAngle: TEdit;
    LabelVirtualUpX: TLabel;
    EditVirtualUpX: TEdit;
    LabelVirtualUpY: TLabel;
    EditVirtualUpY: TEdit;
    LabelVirtualUpZ: TLabel;
    EditVirtualUpZ: TEdit;
    LabelVirtualDirectionX: TLabel;
    LabelVirtualDirectionY: TLabel;
    LabelVirtualDirectionZ: TLabel;
    EditVirtualDirectionX: TEdit;
    EditVirtualDirectionY: TEdit;
    EditVirtualDirectionZ: TEdit;
    SoundProperty: TTabSheet;
    EditSoundLibraryName: TEdit;
    LabelSoundLibraryName: TLabel;
    CheckBoxSoundPropertyEnabled: TCheckBox;
    CheckBoxSoundPropertyStatic: TCheckBox;
    CheckBoxCmdNeedTargetArrowLine: TCheckBox;
    LabelLODActorName: TLabel;
    EditLODActorName: TEdit;
    LabelOffsetCollideOption: TLabel;
    ComboBoxOffsetCollideOption: TComboBox;
    CheckBoxUseSeasonMaterial: TCheckBox;
    ListBoxUseableSummerMaterials: TListBox;
    LabelUseableSummerMaterials: TLabel;
    ButtonUseableSummerMaterialsAdd: TButton;
    ButtonUseableSummerMaterialsRemove: TButton;
    LabelUseableWinterMaterials: TLabel;
    ListBoxUseableWinterMaterials: TListBox;
    ButtonUseableWinterMaterialsAdd: TButton;
    ButtonUseableWinterMaterialsRemove: TButton;
    LabelUseableAutumnMaterials: TLabel;
    ListBoxUseableAutumnMaterials: TListBox;
    ButtonUseableAutumnMaterialsAdd: TButton;
    ButtonUseableAutumnMaterialsRemove: TButton;
    LabelUseableSpringMaterials: TLabel;
    ListBoxUseableSpringMaterials: TListBox;
    ButtonUseableSpringMaterialsAdd: TButton;
    ButtonUseableSpringMaterialsRemove: TButton;
    CollisionMeshProperty: TTabSheet;
    CheckBoxCollisionMeshPropertyEnabled: TCheckBox;
    CheckBoxCollisionMeshPropertyStatic: TCheckBox;
    CheckBoxDetection: TCheckBox;
    CheckBoxRayCastIntersect: TCheckBox;
    LabelPriority: TLabel;
    EditPriority: TEdit;
    LabelBoundingMode: TLabel;
    ComboBoxBoundingMode: TComboBox;
    ComboBoxBoundingData: TComboBox;
    LabelBoundingData: TLabel;
    ComboBoxBoundingSpace: TComboBox;
    LabelBoundingSpace: TLabel;
    LabelCustomBoundingAABBMinX: TLabel;
    EditCustomBoundingAABBMinX: TEdit;
    LabelCustomBoundingAABBMinY: TLabel;
    EditCustomBoundingAABBMinY: TEdit;
    LabelCustomBoundingAABBMinZ: TLabel;
    EditCustomBoundingAABBMinZ: TEdit;
    LabelCustomBoundingAABBMaxX: TLabel;
    EditCustomBoundingAABBMaxX: TEdit;
    LabelCustomBoundingAABBMaxY: TLabel;
    EditCustomBoundingAABBMaxY: TEdit;
    LabelCustomBoundingAABBMaxZ: TLabel;
    EditCustomBoundingAABBMaxZ: TEdit;
    LabelCustomBoundingSphere: TLabel;
    EditCustomBoundingSphere: TEdit;
    EditCollidedStateName: TEdit;
    LabelCollidedStateName: TLabel;
    EditUncollidedStateName: TEdit;
    LabelUncollidedStateName: TLabel;
    CheckBoxUseCustAABBinSP: TCheckBox;
    CheckBoxCmdNeedTargetStretchLine: TCheckBox;
    LabelChildrenDefaultMaterialName: TLabel;
    EditChildrenDefaultMaterialName: TEdit;
    CheckBoxChildrenRandomMaterialName: TCheckBox;
    LabelChildrenMaterial: TLabel;
    ListBoxMeshChildrenMaterial: TListBox;
    ButtonMeshChildrenMaterialAdd: TButton;
    ButtonMeshChildrenMaterialRemove: TButton;
    LabelSoundSourceName: TLabel;
    EditSoundSourceName: TEdit;
    LabelSoundRadius: TLabel;
    EditSoundRadius: TEdit;
    LabelSoundVolume: TLabel;
    EditSoundVolume: TEdit;
    PFXProperty: TTabSheet;
    CheckBoxPFXPropertyEnabled: TCheckBox;
    CheckBoxPFXPropertyStatic: TCheckBox;
    LabelLibSourceID: TLabel;
    EditLibSourceID: TEdit;
    LabelLibSourceName: TLabel;
    EditLibSourceName: TEdit;
    LabelLibManagerName: TLabel;
    EditLibManagerName: TEdit;
    LabelStateMachineAfterLoadName: TLabel;
    EditStateMachineAfterLoadName: TEdit;
    LabelStateMachineInLoadName: TLabel;
    EditStateMachineInLoadName: TEdit;
    LabelStateMachineBeforeSaveName: TLabel;
    EditStateMachineBeforeSaveName: TEdit;
    CheckBoxCollisionMeshUseCameraColl: TCheckBox;
    LabelUncollideDeltaRadius: TLabel;
    EditUncollideDeltaRadius: TEdit;
    ButtonEditFrameAnimationCyclesList: TButton;
    LabelFrameAnimationCyclesLibName: TLabel;
    EditFrameAnimationCyclesLibName: TEdit;
    LabelStateMachineTagChangedStateName: TLabel;
    EditStateMachineTagChangedStateName: TEdit;
    ComboBoxRandomOffsetFrameAnimationCycles: TComboBox;
    LabelRandomOffsetFrameAnimationCycles: TLabel;
    ComboBoxRandomOffsetFrameAnimation: TComboBox;
    LabelRandomOffsetFrameAnimation: TLabel;
    ButtonStringPropertyClassificationEdit: TButton;
    LabelStringPropertyStringTag: TLabel;
    EditStringPropertyStringTag: TEdit;
    CheckBoxActorPropertyUseParentTLFToPosition: TCheckBox;
    CheckBoxAutoNormalizeTerrain: TCheckBox;
    CheckBoxAutoDirectToCenter: TCheckBox;
    CheckBoxAutoExt: TCheckBox;
    CheckBoxCIEnabled: TCheckBox;
    CheckBoxCIMovable: TCheckBox;
    EditCIMass: TEdit;
    LabelCIMass: TLabel;
    LabelCIIntersectRadius: TLabel;
    EditCIIntersectRadius: TEdit;
    LabelCIMaxDistKoef: TLabel;
    EditCIMaxDistKoef: TEdit;
    LabelCIDeltaStep: TLabel;
    EditCIDeltaStep: TEdit;
    LabelCIRotationSpeed: TLabel;
    EditCIRotationSpeed: TEdit;
    LabelCIStuckAngle: TLabel;
    EditCIStuckAngle: TEdit;
    LabelCIEpsilonAngle: TLabel;
    EditCIEpsilonAngle: TEdit;
    LabelCIEpsilonShift: TLabel;
    EditCIEpsilonShift: TEdit;
    LabelCIEpsilonMove: TLabel;
    EditCIEpsilonMove: TEdit;
    LabelCIDistExtPointEpsilon: TLabel;
    EditCIDistExtPointEpsilon: TEdit;
    LabelCIMaxCollideCounter: TLabel;
    EditCIMaxCollideCounter: TEdit;
    CheckBoxMainPropertyTargetObject: TCheckBox;
    EditCIAvoidPointMaxAngle: TEdit;
    LabelCIAvoidPointMaxAngle: TLabel;
    CheckBoxCollisionMeshUseNoSPCull: TCheckBox;
    CheckBoxAutoChildrenPropertyCustom: TCheckBox;
    CheckBoxPFXPropertyBehavioursStored: TCheckBox;
    CheckBoxPFXPropertyEffectsStored: TCheckBox;
    CheckBoxUseCustTransformed: TCheckBox;
    CheckBoxCollisionMaskReflect: TCheckBox;
    procedure ButtonStringPropertyClassificationAddClick(Sender: TObject);
    procedure ButtonStringPropertyClassificationRemoveClick(Sender: TObject);
    procedure ButtonStringPropertyClassificationEditClick(Sender: TObject);
    procedure ButtonCollisionMaskTestClassificationUnitListAddClick(Sender: TObject);
    procedure ButtonCollisionMaskTestClassificationUnitListRemoveClick(Sender: TObject);
    procedure ButtonCollisionMaskTestBaseNameUnitListAddClick(Sender: TObject);
    procedure ButtonCollisionMaskTestBaseNameUnitListRemoveClick(Sender: TObject);
    procedure ButtonStateMachineEditClick(Sender: TObject);
    procedure ButtonDecalLibraryNamesAddClick(Sender: TObject);
    procedure ButtonDecalLibraryNamesRemoveClick(Sender: TObject);
    procedure ButtonCmdNeedTargetClassificationUnitsAddClick(Sender: TObject);
    procedure ButtonCmdNeedTargetClassificationUnitsRemoveClick(Sender: TObject);
    procedure ButtonCmdNeedTargetBaseNameUnitsAddClick(Sender: TObject);
    procedure ButtonCmdNeedTargetBaseNameUnitsRemoveClick(Sender: TObject);
    procedure ButtonCmdNeedChildrenBaseNameUnitsAddClick(Sender: TObject);
    procedure ButtonCmdNeedChildrenBaseNameUnitsRemoveClick(Sender: TObject);
    procedure CheckBoxMovePropertyEnabledClick(Sender: TObject);
    procedure CheckBoxMainPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxMainPropertyStaticClick(Sender: TObject);
    procedure CheckBoxDebugPropertyEnabledClick(Sender: TObject);
    procedure EditMainPropertyCustomNameChange(Sender: TObject);
    procedure EditMainPropertyPlayerIDChange(Sender: TObject);
    procedure EditMainPropertyRaceNameChange(Sender: TObject);
    procedure EditMainPropertyPriorityChange(Sender: TObject);
    procedure CheckBoxDebugPropertyStaticClick(Sender: TObject);
    procedure CheckBoxDebugPropertyDebugShowAxesClick(Sender: TObject);
    procedure CheckBoxDebugPropertyDebugShowBoundingBoxClick(Sender: TObject);
    procedure CheckBoxDesignPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxDesignPropertyStaticClick(Sender: TObject);
    procedure CheckBoxDesignPropertyVisibleAtDesignTimeClick(Sender: TObject);
    procedure EditDesignPropertyDesignPriorityChange(Sender: TObject);
    procedure CheckBoxStringPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxStringPropertyStaticClick(Sender: TObject);
    procedure MemoStringPropertyDescriptionChange(Sender: TObject);
    procedure CheckBoxCollisionMaskPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxCollisionMaskPropertyStaticClick(Sender: TObject);
    procedure EditCollisionMaskPriorityChange(Sender: TObject);
    procedure EditCollisionMaskScaleFactorChange(Sender: TObject);
    procedure CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick(Sender: TObject);
    procedure CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick(Sender: TObject);
    procedure CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick(Sender: TObject);
    procedure CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick(Sender: TObject);
    procedure CheckBoxCollisionMaskLayerOptionsCloTerrainClick(Sender: TObject);
    procedure CheckBoxCollisionMaskLayerOptionsCloWaterClick(Sender: TObject);
    procedure CheckBoxCollisionMaskLayerOptionsCloSkyClick(Sender: TObject);
    procedure CheckBoxCollisionMaskOptionsCoTestClick(Sender: TObject);
    procedure CheckBoxCollisionMaskOptionsCoWriteClick(Sender: TObject);
    procedure CheckBoxCollisionMaskChildrenOptionsCoTestClick(Sender: TObject);
    procedure CheckBoxCollisionMaskChildrenOptionsCoWriteClick(Sender: TObject);
    procedure ComboBoxCollisionMaskTestTypeOptionChange(Sender: TObject);
    procedure ComboBoxCollisionMaskTestPriorityOptionChange(Sender: TObject);
    procedure ComboBoxCollisionMaskTestClassificationUnitOptionChange(Sender: TObject);
    procedure ButtonCollisionMaskMaskClick(Sender: TObject);
    procedure ListBoxCollisionMaskTestClassificationUnitListClick(Sender: TObject);
    procedure ComboBoxCollisionMaskTestBaseNameUnitOptionChange(Sender: TObject);
    procedure ListBoxCollisionMaskTestBaseNameUnitListClick(Sender: TObject);
    procedure CheckBoxActorPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxActorPropertyStaticClick(Sender: TObject);
    procedure CheckBoxActorPropertyRandomMeshNameClick(Sender: TObject);
    procedure EditDefaultMeshNameChange(Sender: TObject);
    procedure EditLODActorNameChange(Sender: TObject);
    procedure CheckListBoxActorPropertyUseableMeshesClick(Sender: TObject);
    procedure CheckBoxMaterialPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxMaterialPropertyStaticClick(Sender: TObject);
    procedure ListBoxMeshMaterialsClick(Sender: TObject);
    procedure CheckBoxStateMachinePropertyEnabledClick(Sender: TObject);
    procedure CheckBoxStateMachinePropertyStaticClick(Sender: TObject);
    procedure EditInitStateNameChange(Sender: TObject);
    procedure ComboBoxProgressOptionChange(Sender: TObject);
    procedure ComboBoxProgressChildOptionChange(Sender: TObject);
    procedure EditStateMachineIntervalChange(Sender: TObject);
    procedure ProperitesChange(Sender: TObject);
    procedure CheckBoxMiniMapPropertyStaticClick(Sender: TObject);
    procedure CheckBoxMiniMapPropertyEnabledClick(Sender: TObject);
    procedure ComboBoxMiniMapOptionChange(Sender: TObject);
    procedure EditMiniMapColorAlphaChange(Sender: TObject);
    procedure EditMiniMapColorRedChange(Sender: TObject);
    procedure EditMiniMapColorGreenChange(Sender: TObject);
    procedure EditMiniMapColorBlueChange(Sender: TObject);
    procedure EditMiniMapSizeChange(Sender: TObject);
    procedure EditMiniMapWidthChange(Sender: TObject);
    procedure EditMiniMapIconLibraryNameChange(Sender: TObject);
    procedure CheckBoxInterfaceIconPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxInterfaceIconPropertyStaticClick(Sender: TObject);
    procedure EditInterfaceIconLibraryNameChange(Sender: TObject);
    procedure MemoInterfaceIconHintChange(Sender: TObject);
    procedure CheckBoxMovePropertyStaticClick(Sender: TObject);
    procedure EditMoveStepIntervalChange(Sender: TObject);
    procedure CheckBoxRotatePropertyEnabledClick(Sender: TObject);
    procedure CheckBoxRotatePropertyStaticClick(Sender: TObject);
    procedure EditTurnStepIntervalChange(Sender: TObject);
    procedure CheckBoxFrameAnimationPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxFrameAnimationPropertyStaticClick(Sender: TObject);
    procedure EditDefaultFrameAnimationNameChange(Sender: TObject);
    procedure ComboBoxDefaultFrameAnimationModeChange(Sender: TObject);
    procedure ComboBoxFrameAnimationSynchronizeOptionChange(Sender: TObject);
    procedure CheckBoxScalePropertyEnabledClick(Sender: TObject);
    procedure EditDefaultScaleXChange(Sender: TObject);
    procedure EditDefaultScaleYChange(Sender: TObject);
    procedure EditDefaultScaleZChange(Sender: TObject);
    procedure CheckBoxScalePropertyStaticClick(Sender: TObject);
    procedure CheckBoxRandomScaleClick(Sender: TObject);
    procedure EditMinScaleFactorChange(Sender: TObject);
    procedure EditMaxScaleFactorChange(Sender: TObject);
    procedure EditDefaultScaleFactorChange(Sender: TObject);
    procedure CheckBoxDirectionUpPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxDirectionUpPropertyStaticClick(Sender: TObject);
    procedure EditDefaultAngleChange(Sender: TObject);
    procedure EditDeltaAngleChange(Sender: TObject);
    procedure EditDefaultDirectionXChange(Sender: TObject);
    procedure EditDefaultDirectionYChange(Sender: TObject);
    procedure EditDefaultDirectionZChange(Sender: TObject);
    procedure EditDefaultUpXChange(Sender: TObject);
    procedure EditDefaultUpYChange(Sender: TObject);
    procedure EditDefaultUpZChange(Sender: TObject);
    procedure CheckBoxDispersitionPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxDispersitionPropertyStaticClick(Sender: TObject);
    procedure CheckBoxRandomDispersitionClick(Sender: TObject);
    procedure EditDefaultDispersitionChange(Sender: TObject);
    procedure EditMaxDispersitionChange(Sender: TObject);
    procedure CheckBoxOffsetPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxOffsetPropertyStaticClick(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
    procedure EditOffsetZChange(Sender: TObject);
    procedure CheckBoxAutoOffsetClick(Sender: TObject);
    procedure CheckBoxAutoChildrenPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxAutoChildrenPropertyStaticClick(Sender: TObject);
    procedure ButtonMeshChildrenMeshAddClick(Sender: TObject);
    procedure ButtonMeshChildrenMeshRemoveClick(Sender: TObject);
    procedure ListBoxMeshClick(Sender: TObject);
    procedure CheckBoxSelectionPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxSelectionPropertyStaticClick(Sender: TObject);
    procedure ComboBoxSelectionOptionChange(Sender: TObject);
    procedure EditSelectionSizeChange(Sender: TObject);
    procedure EditSelectionOffsetYChange(Sender: TObject);
    procedure CheckBoxSelectionAutoScaleClick(Sender: TObject);
    procedure CheckBoxSelectionTerrainCollideClick(Sender: TObject);
    procedure EditSelectionWidthChange(Sender: TObject);
    procedure EditSelectionColorAlphaChange(Sender: TObject);
    procedure EditSelectionColorRedChange(Sender: TObject);
    procedure EditSelectionColorGreenChange(Sender: TObject);
    procedure EditSelectionColorBlueChange(Sender: TObject);
    procedure CheckBoxDecalPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxDecalPropertyStaticClick(Sender: TObject);
    procedure CheckBoxRandomDecalClick(Sender: TObject);
    procedure EditDefaultDecalNameChange(Sender: TObject);
    procedure ListBoxDecalLibraryNamesClick(Sender: TObject);
    procedure EditSightNightDistanceChange(Sender: TObject);
    procedure CheckBoxCmdsPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxCmdsPropertyStaticClick(Sender: TObject);
    procedure EditDefaultCmdChange(Sender: TObject);
    procedure ListBoxCmdClick(Sender: TObject);
    procedure EditCmdNameChange(Sender: TObject);
    procedure EditCmdIDChange(Sender: TObject);
    procedure ButtonCmdAddClick(Sender: TObject);
    procedure ButtonCmdRemoveClick(Sender: TObject);
    procedure EditButtonNameChange(Sender: TObject);
    procedure CheckBoxCmdEnableClick(Sender: TObject);
    procedure CheckBoxCmdVisibleClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetFriendUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetEnemyUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetTerrainUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetWaterUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetSkyUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetTerrainClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetWaterClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetSkyClick(Sender: TObject);
    procedure CheckBoxCmdHasChildrenClick(Sender: TObject);
    procedure EditCmdParentIndexChange(Sender: TObject);
    procedure EditCmdPriorityChange(Sender: TObject);
    procedure MemoCmdHintChange(Sender: TObject);
    procedure MemoCmdDescriptionChange(Sender: TObject);
    procedure EditCmdHotKeyChange(Sender: TObject);
    procedure EditCmdStateNameChange(Sender: TObject);
    procedure CheckBoxChildrenRandomMeshNameClick(Sender: TObject);
    procedure ButtonMeshChildrenAddClick(Sender: TObject);
    procedure ButtonMeshChildrenRemoveClick(Sender: TObject);
    procedure ListBoxMeshChildrenClick(Sender: TObject);
    procedure EditChildrenBaseNameChange(Sender: TObject);
    procedure EditChildrenDefaultMeshNameChange(Sender: TObject);
    procedure EditChildrenStartStateNameChange(Sender: TObject);
    procedure CheckBoxChildrenUseableClick(Sender: TObject);
    procedure ComboBoxChildrenOptionChange(Sender: TObject);
    procedure ButtonMaterialUseableMaterialsAddClick(Sender: TObject);
    procedure EditDefaultMaterialNameChange(Sender: TObject);
    procedure CheckBoxRandomMaterialNameClick(Sender: TObject);
    procedure ButtonMaterialUseableMaterialsRemoveClick(Sender: TObject);
    procedure EditStateMachineLoadFromFileChange(Sender: TObject);
    procedure CheckBoxStateMachinePropertyActiveClick(Sender: TObject);
    procedure ObjectItemPropertyOpenFileClick(Sender: TObject);
    procedure ObjectItemPropertySaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditMainPropertyBaseNameChange(Sender: TObject);
    procedure EditMainPropertyPlayerNameChange(Sender: TObject);
    procedure CheckBoxMainPropertyPlayableObjectClick(Sender: TObject);
    procedure EditStringPropertyCategorieNameChange(Sender: TObject);
    procedure CheckBoxRandomPitchAngleClick(Sender: TObject);
    procedure EditDirectionUpPropertyDefaultPitchAngleChange(Sender: TObject);
    procedure EditDefaultDirectionPropertyDeltaPitchAngleChange(Sender: TObject);
    procedure CheckBoxDirectionUpPropertyRandomRollAngleClick(Sender: TObject);
    procedure EditDirectionUpPropertyDefaultRollAngleChange(Sender: TObject);
    procedure EditDirectionUpPropertyDeltaRollAngleChange(Sender: TObject);
    procedure CheckBoxDirectionUpPropertyRandomTurnAngleClick(Sender: TObject);
    procedure EditDirectionUpPropertyDefaultTurnAngleChange(Sender: TObject);
    procedure EditDirectionUpPropertyDeltaTurnAngleChange(Sender: TObject);
    procedure CheckBoxAutoPlateauTerrainClick(Sender: TObject);
    procedure EditChildrenRaceNameChange(Sender: TObject);
    procedure CheckBoxCmdNeedTargetUnitClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetPlayableUnitClick(Sender: TObject);
    procedure EditMoveStepChange(Sender: TObject);
    procedure EditTurnStepChange(Sender: TObject);
    procedure EditPropertyDesignInitStateNameChange(Sender: TObject);
    procedure EditAutoPlateauTerrainRadiusChange(Sender: TObject);
    procedure ButtonAutoChildrenPropertyAddMeshClick(Sender: TObject);
    procedure ButtonAutoChildrenPropertyRemoveMeshClick(Sender: TObject);
    procedure ButtonMaterialPropertyMeshMaterialsAddClick(Sender: TObject);
    procedure ButtonMaterialPropertyMeshMaterialsRemoveClick(Sender: TObject);
    procedure ButtonActorPropertyAddMeshClick(Sender: TObject);
    procedure ButtonActorPropertyRemoveMeshClick(Sender: TObject);
    procedure EditCollisionMaskRotateChange(Sender: TObject);
    procedure CheckBoxDecalPropertyAutoDestroyDecalClick(Sender: TObject);
    procedure CheckBoxCmdsPropertyStateRunClick(Sender: TObject);
    procedure CheckBoxFrameAnimationSwitchChildrenClick(Sender: TObject);
    procedure EditDefaultFrameAnimationCyclesChange(Sender: TObject);
    procedure ComboBoxRandomOffsetFrameAnimationChange(Sender: TObject);
    procedure ComboBoxRandomOffsetFrameAnimationCyclesChange(Sender: TObject);
    procedure EditEpsilonDistanceChange(Sender: TObject);
    procedure EditEpsilonAngleChange(Sender: TObject);
    procedure EditVirtualUpXChange(Sender: TObject);
    procedure EditVirtualUpYChange(Sender: TObject);
    procedure EditVirtualUpZChange(Sender: TObject);
    procedure EditVirtualDirectionXChange(Sender: TObject);
    procedure EditVirtualDirectionYChange(Sender: TObject);
    procedure EditVirtualDirectionZChange(Sender: TObject);
    procedure EditSoundLibraryNameChange(Sender: TObject);
    procedure CheckBoxSoundPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxSoundPropertyStaticClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetArrowLineClick(Sender: TObject);
    procedure ComboBoxOffsetCollideOptionChange(Sender: TObject);
    procedure CheckBoxUseSeasonMaterialClick(Sender: TObject);
    procedure ButtonUseableSummerMaterialsAddClick(Sender: TObject);
    procedure ButtonUseableSummerMaterialsRemoveClick(Sender: TObject);
    procedure ButtonUseableAutumnMaterialsAddClick(Sender: TObject);
    procedure ButtonUseableAutumnMaterialsRemoveClick(Sender: TObject);
    procedure ButtonUseableWinterMaterialsAddClick(Sender: TObject);
    procedure ButtonUseableWinterMaterialsRemoveClick(Sender: TObject);
    procedure ButtonUseableSpringMaterialsAddClick(Sender: TObject);
    procedure ButtonUseableSpringMaterialsRemoveClick(Sender: TObject);
    procedure CheckBoxCollisionMeshPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxCollisionMeshPropertyStaticClick(Sender: TObject);
    procedure CheckBoxDetectionClick(Sender: TObject);
    procedure CheckBoxRayCastIntersectClick(Sender: TObject);
    procedure EditPriorityChange(Sender: TObject);
    procedure ComboBoxBoundingModeChange(Sender: TObject);
    procedure ComboBoxBoundingDataChange(Sender: TObject);
    procedure ComboBoxBoundingSpaceChange(Sender: TObject);
    procedure EditCustomBoundingAABBMinXChange(Sender: TObject);
    procedure EditCustomBoundingAABBMinYChange(Sender: TObject);
    procedure EditCustomBoundingAABBMinZChange(Sender: TObject);
    procedure EditCustomBoundingAABBMaxXChange(Sender: TObject);
    procedure EditCustomBoundingAABBMaxYChange(Sender: TObject);
    procedure EditCustomBoundingAABBMaxZChange(Sender: TObject);
    procedure EditCustomBoundingSphereChange(Sender: TObject);
    procedure EditCollidedStateNameChange(Sender: TObject);
    procedure EditUncollidedStateNameChange(Sender: TObject);
    procedure CheckBoxUseCustAABBinSPClick(Sender: TObject);
    procedure CheckBoxCmdNeedTargetStretchLineClick(Sender: TObject);
    procedure EditChildrenDefaultMaterialNameChange(Sender: TObject);
    procedure CheckBoxChildrenRandomMaterialNameClick(Sender: TObject);
    procedure ButtonMeshChildrenMaterialAddClick(Sender: TObject);
    procedure ButtonMeshChildrenMaterialRemoveClick(Sender: TObject);
    procedure EditSoundSourceNameChange(Sender: TObject);
    procedure EditSoundRadiusChange(Sender: TObject);
    procedure EditSoundVolumeChange(Sender: TObject);
    procedure CheckBoxPFXPropertyEnabledClick(Sender: TObject);
    procedure CheckBoxPFXPropertyStaticClick(Sender: TObject);
    procedure EditLibSourceIDChange(Sender: TObject);
    procedure EditLibSourceNameChange(Sender: TObject);
    procedure EditLibManagerNameChange(Sender: TObject);
    procedure EditStateMachineAfterLoadNameChange(Sender: TObject);
    procedure EditStateMachineInLoadNameChange(Sender: TObject);
    procedure EditStateMachineBeforeSaveNameChange(Sender: TObject);
    procedure CheckBoxCollisionMeshUseCameraCollClick(Sender: TObject);
    procedure EditUncollideDeltaRadiusChange(Sender: TObject);
    procedure ButtonEditFrameAnimationCyclesListClick(Sender: TObject);
    procedure EditStateMachineTagChangedStateNameChange(Sender: TObject);
    procedure EditFrameAnimationCyclesLibNameChange(Sender: TObject);
    procedure EditStringPropertyStringTagChange(Sender: TObject);
    procedure CheckBoxActorPropertyUseParentTLFToPositionClick(Sender: TObject);
    procedure CheckBoxAutoNormalizeTerrainClick(Sender: TObject);
    procedure CheckBoxAutoDirectToCenterClick(Sender: TObject);
    procedure CheckBoxAutoExtClick(Sender: TObject);
    procedure CheckBoxCIEnabledClick(Sender: TObject);
    procedure CheckBoxCIMovableClick(Sender: TObject);
    procedure EditCIMassChange(Sender: TObject);
    procedure EditCIIntersectRadiusChange(Sender: TObject);
    procedure EditCIMaxDistKoefChange(Sender: TObject);
    procedure EditCIDeltaStepChange(Sender: TObject);
    procedure EditCIRotationSpeedChange(Sender: TObject);
    procedure EditCIStuckAngleChange(Sender: TObject);
    procedure EditCIEpsilonAngleChange(Sender: TObject);
    procedure EditCIEpsilonShiftChange(Sender: TObject);
    procedure EditCIEpsilonMoveChange(Sender: TObject);
    procedure EditCIDistExtPointEpsilonChange(Sender: TObject);
    procedure EditCIMaxCollideCounterChange(Sender: TObject);
    procedure CheckBoxMainPropertyTargetObjectClick(Sender: TObject);
    procedure EditCIAvoidPointMaxAngleChange(Sender: TObject);
    procedure CheckBoxCollisionMeshUseNoSPCullClick(Sender: TObject);
    procedure CheckBoxAutoChildrenPropertyCustomClick(Sender: TObject);
    procedure CheckBoxPFXPropertyBehavioursStoredClick(Sender: TObject);
    procedure CheckBoxPFXPropertyEffectsStoredClick(Sender: TObject);
    procedure CheckBoxUseCustTransformedClick(Sender: TObject);
    procedure CheckBoxCollisionMaskReflectClick(Sender: TObject);
  private
    FProperties: TXProperties;
    FFileName: string;
    FChanged: Boolean;
    FAnimationsLibrary: TXAnimationsLibrary;
    procedure SetClassProperties(Value: TXProperties);
    procedure CmdEnabled;
    procedure CmdDisabled;
  public
    procedure DisabledBaseFields;
    procedure EnabledBaseFields;
    procedure Save;
    procedure SaveAs;
  published
    property ClassProperties: TXProperties read FProperties write SetClassProperties;
    property FileName: string read FFileName write FFileName;
    property AnimationsLibrary: TXAnimationsLibrary read FAnimationsLibrary write FAnimationsLibrary;
  end;

function FormProperties: TFormProperties;
procedure ReleaseFormProperties;

implementation

procedure TFormProperties.ButtonStringPropertyClassificationAddClick(Sender: TObject); {@0067EAB8}
begin
end;

procedure TFormProperties.ButtonStringPropertyClassificationRemoveClick(Sender: TObject); {@0067EB8C}
begin
end;

procedure TFormProperties.ButtonStringPropertyClassificationEditClick(Sender: TObject); {@0067EBCC}
begin
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListAddClick(Sender: TObject); {@0067ECC4}
begin
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListRemoveClick(Sender: TObject); {@0067EDA0}
begin
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListAddClick(Sender: TObject); {@0067EDE4}
begin
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListRemoveClick(Sender: TObject); {@0067EEC0}
begin
end;

procedure TFormProperties.ButtonStateMachineEditClick(Sender: TObject); {@0067EF04}
begin
end;

procedure TFormProperties.ButtonDecalLibraryNamesAddClick(Sender: TObject); {@0067EF4C}
begin
end;

procedure TFormProperties.ButtonDecalLibraryNamesRemoveClick(Sender: TObject); {@0067F024}
begin
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsAddClick(Sender: TObject); {@0067F064}
begin
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsRemoveClick(Sender: TObject); {@0067F14C}
begin
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsAddClick(Sender: TObject); {@0067F1BC}
begin
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsRemoveClick(Sender: TObject); {@0067F2A4}
begin
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsAddClick(Sender: TObject); {@0067F314}
begin
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsRemoveClick(Sender: TObject); {@0067F3FC}
begin
end;

procedure TFormProperties.CheckBoxMovePropertyEnabledClick(Sender: TObject); {@00680E10}
begin
end;

procedure TFormProperties.CheckBoxMainPropertyEnabledClick(Sender: TObject); {@0067F46C}
begin
end;

procedure TFormProperties.CheckBoxMainPropertyStaticClick(Sender: TObject); {@0067F49C}
begin
end;

procedure TFormProperties.CheckBoxDebugPropertyEnabledClick(Sender: TObject); {@0067F4CC}
begin
end;

procedure TFormProperties.EditMainPropertyCustomNameChange(Sender: TObject); {@0067F4FC}
begin
end;

procedure TFormProperties.EditMainPropertyPlayerIDChange(Sender: TObject); {@0067F568}
begin
end;

procedure TFormProperties.EditMainPropertyRaceNameChange(Sender: TObject); {@0067F5FC}
begin
end;

procedure TFormProperties.EditMainPropertyPriorityChange(Sender: TObject); {@0067F668}
begin
end;

procedure TFormProperties.CheckBoxDebugPropertyStaticClick(Sender: TObject); {@0067F6FC}
begin
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowAxesClick(Sender: TObject); {@0067F72C}
begin
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowBoundingBoxClick(Sender: TObject); {@0067F75C}
begin
end;

procedure TFormProperties.CheckBoxDesignPropertyEnabledClick(Sender: TObject); {@0067F78C}
begin
end;

procedure TFormProperties.CheckBoxDesignPropertyStaticClick(Sender: TObject); {@0067F7BC}
begin
end;

procedure TFormProperties.CheckBoxDesignPropertyVisibleAtDesignTimeClick(Sender: TObject); {@0067F7EC}
begin
end;

procedure TFormProperties.EditDesignPropertyDesignPriorityChange(Sender: TObject); {@0067F81C}
begin
end;

procedure TFormProperties.CheckBoxStringPropertyEnabledClick(Sender: TObject); {@0067F8B0}
begin
end;

procedure TFormProperties.CheckBoxStringPropertyStaticClick(Sender: TObject); {@0067F8E0}
begin
end;

procedure TFormProperties.MemoStringPropertyDescriptionChange(Sender: TObject); {@0067F910}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyEnabledClick(Sender: TObject); {@0067F97C}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyStaticClick(Sender: TObject); {@0067F9AC}
begin
end;

procedure TFormProperties.EditCollisionMaskPriorityChange(Sender: TObject); {@0067F9DC}
begin
end;

procedure TFormProperties.EditCollisionMaskScaleFactorChange(Sender: TObject); {@0067FA70}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick(Sender: TObject); {@0067FAE0}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick(Sender: TObject); {@0067FB3C}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick(Sender: TObject); {@0067FB98}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick(Sender: TObject); {@0067FBF4}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloTerrainClick(Sender: TObject); {@0067FC50}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloWaterClick(Sender: TObject); {@0067FCAC}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloSkyClick(Sender: TObject); {@0067FD08}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoTestClick(Sender: TObject); {@0067FD64}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoWriteClick(Sender: TObject); {@0067FDC0}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoTestClick(Sender: TObject); {@0067FE1C}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoWriteClick(Sender: TObject); {@0067FE78}
begin
end;

procedure TFormProperties.ComboBoxCollisionMaskTestTypeOptionChange(Sender: TObject); {@0067FED4}
begin
end;

procedure TFormProperties.ComboBoxCollisionMaskTestPriorityOptionChange(Sender: TObject); {@0067FF40}
begin
end;

procedure TFormProperties.ComboBoxCollisionMaskTestClassificationUnitOptionChange(Sender: TObject); {@00680010}
begin
end;

procedure TFormProperties.ButtonCollisionMaskMaskClick(Sender: TObject); {@0068007C}
begin
end;

procedure TFormProperties.ListBoxCollisionMaskTestClassificationUnitListClick(Sender: TObject); {@006800C4}
begin
end;

procedure TFormProperties.ComboBoxCollisionMaskTestBaseNameUnitOptionChange(Sender: TObject); {@006800F0}
begin
end;

procedure TFormProperties.ListBoxCollisionMaskTestBaseNameUnitListClick(Sender: TObject); {@0068015C}
begin
end;

procedure TFormProperties.CheckBoxActorPropertyEnabledClick(Sender: TObject); {@00680188}
begin
end;

procedure TFormProperties.CheckBoxActorPropertyStaticClick(Sender: TObject); {@006801B8}
begin
end;

procedure TFormProperties.CheckBoxActorPropertyRandomMeshNameClick(Sender: TObject); {@006801E8}
begin
end;

procedure TFormProperties.EditDefaultMeshNameChange(Sender: TObject); {@00680248}
begin
end;

procedure TFormProperties.EditLODActorNameChange(Sender: TObject); {@006802B4}
begin
end;

procedure TFormProperties.CheckListBoxActorPropertyUseableMeshesClick(Sender: TObject); {@00680320}
begin
end;

procedure TFormProperties.CheckBoxMaterialPropertyEnabledClick(Sender: TObject); {@00680380}
begin
end;

procedure TFormProperties.CheckBoxMaterialPropertyStaticClick(Sender: TObject); {@006803B0}
begin
end;

procedure TFormProperties.ListBoxMeshMaterialsClick(Sender: TObject); {@006803E0}
begin
end;

procedure TFormProperties.CheckBoxStateMachinePropertyEnabledClick(Sender: TObject); {@00680914}
begin
end;

procedure TFormProperties.CheckBoxStateMachinePropertyStaticClick(Sender: TObject); {@00680944}
begin
end;

procedure TFormProperties.EditInitStateNameChange(Sender: TObject); {@00680974}
begin
end;

procedure TFormProperties.ComboBoxProgressOptionChange(Sender: TObject); {@00680B88}
begin
end;

procedure TFormProperties.ComboBoxProgressChildOptionChange(Sender: TObject); {@00680BF4}
begin
end;

procedure TFormProperties.EditStateMachineIntervalChange(Sender: TObject); {@00680C60}
begin
end;

procedure TFormProperties.ProperitesChange(Sender: TObject); {@00680CF4}
begin
end;

procedure TFormProperties.CheckBoxMiniMapPropertyStaticClick(Sender: TObject); {@00680CF8}
begin
end;

procedure TFormProperties.CheckBoxMiniMapPropertyEnabledClick(Sender: TObject); {@00680D0C}
begin
end;

procedure TFormProperties.ComboBoxMiniMapOptionChange(Sender: TObject); {@00680D20}
begin
end;

procedure TFormProperties.EditMiniMapColorAlphaChange(Sender: TObject); {@00680D34}
begin
end;

procedure TFormProperties.EditMiniMapColorRedChange(Sender: TObject); {@00680D48}
begin
end;

procedure TFormProperties.EditMiniMapColorGreenChange(Sender: TObject); {@00680D5C}
begin
end;

procedure TFormProperties.EditMiniMapColorBlueChange(Sender: TObject); {@00680D70}
begin
end;

procedure TFormProperties.EditMiniMapSizeChange(Sender: TObject); {@00680D84}
begin
end;

procedure TFormProperties.EditMiniMapWidthChange(Sender: TObject); {@00680D98}
begin
end;

procedure TFormProperties.EditMiniMapIconLibraryNameChange(Sender: TObject); {@00680DAC}
begin
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyEnabledClick(Sender: TObject); {@00680DC0}
begin
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyStaticClick(Sender: TObject); {@00680DD4}
begin
end;

procedure TFormProperties.EditInterfaceIconLibraryNameChange(Sender: TObject); {@00680DE8}
begin
end;

procedure TFormProperties.MemoInterfaceIconHintChange(Sender: TObject); {@00680DFC}
begin
end;

procedure TFormProperties.CheckBoxMovePropertyStaticClick(Sender: TObject); {@00680E40}
begin
end;

procedure TFormProperties.EditMoveStepIntervalChange(Sender: TObject); {@00680E70}
begin
end;

procedure TFormProperties.CheckBoxRotatePropertyEnabledClick(Sender: TObject); {@00680EDC}
begin
end;

procedure TFormProperties.CheckBoxRotatePropertyStaticClick(Sender: TObject); {@00680F0C}
begin
end;

procedure TFormProperties.EditTurnStepIntervalChange(Sender: TObject); {@00680F3C}
begin
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyEnabledClick(Sender: TObject); {@00680FA8}
begin
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyStaticClick(Sender: TObject); {@00680FD8}
begin
end;

procedure TFormProperties.EditDefaultFrameAnimationNameChange(Sender: TObject); {@00681008}
begin
end;

procedure TFormProperties.ComboBoxDefaultFrameAnimationModeChange(Sender: TObject); {@00681074}
begin
end;

procedure TFormProperties.ComboBoxFrameAnimationSynchronizeOptionChange(Sender: TObject); {@00681118}
begin
end;

procedure TFormProperties.CheckBoxScalePropertyEnabledClick(Sender: TObject); {@00681184}
begin
end;

procedure TFormProperties.EditDefaultScaleXChange(Sender: TObject); {@006811E4}
begin
end;

procedure TFormProperties.EditDefaultScaleYChange(Sender: TObject); {@00681254}
begin
end;

procedure TFormProperties.EditDefaultScaleZChange(Sender: TObject); {@006812C4}
begin
end;

procedure TFormProperties.CheckBoxScalePropertyStaticClick(Sender: TObject); {@006811B4}
begin
end;

procedure TFormProperties.CheckBoxRandomScaleClick(Sender: TObject); {@00681334}
begin
end;

procedure TFormProperties.EditMinScaleFactorChange(Sender: TObject); {@00681364}
begin
end;

procedure TFormProperties.EditMaxScaleFactorChange(Sender: TObject); {@006813D4}
begin
end;

procedure TFormProperties.EditDefaultScaleFactorChange(Sender: TObject); {@00681444}
begin
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyEnabledClick(Sender: TObject); {@006814B4}
begin
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyStaticClick(Sender: TObject); {@006814E4}
begin
end;

procedure TFormProperties.EditDefaultAngleChange(Sender: TObject); {@00681514}
begin
end;

procedure TFormProperties.EditDeltaAngleChange(Sender: TObject); {@00681528}
begin
end;

procedure TFormProperties.EditDefaultDirectionXChange(Sender: TObject); {@0068153C}
begin
end;

procedure TFormProperties.EditDefaultDirectionYChange(Sender: TObject); {@006815AC}
begin
end;

procedure TFormProperties.EditDefaultDirectionZChange(Sender: TObject); {@0068161C}
begin
end;

procedure TFormProperties.EditDefaultUpXChange(Sender: TObject); {@0068168C}
begin
end;

procedure TFormProperties.EditDefaultUpYChange(Sender: TObject); {@006816FC}
begin
end;

procedure TFormProperties.EditDefaultUpZChange(Sender: TObject); {@0068176C}
begin
end;

procedure TFormProperties.CheckBoxDispersitionPropertyEnabledClick(Sender: TObject); {@006817DC}
begin
end;

procedure TFormProperties.CheckBoxDispersitionPropertyStaticClick(Sender: TObject); {@0068180C}
begin
end;

procedure TFormProperties.CheckBoxRandomDispersitionClick(Sender: TObject); {@0068183C}
begin
end;

procedure TFormProperties.EditDefaultDispersitionChange(Sender: TObject); {@0068186C}
begin
end;

procedure TFormProperties.EditMaxDispersitionChange(Sender: TObject); {@006818DC}
begin
end;

procedure TFormProperties.CheckBoxOffsetPropertyEnabledClick(Sender: TObject); {@0068194C}
begin
end;

procedure TFormProperties.CheckBoxOffsetPropertyStaticClick(Sender: TObject); {@0068197C}
begin
end;

procedure TFormProperties.EditOffsetXChange(Sender: TObject); {@006819AC}
begin
end;

procedure TFormProperties.EditOffsetYChange(Sender: TObject); {@00681A1C}
begin
end;

procedure TFormProperties.EditOffsetZChange(Sender: TObject); {@00681A8C}
begin
end;

procedure TFormProperties.CheckBoxAutoOffsetClick(Sender: TObject); {@00681AFC}
begin
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyEnabledClick(Sender: TObject); {@00681B2C}
begin
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyStaticClick(Sender: TObject); {@00681B5C}
begin
end;

procedure TFormProperties.ButtonMeshChildrenMeshAddClick(Sender: TObject); {@00681B8C}
begin
end;

procedure TFormProperties.ButtonMeshChildrenMeshRemoveClick(Sender: TObject); {@00681C84}
begin
end;

procedure TFormProperties.ListBoxMeshClick(Sender: TObject); {@00681D04}
begin
end;

procedure TFormProperties.CheckBoxSelectionPropertyEnabledClick(Sender: TObject); {@0068209C}
begin
end;

procedure TFormProperties.CheckBoxSelectionPropertyStaticClick(Sender: TObject); {@006820CC}
begin
end;

procedure TFormProperties.ComboBoxSelectionOptionChange(Sender: TObject); {@006820FC}
begin
end;

procedure TFormProperties.EditSelectionSizeChange(Sender: TObject); {@00682158}
begin
end;

procedure TFormProperties.EditSelectionOffsetYChange(Sender: TObject); {@006821C8}
begin
end;

procedure TFormProperties.CheckBoxSelectionAutoScaleClick(Sender: TObject); {@00682238}
begin
end;

procedure TFormProperties.CheckBoxSelectionTerrainCollideClick(Sender: TObject); {@00682268}
begin
end;

procedure TFormProperties.EditSelectionWidthChange(Sender: TObject); {@00682298}
begin
end;

procedure TFormProperties.EditSelectionColorAlphaChange(Sender: TObject); {@00682308}
begin
end;

procedure TFormProperties.EditSelectionColorRedChange(Sender: TObject); {@00682388}
begin
end;

procedure TFormProperties.EditSelectionColorGreenChange(Sender: TObject); {@00682404}
begin
end;

procedure TFormProperties.EditSelectionColorBlueChange(Sender: TObject); {@00682484}
begin
end;

procedure TFormProperties.CheckBoxDecalPropertyEnabledClick(Sender: TObject); {@00682504}
begin
end;

procedure TFormProperties.CheckBoxDecalPropertyStaticClick(Sender: TObject); {@00682534}
begin
end;

procedure TFormProperties.CheckBoxRandomDecalClick(Sender: TObject); {@00682564}
begin
end;

procedure TFormProperties.EditDefaultDecalNameChange(Sender: TObject); {@00682594}
begin
end;

procedure TFormProperties.ListBoxDecalLibraryNamesClick(Sender: TObject); {@00682600}
begin
end;

procedure TFormProperties.EditSightNightDistanceChange(Sender: TObject); {@00682624}
begin
end;

procedure TFormProperties.CheckBoxCmdsPropertyEnabledClick(Sender: TObject); {@00682628}
begin
end;

procedure TFormProperties.CheckBoxCmdsPropertyStaticClick(Sender: TObject); {@00682658}
begin
end;

procedure TFormProperties.EditDefaultCmdChange(Sender: TObject); {@00682688}
begin
end;

procedure TFormProperties.ListBoxCmdClick(Sender: TObject); {@006826F8}
begin
end;

procedure TFormProperties.EditCmdNameChange(Sender: TObject); {@00682744}
begin
end;

procedure TFormProperties.EditCmdIDChange(Sender: TObject); {@006827D8}
begin
end;

procedure TFormProperties.ButtonCmdAddClick(Sender: TObject); {@00682928}
begin
end;

procedure TFormProperties.ButtonCmdRemoveClick(Sender: TObject); {@00682A64}
begin
end;

procedure TFormProperties.EditButtonNameChange(Sender: TObject); {@006828A4}
begin
end;

procedure TFormProperties.CheckBoxCmdEnableClick(Sender: TObject); {@00682AF4}
begin
end;

procedure TFormProperties.CheckBoxCmdVisibleClick(Sender: TObject); {@00682B40}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetFriendUnitClick(Sender: TObject); {@00682B8C}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetEnemyUnitClick(Sender: TObject); {@00682BD8}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainUnitClick(Sender: TObject); {@00682C24}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterUnitClick(Sender: TObject); {@00682C38}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyUnitClick(Sender: TObject); {@00682C4C}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainClick(Sender: TObject); {@00682C60}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterClick(Sender: TObject); {@00682CAC}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyClick(Sender: TObject); {@00682CF8}
begin
end;

procedure TFormProperties.CheckBoxCmdHasChildrenClick(Sender: TObject); {@00682D44}
begin
end;

procedure TFormProperties.EditCmdParentIndexChange(Sender: TObject); {@00682D90}
begin
end;

procedure TFormProperties.EditCmdPriorityChange(Sender: TObject); {@00682E74}
begin
end;

procedure TFormProperties.MemoCmdHintChange(Sender: TObject); {@00682F58}
begin
end;

procedure TFormProperties.MemoCmdDescriptionChange(Sender: TObject); {@00682FDC}
begin
end;

procedure TFormProperties.EditCmdHotKeyChange(Sender: TObject); {@00683060}
begin
end;

procedure TFormProperties.EditCmdStateNameChange(Sender: TObject); {@006830E4}
begin
end;

procedure TFormProperties.CheckBoxChildrenRandomMeshNameClick(Sender: TObject); {@00683168}
begin
end;

procedure TFormProperties.ButtonMeshChildrenAddClick(Sender: TObject); {@006831E8}
begin
end;

procedure TFormProperties.ButtonMeshChildrenRemoveClick(Sender: TObject); {@00683290}
begin
end;

procedure TFormProperties.ListBoxMeshChildrenClick(Sender: TObject); {@00683614}
begin
end;

procedure TFormProperties.EditChildrenBaseNameChange(Sender: TObject); {@00683CF4}
begin
end;

procedure TFormProperties.EditChildrenDefaultMeshNameChange(Sender: TObject); {@00683DC4}
begin
end;

procedure TFormProperties.EditChildrenStartStateNameChange(Sender: TObject); {@00683E94}
begin
end;

procedure TFormProperties.CheckBoxChildrenUseableClick(Sender: TObject); {@00683F64}
begin
end;

procedure TFormProperties.ComboBoxChildrenOptionChange(Sender: TObject); {@00683FF4}
begin
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsAddClick(Sender: TObject); {@006840D4}
begin
end;

procedure TFormProperties.EditDefaultMaterialNameChange(Sender: TObject); {@006841BC}
begin
end;

procedure TFormProperties.CheckBoxRandomMaterialNameClick(Sender: TObject); {@00684274}
begin
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsRemoveClick(Sender: TObject); {@006842F0}
begin
end;

procedure TFormProperties.EditStateMachineLoadFromFileChange(Sender: TObject); {@0068435C}
begin
end;

procedure TFormProperties.CheckBoxStateMachinePropertyActiveClick(Sender: TObject); {@006843C8}
begin
end;

procedure TFormProperties.ObjectItemPropertyOpenFileClick(Sender: TObject); {@006843F8}
begin
end;

procedure TFormProperties.ObjectItemPropertySaveAsClick(Sender: TObject); {@00684508}
begin
end;

procedure TFormProperties.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@00684518}
begin
end;

procedure TFormProperties.EditMainPropertyBaseNameChange(Sender: TObject); {@00684588}
begin
end;

procedure TFormProperties.EditMainPropertyPlayerNameChange(Sender: TObject); {@006845F4}
begin
end;

procedure TFormProperties.CheckBoxMainPropertyPlayableObjectClick(Sender: TObject); {@00684660}
begin
end;

procedure TFormProperties.EditStringPropertyCategorieNameChange(Sender: TObject); {@006846C0}
begin
end;

procedure TFormProperties.CheckBoxRandomPitchAngleClick(Sender: TObject); {@006847A4}
begin
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultPitchAngleChange(Sender: TObject); {@006847D4}
begin
end;

procedure TFormProperties.EditDefaultDirectionPropertyDeltaPitchAngleChange(Sender: TObject); {@00684844}
begin
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomRollAngleClick(Sender: TObject); {@006848B4}
begin
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultRollAngleChange(Sender: TObject); {@006848E4}
begin
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaRollAngleChange(Sender: TObject); {@00684954}
begin
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomTurnAngleClick(Sender: TObject); {@006849C4}
begin
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultTurnAngleChange(Sender: TObject); {@006849F4}
begin
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaTurnAngleChange(Sender: TObject); {@00684A64}
begin
end;

procedure TFormProperties.CheckBoxAutoPlateauTerrainClick(Sender: TObject); {@00684AD4}
begin
end;

procedure TFormProperties.EditChildrenRaceNameChange(Sender: TObject); {@00684B04}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetUnitClick(Sender: TObject); {@00684BD4}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetPlayableUnitClick(Sender: TObject); {@00684C20}
begin
end;

procedure TFormProperties.EditMoveStepChange(Sender: TObject); {@00684C6C}
begin
end;

procedure TFormProperties.EditTurnStepChange(Sender: TObject); {@00684CDC}
begin
end;

procedure TFormProperties.EditPropertyDesignInitStateNameChange(Sender: TObject); {@00684D4C}
begin
end;

procedure TFormProperties.EditAutoPlateauTerrainRadiusChange(Sender: TObject); {@00684DB8}
begin
end;

procedure TFormProperties.ButtonAutoChildrenPropertyAddMeshClick(Sender: TObject); {@00684E28}
begin
end;

procedure TFormProperties.ButtonAutoChildrenPropertyRemoveMeshClick(Sender: TObject); {@00684EC4}
begin
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsAddClick(Sender: TObject); {@006851F8}
begin
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsRemoveClick(Sender: TObject); {@00685294}
begin
end;

procedure TFormProperties.ButtonActorPropertyAddMeshClick(Sender: TObject); {@006852D4}
begin
end;

procedure TFormProperties.ButtonActorPropertyRemoveMeshClick(Sender: TObject); {@006853D0}
begin
end;

procedure TFormProperties.EditCollisionMaskRotateChange(Sender: TObject); {@006854CC}
begin
end;

procedure TFormProperties.CheckBoxDecalPropertyAutoDestroyDecalClick(Sender: TObject); {@00685560}
begin
end;

procedure TFormProperties.CheckBoxCmdsPropertyStateRunClick(Sender: TObject); {@00685590}
begin
end;

procedure TFormProperties.CheckBoxFrameAnimationSwitchChildrenClick(Sender: TObject); {@006855DC}
begin
end;

procedure TFormProperties.EditDefaultFrameAnimationCyclesChange(Sender: TObject); {@00685C64}
begin
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationChange(Sender: TObject); {@00685D3C}
begin
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationCyclesChange(Sender: TObject); {@00685D6C}
begin
end;

procedure TFormProperties.EditEpsilonDistanceChange(Sender: TObject); {@00685D9C}
begin
end;

procedure TFormProperties.EditEpsilonAngleChange(Sender: TObject); {@00685E0C}
begin
end;

procedure TFormProperties.EditVirtualUpXChange(Sender: TObject); {@00685E7C}
begin
end;

procedure TFormProperties.EditVirtualUpYChange(Sender: TObject); {@00685EEC}
begin
end;

procedure TFormProperties.EditVirtualUpZChange(Sender: TObject); {@00685F5C}
begin
end;

procedure TFormProperties.EditVirtualDirectionXChange(Sender: TObject); {@00685FCC}
begin
end;

procedure TFormProperties.EditVirtualDirectionYChange(Sender: TObject); {@0068603C}
begin
end;

procedure TFormProperties.EditVirtualDirectionZChange(Sender: TObject); {@006860AC}
begin
end;

procedure TFormProperties.EditSoundLibraryNameChange(Sender: TObject); {@0068611C}
begin
end;

procedure TFormProperties.CheckBoxSoundPropertyEnabledClick(Sender: TObject); {@00686188}
begin
end;

procedure TFormProperties.CheckBoxSoundPropertyStaticClick(Sender: TObject); {@006861B8}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetArrowLineClick(Sender: TObject); {@006861E8}
begin
end;

procedure TFormProperties.ComboBoxOffsetCollideOptionChange(Sender: TObject); {@00686280}
begin
end;

procedure TFormProperties.CheckBoxUseSeasonMaterialClick(Sender: TObject); {@006862B0}
begin
end;

procedure TFormProperties.ButtonUseableSummerMaterialsAddClick(Sender: TObject); {@0068632C}
begin
end;

procedure TFormProperties.ButtonUseableSummerMaterialsRemoveClick(Sender: TObject); {@00686410}
begin
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsAddClick(Sender: TObject); {@0068647C}
begin
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsRemoveClick(Sender: TObject); {@00686560}
begin
end;

procedure TFormProperties.ButtonUseableWinterMaterialsAddClick(Sender: TObject); {@006865CC}
begin
end;

procedure TFormProperties.ButtonUseableWinterMaterialsRemoveClick(Sender: TObject); {@006866B0}
begin
end;

procedure TFormProperties.ButtonUseableSpringMaterialsAddClick(Sender: TObject); {@0068671C}
begin
end;

procedure TFormProperties.ButtonUseableSpringMaterialsRemoveClick(Sender: TObject); {@00686800}
begin
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyEnabledClick(Sender: TObject); {@0068686C}
begin
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyStaticClick(Sender: TObject); {@0068689C}
begin
end;

procedure TFormProperties.CheckBoxDetectionClick(Sender: TObject); {@006868CC}
begin
end;

procedure TFormProperties.CheckBoxRayCastIntersectClick(Sender: TObject); {@006868FC}
begin
end;

procedure TFormProperties.EditPriorityChange(Sender: TObject); {@0068692C}
begin
end;

procedure TFormProperties.ComboBoxBoundingModeChange(Sender: TObject); {@00686998}
begin
end;

procedure TFormProperties.ComboBoxBoundingDataChange(Sender: TObject); {@006869C8}
begin
end;

procedure TFormProperties.ComboBoxBoundingSpaceChange(Sender: TObject); {@006869F8}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMinXChange(Sender: TObject); {@00686A28}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMinYChange(Sender: TObject); {@00686A98}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMinZChange(Sender: TObject); {@00686B08}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMaxXChange(Sender: TObject); {@00686B78}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMaxYChange(Sender: TObject); {@00686BE8}
begin
end;

procedure TFormProperties.EditCustomBoundingAABBMaxZChange(Sender: TObject); {@00686C58}
begin
end;

procedure TFormProperties.EditCustomBoundingSphereChange(Sender: TObject); {@00686D44}
begin
end;

procedure TFormProperties.EditCollidedStateNameChange(Sender: TObject); {@00686DB4}
begin
end;

procedure TFormProperties.EditUncollidedStateNameChange(Sender: TObject); {@00686E18}
begin
end;

procedure TFormProperties.CheckBoxUseCustAABBinSPClick(Sender: TObject); {@00686E7C}
begin
end;

procedure TFormProperties.CheckBoxCmdNeedTargetStretchLineClick(Sender: TObject); {@00686234}
begin
end;

procedure TFormProperties.EditChildrenDefaultMaterialNameChange(Sender: TObject); {@00686EDC}
begin
end;

procedure TFormProperties.CheckBoxChildrenRandomMaterialNameClick(Sender: TObject); {@00686FAC}
begin
end;

procedure TFormProperties.ButtonMeshChildrenMaterialAddClick(Sender: TObject); {@0068702C}
begin
end;

procedure TFormProperties.ButtonMeshChildrenMaterialRemoveClick(Sender: TObject); {@00687124}
begin
end;

procedure TFormProperties.EditSoundSourceNameChange(Sender: TObject); {@006871A4}
begin
end;

procedure TFormProperties.EditSoundRadiusChange(Sender: TObject); {@00687210}
begin
end;

procedure TFormProperties.EditSoundVolumeChange(Sender: TObject); {@00687280}
begin
end;

procedure TFormProperties.CheckBoxPFXPropertyEnabledClick(Sender: TObject); {@006872F0}
begin
end;

procedure TFormProperties.CheckBoxPFXPropertyStaticClick(Sender: TObject); {@00687320}
begin
end;

procedure TFormProperties.EditLibSourceIDChange(Sender: TObject); {@00687350}
begin
end;

procedure TFormProperties.EditLibSourceNameChange(Sender: TObject); {@006873BC}
begin
end;

procedure TFormProperties.EditLibManagerNameChange(Sender: TObject); {@00687428}
begin
end;

procedure TFormProperties.EditStateMachineAfterLoadNameChange(Sender: TObject); {@006809E0}
begin
end;

procedure TFormProperties.EditStateMachineInLoadNameChange(Sender: TObject); {@00680A4C}
begin
end;

procedure TFormProperties.EditStateMachineBeforeSaveNameChange(Sender: TObject); {@00680AB8}
begin
end;

procedure TFormProperties.CheckBoxCollisionMeshUseCameraCollClick(Sender: TObject); {@00686EAC}
begin
end;

procedure TFormProperties.EditUncollideDeltaRadiusChange(Sender: TObject); {@00686CC8}
begin
end;

procedure TFormProperties.ButtonEditFrameAnimationCyclesListClick(Sender: TObject); {@00687494}
begin
end;

procedure TFormProperties.EditStateMachineTagChangedStateNameChange(Sender: TObject); {@00680B24}
begin
end;

procedure TFormProperties.EditFrameAnimationCyclesLibNameChange(Sender: TObject); {@00685CD0}
begin
end;

procedure TFormProperties.EditStringPropertyStringTagChange(Sender: TObject); {@0068472C}
begin
end;

procedure TFormProperties.CheckBoxActorPropertyUseParentTLFToPositionClick(Sender: TObject); {@00680218}
begin
end;

procedure TFormProperties.CheckBoxAutoNormalizeTerrainClick(Sender: TObject); {@00687538}
begin
end;

procedure TFormProperties.CheckBoxAutoDirectToCenterClick(Sender: TObject); {@00687568}
begin
end;

procedure TFormProperties.CheckBoxAutoExtClick(Sender: TObject); {@00687598}
begin
end;

procedure TFormProperties.CheckBoxCIEnabledClick(Sender: TObject); {@006875C8}
begin
end;

procedure TFormProperties.CheckBoxCIMovableClick(Sender: TObject); {@006875F8}
begin
end;

procedure TFormProperties.EditCIMassChange(Sender: TObject); {@00687628}
begin
end;

procedure TFormProperties.EditCIIntersectRadiusChange(Sender: TObject); {@006876A0}
begin
end;

procedure TFormProperties.EditCIMaxDistKoefChange(Sender: TObject); {@0068771C}
begin
end;

procedure TFormProperties.EditCIDeltaStepChange(Sender: TObject); {@00687794}
begin
end;

procedure TFormProperties.EditCIRotationSpeedChange(Sender: TObject); {@00687810}
begin
end;

procedure TFormProperties.EditCIStuckAngleChange(Sender: TObject); {@00687888}
begin
end;

procedure TFormProperties.EditCIEpsilonAngleChange(Sender: TObject); {@00687900}
begin
end;

procedure TFormProperties.EditCIEpsilonShiftChange(Sender: TObject); {@00687978}
begin
end;

procedure TFormProperties.EditCIEpsilonMoveChange(Sender: TObject); {@006879F4}
begin
end;

procedure TFormProperties.EditCIDistExtPointEpsilonChange(Sender: TObject); {@00687A70}
begin
end;

procedure TFormProperties.EditCIMaxCollideCounterChange(Sender: TObject); {@00687AEC}
begin
end;

procedure TFormProperties.CheckBoxMainPropertyTargetObjectClick(Sender: TObject); {@00684690}
begin
end;

procedure TFormProperties.EditCIAvoidPointMaxAngleChange(Sender: TObject); {@00687B5C}
begin
end;

procedure TFormProperties.CheckBoxCollisionMeshUseNoSPCullClick(Sender: TObject); {@00687BD4}
begin
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyCustomClick(Sender: TObject); {@00687C04}
begin
end;

procedure TFormProperties.CheckBoxPFXPropertyBehavioursStoredClick(Sender: TObject); {@00687C34}
begin
end;

procedure TFormProperties.CheckBoxPFXPropertyEffectsStoredClick(Sender: TObject); {@00687C64}
begin
end;

procedure TFormProperties.CheckBoxUseCustTransformedClick(Sender: TObject); {@00687C94}
begin
end;

procedure TFormProperties.CheckBoxCollisionMaskReflectClick(Sender: TObject); {@00687CC4}
begin
end;

procedure TFormProperties.SetClassProperties(Value: TXProperties); {@0067A068}
begin
end;

procedure TFormProperties.CmdEnabled; {@00678DF0}
begin
end;

procedure TFormProperties.CmdDisabled; {@006799B8}
begin
end;

procedure TFormProperties.DisabledBaseFields; {@0068560C}
begin
end;

procedure TFormProperties.EnabledBaseFields; {@00685938}
begin
end;

procedure TFormProperties.Save; {@00678CE8}
begin
end;

procedure TFormProperties.SaveAs; {@00678CFC}
begin
end;

function FormProperties: TFormProperties; {@00678CA8}
begin
end;

procedure ReleaseFormProperties; {@00678CCC}
begin
end;

end.
