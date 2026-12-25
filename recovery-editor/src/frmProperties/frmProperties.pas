unit frmProperties;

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

uses
  OSWVectorFileObjects, XTypes, XCollisionMask, frmCollisionMask, frmAIXEditor, frmAnimationCycles;

{$R *.dfm}

var
  _FormProperties: TFormProperties = nil;

function FormProperties: TFormProperties;
begin
  if _FormProperties = nil then
    _FormProperties := TFormProperties.Create(nil);
  Result := _FormProperties;
end;

procedure ReleaseFormProperties;
begin
  if _FormProperties <> nil then
  begin
    _FormProperties.Free;
    _FormProperties := nil;
  end;
end;

procedure TFormProperties.Save;
begin
  FProperties.SaveToFile(FFileName);
end;

procedure TFormProperties.SaveAs;
var
  Path: string;
begin
  if SaveDialogProperty.Execute then
  begin
    FFileName := SaveDialogProperty.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then
      Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FProperties.SaveToFile(FFileName);
  end;
end;

procedure TFormProperties.CmdEnabled;
var
  I, J, K: Integer;
begin
  LabelCmdName.Enabled := True;
  EditCmdName.Enabled := True;
  LabelCmdID.Enabled := True;
  EditCmdID.Enabled := True;
  LabelButtonName.Enabled := True;
  EditButtonName.Enabled := True;
  LabelCmdParentIndex.Enabled := True;
  EditCmdParentIndex.Enabled := True;
  LabelCmdPriority.Enabled := True;
  EditCmdPriority.Enabled := True;
  LabelCmdHint.Enabled := True;
  MemoCmdHint.Enabled := True;
  LabelCmdDescription.Enabled := True;
  MemoCmdDescription.Enabled := True;
  LabelCmdHotKey.Enabled := True;
  EditCmdHotKey.Enabled := True;
  LabelCmdStateName.Enabled := True;
  EditCmdStateName.Enabled := True;
  CheckBoxCmdEnable.Enabled := True;
  CheckBoxCmdVisible.Enabled := True;
  CheckBoxCmdNeedTargetUnit.Enabled := True;
  CheckBoxCmdNeedTargetPlayableUnit.Enabled := True;
  CheckBoxCmdNeedTargetFriendUnit.Enabled := True;
  CheckBoxCmdNeedTargetEnemyUnit.Enabled := True;
  CheckBoxCmdNeedTargetArrowLine.Enabled := True;
  CheckBoxCmdNeedTargetStretchLine.Enabled := True;
  CheckBoxCmdNeedTargetTerrain.Enabled := True;
  CheckBoxCmdNeedTargetWater.Enabled := True;
  CheckBoxCmdNeedTargetSky.Enabled := True;
  CheckBoxCmdHasChildren.Enabled := True;
  CheckBoxCmdsPropertyStateRun.Enabled := True;
  LabelCmdNeedTargetClassificationUnits.Enabled := True;
  ListBoxCmdNeedTargetClassificationUnits.Enabled := True;
  ButtonCmdNeedTargetClassificationUnitsAdd.Enabled := True;
  ButtonCmdNeedTargetClassificationUnitsRemove.Enabled := True;
  LabelCmdNeedTargetBaseNameUnits.Enabled := True;
  ListBoxCmdNeedTargetBaseNameUnits.Enabled := True;
  ButtonCmdNeedTargetBaseNameUnitsAdd.Enabled := True;
  ButtonCmdNeedTargetBaseNameUnitsRemove.Enabled := True;
  LabelCmdNeedChildrenBaseNameUnits.Enabled := True;
  ListBoxCmdNeedChildrenBaseNameUnits.Enabled := True;
  ButtonCmdNeedChildrenBaseNameUnitsAdd.Enabled := True;
  ButtonCmdNeedChildrenBaseNameUnitsRemove.Enabled := True;
  EditCmdName.OnChange := nil;
  EditCmdName.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Name;
  EditCmdName.OnChange := EditCmdNameChange;
  EditCmdID.OnChange := nil;
  EditCmdID.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ID);
  EditCmdID.OnChange := EditCmdIDChange;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ButtonName;
  EditButtonName.OnChange := EditButtonNameChange;
  EditCmdParentIndex.OnChange := nil;
  EditCmdParentIndex.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ParentIndex);
  EditCmdParentIndex.OnChange := EditCmdParentIndexChange;
  EditCmdPriority.OnChange := nil;
  EditCmdPriority.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Priority);
  EditCmdPriority.OnChange := EditCmdPriorityChange;
  MemoCmdHint.OnChange := nil;
  MemoCmdHint.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Hint;
  MemoCmdHint.OnChange := MemoCmdHintChange;
  MemoCmdDescription.OnChange := nil;
  MemoCmdDescription.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Description;
  MemoCmdDescription.OnChange := MemoCmdDescriptionChange;
  EditCmdHotKey.OnChange := nil;
  EditCmdHotKey.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].HotKey;
  EditCmdHotKey.OnChange := EditCmdHotKeyChange;
  EditCmdStateName.OnChange := nil;
  EditCmdStateName.Text := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].StateName;
  EditCmdStateName.OnChange := EditCmdStateNameChange;
  CheckBoxCmdEnable.OnClick := nil;
  CheckBoxCmdEnable.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Enable;
  CheckBoxCmdEnable.OnClick := CheckBoxCmdEnableClick;
  CheckBoxCmdVisible.OnClick := nil;
  CheckBoxCmdVisible.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Visible;
  CheckBoxCmdVisible.OnClick := CheckBoxCmdVisibleClick;
  CheckBoxCmdNeedTargetUnit.OnClick := nil;
  CheckBoxCmdNeedTargetUnit.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetUnit;
  CheckBoxCmdNeedTargetUnit.OnClick := CheckBoxCmdNeedTargetUnitClick;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := nil;
  CheckBoxCmdNeedTargetFriendUnit.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetFriendUnit;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := CheckBoxCmdNeedTargetFriendUnitClick;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := nil;
  CheckBoxCmdNeedTargetPlayableUnit.Checked :=
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetPlayableUnit;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := CheckBoxCmdNeedTargetPlayableUnitClick;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := nil;
  CheckBoxCmdNeedTargetEnemyUnit.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetEnemyUnit;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := CheckBoxCmdNeedTargetEnemyUnitClick;
  CheckBoxCmdNeedTargetArrowLine.OnClick := nil;
  CheckBoxCmdNeedTargetArrowLine.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetArrowLine;
  CheckBoxCmdNeedTargetArrowLine.OnClick := CheckBoxCmdNeedTargetArrowLineClick;
  CheckBoxCmdNeedTargetStretchLine.OnClick := nil;
  CheckBoxCmdNeedTargetStretchLine.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetStretchLine;
  CheckBoxCmdNeedTargetStretchLine.OnClick := CheckBoxCmdNeedTargetStretchLineClick;
  CheckBoxCmdNeedTargetTerrain.OnClick := nil;
  CheckBoxCmdNeedTargetTerrain.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetTerrain;
  CheckBoxCmdNeedTargetTerrain.OnClick := CheckBoxCmdNeedTargetTerrainClick;
  CheckBoxCmdNeedTargetWater.OnClick := nil;
  CheckBoxCmdNeedTargetWater.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetWater;
  CheckBoxCmdNeedTargetWater.OnClick := CheckBoxCmdNeedTargetWaterClick;
  CheckBoxCmdNeedTargetSky.OnClick := nil;
  CheckBoxCmdNeedTargetSky.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetSky;
  CheckBoxCmdNeedTargetSky.OnClick := CheckBoxCmdNeedTargetSkyClick;
  CheckBoxCmdHasChildren.OnClick := nil;
  CheckBoxCmdHasChildren.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].HasChildren;
  CheckBoxCmdHasChildren.OnClick := CheckBoxCmdHasChildrenClick;
  CheckBoxCmdsPropertyStateRun.OnClick := nil;
  CheckBoxCmdsPropertyStateRun.Checked := FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].StateRun;
  CheckBoxCmdsPropertyStateRun.OnClick := CheckBoxCmdsPropertyStateRunClick;
  ListBoxCmdNeedTargetClassificationUnits.Clear;
  for I := 0 to FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetClassificationUnits.Count - 1 do
    ListBoxCmdNeedTargetClassificationUnits.Items[I] :=
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetClassificationUnits[I];
  ListBoxCmdNeedTargetBaseNameUnits.Clear;
  for J := 0 to FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetBaseNameUnits.Count - 1 do
    ListBoxCmdNeedTargetBaseNameUnits.Items[J] :=
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetBaseNameUnits[J];
  ListBoxCmdNeedChildrenBaseNameUnits.Clear;
  for K := 0 to FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedChildrenBaseNameUnits.Count - 1 do
    ListBoxCmdNeedChildrenBaseNameUnits.Items[K] :=
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedChildrenBaseNameUnits[K];
end;

procedure TFormProperties.CmdDisabled;
var
  I: Integer;
begin
  LabelCmdName.Enabled := False;
  EditCmdName.OnChange := nil;
  EditCmdName.Text := '';
  EditCmdName.OnChange := EditCmdNameChange;
  EditCmdName.Enabled := False;
  LabelCmdID.Enabled := False;
  EditCmdID.OnChange := nil;
  EditCmdID.Text := '';
  EditCmdID.OnChange := EditCmdIDChange;
  EditCmdID.Enabled := False;
  LabelButtonName.Enabled := False;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := '';
  EditButtonName.OnChange := EditButtonNameChange;
  EditButtonName.Enabled := False;
  LabelCmdParentIndex.Enabled := False;
  EditCmdParentIndex.OnChange := nil;
  EditCmdParentIndex.Text := '';
  EditCmdParentIndex.OnChange := EditCmdParentIndexChange;
  EditCmdParentIndex.Enabled := False;
  LabelCmdPriority.Enabled := False;
  EditCmdPriority.OnChange := nil;
  EditCmdPriority.Text := '';
  EditCmdPriority.OnChange := EditCmdPriorityChange;
  EditCmdPriority.Enabled := False;
  LabelCmdHint.Enabled := False;
  MemoCmdHint.OnChange := nil;
  MemoCmdHint.Text := '';
  MemoCmdHint.OnChange := MemoCmdHintChange;
  MemoCmdHint.Enabled := False;
  LabelCmdDescription.Enabled := False;
  MemoCmdDescription.OnChange := nil;
  MemoCmdDescription.Text := '';
  MemoCmdDescription.OnChange := MemoCmdDescriptionChange;
  MemoCmdDescription.Enabled := False;
  LabelCmdHotKey.Enabled := False;
  EditCmdHotKey.OnChange := nil;
  EditCmdHotKey.Text := '';
  EditCmdHotKey.OnChange := EditCmdHotKeyChange;
  EditCmdHotKey.Enabled := False;
  LabelCmdStateName.Enabled := False;
  EditCmdStateName.OnChange := nil;
  EditCmdStateName.Text := '';
  EditCmdStateName.OnChange := EditCmdStateNameChange;
  EditCmdStateName.Enabled := False;
  CheckBoxCmdEnable.OnClick := nil;
  CheckBoxCmdEnable.Checked := False;
  CheckBoxCmdEnable.OnClick := CheckBoxCmdEnableClick;
  CheckBoxCmdEnable.Enabled := False;
  CheckBoxCmdVisible.OnClick := nil;
  CheckBoxCmdVisible.Checked := False;
  CheckBoxCmdVisible.OnClick := CheckBoxCmdVisibleClick;
  CheckBoxCmdVisible.Enabled := False;
  CheckBoxCmdNeedTargetUnit.OnClick := nil;
  CheckBoxCmdNeedTargetUnit.Checked := False;
  CheckBoxCmdNeedTargetUnit.OnClick := CheckBoxCmdNeedTargetUnitClick;
  CheckBoxCmdNeedTargetUnit.Enabled := False;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := nil;
  CheckBoxCmdNeedTargetPlayableUnit.Checked := False;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := CheckBoxCmdNeedTargetPlayableUnitClick;
  CheckBoxCmdNeedTargetPlayableUnit.Enabled := False;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := nil;
  CheckBoxCmdNeedTargetFriendUnit.Checked := False;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := CheckBoxCmdNeedTargetFriendUnitClick;
  CheckBoxCmdNeedTargetFriendUnit.Enabled := False;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := nil;
  CheckBoxCmdNeedTargetEnemyUnit.Checked := False;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := CheckBoxCmdNeedTargetEnemyUnitClick;
  CheckBoxCmdNeedTargetEnemyUnit.Enabled := False;
  CheckBoxCmdNeedTargetArrowLine.OnClick := nil;
  CheckBoxCmdNeedTargetArrowLine.Checked := False;
  CheckBoxCmdNeedTargetArrowLine.OnClick := CheckBoxCmdNeedTargetArrowLineClick;
  CheckBoxCmdNeedTargetArrowLine.Enabled := False;
  CheckBoxCmdNeedTargetStretchLine.OnClick := nil;
  CheckBoxCmdNeedTargetStretchLine.Checked := False;
  CheckBoxCmdNeedTargetStretchLine.OnClick := CheckBoxCmdNeedTargetStretchLineClick;
  CheckBoxCmdNeedTargetStretchLine.Enabled := False;
  CheckBoxCmdNeedTargetTerrain.OnClick := nil;
  CheckBoxCmdNeedTargetTerrain.Checked := False;
  CheckBoxCmdNeedTargetTerrain.OnClick := CheckBoxCmdNeedTargetTerrainClick;
  CheckBoxCmdNeedTargetTerrain.Enabled := False;
  CheckBoxCmdNeedTargetWater.OnClick := nil;
  CheckBoxCmdNeedTargetWater.Checked := False;
  CheckBoxCmdNeedTargetWater.OnClick := CheckBoxCmdNeedTargetWaterClick;
  CheckBoxCmdNeedTargetWater.Enabled := False;
  CheckBoxCmdNeedTargetSky.OnClick := nil;
  CheckBoxCmdNeedTargetSky.Checked := False;
  CheckBoxCmdNeedTargetSky.OnClick := CheckBoxCmdNeedTargetSkyClick;
  CheckBoxCmdNeedTargetSky.Enabled := False;
  CheckBoxCmdHasChildren.OnClick := nil;
  CheckBoxCmdHasChildren.Checked := False;
  CheckBoxCmdHasChildren.OnClick := CheckBoxCmdHasChildrenClick;
  CheckBoxCmdHasChildren.Enabled := False;
  CheckBoxCmdsPropertyStateRun.OnClick := nil;
  CheckBoxCmdsPropertyStateRun.Checked := False;
  CheckBoxCmdsPropertyStateRun.OnClick := CheckBoxCmdsPropertyStateRunClick;
  CheckBoxCmdsPropertyStateRun.Enabled := False;
  LabelCmdNeedTargetClassificationUnits.Enabled := False;
  ListBoxCmdNeedTargetClassificationUnits.Clear;
  ListBoxCmdNeedTargetClassificationUnits.Enabled := False;
  ButtonCmdNeedTargetClassificationUnitsAdd.Enabled := False;
  ButtonCmdNeedTargetClassificationUnitsRemove.Enabled := False;
  LabelCmdNeedTargetBaseNameUnits.Enabled := False;
  ListBoxCmdNeedTargetBaseNameUnits.Clear;
  ListBoxCmdNeedTargetBaseNameUnits.Enabled := False;
  ButtonCmdNeedTargetBaseNameUnitsAdd.Enabled := False;
  ButtonCmdNeedTargetBaseNameUnitsRemove.Enabled := False;
  LabelCmdNeedChildrenBaseNameUnits.Enabled := False;
  ListBoxCmdNeedChildrenBaseNameUnits.Clear;
  ListBoxCmdNeedChildrenBaseNameUnits.Enabled := False;
  ButtonCmdNeedChildrenBaseNameUnitsAdd.Enabled := False;
  ButtonCmdNeedChildrenBaseNameUnitsRemove.Enabled := False;
end;

procedure TFormProperties.SetClassProperties(Value: TXProperties);
var
  I: Integer;
begin
  FFileName := '';
  FProperties := Value;
  if FProperties <> nil then
  begin
    FChanged := False;
    CheckBoxMainPropertyEnabled.OnClick := nil;
    CheckBoxMainPropertyEnabled.Checked := FProperties.MainProperty.Enabled;
    CheckBoxMainPropertyEnabled.OnClick := CheckBoxMainPropertyEnabledClick;
    CheckBoxMainPropertyStatic.OnClick := nil;
    CheckBoxMainPropertyStatic.Checked := FProperties.MainProperty.Static;
    CheckBoxMainPropertyStatic.OnClick := CheckBoxMainPropertyStaticClick;
    EditMainPropertyCustomName.OnChange := nil;
    EditMainPropertyCustomName.Text := FProperties.MainProperty.CustomName;
    EditMainPropertyCustomName.OnChange := EditMainPropertyCustomNameChange;
    EditMainPropertyRaceName.OnChange := nil;
    EditMainPropertyRaceName.Text := FProperties.MainProperty.RaceName;
    EditMainPropertyRaceName.OnChange := EditMainPropertyRaceNameChange;
    EditMainPropertyBaseName.OnChange := nil;
    EditMainPropertyBaseName.Text := FProperties.MainProperty.BaseName;
    EditMainPropertyBaseName.OnChange := EditMainPropertyBaseNameChange;
    EditMainPropertyPlayerName.OnChange := nil;
    EditMainPropertyPlayerName.Text := FProperties.MainProperty.PlayerName;
    EditMainPropertyPlayerName.OnChange := EditMainPropertyPlayerNameChange;
    EditMainPropertyPlayerID.OnChange := nil;
    EditMainPropertyPlayerID.Text := IntToStr(FProperties.MainProperty.PlayerID);
    EditMainPropertyPlayerID.OnChange := EditMainPropertyPlayerIDChange;
    EditMainPropertyPriority.OnChange := nil;
    EditMainPropertyPriority.Text := IntToStr(FProperties.MainProperty.Priority);
    EditMainPropertyPriority.OnChange := EditMainPropertyPriorityChange;
    CheckBoxMainPropertyPlayableObject.OnClick := nil;
    CheckBoxMainPropertyPlayableObject.Checked := FProperties.MainProperty.PlayableObject;
    CheckBoxMainPropertyPlayableObject.OnClick := CheckBoxMainPropertyPlayableObjectClick;
    CheckBoxMainPropertyTargetObject.OnClick := nil;
    CheckBoxMainPropertyTargetObject.Checked := FProperties.MainProperty.TargetObject;
    CheckBoxMainPropertyTargetObject.OnClick := CheckBoxMainPropertyTargetObjectClick;
    CheckBoxDebugPropertyEnabled.OnClick := nil;
    CheckBoxDebugPropertyEnabled.Checked := FProperties.DebugProperty.Enabled;
    CheckBoxDebugPropertyEnabled.OnClick := CheckBoxDebugPropertyEnabledClick;
    CheckBoxDebugPropertyStatic.OnClick := nil;
    CheckBoxDebugPropertyStatic.Checked := FProperties.DebugProperty.Static;
    CheckBoxDebugPropertyStatic.OnClick := CheckBoxDebugPropertyStaticClick;
    CheckBoxDebugPropertyDebugShowAxes.OnClick := nil;
    CheckBoxDebugPropertyDebugShowAxes.Checked := FProperties.DebugProperty.DebugShowAxes;
    CheckBoxDebugPropertyDebugShowAxes.OnClick := CheckBoxDebugPropertyDebugShowAxesClick;
    CheckBoxDebugPropertyDebugShowBoundingBox.OnClick := nil;
    CheckBoxDebugPropertyDebugShowBoundingBox.Checked := FProperties.DebugProperty.DebugShowBoundingBox;
    CheckBoxDebugPropertyDebugShowBoundingBox.OnClick := CheckBoxDebugPropertyDebugShowBoundingBoxClick;
    CheckBoxDesignPropertyEnabled.OnClick := nil;
    CheckBoxDesignPropertyEnabled.Checked := FProperties.DesignProperty.Enabled;
    CheckBoxDesignPropertyEnabled.OnClick := CheckBoxDesignPropertyEnabledClick;
    CheckBoxDesignPropertyStatic.OnClick := nil;
    CheckBoxDesignPropertyStatic.Checked := FProperties.DesignProperty.Static;
    CheckBoxDesignPropertyStatic.OnClick := CheckBoxDesignPropertyStaticClick;
    CheckBoxDesignPropertyVisibleAtDesignTime.OnClick := nil;
    CheckBoxDesignPropertyVisibleAtDesignTime.Checked := FProperties.DesignProperty.VisibleAtDesignTime;
    CheckBoxDesignPropertyVisibleAtDesignTime.OnClick := CheckBoxDesignPropertyVisibleAtDesignTimeClick;
    EditDesignPropertyDesignPriority.OnChange := nil;
    EditDesignPropertyDesignPriority.Text := IntToStr(FProperties.DesignProperty.DesignPriority);
    EditDesignPropertyDesignPriority.OnChange := EditDesignPropertyDesignPriorityChange;
    CheckBoxStringPropertyEnabled.OnClick := nil;
    CheckBoxStringPropertyEnabled.Checked := FProperties.StringProperty.Enabled;
    CheckBoxStringPropertyEnabled.OnClick := CheckBoxStringPropertyEnabledClick;
    CheckBoxStringPropertyStatic.OnClick := nil;
    CheckBoxStringPropertyStatic.Checked := FProperties.StringProperty.Static;
    CheckBoxStringPropertyStatic.OnClick := CheckBoxStringPropertyStaticClick;
    EditStringPropertyCategorieName.OnChange := nil;
    EditStringPropertyCategorieName.Text := FProperties.StringProperty.CategorieName;
    EditStringPropertyCategorieName.OnChange := EditStringPropertyCategorieNameChange;
    EditStringPropertyStringTag.OnChange := nil;
    EditStringPropertyStringTag.Text := IntToStr(FProperties.StringProperty.StringTag);
    EditStringPropertyStringTag.OnChange := EditStringPropertyStringTagChange;
    MemoStringPropertyDescription.OnChange := nil;
    MemoStringPropertyDescription.Text := FProperties.StringProperty.Description;
    MemoStringPropertyDescription.OnChange := MemoStringPropertyDescriptionChange;
    ListBoxStringPropertyClassification.Items.Assign(FProperties.StringProperty.Classification);
    CheckBoxCollisionMaskPropertyEnabled.OnClick := nil;
    CheckBoxCollisionMaskPropertyEnabled.Checked := FProperties.CollisionMaskProperty.Enabled;
    CheckBoxCollisionMaskPropertyEnabled.OnClick := CheckBoxCollisionMaskPropertyEnabledClick;
    CheckBoxCollisionMaskPropertyStatic.OnClick := nil;
    CheckBoxCollisionMaskPropertyStatic.Checked := FProperties.CollisionMaskProperty.Static;
    CheckBoxCollisionMaskPropertyStatic.OnClick := CheckBoxCollisionMaskPropertyStaticClick;
    EditCollisionMaskPriority.OnChange := nil;
    EditCollisionMaskPriority.Text := IntToStr(FProperties.CollisionMaskProperty.Priority);
    EditCollisionMaskPriority.OnChange := EditCollisionMaskPriorityChange;
    EditCollisionMaskRotate.OnChange := nil;
    EditCollisionMaskRotate.Text := IntToStr(FProperties.CollisionMaskProperty.Rotate);
    EditCollisionMaskRotate.OnChange := EditCollisionMaskRotateChange;
    EditCollisionMaskScaleFactor.OnChange := nil;
    EditCollisionMaskScaleFactor.Text := FloatToStr(FProperties.CollisionMaskProperty.ScaleFactor);
    EditCollisionMaskScaleFactor.OnChange := EditCollisionMaskScaleFactorChange;
    CheckBoxCollisionMaskReflect.OnClick := nil;
    CheckBoxCollisionMaskReflect.Checked := FProperties.CollisionMaskProperty.Reflect;
    CheckBoxCollisionMaskReflect.OnClick := CheckBoxCollisionMaskReflectClick;
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale.OnClick := nil;
    if tmoScale in FProperties.CollisionMaskProperty.TransformMaskOptions then
      CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked := True
    else
      CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked := False;
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale.OnClick := CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick;
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate.OnClick := nil;
    if tmoRotate in FProperties.CollisionMaskProperty.TransformMaskOptions then
      CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked := True
    else
      CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked := False;
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate.OnClick :=
      CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick;
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.OnClick := nil;
    if tmoScale in FProperties.CollisionMaskProperty.TransformChildrenMaskOptions then
      CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked := True
    else
      CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked := False;
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.OnClick :=
      CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick;
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.OnClick := nil;
    if tmoRotate in FProperties.CollisionMaskProperty.TransformChildrenMaskOptions then
      CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked := True
    else
      CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked := False;
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.OnClick :=
      CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick;
    CheckBoxCollisionMaskLayerOptionsCloTerrain.OnClick := nil;
    if cloTerrain in FProperties.CollisionMaskProperty.LayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloTerrain.OnClick := CheckBoxCollisionMaskLayerOptionsCloTerrainClick;
    CheckBoxCollisionMaskLayerOptionsCloWater.OnClick := nil;
    if cloWater in FProperties.CollisionMaskProperty.LayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloWater.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloWater.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloWater.OnClick := CheckBoxCollisionMaskLayerOptionsCloWaterClick;
    CheckBoxCollisionMaskLayerOptionsCloSky.OnClick := nil;
    if cloSky in FProperties.CollisionMaskProperty.LayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloSky.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloSky.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloSky.OnClick := CheckBoxCollisionMaskLayerOptionsCloSkyClick;
    CheckBoxCollisionMaskOptionsCoTest.OnClick := nil;
    if coTest in FProperties.CollisionMaskProperty.Options then
      CheckBoxCollisionMaskOptionsCoTest.Checked := True
    else
      CheckBoxCollisionMaskOptionsCoTest.Checked := False;
    CheckBoxCollisionMaskOptionsCoTest.OnClick := CheckBoxCollisionMaskOptionsCoTestClick;
    CheckBoxCollisionMaskOptionsCoWrite.OnClick := nil;
    if coWrite in FProperties.CollisionMaskProperty.Options then
      CheckBoxCollisionMaskOptionsCoWrite.Checked := True
    else
      CheckBoxCollisionMaskOptionsCoWrite.Checked := False;
    CheckBoxCollisionMaskOptionsCoWrite.OnClick := CheckBoxCollisionMaskOptionsCoWriteClick;
    CheckBoxCollisionMaskChildrenOptionsCoTest.OnClick := nil;
    if coTest in FProperties.CollisionMaskProperty.ChildrenOptions then
      CheckBoxCollisionMaskChildrenOptionsCoTest.Checked := True
    else
      CheckBoxCollisionMaskChildrenOptionsCoTest.Checked := False;
    CheckBoxCollisionMaskChildrenOptionsCoTest.OnClick := CheckBoxCollisionMaskChildrenOptionsCoTestClick;
    CheckBoxCollisionMaskChildrenOptionsCoWrite.OnClick := nil;
    if coWrite in FProperties.CollisionMaskProperty.ChildrenOptions then
      CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked := True
    else
      CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked := False;
    CheckBoxCollisionMaskChildrenOptionsCoWrite.OnClick := CheckBoxCollisionMaskChildrenOptionsCoWriteClick;
    ComboBoxCollisionMaskTestTypeOption.OnChange := nil;
    case FProperties.CollisionMaskProperty.TestTypeOption of
      cttoNone:
        ComboBoxCollisionMaskTestTypeOption.ItemIndex := 0;
      cttoPriority:
        ComboBoxCollisionMaskTestTypeOption.ItemIndex := 1;
      cttoClassificationUnit:
        ComboBoxCollisionMaskTestTypeOption.ItemIndex := 2;
      cttoBaseNameUnit:
        ComboBoxCollisionMaskTestTypeOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestTypeOption.OnChange := ComboBoxCollisionMaskTestTypeOptionChange;
    ComboBoxCollisionMaskTestPriorityOption.OnChange := nil;
    case FProperties.CollisionMaskProperty.TestPriorityOption of
      ctpoNever:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 0;
      ctpoAlways:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 1;
      ctpoLess:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 2;
      ctpoLequal:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 3;
      ctpoEqual:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 4;
      ctpoGequal:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 5;
      ctpoGreater:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 6;
      ctpoNotEqual:
        ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 7;
    end;
    ComboBoxCollisionMaskTestPriorityOption.OnChange := ComboBoxCollisionMaskTestPriorityOptionChange;
    ComboBoxCollisionMaskTestClassificationUnitOption.OnChange := nil;
    case FProperties.CollisionMaskProperty.TestClassificationUnitOption of
      ctuoAlways:
        ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 0;
      ctuoNever:
        ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 1;
      ctuoAlwaysWithList:
        ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 2;
      ctuoNeverWithList:
        ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestClassificationUnitOption.OnChange :=
      ComboBoxCollisionMaskTestClassificationUnitOptionChange;
    ListBoxCollisionMaskTestClassificationUnitList.Items.Assign(
      FProperties.CollisionMaskProperty.TestClassificationUnitList);
    ComboBoxCollisionMaskTestBaseNameUnitOption.OnChange := nil;
    case FProperties.CollisionMaskProperty.TestBaseNameUnitOption of
      ctuoAlways:
        ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 0;
      ctuoNever:
        ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 1;
      ctuoAlwaysWithList:
        ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 2;
      ctuoNeverWithList:
        ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestBaseNameUnitOption.OnChange := ComboBoxCollisionMaskTestBaseNameUnitOptionChange;
    ListBoxCollisionMaskTestBaseNameUnitList.Items.Assign(FProperties.CollisionMaskProperty.TestBaseNameUnitList);
    CheckBoxActorPropertyEnabled.OnClick := nil;
    CheckBoxActorPropertyEnabled.Checked := FProperties.ActorProperty.Enabled;
    CheckBoxActorPropertyEnabled.OnClick := CheckBoxActorPropertyEnabledClick;
    CheckBoxActorPropertyStatic.OnClick := nil;
    CheckBoxActorPropertyStatic.Checked := FProperties.ActorProperty.Static;
    CheckBoxActorPropertyStatic.OnClick := CheckBoxActorPropertyStaticClick;
    CheckBoxActorPropertyRandomMeshName.OnClick := nil;
    CheckBoxActorPropertyRandomMeshName.Checked := FProperties.ActorProperty.RandomMeshName;
    CheckBoxActorPropertyRandomMeshName.OnClick := CheckBoxActorPropertyRandomMeshNameClick;
    CheckBoxActorPropertyUseParentTLFToPosition.OnClick := nil;
    CheckBoxActorPropertyUseParentTLFToPosition.Checked := FProperties.ActorProperty.UseParentTLFToPosition;
    CheckBoxActorPropertyUseParentTLFToPosition.OnClick := CheckBoxActorPropertyUseParentTLFToPositionClick;
    EditDefaultMeshName.OnChange := nil;
    EditDefaultMeshName.Text := FProperties.ActorProperty.DefaultMeshName;
    EditDefaultMeshName.OnChange := EditDefaultMeshNameChange;
    EditLODActorName.OnChange := nil;
    EditLODActorName.Text := FProperties.ActorProperty.LODActorName;
    EditLODActorName.OnChange := EditLODActorNameChange;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.ActorProperty.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.ActorProperty.UseableMesh[I];
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
    ListBoxMeshMaterials.Clear;
    for I := 0 to FProperties.MaterialProperty.MeshMaterialsCount - 1 do
      ListBoxMeshMaterials.Items.Add(IntToStr(I));
    CheckBoxMaterialPropertyEnabled.OnClick := nil;
    CheckBoxMaterialPropertyEnabled.Checked := FProperties.MaterialProperty.Enabled;
    CheckBoxMaterialPropertyEnabled.OnClick := CheckBoxMaterialPropertyEnabledClick;
    CheckBoxMaterialPropertyStatic.OnClick := nil;
    CheckBoxMaterialPropertyStatic.Checked := FProperties.MaterialProperty.Static;
    CheckBoxMaterialPropertyStatic.OnClick := CheckBoxMaterialPropertyStaticClick;
    EditDefaultMaterialName.OnChange := nil;
    EditDefaultMaterialName.Text := '';
    EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
    EditDefaultMaterialName.OnChange := nil;
    EditDefaultMaterialName.Enabled := False;
    EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
    CheckBoxRandomMaterialName.OnClick := nil;
    CheckBoxRandomMaterialName.Checked := False;
    CheckBoxRandomMaterialName.OnClick := CheckBoxRandomMaterialNameClick;
    CheckBoxUseSeasonMaterial.OnClick := nil;
    CheckBoxUseSeasonMaterial.Enabled := False;
    CheckBoxUseSeasonMaterial.OnClick := CheckBoxUseSeasonMaterialClick;
    LabelDefaultMaterialName.Enabled := False;
    LabelUseableMaterials.Enabled := False;
    ListBoxUseableMaterials.Clear;
    ListBoxUseableMaterials.Enabled := False;
    ButtonMaterialUseableMaterialsAdd.Enabled := False;
    ButtonMaterialUseableMaterialsRemove.Enabled := False;
    ListBoxUseableSummerMaterials.Clear;
    ListBoxUseableSummerMaterials.Enabled := False;
    ButtonUseableSummerMaterialsAdd.Enabled := False;
    ButtonUseableSummerMaterialsRemove.Enabled := False;
    ListBoxUseableAutumnMaterials.Clear;
    ListBoxUseableAutumnMaterials.Enabled := False;
    ButtonUseableAutumnMaterialsAdd.Enabled := False;
    ButtonUseableAutumnMaterialsRemove.Enabled := False;
    ListBoxUseableWinterMaterials.Clear;
    ListBoxUseableWinterMaterials.Enabled := False;
    ButtonUseableWinterMaterialsAdd.Enabled := False;
    ButtonUseableWinterMaterialsRemove.Enabled := False;
    ListBoxUseableSpringMaterials.Clear;
    ListBoxUseableSpringMaterials.Enabled := False;
    ButtonUseableSpringMaterialsAdd.Enabled := False;
    ButtonUseableSpringMaterialsRemove.Enabled := False;
    CheckBoxStateMachinePropertyEnabled.OnClick := nil;
    CheckBoxStateMachinePropertyEnabled.Checked := FProperties.StateMachineProperty.Enabled;
    CheckBoxStateMachinePropertyEnabled.OnClick := CheckBoxStateMachinePropertyEnabledClick;
    CheckBoxStateMachinePropertyStatic.OnClick := nil;
    CheckBoxStateMachinePropertyStatic.Checked := FProperties.StateMachineProperty.Static;
    CheckBoxStateMachinePropertyStatic.OnClick := CheckBoxStateMachinePropertyStaticClick;
    CheckBoxStateMachinePropertyActive.OnClick := nil;
    CheckBoxStateMachinePropertyActive.Checked := FProperties.StateMachineProperty.Active;
    CheckBoxStateMachinePropertyActive.OnClick := CheckBoxStateMachinePropertyActiveClick;
    EditStateMachineLoadFromFile.OnChange := nil;
    EditStateMachineLoadFromFile.Text := FProperties.StateMachineProperty.StateMachine.FileScript;
    EditStateMachineLoadFromFile.OnChange := EditStateMachineLoadFromFileChange;
    EditInitStateName.OnChange := nil;
    EditInitStateName.Text := FProperties.StateMachineProperty.InitStateName;
    EditInitStateName.OnChange := EditInitStateNameChange;
    EditStateMachineAfterLoadName.OnChange := nil;
    EditStateMachineAfterLoadName.Text := FProperties.StateMachineProperty.AfterLoadStateName;
    EditStateMachineAfterLoadName.OnChange := EditStateMachineAfterLoadNameChange;
    EditStateMachineInLoadName.OnChange := nil;
    EditStateMachineInLoadName.Text := FProperties.StateMachineProperty.InLoadStateName;
    EditStateMachineInLoadName.OnChange := EditStateMachineInLoadNameChange;
    EditStateMachineBeforeSaveName.OnChange := nil;
    EditStateMachineBeforeSaveName.Text := FProperties.StateMachineProperty.BeforeSaveStateName;
    EditStateMachineBeforeSaveName.OnChange := EditStateMachineBeforeSaveNameChange;
    EditStateMachineTagChangedStateName.OnChange := nil;
    EditStateMachineTagChangedStateName.Text := FProperties.StateMachineProperty.TagChangedStateName;
    EditStateMachineTagChangedStateName.OnChange := EditStateMachineTagChangedStateNameChange;
    EditPropertyDesignInitStateName.OnChange := nil;
    EditPropertyDesignInitStateName.Text := FProperties.StateMachineProperty.DesignInitStateName;
    EditPropertyDesignInitStateName.OnChange := EditPropertyDesignInitStateNameChange;
    ComboBoxProgressOption.OnChange := nil;
    case FProperties.StateMachineProperty.ProgressOption of
      smpoVisible:
        ComboBoxProgressOption.ItemIndex := 0;
      smpoAlways:
        ComboBoxProgressOption.ItemIndex := 1;
      smpoActive:
        ComboBoxProgressOption.ItemIndex := 2;
      smpoNever:
        ComboBoxProgressOption.ItemIndex := 3;
    end;
    ComboBoxProgressOption.OnChange := ComboBoxProgressOptionChange;
    ComboBoxProgressChildOption.OnChange := nil;
    case FProperties.StateMachineProperty.ProgressChildOption of
      smpcoHigherPriority:
        ComboBoxProgressChildOption.ItemIndex := 0;
      smpcoLowerPriority:
        ComboBoxProgressChildOption.ItemIndex := 1;
      smpcoAnyPriority:
        ComboBoxProgressChildOption.ItemIndex := 2;
      smpcoNever:
        ComboBoxProgressChildOption.ItemIndex := 3;
    end;
    ComboBoxProgressChildOption.OnChange := ComboBoxProgressChildOptionChange;
    EditStateMachineInterval.OnChange := nil;
    EditStateMachineInterval.Text := IntToStr(FProperties.StateMachineProperty.Interval);
    EditStateMachineInterval.OnChange := EditStateMachineIntervalChange;
    CheckBoxMiniMapPropertyEnabled.OnClick := nil;
    CheckBoxMiniMapPropertyEnabled.OnClick := CheckBoxMiniMapPropertyEnabledClick;
    CheckBoxMiniMapPropertyStatic.OnClick := nil;
    CheckBoxMiniMapPropertyStatic.OnClick := CheckBoxMiniMapPropertyStaticClick;
    ComboBoxMiniMapOption.OnChange := nil;
    ComboBoxMiniMapOption.OnChange := ComboBoxMiniMapOptionChange;
    EditMiniMapColorAlpha.OnChange := nil;
    EditMiniMapColorAlpha.OnChange := EditMiniMapColorAlphaChange;
    EditMiniMapColorRed.OnChange := nil;
    EditMiniMapColorRed.OnChange := EditMiniMapColorRedChange;
    EditMiniMapColorGreen.OnChange := nil;
    EditMiniMapColorGreen.OnChange := EditMiniMapColorGreenChange;
    EditMiniMapColorBlue.OnChange := nil;
    EditMiniMapColorBlue.OnChange := EditMiniMapColorBlueChange;
    EditMiniMapSize.OnChange := nil;
    EditMiniMapSize.OnChange := EditMiniMapSizeChange;
    EditMiniMapWidth.OnChange := nil;
    EditMiniMapWidth.OnChange := EditMiniMapWidthChange;
    EditMiniMapIconLibraryName.OnChange := nil;
    EditMiniMapIconLibraryName.OnChange := EditMiniMapIconLibraryNameChange;
    CheckBoxInterfaceIconPropertyEnabled.OnClick := nil;
    CheckBoxInterfaceIconPropertyEnabled.OnClick := CheckBoxInterfaceIconPropertyEnabledClick;
    CheckBoxInterfaceIconPropertyStatic.OnClick := nil;
    CheckBoxInterfaceIconPropertyStatic.OnClick := CheckBoxInterfaceIconPropertyStaticClick;
    EditInterfaceIconLibraryName.OnChange := nil;
    EditInterfaceIconLibraryName.OnChange := EditInterfaceIconLibraryNameChange;
    MemoInterfaceIconHint.OnChange := nil;
    MemoInterfaceIconHint.OnChange := MemoInterfaceIconHintChange;
    CheckBoxMovePropertyEnabled.OnClick := nil;
    CheckBoxMovePropertyEnabled.Checked := FProperties.MoveProperty.Enabled;
    CheckBoxMovePropertyEnabled.OnClick := CheckBoxMovePropertyEnabledClick;
    CheckBoxMovePropertyStatic.OnClick := nil;
    CheckBoxMovePropertyStatic.Checked := FProperties.MoveProperty.Static;
    CheckBoxMovePropertyStatic.OnClick := CheckBoxMovePropertyStaticClick;
    EditMoveStepInterval.OnChange := nil;
    EditMoveStepInterval.Text := IntToStr(FProperties.MoveProperty.MoveStepInterval);
    EditMoveStepInterval.OnChange := EditMoveStepIntervalChange;
    EditMoveStep.OnChange := nil;
    EditMoveStep.Text := FloatToStr(FProperties.MoveProperty.MoveStep);
    EditMoveStep.OnChange := EditMoveStepChange;
    EditEpsilonDistance.OnChange := nil;
    EditEpsilonDistance.Text := FloatToStr(FProperties.MoveProperty.EpsilonDistance);
    EditEpsilonDistance.OnChange := EditEpsilonDistanceChange;
    EditVirtualDirectionX.OnChange := nil;
    EditVirtualDirectionX.Text := FloatToStr(FProperties.MoveProperty.VirtualDirection[0]);
    EditVirtualDirectionX.OnChange := EditVirtualDirectionXChange;
    EditVirtualDirectionY.OnChange := nil;
    EditVirtualDirectionY.Text := FloatToStr(FProperties.MoveProperty.VirtualDirection[1]);
    EditVirtualDirectionY.OnChange := EditVirtualDirectionYChange;
    EditVirtualDirectionZ.OnChange := nil;
    EditVirtualDirectionZ.Text := FloatToStr(FProperties.MoveProperty.VirtualDirection[2]);
    EditVirtualDirectionZ.OnChange := EditVirtualDirectionZChange;
    CheckBoxRotatePropertyEnabled.OnClick := nil;
    CheckBoxRotatePropertyEnabled.Checked := FProperties.RotateProperty.Enabled;
    CheckBoxRotatePropertyEnabled.OnClick := CheckBoxRotatePropertyEnabledClick;
    CheckBoxRotatePropertyStatic.OnClick := nil;
    CheckBoxRotatePropertyStatic.Checked := FProperties.RotateProperty.Static;
    CheckBoxRotatePropertyStatic.OnClick := CheckBoxRotatePropertyStaticClick;
    EditTurnStepInterval.OnChange := nil;
    EditTurnStepInterval.Text := FloatToStr(FProperties.RotateProperty.TurnStepInterval);
    EditTurnStepInterval.OnChange := EditTurnStepIntervalChange;
    EditTurnStep.OnChange := nil;
    EditTurnStep.Text := FloatToStr(FProperties.RotateProperty.TurnStep);
    EditTurnStep.OnChange := EditTurnStepChange;
    EditEpsilonAngle.OnChange := nil;
    EditEpsilonAngle.Text := FloatToStr(FProperties.RotateProperty.EpsilonAngle);
    EditEpsilonAngle.OnChange := EditEpsilonAngleChange;
    EditVirtualUpX.OnChange := nil;
    EditVirtualUpX.Text := FloatToStr(FProperties.RotateProperty.VirtualUp[0]);
    EditVirtualUpX.OnChange := EditVirtualUpXChange;
    EditVirtualUpY.OnChange := nil;
    EditVirtualUpY.Text := FloatToStr(FProperties.RotateProperty.VirtualUp[1]);
    EditVirtualUpY.OnChange := EditVirtualUpYChange;
    EditVirtualUpZ.OnChange := nil;
    EditVirtualUpZ.Text := FloatToStr(FProperties.RotateProperty.VirtualUp[2]);
    EditVirtualUpZ.OnChange := EditVirtualUpZChange;
    CheckBoxFrameAnimationPropertyEnabled.OnClick := nil;
    CheckBoxFrameAnimationPropertyEnabled.Checked := FProperties.FrameAnimationProperty.Enabled;
    CheckBoxFrameAnimationPropertyEnabled.OnClick := CheckBoxFrameAnimationPropertyEnabledClick;
    CheckBoxFrameAnimationPropertyStatic.OnClick := nil;
    CheckBoxFrameAnimationPropertyStatic.Checked := FProperties.FrameAnimationProperty.Static;
    CheckBoxFrameAnimationPropertyStatic.OnClick := CheckBoxFrameAnimationPropertyStaticClick;
    ComboBoxRandomOffsetFrameAnimation.OnChange := nil;
    ComboBoxRandomOffsetFrameAnimation.ItemIndex := Ord(FProperties.FrameAnimationProperty.RandomOffsetFrameAnimation);
    ComboBoxRandomOffsetFrameAnimation.OnChange := ComboBoxRandomOffsetFrameAnimationChange;
    ComboBoxRandomOffsetFrameAnimationCycles.OnChange := nil;
    ComboBoxRandomOffsetFrameAnimationCycles.ItemIndex :=
      Ord(FProperties.FrameAnimationProperty.RandomOffsetFrameAnimationCycles);
    ComboBoxRandomOffsetFrameAnimationCycles.OnChange := ComboBoxRandomOffsetFrameAnimationCyclesChange;
    CheckBoxFrameAnimationSwitchChildren.OnClick := nil;
    CheckBoxFrameAnimationSwitchChildren.Checked := FProperties.FrameAnimationProperty.FrameAnimationSwitchChildren;
    CheckBoxFrameAnimationSwitchChildren.OnClick := CheckBoxFrameAnimationSwitchChildrenClick;
    EditDefaultFrameAnimationName.OnChange := nil;
    EditDefaultFrameAnimationName.Text := FProperties.FrameAnimationProperty.DefaultFrameAnimationName;
    EditDefaultFrameAnimationName.OnChange := EditDefaultFrameAnimationNameChange;
    EditDefaultFrameAnimationCycles.OnChange := nil;
    EditDefaultFrameAnimationCycles.Text := FProperties.FrameAnimationProperty.DefaultFrameAnimationCycles;
    EditDefaultFrameAnimationCycles.OnChange := EditDefaultFrameAnimationCyclesChange;
    EditFrameAnimationCyclesLibName.OnChange := nil;
    EditFrameAnimationCyclesLibName.Text := FProperties.FrameAnimationProperty.FrameAnimationCyclesLibName;
    EditFrameAnimationCyclesLibName.OnChange := EditFrameAnimationCyclesLibNameChange;
    ComboBoxDefaultFrameAnimationMode.OnChange := nil;
    case FProperties.FrameAnimationProperty.DefaultFrameAnimationMode of
      aamNone:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 0;
      aamPlayOnce:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 1;
      aamLoop:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 2;
      aamBounceForward:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 3;
      aamBounceBackward:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 4;
      aamLoopBackward:
        ComboBoxDefaultFrameAnimationMode.ItemIndex := 5;
    end;
    ComboBoxDefaultFrameAnimationMode.OnChange := ComboBoxDefaultFrameAnimationModeChange;
    ComboBoxFrameAnimationSynchronizeOption.OnChange := nil;
    case FProperties.FrameAnimationProperty.FrameAnimationSynchronizeOption of
      fasoInherited:
        ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 0;
      fasoFrame:
        ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 1;
      fasoAnimation:
        ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 2;
      fasoNone:
        ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 3;
    end;
    ComboBoxFrameAnimationSynchronizeOption.OnChange := ComboBoxFrameAnimationSynchronizeOptionChange;
    CheckBoxScalePropertyEnabled.OnClick := nil;
    CheckBoxScalePropertyEnabled.Checked := FProperties.ScaleProperty.Enabled;
    CheckBoxScalePropertyEnabled.OnClick := CheckBoxScalePropertyEnabledClick;
    CheckBoxScalePropertyStatic.OnClick := nil;
    CheckBoxScalePropertyStatic.Checked := FProperties.ScaleProperty.Static;
    CheckBoxScalePropertyStatic.OnClick := CheckBoxScalePropertyStaticClick;
    EditDefaultScaleX.OnChange := nil;
    EditDefaultScaleX.Text := FloatToStr(FProperties.ScaleProperty.DefaultScale[0]);
    EditDefaultScaleX.OnChange := EditDefaultScaleXChange;
    EditDefaultScaleY.OnChange := nil;
    EditDefaultScaleY.Text := FloatToStr(FProperties.ScaleProperty.DefaultScale[1]);
    EditDefaultScaleY.OnChange := EditDefaultScaleYChange;
    EditDefaultScaleZ.OnChange := nil;
    EditDefaultScaleZ.Text := FloatToStr(FProperties.ScaleProperty.DefaultScale[2]);
    EditDefaultScaleZ.OnChange := EditDefaultScaleZChange;
    CheckBoxRandomScale.OnClick := nil;
    CheckBoxRandomScale.Checked := FProperties.ScaleProperty.RandomScale;
    CheckBoxRandomScale.OnClick := CheckBoxRandomScaleClick;
    EditMinScaleFactor.OnChange := nil;
    EditMinScaleFactor.Text := FloatToStr(FProperties.ScaleProperty.MinScaleFactor);
    EditMinScaleFactor.OnChange := EditMinScaleFactorChange;
    EditMaxScaleFactor.OnChange := nil;
    EditMaxScaleFactor.Text := FloatToStr(FProperties.ScaleProperty.MaxScaleFactor);
    EditMaxScaleFactor.OnChange := EditMaxScaleFactorChange;
    EditDefaultScaleFactor.OnChange := nil;
    EditDefaultScaleFactor.Text := FloatToStr(FProperties.ScaleProperty.DefaultScaleFactor);
    EditDefaultScaleFactor.OnChange := EditDefaultScaleFactorChange;
    CheckBoxDirectionUpPropertyEnabled.OnClick := nil;
    CheckBoxDirectionUpPropertyEnabled.Checked := FProperties.DirectionUpProperty.Enabled;
    CheckBoxDirectionUpPropertyEnabled.OnClick := CheckBoxDirectionUpPropertyEnabledClick;
    CheckBoxDirectionUpPropertyStatic.OnClick := nil;
    CheckBoxDirectionUpPropertyStatic.Checked := FProperties.DirectionUpProperty.Static;
    CheckBoxDirectionUpPropertyStatic.OnClick := CheckBoxDirectionUpPropertyStaticClick;
    EditDefaultDirectionX.OnChange := nil;
    EditDefaultDirectionX.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultDirection[0]);
    EditDefaultDirectionX.OnChange := EditDefaultDirectionXChange;
    EditDefaultDirectionY.OnChange := nil;
    EditDefaultDirectionY.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultDirection[1]);
    EditDefaultDirectionY.OnChange := EditDefaultDirectionYChange;
    EditDefaultDirectionZ.OnChange := nil;
    EditDefaultDirectionZ.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultDirection[2]);
    EditDefaultDirectionZ.OnChange := EditDefaultDirectionZChange;
    EditDefaultUpX.OnChange := nil;
    EditDefaultUpX.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultUp[0]);
    EditDefaultUpX.OnChange := EditDefaultUpXChange;
    EditDefaultUpY.OnChange := nil;
    EditDefaultUpY.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultUp[1]);
    EditDefaultUpY.OnChange := EditDefaultUpYChange;
    EditDefaultUpZ.OnChange := nil;
    EditDefaultUpZ.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultUp[2]);
    EditDefaultUpZ.OnChange := EditDefaultUpZChange;
    CheckBoxRandomPitchAngle.OnClick := nil;
    CheckBoxRandomPitchAngle.Checked := FProperties.DirectionUpProperty.RandomPitchAngle;
    CheckBoxRandomPitchAngle.OnClick := CheckBoxRandomPitchAngleClick;
    EditDirectionUpPropertyDefaultPitchAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultPitchAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultPitchAngle);
    EditDirectionUpPropertyDefaultPitchAngle.OnChange := EditDirectionUpPropertyDefaultPitchAngleChange;
    EditDefaultDirectionPropertyDeltaPitchAngle.OnChange := nil;
    EditDefaultDirectionPropertyDeltaPitchAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DeltaPitchAngle);
    EditDefaultDirectionPropertyDeltaPitchAngle.OnChange := EditDefaultDirectionPropertyDeltaPitchAngleChange;
    CheckBoxDirectionUpPropertyRandomRollAngle.OnClick := nil;
    CheckBoxDirectionUpPropertyRandomRollAngle.Checked := FProperties.DirectionUpProperty.RandomRollAngle;
    CheckBoxDirectionUpPropertyRandomRollAngle.OnClick := CheckBoxDirectionUpPropertyRandomRollAngleClick;
    EditDirectionUpPropertyDefaultRollAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultRollAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultRollAngle);
    EditDirectionUpPropertyDefaultRollAngle.OnChange := EditDirectionUpPropertyDefaultRollAngleChange;
    EditDirectionUpPropertyDeltaRollAngle.OnChange := nil;
    EditDirectionUpPropertyDeltaRollAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DeltaRollAngle);
    EditDirectionUpPropertyDeltaRollAngle.OnChange := EditDirectionUpPropertyDeltaRollAngleChange;
    CheckBoxDirectionUpPropertyRandomTurnAngle.OnClick := nil;
    CheckBoxDirectionUpPropertyRandomTurnAngle.Checked := FProperties.DirectionUpProperty.RandomTurnAngle;
    CheckBoxDirectionUpPropertyRandomTurnAngle.OnClick := CheckBoxDirectionUpPropertyRandomTurnAngleClick;
    EditDirectionUpPropertyDefaultTurnAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultTurnAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DefaultTurnAngle);
    EditDirectionUpPropertyDefaultTurnAngle.OnChange := EditDirectionUpPropertyDefaultTurnAngleChange;
    EditDirectionUpPropertyDeltaTurnAngle.OnChange := nil;
    EditDirectionUpPropertyDeltaTurnAngle.Text := FloatToStr(FProperties.DirectionUpProperty.DeltaTurnAngle);
    EditDirectionUpPropertyDeltaTurnAngle.OnChange := EditDirectionUpPropertyDeltaTurnAngleChange;
    CheckBoxDispersitionPropertyEnabled.OnClick := nil;
    CheckBoxDispersitionPropertyEnabled.Checked := FProperties.DispersitionProperty.Enabled;
    CheckBoxDispersitionPropertyEnabled.OnClick := CheckBoxDispersitionPropertyEnabledClick;
    CheckBoxDispersitionPropertyStatic.OnClick := nil;
    CheckBoxDispersitionPropertyStatic.Checked := FProperties.DispersitionProperty.Static;
    CheckBoxDispersitionPropertyStatic.OnClick := CheckBoxDispersitionPropertyStaticClick;
    CheckBoxRandomDispersition.OnClick := nil;
    CheckBoxRandomDispersition.Checked := FProperties.DispersitionProperty.RandomDispersition;
    CheckBoxRandomDispersition.OnClick := CheckBoxRandomDispersitionClick;
    EditDefaultDispersition.OnChange := nil;
    EditDefaultDispersition.Text := FloatToStr(FProperties.DispersitionProperty.DefaultDispersition);
    EditDefaultDispersition.OnChange := EditDefaultDispersitionChange;
    EditMaxDispersition.OnChange := nil;
    EditMaxDispersition.Text := FloatToStr(FProperties.DispersitionProperty.MaxDispersition);
    EditMaxDispersition.OnChange := EditMaxDispersitionChange;
    CheckBoxOffsetPropertyEnabled.OnClick := nil;
    CheckBoxOffsetPropertyEnabled.Checked := FProperties.OffsetProperty.Enabled;
    CheckBoxOffsetPropertyEnabled.OnClick := CheckBoxOffsetPropertyEnabledClick;
    CheckBoxOffsetPropertyStatic.OnClick := nil;
    CheckBoxOffsetPropertyStatic.Checked := FProperties.OffsetProperty.Static;
    CheckBoxOffsetPropertyStatic.OnClick := CheckBoxOffsetPropertyStaticClick;
    EditOffsetX.OnChange := nil;
    EditOffsetX.Text := FloatToStr(FProperties.OffsetProperty.Offset[0]);
    EditOffsetX.OnChange := EditOffsetXChange;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := FloatToStr(FProperties.OffsetProperty.Offset[1]);
    EditOffsetY.OnChange := EditOffsetYChange;
    EditOffsetZ.OnChange := nil;
    EditOffsetZ.Text := FloatToStr(FProperties.OffsetProperty.Offset[2]);
    EditOffsetZ.OnChange := EditOffsetZChange;
    EditAutoPlateauTerrainRadius.OnChange := nil;
    EditAutoPlateauTerrainRadius.Text := FloatToStr(FProperties.OffsetProperty.AutoPlateauTerrainRadius);
    EditAutoPlateauTerrainRadius.OnChange := EditAutoPlateauTerrainRadiusChange;
    CheckBoxAutoOffset.OnClick := nil;
    CheckBoxAutoOffset.Checked := FProperties.OffsetProperty.AutoOffset;
    CheckBoxAutoOffset.OnClick := CheckBoxAutoOffsetClick;
    CheckBoxAutoNormalizeTerrain.OnClick := nil;
    CheckBoxAutoNormalizeTerrain.Checked := FProperties.OffsetProperty.AutoNormalizeTerrain;
    CheckBoxAutoNormalizeTerrain.OnClick := CheckBoxAutoNormalizeTerrainClick;
    CheckBoxAutoExt.OnClick := nil;
    CheckBoxAutoExt.Checked := FProperties.OffsetProperty.AutoExt;
    CheckBoxAutoExt.OnClick := CheckBoxAutoExtClick;
    CheckBoxAutoDirectToCenter.OnClick := nil;
    CheckBoxAutoDirectToCenter.Checked := FProperties.OffsetProperty.AutoDirectToCenter;
    CheckBoxAutoDirectToCenter.OnClick := CheckBoxAutoDirectToCenterClick;
    ComboBoxOffsetCollideOption.OnChange := nil;
    ComboBoxOffsetCollideOption.ItemIndex := FProperties.OffsetProperty.OffsetCollideOption;
    ComboBoxOffsetCollideOption.OnChange := ComboBoxOffsetCollideOptionChange;
    CheckBoxAutoPlateauTerrain.OnClick := nil;
    CheckBoxAutoPlateauTerrain.Checked := FProperties.OffsetProperty.AutoPlateauTerrain;
    CheckBoxAutoPlateauTerrain.OnClick := CheckBoxAutoPlateauTerrainClick;
    CheckBoxAutoChildrenPropertyEnabled.OnClick := nil;
    CheckBoxAutoChildrenPropertyEnabled.Checked := FProperties.AutoChildrenProperty.Enabled;
    CheckBoxAutoChildrenPropertyEnabled.OnClick := CheckBoxAutoChildrenPropertyEnabledClick;
    CheckBoxAutoChildrenPropertyStatic.OnClick := nil;
    CheckBoxAutoChildrenPropertyStatic.Checked := FProperties.AutoChildrenProperty.Static;
    CheckBoxAutoChildrenPropertyStatic.OnClick := CheckBoxAutoChildrenPropertyStaticClick;
    CheckBoxAutoChildrenPropertyCustom.OnClick := nil;
    CheckBoxAutoChildrenPropertyCustom.Checked := FProperties.AutoChildrenProperty.Custom;
    CheckBoxAutoChildrenPropertyCustom.OnClick := CheckBoxAutoChildrenPropertyCustomClick;
    ListBoxMesh.Clear;
    for I := 0 to FProperties.AutoChildrenProperty.Count - 1 do
      ListBoxMesh.Items.Add(IntToStr(I));
    LabelChildren.Enabled := False;
    ListBoxMeshChildren.Clear;
    ListBoxMeshChildren.Enabled := False;
    ButtonMeshChildrenAdd.Enabled := False;
    ButtonMeshChildrenRemove.Enabled := False;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := '';
    EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := '';
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := '';
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := '';
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := '';
    EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
    LabelChildrenBaseName.Enabled := False;
    EditChildrenBaseName.Enabled := False;
    LabelChildrenRaceName.Enabled := False;
    EditChildrenRaceName.Enabled := False;
    LabelChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMaterialName.Enabled := False;
    LabelChildrenStartStateName.Enabled := False;
    EditChildrenStartStateName.Enabled := False;
    CheckBoxChildrenRandomMeshName.OnClick := nil;
    CheckBoxChildrenRandomMeshName.Enabled := False;
    CheckBoxChildrenRandomMeshName.OnClick := CheckBoxChildrenRandomMeshNameClick;
    CheckBoxChildrenRandomMaterialName.OnClick := nil;
    CheckBoxChildrenRandomMaterialName.Enabled := False;
    CheckBoxChildrenRandomMaterialName.OnClick := CheckBoxChildrenRandomMaterialNameClick;
    CheckBoxChildrenUseable.OnClick := nil;
    CheckBoxChildrenUseable.Enabled := False;
    CheckBoxChildrenUseable.OnClick := CheckBoxChildrenUseableClick;
    LabelOption.Enabled := False;
    ComboBoxChildrenOption.ItemIndex := -1;
    ComboBoxChildrenOption.Enabled := False;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Clear;
    LabelChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMaterial.Enabled := False;
    ButtonMeshChildrenMeshAdd.Enabled := False;
    ButtonMeshChildrenMaterialAdd.Enabled := False;
    ButtonMeshChildrenMeshRemove.Enabled := False;
    ButtonMeshChildrenMaterialRemove.Enabled := False;
    CheckBoxSelectionPropertyEnabled.OnClick := nil;
    CheckBoxSelectionPropertyEnabled.Checked := FProperties.SelectionProperty.Enabled;
    CheckBoxSelectionPropertyEnabled.OnClick := CheckBoxSelectionPropertyEnabledClick;
    CheckBoxSelectionPropertyStatic.OnClick := nil;
    CheckBoxSelectionPropertyStatic.Checked := FProperties.SelectionProperty.Static;
    CheckBoxSelectionPropertyStatic.OnClick := CheckBoxSelectionPropertyStaticClick;
    ComboBoxSelectionOption.OnChange := nil;
    case FProperties.SelectionProperty.SelectionOption of
      stoCircle:
        ComboBoxSelectionOption.ItemIndex := 0;
      stoTexture:
        ComboBoxSelectionOption.ItemIndex := 1;
      stoBox:
        ComboBoxSelectionOption.ItemIndex := 2;
    end;
    ComboBoxSelectionOption.OnChange := ComboBoxSelectionOptionChange;
    EditSelectionSize.OnChange := nil;
    EditSelectionSize.Text := FloatToStr(FProperties.SelectionProperty.SelectionSize);
    EditSelectionSize.OnChange := EditSelectionSizeChange;
    EditSelectionOffsetY.OnChange := nil;
    EditSelectionOffsetY.Text := FloatToStr(FProperties.SelectionProperty.SelectionOffsetY);
    EditSelectionOffsetY.OnChange := EditSelectionOffsetYChange;
    CheckBoxSelectionAutoScale.OnClick := nil;
    CheckBoxSelectionAutoScale.Checked := FProperties.SelectionProperty.SelectionAutoScale;
    CheckBoxSelectionAutoScale.OnClick := CheckBoxSelectionAutoScaleClick;
    CheckBoxSelectionTerrainCollide.OnClick := nil;
    CheckBoxSelectionTerrainCollide.Checked := FProperties.SelectionProperty.SelectionTerrainCollide;
    CheckBoxSelectionTerrainCollide.OnClick := CheckBoxSelectionTerrainCollideClick;
    EditSelectionWidth.OnChange := nil;
    EditSelectionWidth.Text := FloatToStr(FProperties.SelectionProperty.SelectionWidth);
    EditSelectionWidth.OnChange := EditSelectionWidthChange;
    EditSelectionColorAlpha.OnChange := nil;
    EditSelectionColorAlpha.Text := FloatToStr(FProperties.SelectionProperty.SelectionColor.Alpha);
    EditSelectionColorAlpha.OnChange := EditSelectionColorAlphaChange;
    EditSelectionColorRed.OnChange := nil;
    EditSelectionColorRed.Text := FloatToStr(FProperties.SelectionProperty.SelectionColor.Red);
    EditSelectionColorRed.OnChange := EditSelectionColorRedChange;
    EditSelectionColorGreen.OnChange := nil;
    EditSelectionColorGreen.Text := FloatToStr(FProperties.SelectionProperty.SelectionColor.Green);
    EditSelectionColorGreen.OnChange := EditSelectionColorGreenChange;
    EditSelectionColorBlue.OnChange := nil;
    EditSelectionColorBlue.Text := FloatToStr(FProperties.SelectionProperty.SelectionColor.Blue);
    EditSelectionColorBlue.OnChange := EditSelectionColorBlueChange;
    CheckBoxDecalPropertyEnabled.OnClick := nil;
    CheckBoxDecalPropertyEnabled.Checked := FProperties.DecalProperty.Enabled;
    CheckBoxDecalPropertyEnabled.OnClick := CheckBoxDecalPropertyEnabledClick;
    CheckBoxDecalPropertyStatic.OnClick := nil;
    CheckBoxDecalPropertyStatic.Checked := FProperties.DecalProperty.Static;
    CheckBoxDecalPropertyStatic.OnClick := CheckBoxDecalPropertyStaticClick;
    CheckBoxRandomDecal.OnClick := nil;
    CheckBoxRandomDecal.Checked := FProperties.DecalProperty.RandomDecal;
    CheckBoxRandomDecal.OnClick := CheckBoxRandomDecalClick;
    CheckBoxDecalPropertyAutoDestroyDecal.OnClick := nil;
    CheckBoxDecalPropertyAutoDestroyDecal.Checked := FProperties.DecalProperty.AutoDestroyDecal;
    CheckBoxDecalPropertyAutoDestroyDecal.OnClick := CheckBoxDecalPropertyAutoDestroyDecalClick;
    EditDefaultDecalName.OnChange := nil;
    EditDefaultDecalName.Text := FProperties.DecalProperty.DefaultDecalName;
    EditDefaultDecalName.OnChange := EditDefaultDecalNameChange;
    ListBoxDecalLibraryNames.Clear;
    for I := 0 to FProperties.DecalProperty.DecalLibraryNames.Count - 1 do
      ListBoxDecalLibraryNames.Items.Add(FProperties.DecalProperty.DecalLibraryNames[I]);
    CheckBoxCmdsPropertyEnabled.OnClick := nil;
    CheckBoxCmdsPropertyEnabled.Checked := FProperties.CmdsProperty.Enabled;
    CheckBoxCmdsPropertyEnabled.OnClick := CheckBoxCmdsPropertyEnabledClick;
    CheckBoxCmdsPropertyStatic.OnClick := nil;
    CheckBoxCmdsPropertyStatic.Checked := FProperties.CmdsProperty.Static;
    CheckBoxCmdsPropertyStatic.OnClick := CheckBoxCmdsPropertyStaticClick;
    EditDefaultCmd.OnChange := nil;
    EditDefaultCmd.Text := IntToStr(FProperties.CmdsProperty.Cmds.DefaultCmdIndex);
    EditDefaultCmd.OnChange := EditDefaultCmdChange;
    ListBoxCmd.Clear;
    for I := 0 to FProperties.CmdsProperty.Cmds.Count - 1 do
      ListBoxCmd.Items.Add(FProperties.CmdsProperty.Cmds[I].Name);
    if ListBoxCmd.ItemIndex = -1 then
      CmdDisabled;
    CheckBoxSoundPropertyEnabled.OnClick := nil;
    CheckBoxSoundPropertyEnabled.Checked := FProperties.SoundProperty.Enabled;
    CheckBoxSoundPropertyEnabled.OnClick := CheckBoxSoundPropertyEnabledClick;
    CheckBoxSoundPropertyStatic.OnClick := nil;
    CheckBoxSoundPropertyStatic.Checked := FProperties.SoundProperty.Static;
    CheckBoxSoundPropertyStatic.OnClick := CheckBoxSoundPropertyStaticClick;
    EditSoundLibraryName.OnChange := nil;
    EditSoundLibraryName.Text := FProperties.SoundProperty.SoundLibraryName;
    EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
    EditSoundSourceName.OnChange := nil;
    EditSoundSourceName.Text := FProperties.SoundProperty.SoundSourceName;
    EditSoundSourceName.OnChange := EditSoundSourceNameChange;
    EditSoundRadius.OnChange := nil;
    EditSoundRadius.Text := FloatToStr(FProperties.SoundProperty.SoundRadius);
    EditSoundRadius.OnChange := EditSoundRadiusChange;
    EditSoundVolume.OnChange := nil;
    EditSoundVolume.Text := FloatToStr(FProperties.SoundProperty.SoundVolume);
    EditSoundVolume.OnChange := EditSoundVolumeChange;
    CheckBoxCollisionMeshPropertyEnabled.OnClick := nil;
    CheckBoxCollisionMeshPropertyEnabled.Checked := FProperties.CollisionMeshProperty.Enabled;
    CheckBoxCollisionMeshPropertyEnabled.OnClick := CheckBoxCollisionMeshPropertyEnabledClick;
    CheckBoxCollisionMeshPropertyStatic.OnClick := nil;
    CheckBoxCollisionMeshPropertyStatic.Checked := FProperties.CollisionMeshProperty.Static;
    CheckBoxCollisionMeshPropertyStatic.OnClick := CheckBoxCollisionMeshPropertyStaticClick;
    CheckBoxDetection.OnClick := nil;
    CheckBoxDetection.Checked := FProperties.CollisionMeshProperty.Detection;
    CheckBoxDetection.OnClick := CheckBoxDetectionClick;
    CheckBoxRayCastIntersect.OnClick := nil;
    CheckBoxRayCastIntersect.Checked := FProperties.CollisionMeshProperty.RayCastIntersect;
    CheckBoxRayCastIntersect.OnClick := CheckBoxRayCastIntersectClick;
    EditPriority.OnChange := nil;
    EditPriority.Text := IntToStr(FProperties.CollisionMeshProperty.Priority);
    EditPriority.OnChange := EditPriorityChange;
    CheckBoxUseCustAABBinSP.OnClick := nil;
    CheckBoxUseCustAABBinSP.Checked := FProperties.CollisionMeshProperty.UseCustAABBinSP;
    CheckBoxUseCustAABBinSP.OnClick := CheckBoxUseCustAABBinSPClick;
    CheckBoxCollisionMeshUseCameraColl.OnClick := nil;
    CheckBoxCollisionMeshUseCameraColl.Checked := FProperties.CollisionMeshProperty.UseCameraCollision;
    CheckBoxCollisionMeshUseCameraColl.OnClick := CheckBoxCollisionMeshUseCameraCollClick;
    CheckBoxCollisionMeshUseNoSPCull.OnClick := nil;
    CheckBoxCollisionMeshUseNoSPCull.Checked := FProperties.CollisionMeshProperty.UseNoSPCull;
    CheckBoxCollisionMeshUseNoSPCull.OnClick := CheckBoxCollisionMeshUseNoSPCullClick;
    CheckBoxUseCustTransformed.OnClick := nil;
    CheckBoxUseCustTransformed.Checked := FProperties.CollisionMeshProperty.UseCustTransformed;
    CheckBoxUseCustTransformed.OnClick := CheckBoxUseCustTransformedClick;
    ComboBoxBoundingMode.OnChange := nil;
    ComboBoxBoundingMode.ItemIndex := FProperties.CollisionMeshProperty.BoundingMode;
    ComboBoxBoundingMode.OnChange := ComboBoxBoundingModeChange;
    ComboBoxBoundingData.OnChange := nil;
    ComboBoxBoundingData.ItemIndex := FProperties.CollisionMeshProperty.BoundingData;
    ComboBoxBoundingData.OnChange := ComboBoxBoundingDataChange;
    ComboBoxBoundingSpace.OnChange := nil;
    ComboBoxBoundingSpace.ItemIndex := FProperties.CollisionMeshProperty.BoundingSpace;
    ComboBoxBoundingSpace.OnChange := ComboBoxBoundingSpaceChange;
    EditCustomBoundingAABBMinX.OnChange := nil;
    EditCustomBoundingAABBMinX.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMin[0]);
    EditCustomBoundingAABBMinX.OnChange := EditCustomBoundingAABBMinXChange;
    EditCustomBoundingAABBMinY.OnChange := nil;
    EditCustomBoundingAABBMinY.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMin[1]);
    EditCustomBoundingAABBMinY.OnChange := EditCustomBoundingAABBMinYChange;
    EditCustomBoundingAABBMinZ.OnChange := nil;
    EditCustomBoundingAABBMinZ.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMin[2]);
    EditCustomBoundingAABBMinZ.OnChange := EditCustomBoundingAABBMinZChange;
    EditCustomBoundingAABBMaxX.OnChange := nil;
    EditCustomBoundingAABBMaxX.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMax[0]);
    EditCustomBoundingAABBMaxX.OnChange := EditCustomBoundingAABBMaxXChange;
    EditCustomBoundingAABBMaxY.OnChange := nil;
    EditCustomBoundingAABBMaxY.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMax[1]);
    EditCustomBoundingAABBMaxY.OnChange := EditCustomBoundingAABBMaxYChange;
    EditCustomBoundingAABBMaxZ.OnChange := nil;
    EditCustomBoundingAABBMaxZ.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingAABBMax[2]);
    EditCustomBoundingAABBMaxZ.OnChange := EditCustomBoundingAABBMaxZChange;
    EditUncollideDeltaRadius.OnChange := nil;
    EditUncollideDeltaRadius.Text := FloatToStr(FProperties.CollisionMeshProperty.UncollideDelta);
    EditUncollideDeltaRadius.OnChange := EditUncollideDeltaRadiusChange;
    EditCustomBoundingSphere.OnChange := nil;
    EditCustomBoundingSphere.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingSphere);
    EditCustomBoundingSphere.OnChange := EditCustomBoundingSphereChange;
    EditCustomBoundingSphere.OnChange := nil;
    EditCustomBoundingSphere.Text := FloatToStr(FProperties.CollisionMeshProperty.CustomBoundingSphere);
    EditCustomBoundingSphere.OnChange := EditCustomBoundingSphereChange;
    EditCollidedStateName.OnChange := nil;
    EditCollidedStateName.Text := FProperties.CollisionMeshProperty.CollidedStateName;
    EditCollidedStateName.OnChange := EditCollidedStateNameChange;
    EditUncollidedStateName.OnChange := nil;
    EditUncollidedStateName.Text := FProperties.CollisionMeshProperty.UncollidedStateName;
    EditUncollidedStateName.OnChange := EditUncollidedStateNameChange;
    CheckBoxCIEnabled.OnClick := nil;
    CheckBoxCIEnabled.Checked := FProperties.CollisionMeshProperty.CIEnabled;
    CheckBoxCIEnabled.OnClick := CheckBoxCIEnabledClick;
    CheckBoxCIMovable.OnClick := nil;
    CheckBoxCIMovable.Checked := FProperties.CollisionMeshProperty.CIMovable;
    CheckBoxCIMovable.OnClick := CheckBoxCIMovableClick;
    EditCIMass.OnChange := nil;
    EditCIMass.Text := FloatToStr(FProperties.CollisionMeshProperty.CIMass);
    EditCIMass.OnChange := EditCIMassChange;
    EditCIIntersectRadius.OnChange := nil;
    EditCIIntersectRadius.Text := FloatToStr(FProperties.CollisionMeshProperty.CIIntersectRadius);
    EditCIIntersectRadius.OnChange := EditCIIntersectRadiusChange;
    EditCIMaxDistKoef.OnChange := nil;
    EditCIMaxDistKoef.Text := FloatToStr(FProperties.CollisionMeshProperty.CIMaxDistKoef);
    EditCIMaxDistKoef.OnChange := EditCIMaxDistKoefChange;
    EditCIDeltaStep.OnChange := nil;
    EditCIDeltaStep.Text := FloatToStr(FProperties.CollisionMeshProperty.CIDeltaStep);
    EditCIDeltaStep.OnChange := EditCIDeltaStepChange;
    EditCIRotationSpeed.OnChange := nil;
    EditCIRotationSpeed.Text := FloatToStr(FProperties.CollisionMeshProperty.CIRotationSpeed);
    EditCIRotationSpeed.OnChange := EditCIRotationSpeedChange;
    EditCIStuckAngle.OnChange := nil;
    EditCIStuckAngle.Text := FloatToStr(FProperties.CollisionMeshProperty.CIStuckAngle);
    EditCIStuckAngle.OnChange := EditCIStuckAngleChange;
    EditCIEpsilonAngle.OnChange := nil;
    EditCIEpsilonAngle.Text := FloatToStr(FProperties.CollisionMeshProperty.CIEpsilonAngle);
    EditCIEpsilonAngle.OnChange := EditCIEpsilonAngleChange;
    EditCIEpsilonShift.OnChange := nil;
    EditCIEpsilonShift.Text := FloatToStr(FProperties.CollisionMeshProperty.CIEpsilonShift);
    EditCIEpsilonShift.OnChange := EditCIEpsilonShiftChange;
    EditCIEpsilonMove.OnChange := nil;
    EditCIEpsilonMove.Text := FloatToStr(FProperties.CollisionMeshProperty.CIEpsilonMove);
    EditCIEpsilonMove.OnChange := EditCIEpsilonMoveChange;
    EditCIDistExtPointEpsilon.OnChange := nil;
    EditCIDistExtPointEpsilon.Text := FloatToStr(FProperties.CollisionMeshProperty.CIDistExtPointEpsilon);
    EditCIDistExtPointEpsilon.OnChange := EditCIDistExtPointEpsilonChange;
    EditCIAvoidPointMaxAngle.OnChange := nil;
    EditCIAvoidPointMaxAngle.Text := FloatToStr(FProperties.CollisionMeshProperty.CIAvoidPointMaxAngle);
    EditCIAvoidPointMaxAngle.OnChange := EditCIAvoidPointMaxAngleChange;
    EditCIMaxCollideCounter.OnChange := nil;
    EditCIMaxCollideCounter.Text := IntToStr(FProperties.CollisionMeshProperty.CIMaxCollideCounter);
    EditCIMaxCollideCounter.OnChange := EditCIMaxCollideCounterChange;
    CheckBoxPFXPropertyEnabled.OnClick := nil;
    CheckBoxPFXPropertyEnabled.Checked := FProperties.PFXProperty.Enabled;
    CheckBoxPFXPropertyEnabled.OnClick := CheckBoxPFXPropertyEnabledClick;
    CheckBoxPFXPropertyStatic.OnClick := nil;
    CheckBoxPFXPropertyStatic.Checked := FProperties.PFXProperty.Static;
    CheckBoxPFXPropertyStatic.OnClick := CheckBoxPFXPropertyStaticClick;
    CheckBoxPFXPropertyBehavioursStored.OnClick := nil;
    CheckBoxPFXPropertyBehavioursStored.Checked := FProperties.PFXProperty.BehavioursStored;
    CheckBoxPFXPropertyBehavioursStored.OnClick := CheckBoxPFXPropertyBehavioursStoredClick;
    CheckBoxPFXPropertyEffectsStored.OnClick := nil;
    CheckBoxPFXPropertyEffectsStored.Checked := FProperties.PFXProperty.EffectsStored;
    CheckBoxPFXPropertyEffectsStored.OnClick := CheckBoxPFXPropertyEffectsStoredClick;
    EditLibSourceID.OnChange := nil;
    EditLibSourceID.Text := IntToStr(FProperties.PFXProperty.LibSourceID);
    EditLibSourceID.OnChange := EditLibSourceIDChange;
    EditLibSourceName.OnChange := nil;
    EditLibSourceName.Text := FProperties.PFXProperty.LibSourceName;
    EditLibSourceName.OnChange := EditLibSourceNameChange;
    EditLibManagerName.OnChange := nil;
    EditLibManagerName.Text := FProperties.PFXProperty.LibManagerName;
    EditLibManagerName.OnChange := EditLibManagerNameChange;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Name=Value';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxStringPropertyClassification.Items.Add(S);
      FProperties.StringProperty.Classification.Assign(ListBoxStringPropertyClassification.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxStringPropertyClassification.DeleteSelected;
    FProperties.StringProperty.Classification.Assign(ListBoxStringPropertyClassification.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationEditClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
    if ListBoxStringPropertyClassification.ItemIndex >= 0 then
    begin
      S := ListBoxStringPropertyClassification.Items[ListBoxStringPropertyClassification.ItemIndex];
      if InputQuery('Input Box', 'Prompt', S) then
      begin
        ListBoxStringPropertyClassification.Items[ListBoxStringPropertyClassification.ItemIndex] := S;
        FProperties.StringProperty.Classification.Assign(ListBoxStringPropertyClassification.Items);
        FChanged := True;
      end;
    end;
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCollisionMaskTestClassificationUnitList.Items.Add(S);
      FProperties.CollisionMaskProperty.TestClassificationUnitList.Assign(
        ListBoxCollisionMaskTestClassificationUnitList.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxCollisionMaskTestClassificationUnitList.DeleteSelected;
    FProperties.CollisionMaskProperty.TestClassificationUnitList.Assign(
      ListBoxCollisionMaskTestClassificationUnitList.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCollisionMaskTestBaseNameUnitList.Items.Add(S);
      FProperties.CollisionMaskProperty.TestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxCollisionMaskTestBaseNameUnitList.DeleteSelected;
    FProperties.CollisionMaskProperty.TestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonStateMachineEditClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    AIXEditor.StateMachine := FProperties.StateMachineProperty.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TFormProperties.ButtonDecalLibraryNamesAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxDecalLibraryNames.Items.Add(S);
      FProperties.DecalProperty.DecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonDecalLibraryNamesRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxDecalLibraryNames.DeleteSelected;
    FProperties.DecalProperty.DecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedTargetClassificationUnits.Items.Add(S);
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetClassificationUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties = nil) or (ListBoxCmdNeedTargetClassificationUnits.ItemIndex <> -1) then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetClassificationUnits.Delete(
      ListBoxCmdNeedTargetClassificationUnits.ItemIndex);
    ListBoxCmdNeedTargetClassificationUnits.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedTargetBaseNameUnits.Items.Add(S);
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetBaseNameUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties = nil) or (ListBoxCmdNeedTargetBaseNameUnits.ItemIndex <> -1) then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetBaseNameUnits.Delete(
      ListBoxCmdNeedTargetBaseNameUnits.ItemIndex);
    ListBoxCmdNeedTargetBaseNameUnits.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedChildrenBaseNameUnits.Items.Add(S);
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedChildrenBaseNameUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties = nil) or (ListBoxCmdNeedChildrenBaseNameUnits.ItemIndex <> -1) then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedChildrenBaseNameUnits.Delete(
      ListBoxCmdNeedChildrenBaseNameUnits.ItemIndex);
    ListBoxCmdNeedChildrenBaseNameUnits.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.Enabled := CheckBoxMainPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.Static := CheckBoxMainPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DebugProperty.Enabled := CheckBoxDebugPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyCustomNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.CustomName := EditMainPropertyCustomName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPlayerIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.PlayerID := StrToIntDef(EditMainPropertyPlayerID.Text, 0);
    EditMainPropertyPlayerID.Text := IntToStr(FProperties.MainProperty.PlayerID);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyRaceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.RaceName := EditMainPropertyRaceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.Priority := StrToIntDef(EditMainPropertyPriority.Text, 0);
    EditMainPropertyPriority.Text := IntToStr(FProperties.MainProperty.Priority);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DebugProperty.Static := CheckBoxDebugPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowAxesClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DebugProperty.DebugShowAxes := CheckBoxDebugPropertyDebugShowAxes.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowBoundingBoxClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DebugProperty.DebugShowBoundingBox := CheckBoxDebugPropertyDebugShowBoundingBox.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DesignProperty.Enabled := CheckBoxDesignPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DesignProperty.Static := CheckBoxDesignPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyVisibleAtDesignTimeClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DesignProperty.VisibleAtDesignTime := CheckBoxDesignPropertyVisibleAtDesignTime.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDesignPropertyDesignPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DesignProperty.DesignPriority := StrToIntDef(EditDesignPropertyDesignPriority.Text, 0);
    EditDesignPropertyDesignPriority.Text := IntToStr(FProperties.DesignProperty.DesignPriority);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStringPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StringProperty.Enabled := CheckBoxStringPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStringPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StringProperty.Static := CheckBoxStringPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.MemoStringPropertyDescriptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StringProperty.Description := MemoStringPropertyDescription.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.Enabled := CheckBoxCollisionMaskPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.Static := CheckBoxCollisionMaskPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollisionMaskPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.Priority := StrToIntDef(EditCollisionMaskPriority.Text, 0);
    EditCollisionMaskPriority.Text := IntToStr(FProperties.CollisionMaskProperty.Priority);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollisionMaskScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.ScaleFactor := StrToFloatDef(EditCollisionMaskScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked then
      FProperties.CollisionMaskProperty.TransformMaskOptions :=
        FProperties.CollisionMaskProperty.TransformMaskOptions + [tmoScale]
    else
      FProperties.CollisionMaskProperty.TransformMaskOptions :=
        FProperties.CollisionMaskProperty.TransformMaskOptions - [tmoScale];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked then
      FProperties.CollisionMaskProperty.TransformMaskOptions :=
        FProperties.CollisionMaskProperty.TransformMaskOptions + [tmoRotate]
    else
      FProperties.CollisionMaskProperty.TransformMaskOptions :=
        FProperties.CollisionMaskProperty.TransformMaskOptions - [tmoRotate];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked then
      FProperties.CollisionMaskProperty.TransformChildrenMaskOptions :=
        FProperties.CollisionMaskProperty.TransformChildrenMaskOptions + [tmoScale]
    else
      FProperties.CollisionMaskProperty.TransformChildrenMaskOptions :=
        FProperties.CollisionMaskProperty.TransformChildrenMaskOptions - [tmoScale];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked then
      FProperties.CollisionMaskProperty.TransformChildrenMaskOptions :=
        FProperties.CollisionMaskProperty.TransformChildrenMaskOptions + [tmoRotate]
    else
      FProperties.CollisionMaskProperty.TransformChildrenMaskOptions :=
        FProperties.CollisionMaskProperty.TransformChildrenMaskOptions - [tmoRotate];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked then
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions + [cloTerrain]
    else
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions - [cloTerrain];
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloWaterClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskLayerOptionsCloWater.Checked then
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions + [cloWater]
    else
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions - [cloWater];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloSkyClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskLayerOptionsCloSky.Checked then
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions + [cloSky]
    else
      FProperties.CollisionMaskProperty.LayerOptions := FProperties.CollisionMaskProperty.LayerOptions - [cloSky];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoTestClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskOptionsCoTest.Checked then
      FProperties.CollisionMaskProperty.Options := FProperties.CollisionMaskProperty.Options + [coTest]
    else
      FProperties.CollisionMaskProperty.Options := FProperties.CollisionMaskProperty.Options - [coTest];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoWriteClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskOptionsCoWrite.Checked then
      FProperties.CollisionMaskProperty.Options := FProperties.CollisionMaskProperty.Options + [coWrite]
    else
      FProperties.CollisionMaskProperty.Options := FProperties.CollisionMaskProperty.Options - [coWrite];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoTestClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskChildrenOptionsCoTest.Checked then
      FProperties.CollisionMaskProperty.ChildrenOptions := FProperties.CollisionMaskProperty.ChildrenOptions + [coTest]
    else
      FProperties.CollisionMaskProperty.ChildrenOptions := FProperties.CollisionMaskProperty.ChildrenOptions - [coTest];
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoWriteClick(Sender: TObject);
begin
  if FProperties <> nil then
    if CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked then
      FProperties.CollisionMaskProperty.ChildrenOptions := FProperties.CollisionMaskProperty.ChildrenOptions + [coWrite]
    else
      FProperties.CollisionMaskProperty.ChildrenOptions :=
        FProperties.CollisionMaskProperty.ChildrenOptions - [coWrite];
  FChanged := True;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestTypeOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestTypeOption.ItemIndex of
      0:
        FProperties.CollisionMaskProperty.TestTypeOption := cttoNone;
      1:
        FProperties.CollisionMaskProperty.TestTypeOption := cttoPriority;
      2:
        FProperties.CollisionMaskProperty.TestTypeOption := cttoClassificationUnit;
      3:
        FProperties.CollisionMaskProperty.TestTypeOption := cttoBaseNameUnit;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestPriorityOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestPriorityOption.ItemIndex of
      0:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoNever;
      1:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoAlways;
      2:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoLess;
      3:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoLequal;
      4:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoEqual;
      5:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoGequal;
      6:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoGreater;
      7:
        FProperties.CollisionMaskProperty.TestPriorityOption := ctpoNotEqual;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestClassificationUnitOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex of
      0:
        FProperties.CollisionMaskProperty.TestClassificationUnitOption := ctuoAlways;
      1:
        FProperties.CollisionMaskProperty.TestClassificationUnitOption := ctuoNever;
      2:
        FProperties.CollisionMaskProperty.TestClassificationUnitOption := ctuoAlwaysWithList;
      3:
        FProperties.CollisionMaskProperty.TestClassificationUnitOption := ctuoNeverWithList;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskMaskClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FormCollisionMask.ClassCollisionMask := FProperties.CollisionMaskProperty.Mask;
    FormCollisionMask.ShowModal;
    if FormCollisionMask.Modified = True then
      FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCollisionMaskTestClassificationUnitListClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.CollisionMaskProperty.TestClassificationUnitList.Assign(
      ListBoxCollisionMaskTestClassificationUnitList.Items);
end;

procedure TFormProperties.ComboBoxCollisionMaskTestBaseNameUnitOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex of
      0:
        FProperties.CollisionMaskProperty.TestBaseNameUnitOption := ctuoAlways;
      1:
        FProperties.CollisionMaskProperty.TestBaseNameUnitOption := ctuoNever;
      2:
        FProperties.CollisionMaskProperty.TestBaseNameUnitOption := ctuoAlwaysWithList;
      3:
        FProperties.CollisionMaskProperty.TestBaseNameUnitOption := ctuoNeverWithList;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCollisionMaskTestBaseNameUnitListClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.CollisionMaskProperty.TestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
end;

procedure TFormProperties.CheckBoxActorPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.Enabled := CheckBoxActorPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxActorPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.ActorProperty.Static := CheckBoxActorPropertyStatic.Checked;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxActorPropertyRandomMeshNameClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.RandomMeshName := CheckBoxActorPropertyRandomMeshName.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxActorPropertyUseParentTLFToPositionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.UseParentTLFToPosition := CheckBoxActorPropertyUseParentTLFToPosition.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultMeshNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.DefaultMeshName := EditDefaultMeshName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLODActorNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.LODActorName := EditLODActorName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckListBoxActorPropertyUseableMeshesClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if FProperties.ActorProperty.CountUseableMeshes = 0 then Exit;
    FProperties.ActorProperty.UseableMesh[CheckListBoxActorPropertyUseableMeshes.ItemIndex] :=
      CheckListBoxActorPropertyUseableMeshes.Checked[CheckListBoxActorPropertyUseableMeshes.ItemIndex];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxMaterialPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MaterialProperty.Enabled := CheckBoxMaterialPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMaterialPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MaterialProperty.Static := CheckBoxMaterialPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxMeshMaterialsClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    ListBoxUseableMaterials.Clear;
    ListBoxUseableSummerMaterials.Clear;
    ListBoxUseableAutumnMaterials.Clear;
    ListBoxUseableWinterMaterials.Clear;
    ListBoxUseableSpringMaterials.Clear;
    if (ListBoxMeshMaterials.ItemIndex > -1) and (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
    begin
      LabelDefaultMaterialName.Enabled := True;
      EditDefaultMaterialName.Enabled := True;
      EditDefaultMaterialName.OnChange := nil;
      EditDefaultMaterialName.Text :=
        FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].DefaultMaterialName;
      EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
      LabelUseableMaterials.Enabled := True;
      CheckBoxRandomMaterialName.Enabled := True;
      CheckBoxRandomMaterialName.OnClick := nil;
      CheckBoxRandomMaterialName.Checked :=
        FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].RandomMaterialName;
      CheckBoxRandomMaterialName.OnClick := CheckBoxRandomMaterialNameClick;
      CheckBoxUseSeasonMaterial.Enabled := True;
      CheckBoxUseSeasonMaterial.OnClick := nil;
      CheckBoxUseSeasonMaterial.Checked :=
        FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseSeasonMaterial;
      CheckBoxUseSeasonMaterial.OnClick := CheckBoxUseSeasonMaterialClick;
      ListBoxUseableMaterials.Enabled := True;
      ButtonMaterialUseableMaterialsAdd.Enabled := True;
      ButtonMaterialUseableMaterialsRemove.Enabled := True;
      for I :=
        0 to FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableMaterials.Count - 1 do
        ListBoxUseableMaterials.Items[I] :=
          FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableMaterials[I];
      ListBoxUseableSummerMaterials.Enabled := True;
      ButtonUseableSummerMaterialsAdd.Enabled := True;
      ButtonUseableSummerMaterialsRemove.Enabled := True;
      for I :=
        0 to FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSummerMaterials.Count -
          1 do
        ListBoxUseableSummerMaterials.Items[I] :=
          FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSummerMaterials[I];
      ListBoxUseableAutumnMaterials.Enabled := True;
      ButtonUseableAutumnMaterialsAdd.Enabled := True;
      ButtonUseableAutumnMaterialsRemove.Enabled := True;
      for I :=
        0 to FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableAutumnMaterials.Count -
          1 do
        ListBoxUseableAutumnMaterials.Items[I] :=
          FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableAutumnMaterials[I];
      ListBoxUseableWinterMaterials.Enabled := True;
      ButtonUseableWinterMaterialsAdd.Enabled := True;
      ButtonUseableWinterMaterialsRemove.Enabled := True;
      for I :=
        0 to FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableWinterMaterials.Count -
          1 do
        ListBoxUseableWinterMaterials.Items[I] :=
          FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableWinterMaterials[I];
      ListBoxUseableSpringMaterials.Enabled := True;
      ButtonUseableSpringMaterialsAdd.Enabled := True;
      ButtonUseableSpringMaterialsRemove.Enabled := True;
      for I :=
        0 to FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSpringMaterials.Count -
          1 do
        ListBoxUseableSpringMaterials.Items[I] :=
          FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSpringMaterials[I];
    end;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.Enabled := CheckBoxStateMachinePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.Static := CheckBoxStateMachinePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditInitStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.StateMachineProperty.InitStateName := EditInitStateName.Text;
  FChanged := True;
end;

procedure TFormProperties.EditStateMachineAfterLoadNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.AfterLoadStateName := EditStateMachineAfterLoadName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineInLoadNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.InLoadStateName := EditStateMachineInLoadName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineBeforeSaveNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.BeforeSaveStateName := EditStateMachineBeforeSaveName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineTagChangedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.TagChangedStateName := EditStateMachineTagChangedStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxProgressOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxProgressOption.ItemIndex of
      0:
        FProperties.StateMachineProperty.ProgressOption := smpoVisible;
      1:
        FProperties.StateMachineProperty.ProgressOption := smpoAlways;
      2:
        FProperties.StateMachineProperty.ProgressOption := smpoActive;
      3:
        FProperties.StateMachineProperty.ProgressOption := smpoNever;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxProgressChildOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxProgressChildOption.ItemIndex of
      0:
        FProperties.StateMachineProperty.ProgressChildOption := smpcoHigherPriority;
      1:
        FProperties.StateMachineProperty.ProgressChildOption := smpcoLowerPriority;
      2:
        FProperties.StateMachineProperty.ProgressChildOption := smpcoAnyPriority;
      3:
        FProperties.StateMachineProperty.ProgressChildOption := smpcoNever;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.Interval := StrToIntDef(EditStateMachineInterval.Text, 0);
    EditStateMachineInterval.Text := IntToStr(FProperties.StateMachineProperty.Interval);
    FChanged := True;
  end;
end;

procedure TFormProperties.ProperitesChange(Sender: TObject);
begin
end;

procedure TFormProperties.CheckBoxMiniMapPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxMiniMapPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.ComboBoxMiniMapOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorAlphaChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorRedChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorGreenChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorBlueChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapSizeChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapWidthChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditMiniMapIconLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditInterfaceIconLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.MemoInterfaceIconHintChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxMovePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.Enabled := CheckBoxMovePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMovePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.Static := CheckBoxMovePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMoveStepIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.MoveStepInterval := StrToIntDef(EditMoveStepInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRotatePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.Enabled := CheckBoxRotatePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRotatePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.Static := CheckBoxRotatePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditTurnStepIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.TurnStepInterval := StrToIntDef(EditTurnStepInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.Enabled := CheckBoxFrameAnimationPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.Static := CheckBoxFrameAnimationPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultFrameAnimationNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.DefaultFrameAnimationName := EditDefaultFrameAnimationName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxDefaultFrameAnimationModeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxDefaultFrameAnimationMode.ItemIndex of
      0:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamNone;
      1:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamPlayOnce;
      2:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamLoop;
      3:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamBounceForward;
      4:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamBounceBackward;
      5:
        FProperties.FrameAnimationProperty.DefaultFrameAnimationMode := aamLoopBackward;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxFrameAnimationSynchronizeOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxFrameAnimationSynchronizeOption.ItemIndex of
      0:
        FProperties.FrameAnimationProperty.FrameAnimationSynchronizeOption := fasoInherited;
      1:
        FProperties.FrameAnimationProperty.FrameAnimationSynchronizeOption := fasoFrame;
      2:
        FProperties.FrameAnimationProperty.FrameAnimationSynchronizeOption := fasoAnimation;
      3:
        FProperties.FrameAnimationProperty.FrameAnimationSynchronizeOption := fasoNone;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxScalePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.Enabled := CheckBoxScalePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxScalePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.Static := CheckBoxScalePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.DefaultScale[0] := StrToFloatDef(EditDefaultScaleX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.DefaultScale[1] := StrToFloatDef(EditDefaultScaleY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.DefaultScale[2] := StrToFloatDef(EditDefaultScaleZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.RandomScale := CheckBoxRandomScale.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMinScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.MinScaleFactor := StrToFloatDef(EditMinScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMaxScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.MaxScaleFactor := StrToFloatDef(EditMaxScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.ScaleProperty.DefaultScaleFactor := StrToFloatDef(EditDefaultScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.Enabled := CheckBoxDirectionUpPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.Static := CheckBoxDirectionUpPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditDeltaAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.EditDefaultDirectionXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultDirection[0] := StrToFloatDef(EditDefaultDirectionX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultDirection[1] := StrToFloatDef(EditDefaultDirectionY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultDirection[2] := StrToFloatDef(EditDefaultDirectionZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultUp[0] := StrToFloatDef(EditDefaultUpX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultUp[1] := StrToFloatDef(EditDefaultUpY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultUp[2] := StrToFloatDef(EditDefaultUpZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDispersitionPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DispersitionProperty.Enabled := CheckBoxDispersitionPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDispersitionPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DispersitionProperty.Static := CheckBoxDispersitionPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomDispersitionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DispersitionProperty.RandomDispersition := CheckBoxRandomDispersition.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDispersitionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DispersitionProperty.DefaultDispersition := StrToFloatDef(EditDefaultDispersition.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMaxDispersitionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DispersitionProperty.MaxDispersition := StrToFloatDef(EditMaxDispersition.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxOffsetPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.Enabled := CheckBoxOffsetPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxOffsetPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.Static := CheckBoxOffsetPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.Offset[0] := StrToFloatDef(EditOffsetX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.Offset[1] := StrToFloatDef(EditOffsetY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.Offset[2] := StrToFloatDef(EditOffsetZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoOffsetClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoOffset := CheckBoxAutoOffset.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Enabled := CheckBoxAutoChildrenPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Static := CheckBoxAutoChildrenPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMeshAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxMeshChildrenMesh.Items.Add(S);
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Mesh.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMeshRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxMeshChildrenMesh.ItemIndex <> -1 then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Mesh.Delete(
        ListBoxMeshChildrenMesh.ItemIndex);
      ListBoxMeshChildrenMesh.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.ListBoxMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
    if (ListBoxMesh.ItemIndex > -1) and (ListBoxMesh.ItemIndex < ListBoxMesh.Count) then
    begin
      ListBoxMeshChildren.Clear;
      LabelChildren.Enabled := True;
      ListBoxMeshChildren.Enabled := True;
      ButtonMeshChildrenAdd.Enabled := True;
      ButtonMeshChildrenRemove.Enabled := True;
      EditChildrenBaseName.OnChange := nil;
      EditChildrenBaseName.Text := '';
      EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
      EditChildrenRaceName.OnChange := nil;
      EditChildrenRaceName.Text := '';
      EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
      EditChildrenDefaultMeshName.OnChange := nil;
      EditChildrenDefaultMeshName.Text := '';
      EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
      EditChildrenDefaultMaterialName.OnChange := nil;
      EditChildrenDefaultMaterialName.Text := '';
      EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
      EditChildrenStartStateName.OnChange := nil;
      EditChildrenStartStateName.Text := '';
      EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
      LabelChildrenBaseName.Enabled := False;
      EditChildrenBaseName.Enabled := False;
      LabelChildrenRaceName.Enabled := False;
      EditChildrenRaceName.Enabled := False;
      LabelChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMaterialName.Enabled := False;
      LabelChildrenStartStateName.Enabled := False;
      EditChildrenStartStateName.Enabled := False;
      if ListBoxMeshChildren.ItemIndex = -1 then
      begin
        CheckBoxChildrenRandomMeshName.Checked := False;
        CheckBoxChildrenRandomMaterialName.Checked := False;
        CheckBoxChildrenUseable.Checked := False;
        CheckBoxChildrenRandomMeshName.Enabled := False;
        CheckBoxChildrenRandomMaterialName.Enabled := False;
        CheckBoxChildrenUseable.Enabled := False;
      end;
      LabelOption.Enabled := False;
      ComboBoxChildrenOption.ItemIndex := -1;
      ComboBoxChildrenOption.Enabled := False;
      ListBoxMeshChildrenMesh.Clear;
      ListBoxMeshChildrenMaterial.Clear;
      LabelChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMaterial.Enabled := False;
      ButtonMeshChildrenMeshAdd.Enabled := False;
      ButtonMeshChildrenMaterialAdd.Enabled := False;
      ButtonMeshChildrenMeshRemove.Enabled := False;
      ButtonMeshChildrenMaterialRemove.Enabled := False;
      for I := 0 to FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Children.Count - 1 do
        ListBoxMeshChildren.Items[I] := IntToStr(I);
    end;
end;

procedure TFormProperties.CheckBoxSelectionPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.Enabled := CheckBoxSelectionPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.Static := CheckBoxSelectionPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxSelectionOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxSelectionOption.ItemIndex of
      0:
        FProperties.SelectionProperty.SelectionOption := stoCircle;
      1:
        FProperties.SelectionProperty.SelectionOption := stoTexture;
      2:
        FProperties.SelectionProperty.SelectionOption := stoBox;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionSizeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionSize := StrToFloatDef(EditSelectionSize.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionOffsetYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionOffsetY := StrToFloatDef(EditSelectionOffsetY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionAutoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionAutoScale := CheckBoxSelectionAutoScale.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionTerrainCollideClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionTerrainCollide := CheckBoxSelectionTerrainCollide.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionWidthChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionWidth := StrToFloatDef(EditSelectionWidth.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorAlphaChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionColor.Alpha := StrToFloatDef(EditSelectionColorAlpha.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorRedChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionColor.Red := StrToFloatDef(EditSelectionColorRed.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorGreenChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionColor.Green := StrToFloatDef(EditSelectionColorGreen.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorBlueChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SelectionProperty.SelectionColor.Blue := StrToFloatDef(EditSelectionColorBlue.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DecalProperty.Enabled := CheckBoxDecalPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DecalProperty.Static := CheckBoxDecalPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomDecalClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DecalProperty.RandomDecal := CheckBoxRandomDecal.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDecalNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DecalProperty.DefaultDecalName := EditDefaultDecalName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxDecalLibraryNamesClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.DecalProperty.DecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
end;

procedure TFormProperties.EditSightNightDistanceChange(Sender: TObject);
begin
end;

procedure TFormProperties.CheckBoxCmdsPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Enabled := CheckBoxCmdsPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdsPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Static := CheckBoxCmdsPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultCmdChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds.DefaultCmdIndex := StrToInt(EditDefaultCmd.Text);
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCmdClick(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxCmd.ItemIndex > -1) and (ListBoxCmd.ItemIndex < ListBoxCmd.Count) then
      CmdEnabled;
end;

procedure TFormProperties.EditCmdNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxCmd.ItemIndex <> -1 then
    begin
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Name := EditCmdName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.EditCmdIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ID := StrToIntDef(EditCmdID.Text, 0);
    EditCmdID.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ID);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditButtonNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ButtonName := EditButtonName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdAddClick(Sender: TObject);
var
  I: Integer;
  S: string;
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds.Add;
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FProperties.CmdsProperty.Cmds[FProperties.CmdsProperty.Cmds.Count - 1].Name := S;
      ListBoxCmd.Clear;
      for I := 0 to FProperties.CmdsProperty.Cmds.Count - 1 do
        ListBoxCmd.Items.Add(FProperties.CmdsProperty.Cmds[I].Name);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds.Delete(ListBoxCmd.ItemIndex);
    ListBoxCmd.Clear;
    for I := 0 to FProperties.CmdsProperty.Cmds.Count - 1 do
      ListBoxCmd.Items.Add(FProperties.CmdsProperty.Cmds[I].Name);
    CmdDisabled;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdEnableClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Enable := CheckBoxCmdEnable.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdVisibleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Visible := CheckBoxCmdVisible.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetFriendUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetFriendUnit := CheckBoxCmdNeedTargetFriendUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetEnemyUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetEnemyUnit := CheckBoxCmdNeedTargetEnemyUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
    FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetTerrain := CheckBoxCmdNeedTargetTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetWater := CheckBoxCmdNeedTargetWater.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetSky := CheckBoxCmdNeedTargetSky.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdHasChildrenClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].HasChildren := CheckBoxCmdHasChildren.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdParentIndexChange(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxCmd.ItemIndex <> -1 then
    begin
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ParentIndex := StrToIntDef(EditCmdParentIndex.Text, 0);
      EditCmdParentIndex.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].ParentIndex);
      FChanged := True;
    end;
end;

procedure TFormProperties.EditCmdPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxCmd.ItemIndex <> -1 then
    begin
      FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Priority := StrToIntDef(EditCmdPriority.Text, 0);
      EditCmdPriority.Text := IntToStr(FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Priority);
      FChanged := True;
    end;
end;

procedure TFormProperties.MemoCmdHintChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Hint := MemoCmdHint.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.MemoCmdDescriptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].Description := MemoCmdDescription.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdHotKeyChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].HotKey := EditCmdHotKey.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].StateName := EditCmdStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxChildrenRandomMeshNameClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      CheckBoxChildrenRandomMeshName.Checked := False;
      Exit;
    end;
    FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).RandomMeshName :=
      CheckBoxChildrenRandomMeshName.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenAddClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Add;
    ListBoxMeshChildren.Items.Add(IntToStr(FProperties.AutoChildrenProperty.Get(
      ListBoxMesh.ItemIndex).Children.Count - 1));
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FChanged := True;
    FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Delete(ListBoxMeshChildren.ItemIndex);
    ListBoxMeshChildren.DeleteSelected;
    ListBoxMeshChildren.Clear;
    for I := 0 to FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Children.Count - 1 do
      ListBoxMeshChildren.Items[I] := IntToStr(I);
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      EditChildrenBaseName.OnChange := nil;
      EditChildrenBaseName.Text := '';
      EditChildrenBaseName.OnChange := EditChildrenBaseName.OnChange;
      EditChildrenRaceName.OnChange := nil;
      EditChildrenRaceName.Text := '';
      EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
      EditChildrenDefaultMeshName.OnChange := nil;
      EditChildrenDefaultMeshName.Text := '';
      EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
      EditChildrenDefaultMaterialName.OnChange := nil;
      EditChildrenDefaultMaterialName.Text := '';
      EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
      EditChildrenStartStateName.OnChange := nil;
      EditChildrenStartStateName.Text := '';
      EditChildrenStartStateName.OnChange := EditChildrenStartStateName.OnChange;
      LabelChildrenBaseName.Enabled := False;
      LabelChildrenRaceName.Enabled := False;
      EditChildrenBaseName.Enabled := False;
      EditChildrenRaceName.Enabled := False;
      LabelChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMaterialName.Enabled := False;
      LabelChildrenStartStateName.Enabled := False;
      EditChildrenStartStateName.Enabled := False;
      CheckBoxChildrenRandomMeshName.Checked := False;
      CheckBoxChildrenRandomMeshName.Enabled := False;
      CheckBoxChildrenRandomMaterialName.Checked := False;
      CheckBoxChildrenRandomMaterialName.Enabled := False;
      CheckBoxChildrenUseable.Checked := False;
      CheckBoxChildrenUseable.Enabled := False;
      LabelOption.Enabled := False;
      ComboBoxChildrenOption.ItemIndex := -1;
      ComboBoxChildrenOption.Enabled := False;
      ListBoxMeshChildrenMesh.Clear;
      ListBoxMeshChildrenMaterial.Clear;
      LabelChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMaterial.Enabled := False;
      ButtonMeshChildrenMeshAdd.Enabled := False;
      ButtonMeshChildrenMaterialAdd.Enabled := False;
      ButtonMeshChildrenMeshRemove.Enabled := False;
      ButtonMeshChildrenMaterialRemove.Enabled := False;
    end;
  end;
end;

procedure TFormProperties.ListBoxMeshChildrenClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      LabelChildrenBaseName.Enabled := True;
      EditChildrenBaseName.OnChange := nil;
      EditChildrenBaseName.Text :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).BaseName;
      EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
      EditChildrenBaseName.Enabled := True;
      LabelChildrenRaceName.Enabled := True;
      EditChildrenRaceName.OnChange := nil;
      EditChildrenRaceName.Text :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).RaceName;
      EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
      EditChildrenRaceName.Enabled := True;
      LabelChildrenDefaultMeshName.Enabled := True;
      EditChildrenDefaultMeshName.OnChange := nil;
      EditChildrenDefaultMeshName.Text :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).DefaultMeshName;
      EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
      EditChildrenDefaultMeshName.Enabled := True;
      LabelChildrenDefaultMaterialName.Enabled := True;
      EditChildrenDefaultMaterialName.OnChange := nil;
      EditChildrenDefaultMaterialName.Text := FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).DefaultMaterialName;
      EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
      EditChildrenDefaultMaterialName.Enabled := True;
      LabelChildrenStartStateName.Enabled := True;
      EditChildrenStartStateName.OnChange := nil;
      EditChildrenStartStateName.Text :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).StartStateName;
      EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
      EditChildrenStartStateName.Enabled := True;
      CheckBoxChildrenRandomMeshName.Enabled := True;
      CheckBoxChildrenRandomMeshName.OnClick := nil;
      CheckBoxChildrenRandomMeshName.Checked :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).RandomMeshName;
      CheckBoxChildrenRandomMeshName.OnClick := CheckBoxChildrenRandomMeshNameClick;
      CheckBoxChildrenRandomMaterialName.Enabled := True;
      CheckBoxChildrenRandomMaterialName.OnClick := nil;
      CheckBoxChildrenRandomMaterialName.Checked := FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).RandomMaterialName;
      CheckBoxChildrenRandomMaterialName.OnClick := CheckBoxChildrenRandomMaterialNameClick;
      CheckBoxChildrenUseable.Enabled := True;
      CheckBoxChildrenUseable.OnClick := nil;
      CheckBoxChildrenUseable.Checked :=
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Useable;
      CheckBoxChildrenUseable.OnClick := CheckBoxChildrenUseableClick;
      LabelOption.Enabled := True;
      ComboBoxChildrenOption.Enabled := True;
      ComboBoxChildrenOption.OnChange := nil;
      case FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Option of
        0:
          ComboBoxChildrenOption.ItemIndex := 0;
        1:
          ComboBoxChildrenOption.ItemIndex := 1;
        2:
          ComboBoxChildrenOption.ItemIndex := 2;
      end;
      ComboBoxChildrenOption.OnChange := ComboBoxChildrenOptionChange;
      LabelChildrenMesh.Enabled := True;
      ListBoxMeshChildrenMesh.Enabled := True;
      ListBoxMeshChildrenMesh.Clear;
      ListBoxMeshChildrenMaterial.Enabled := True;
      ListBoxMeshChildrenMaterial.Clear;
      ButtonMeshChildrenMeshAdd.Enabled := True;
      ButtonMeshChildrenMaterialAdd.Enabled := True;
      ButtonMeshChildrenMeshRemove.Enabled := True;
      ButtonMeshChildrenMaterialRemove.Enabled := True;
      for I := 0 to FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).Mesh.Count - 1 do
        ListBoxMeshChildrenMesh.Items[I] :=
          FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Mesh[I];
      for I := 0 to FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).Materials.Count - 1 do
        ListBoxMeshChildrenMaterial.Items[I] :=
          FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Materials[I];
    end;
end;

procedure TFormProperties.EditChildrenBaseNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).BaseName :=
        EditChildrenBaseName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.EditChildrenDefaultMeshNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).DefaultMeshName := EditChildrenDefaultMeshName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.EditChildrenStartStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).StartStateName :=
        EditChildrenStartStateName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.CheckBoxChildrenUseableClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      CheckBoxChildrenRandomMeshName.Checked := False;
      CheckBoxChildrenRandomMaterialName.Checked := False;
      Exit;
    end;
  FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Useable :=
    CheckBoxChildrenUseable.Checked;
  FChanged := True;
end;

procedure TFormProperties.ComboBoxChildrenOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxChildrenOption.ItemIndex of
      0:
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Option := 0;
      1:
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Option := 1;
      2:
        FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Option := 2;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableMaterials.Items.Add(S);
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.EditDefaultMaterialNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshMaterials.ItemIndex > -1) and (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].DefaultMaterialName :=
        EditDefaultMaterialName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.CheckBoxRandomMaterialNameClick(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshMaterials.ItemIndex > -1) and (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].RandomMaterialName :=
        CheckBoxRandomMaterialName.Checked;
      FChanged := True;
    end;
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxUseableMaterials.ItemIndex <> -1 then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableMaterials.Delete(
        ListBoxUseableMaterials.ItemIndex);
      ListBoxUseableMaterials.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.EditStateMachineLoadFromFileChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.StateMachine.FileScript := EditStateMachineLoadFromFile.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyActiveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.Active := CheckBoxStateMachinePropertyActive.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ObjectItemPropertyOpenFileClick(Sender: TObject);
var
  Path: string;
begin
  if FProperties <> nil then
    if OpenDialogProperty.Execute then
    begin
      FFileName := OpenDialogProperty.FileName;
      Path := ExtractFilePath(Application.ExeName);
      if Pos(FFileName, Path) >= 0 then
        Delete(FFileName, 1, Length(Path));
      FFileName := '.\' + FFileName;
      FProperties.LoadFromFile(FFileName);
      SetClassProperties(FProperties);
    end;
end;

procedure TFormProperties.ObjectItemPropertySaveAsClick(Sender: TObject);
begin
  if FProperties <> nil then
    SaveAs;
end;

procedure TFormProperties.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FProperties <> nil then
    if (FChanged = True) and (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
      if FFileName = '' then
        SaveAs
      else
        Save;
end;

procedure TFormProperties.EditMainPropertyBaseNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.BaseName := EditMainPropertyBaseName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPlayerNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.PlayerName := EditMainPropertyPlayerName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyPlayableObjectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.PlayableObject := CheckBoxMainPropertyPlayableObject.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyTargetObjectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MainProperty.TargetObject := CheckBoxMainPropertyTargetObject.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStringPropertyCategorieNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StringProperty.CategorieName := EditStringPropertyCategorieName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStringPropertyStringTagChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StringProperty.StringTag :=
      StrToIntDef(EditStringPropertyStringTag.Text, FProperties.StringProperty.StringTag);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomPitchAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.RandomPitchAngle := CheckBoxRandomPitchAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultPitchAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultPitchAngle :=
      StrToFloatDef(EditDirectionUpPropertyDefaultPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionPropertyDeltaPitchAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DeltaPitchAngle :=
      StrToFloatDef(EditDefaultDirectionPropertyDeltaPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomRollAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.RandomRollAngle := CheckBoxDirectionUpPropertyRandomRollAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultRollAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultRollAngle := StrToFloatDef(EditDirectionUpPropertyDefaultRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaRollAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DeltaRollAngle := StrToFloatDef(EditDirectionUpPropertyDeltaRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomTurnAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.RandomTurnAngle := CheckBoxDirectionUpPropertyRandomTurnAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultTurnAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DefaultTurnAngle := StrToFloatDef(EditDirectionUpPropertyDefaultTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaTurnAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DirectionUpProperty.DeltaTurnAngle := StrToFloatDef(EditDirectionUpPropertyDeltaTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoPlateauTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoPlateauTerrain := CheckBoxAutoPlateauTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenRaceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).RaceName :=
        EditChildrenRaceName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetUnit := CheckBoxCmdNeedTargetUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetPlayableUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetPlayableUnit :=
      CheckBoxCmdNeedTargetPlayableUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMoveStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.MoveStep := StrToFloatDef(EditMoveStep.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditTurnStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.TurnStep := StrToFloatDef(EditTurnStep.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditPropertyDesignInitStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.StateMachineProperty.DesignInitStateName := EditPropertyDesignInitStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditAutoPlateauTerrainRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoPlateauTerrainRadius := StrToFloatDef(EditAutoPlateauTerrainRadius.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonAutoChildrenPropertyAddMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Add;
    ListBoxMesh.Clear;
    for I := 0 to FProperties.AutoChildrenProperty.Count - 1 do
      ListBoxMesh.Items.Add(IntToStr(I));
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonAutoChildrenPropertyRemoveMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Delete(ListBoxMesh.ItemIndex);
    ListBoxMesh.Clear;
    for I := 0 to FProperties.AutoChildrenProperty.Count - 1 do
      ListBoxMesh.Items.Add(IntToStr(I));
    FChanged := True;
    ListBoxMeshChildren.Clear;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := '';
    EditChildrenBaseName.OnChange := EditChildrenBaseName.OnChange;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := '';
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := '';
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := '';
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := '';
    EditChildrenStartStateName.OnChange := EditChildrenStartStateName.OnChange;
    LabelChildrenBaseName.Enabled := False;
    LabelChildrenRaceName.Enabled := False;
    EditChildrenBaseName.Enabled := False;
    EditChildrenRaceName.Enabled := False;
    LabelChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMaterialName.Enabled := False;
    LabelChildrenStartStateName.Enabled := False;
    EditChildrenStartStateName.Enabled := False;
    CheckBoxChildrenRandomMeshName.Checked := False;
    CheckBoxChildrenRandomMeshName.Enabled := False;
    CheckBoxChildrenRandomMaterialName.Checked := False;
    CheckBoxChildrenRandomMaterialName.Enabled := False;
    CheckBoxChildrenUseable.Checked := False;
    CheckBoxChildrenUseable.Enabled := False;
    LabelOption.Enabled := False;
    ComboBoxChildrenOption.ItemIndex := -1;
    ComboBoxChildrenOption.Enabled := False;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Clear;
    LabelChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMaterial.Enabled := False;
    ButtonMeshChildrenMeshAdd.Enabled := False;
    ButtonMeshChildrenMaterialAdd.Enabled := False;
    ButtonMeshChildrenMeshRemove.Enabled := False;
    ButtonMeshChildrenMaterialRemove.Enabled := False;
  end;
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsAddClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.MaterialProperty.MeshMaterialsAdd;
    FChanged := True;
    ListBoxMeshMaterials.Clear;
    for I := 0 to FProperties.MaterialProperty.MeshMaterialsCount - 1 do
      ListBoxMeshMaterials.Items.Add(IntToStr(I));
  end;
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MaterialProperty.MeshMaterialsRemove(ListBoxMeshMaterials.ItemIndex);
    ClassProperties := FProperties;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonActorPropertyAddMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.UseableMesh[FProperties.ActorProperty.CountUseableMeshes] := False;
    FChanged := True;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.ActorProperty.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.ActorProperty.UseableMesh[I];
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
  end;
end;

procedure TFormProperties.ButtonActorPropertyRemoveMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.ActorProperty.RemoveUseableMesh(CheckListBoxActorPropertyUseableMeshes.ItemIndex);
    FChanged := True;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.ActorProperty.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.ActorProperty.UseableMesh[I];
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
  end;
end;

procedure TFormProperties.EditCollisionMaskRotateChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.Rotate := StrToIntDef(EditCollisionMaskRotate.Text, 0);
    EditCollisionMaskRotate.Text := IntToStr(FProperties.CollisionMaskProperty.Rotate);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyAutoDestroyDecalClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.DecalProperty.AutoDestroyDecal := CheckBoxDecalPropertyAutoDestroyDecal.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdsPropertyStateRunClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].StateRun := CheckBoxCmdsPropertyStateRun.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationSwitchChildrenClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.FrameAnimationSwitchChildren := CheckBoxFrameAnimationSwitchChildren.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.DisabledBaseFields;
begin
  if FProperties <> nil then
  begin
    CheckBoxMainPropertyEnabled.Enabled := False;
    CheckBoxMainPropertyStatic.Enabled := False;
    LabelMainPropertyCustomName.Enabled := False;
    EditMainPropertyCustomName.Enabled := False;
    LabelMainPropertyRaceName.Enabled := False;
    EditMainPropertyRaceName.Enabled := False;
    LabelMainPropertyBaseName.Enabled := False;
    EditMainPropertyBaseName.Enabled := False;
    LabelMainPropertyPriority.Enabled := False;
    EditMainPropertyPriority.Enabled := False;
    LabelMainPropertyPlayerID.Enabled := False;
    EditMainPropertyPlayerID.Enabled := False;
    LabelMainPropertyPlayerName.Enabled := False;
    EditMainPropertyPlayerName.Enabled := False;
    CheckBoxDebugPropertyEnabled.Enabled := False;
    CheckBoxDebugPropertyStatic.Enabled := False;
    CheckBoxDesignPropertyEnabled.Enabled := False;
    CheckBoxDesignPropertyStatic.Enabled := False;
    CheckBoxStringPropertyEnabled.Enabled := False;
    CheckBoxStringPropertyStatic.Enabled := False;
    CheckBoxCollisionMaskPropertyEnabled.Enabled := False;
    CheckBoxCollisionMaskPropertyStatic.Enabled := False;
    CheckBoxActorPropertyEnabled.Enabled := False;
    CheckBoxActorPropertyStatic.Enabled := False;
    CheckBoxMaterialPropertyEnabled.Enabled := False;
    CheckBoxMaterialPropertyStatic.Enabled := False;
    CheckBoxStateMachinePropertyEnabled.Enabled := False;
    CheckBoxStateMachinePropertyStatic.Enabled := False;
    CheckBoxMiniMapPropertyEnabled.Enabled := False;
    CheckBoxMiniMapPropertyStatic.Enabled := False;
    CheckBoxInterfaceIconPropertyEnabled.Enabled := False;
    CheckBoxInterfaceIconPropertyStatic.Enabled := False;
    CheckBoxMovePropertyEnabled.Enabled := False;
    CheckBoxMovePropertyStatic.Enabled := False;
    CheckBoxRotatePropertyEnabled.Enabled := False;
    CheckBoxRotatePropertyStatic.Enabled := False;
    CheckBoxFrameAnimationPropertyEnabled.Enabled := False;
    CheckBoxFrameAnimationPropertyStatic.Enabled := False;
    CheckBoxScalePropertyEnabled.Enabled := False;
    CheckBoxScalePropertyStatic.Enabled := False;
    CheckBoxDirectionUpPropertyEnabled.Enabled := False;
    CheckBoxDirectionUpPropertyStatic.Enabled := False;
    CheckBoxDispersitionPropertyEnabled.Enabled := False;
    CheckBoxDispersitionPropertyStatic.Enabled := False;
    CheckBoxDispersitionPropertyStatic.Enabled := False;
    CheckBoxOffsetPropertyEnabled.Enabled := False;
    CheckBoxOffsetPropertyStatic.Enabled := False;
    CheckBoxAutoChildrenPropertyEnabled.Enabled := False;
    CheckBoxAutoChildrenPropertyStatic.Enabled := False;
    CheckBoxSelectionPropertyEnabled.Enabled := False;
    CheckBoxSelectionPropertyStatic.Enabled := False;
    CheckBoxDecalPropertyEnabled.Enabled := False;
    CheckBoxDecalPropertyStatic.Enabled := False;
    CheckBoxCmdsPropertyEnabled.Enabled := False;
    CheckBoxCmdsPropertyStatic.Enabled := False;
    CheckBoxSoundPropertyEnabled.Enabled := False;
    CheckBoxSoundPropertyStatic.Enabled := False;
    CheckBoxCollisionMeshPropertyEnabled.Enabled := False;
    CheckBoxCollisionMeshPropertyStatic.Enabled := False;
    CheckBoxPFXPropertyEnabled.Enabled := False;
    CheckBoxPFXPropertyStatic.Enabled := False;
  end;
end;

procedure TFormProperties.EnabledBaseFields;
begin
  if FProperties <> nil then
  begin
    CheckBoxMainPropertyEnabled.Enabled := True;
    CheckBoxMainPropertyStatic.Enabled := True;
    LabelMainPropertyCustomName.Enabled := True;
    EditMainPropertyCustomName.Enabled := True;
    LabelMainPropertyRaceName.Enabled := True;
    EditMainPropertyRaceName.Enabled := True;
    LabelMainPropertyBaseName.Enabled := True;
    EditMainPropertyBaseName.Enabled := True;
    LabelMainPropertyPriority.Enabled := True;
    EditMainPropertyPriority.Enabled := True;
    LabelMainPropertyPlayerID.Enabled := True;
    EditMainPropertyPlayerID.Enabled := True;
    LabelMainPropertyPlayerName.Enabled := True;
    EditMainPropertyPlayerName.Enabled := True;
    CheckBoxDebugPropertyEnabled.Enabled := True;
    CheckBoxDebugPropertyStatic.Enabled := True;
    CheckBoxDesignPropertyEnabled.Enabled := True;
    CheckBoxDesignPropertyStatic.Enabled := True;
    CheckBoxStringPropertyEnabled.Enabled := True;
    CheckBoxStringPropertyStatic.Enabled := True;
    CheckBoxCollisionMaskPropertyEnabled.Enabled := True;
    CheckBoxCollisionMaskPropertyStatic.Enabled := True;
    CheckBoxActorPropertyEnabled.Enabled := True;
    CheckBoxActorPropertyStatic.Enabled := True;
    CheckBoxMaterialPropertyEnabled.Enabled := True;
    CheckBoxMaterialPropertyStatic.Enabled := True;
    CheckBoxStateMachinePropertyEnabled.Enabled := True;
    CheckBoxStateMachinePropertyStatic.Enabled := True;
    CheckBoxMiniMapPropertyEnabled.Enabled := True;
    CheckBoxMiniMapPropertyStatic.Enabled := True;
    CheckBoxInterfaceIconPropertyEnabled.Enabled := True;
    CheckBoxInterfaceIconPropertyStatic.Enabled := True;
    CheckBoxMovePropertyEnabled.Enabled := True;
    CheckBoxMovePropertyStatic.Enabled := True;
    CheckBoxRotatePropertyEnabled.Enabled := True;
    CheckBoxRotatePropertyStatic.Enabled := True;
    CheckBoxFrameAnimationPropertyEnabled.Enabled := True;
    CheckBoxFrameAnimationPropertyStatic.Enabled := True;
    CheckBoxScalePropertyEnabled.Enabled := True;
    CheckBoxScalePropertyStatic.Enabled := True;
    CheckBoxDirectionUpPropertyEnabled.Enabled := True;
    CheckBoxDirectionUpPropertyStatic.Enabled := True;
    CheckBoxDispersitionPropertyEnabled.Enabled := True;
    CheckBoxDispersitionPropertyStatic.Enabled := True;
    CheckBoxDispersitionPropertyStatic.Enabled := True;
    CheckBoxOffsetPropertyEnabled.Enabled := True;
    CheckBoxOffsetPropertyStatic.Enabled := True;
    CheckBoxAutoChildrenPropertyEnabled.Enabled := True;
    CheckBoxAutoChildrenPropertyStatic.Enabled := True;
    CheckBoxSelectionPropertyEnabled.Enabled := True;
    CheckBoxSelectionPropertyStatic.Enabled := True;
    CheckBoxDecalPropertyEnabled.Enabled := True;
    CheckBoxDecalPropertyStatic.Enabled := True;
    CheckBoxCmdsPropertyEnabled.Enabled := True;
    CheckBoxCmdsPropertyStatic.Enabled := True;
    CheckBoxSoundPropertyEnabled.Enabled := True;
    CheckBoxSoundPropertyStatic.Enabled := True;
    CheckBoxCollisionMeshPropertyEnabled.Enabled := True;
    CheckBoxCollisionMeshPropertyStatic.Enabled := True;
    CheckBoxPFXPropertyEnabled.Enabled := True;
    CheckBoxPFXPropertyStatic.Enabled := True;
  end;
end;

procedure TFormProperties.EditDefaultFrameAnimationCyclesChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.DefaultFrameAnimationCycles := EditDefaultFrameAnimationCycles.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditFrameAnimationCyclesLibNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.FrameAnimationCyclesLibName := EditFrameAnimationCyclesLibName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.RandomOffsetFrameAnimation :=
      TXAnimationControllerSwitchAnimation(ComboBoxRandomOffsetFrameAnimation.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationCyclesChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FrameAnimationProperty.RandomOffsetFrameAnimationCycles :=
      TXAnimationControllerSwitchAnimation(ComboBoxRandomOffsetFrameAnimationCycles.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditEpsilonDistanceChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.EpsilonDistance := StrToFloatDef(EditEpsilonDistance.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditEpsilonAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.EpsilonAngle := StrToFloatDef(EditEpsilonAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.VirtualUp[0] := StrToFloatDef(EditVirtualUpX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.VirtualUp[1] := StrToFloatDef(EditVirtualUpY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.RotateProperty.VirtualUp[2] := StrToFloatDef(EditVirtualUpZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.VirtualDirection[0] := StrToFloatDef(EditVirtualDirectionX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.VirtualDirection[1] := StrToFloatDef(EditVirtualDirectionY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.MoveProperty.VirtualDirection[2] := StrToFloatDef(EditVirtualDirectionZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.SoundLibraryName := EditSoundLibraryName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSoundPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.Enabled := CheckBoxSoundPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSoundPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.Static := CheckBoxSoundPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetArrowLineClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetArrowLine := CheckBoxCmdNeedTargetArrowLine.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetStretchLineClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CmdsProperty.Cmds[ListBoxCmd.ItemIndex].NeedTargetStretchLine :=
      CheckBoxCmdNeedTargetStretchLine.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxOffsetCollideOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.OffsetCollideOption := ComboBoxOffsetCollideOption.ItemIndex;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseSeasonMaterialClick(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshMaterials.ItemIndex > -1) and (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseSeasonMaterial :=
        CheckBoxUseSeasonMaterial.Checked;
      FChanged := True;
    end;
end;

procedure TFormProperties.ButtonUseableSummerMaterialsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableSummerMaterials.Items.Add(S);
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSummerMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableSummerMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxUseableSummerMaterials.ItemIndex <> -1 then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSummerMaterials.Delete(
        ListBoxUseableSummerMaterials.ItemIndex);
      ListBoxUseableSummerMaterials.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableAutumnMaterials.Items.Add(S);
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableAutumnMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxUseableAutumnMaterials.ItemIndex <> -1 then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableAutumnMaterials.Delete(
        ListBoxUseableAutumnMaterials.ItemIndex);
      ListBoxUseableAutumnMaterials.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.ButtonUseableWinterMaterialsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableWinterMaterials.Items.Add(S);
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableWinterMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableWinterMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxUseableWinterMaterials.ItemIndex <> -1 then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableWinterMaterials.Delete(
        ListBoxUseableWinterMaterials.ItemIndex);
      ListBoxUseableWinterMaterials.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.ButtonUseableSpringMaterialsAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableSpringMaterials.Items.Add(S);
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSpringMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableSpringMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxUseableSpringMaterials.ItemIndex <> -1 then
    begin
      FProperties.MaterialProperty.MeshMaterial[ListBoxMeshMaterials.ItemIndex].UseableSpringMaterials.Delete(
        ListBoxUseableSpringMaterials.ItemIndex);
      ListBoxUseableSpringMaterials.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.Enabled := CheckBoxCollisionMeshPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.Static := CheckBoxCollisionMeshPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDetectionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.Detection := CheckBoxDetection.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRayCastIntersectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.RayCastIntersect := CheckBoxRayCastIntersect.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.Priority := StrToIntDef(EditPriority.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingModeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.BoundingMode := ComboBoxBoundingMode.ItemIndex;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingDataChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.BoundingData := ComboBoxBoundingData.ItemIndex;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingSpaceChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.BoundingSpace := ComboBoxBoundingSpace.ItemIndex;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMin[0] := StrToFloatDef(EditCustomBoundingAABBMinX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMin[1] := StrToFloatDef(EditCustomBoundingAABBMinY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMin[2] := StrToFloatDef(EditCustomBoundingAABBMinZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMax[0] := StrToFloatDef(EditCustomBoundingAABBMaxX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMax[1] := StrToFloatDef(EditCustomBoundingAABBMaxY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingAABBMax[2] := StrToFloatDef(EditCustomBoundingAABBMaxZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditUncollideDeltaRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UncollideDelta := StrToFloatDef(EditUncollideDeltaRadius.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingSphereChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CustomBoundingSphere := StrToFloatDef(EditCustomBoundingSphere.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollidedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CollidedStateName := EditCollidedStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditUncollidedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UncollidedStateName := EditUncollidedStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseCustAABBinSPClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UseCustAABBinSP := CheckBoxUseCustAABBinSP.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshUseCameraCollClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UseCameraCollision := CheckBoxCollisionMeshUseCameraColl.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenDefaultMaterialNameChange(Sender: TObject);
begin
  if FProperties <> nil then
    if (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
        ListBoxMeshChildren.ItemIndex).DefaultMaterialName := EditChildrenDefaultMaterialName.Text;
      FChanged := True;
    end;
end;

procedure TFormProperties.CheckBoxChildrenRandomMaterialNameClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      CheckBoxChildrenRandomMaterialName.Checked := False;
      Exit;
    end;
    FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(
      ListBoxMeshChildren.ItemIndex).RandomMaterialName := CheckBoxChildrenRandomMaterialName.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMaterialAddClick(Sender: TObject);
var
  S: string;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxMeshChildrenMaterial.Items.Add(S);
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Materials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMaterialRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
    if ListBoxMeshChildrenMaterial.ItemIndex <> -1 then
    begin
      FProperties.AutoChildrenProperty.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).Materials.Delete(
        ListBoxMeshChildrenMaterial.ItemIndex);
      ListBoxMeshChildrenMaterial.DeleteSelected;
      FChanged := True;
    end;
end;

procedure TFormProperties.EditSoundSourceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.SoundSourceName := EditSoundSourceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.SoundRadius := StrToFloatDef(EditSoundRadius.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundVolumeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.SoundProperty.SoundVolume := StrToFloatDef(EditSoundVolume.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.Enabled := CheckBoxPFXPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.Static := CheckBoxPFXPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibSourceIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.LibSourceID := StrToIntDef(EditLibSourceID.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibSourceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.LibSourceName := EditLibSourceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibManagerNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.LibManagerName := EditLibManagerName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonEditFrameAnimationCyclesListClick(Sender: TObject);
begin
  if FProperties <> nil then
    if FAnimationsLibrary <> nil then
    begin
      FormAnimationCycles.AnimationCyclesList :=
        FAnimationsLibrary.AnimationCyclesListName[FProperties.FrameAnimationProperty.FrameAnimationCyclesLibName];
      if FormAnimationCycles.AnimationCyclesList <> nil then
      begin
        FormAnimationCycles.ShowModal;
        Exit;
      end;
    end;
  ShowMessage('Unknown animations library name or no library reference');
end;

procedure TFormProperties.CheckBoxAutoNormalizeTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoNormalizeTerrain := CheckBoxAutoNormalizeTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoDirectToCenterClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoDirectToCenter := CheckBoxAutoDirectToCenter.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoExtClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.OffsetProperty.AutoExt := CheckBoxAutoExt.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCIEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIEnabled := CheckBoxCIEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCIMovableClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIMovable := CheckBoxCIMovable.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMassChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIMass := StrToFloatDef(EditCIMass.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIIntersectRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIIntersectRadius := StrToFloatDef(EditCIIntersectRadius.Text, 0.08);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMaxDistKoefChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIMaxDistKoef := StrToFloatDef(EditCIMaxDistKoef.Text, 1.5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIDeltaStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIDeltaStep := StrToFloatDef(EditCIDeltaStep.Text, 0.01);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIRotationSpeedChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIRotationSpeed := StrToFloatDef(EditCIRotationSpeed.Text, 5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIStuckAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIStuckAngle := StrToFloatDef(EditCIStuckAngle.Text, 0.5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIEpsilonAngle := StrToFloatDef(EditCIEpsilonAngle.Text, 4);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonShiftChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIEpsilonShift := StrToFloatDef(EditCIEpsilonShift.Text, 0.01);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonMoveChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIEpsilonMove := StrToFloatDef(EditCIEpsilonMove.Text, 0.02);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIDistExtPointEpsilonChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIDistExtPointEpsilon := StrToFloatDef(EditCIDistExtPointEpsilon.Text, 0.003);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMaxCollideCounterChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIMaxCollideCounter := StrToIntDef(EditCIMaxCollideCounter.Text, 4);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIAvoidPointMaxAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.CIAvoidPointMaxAngle := StrToFloatDef(EditCIAvoidPointMaxAngle.Text, 45);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshUseNoSPCullClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UseNoSPCull := CheckBoxCollisionMeshUseNoSPCull.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyCustomClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.AutoChildrenProperty.Custom := CheckBoxAutoChildrenPropertyCustom.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyBehavioursStoredClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.BehavioursStored := CheckBoxPFXPropertyBehavioursStored.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyEffectsStoredClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.PFXProperty.EffectsStored := CheckBoxPFXPropertyEffectsStored.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseCustTransformedClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMeshProperty.UseCustTransformed := CheckBoxUseCustTransformed.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskReflectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.CollisionMaskProperty.Reflect := CheckBoxCollisionMaskReflect.Checked;
    FChanged := True;
  end;
end;

initialization

finalization
  ReleaseFormProperties;

end.
