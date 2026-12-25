unit WinMain;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, ActnList,
  AppEvnts, ExtDlgs, ToolWin, ImgList, Buttons,
  XBRUSH, XGameObject, XManager, XProject, XTerrainData, frmCapture;

type
  TMainForm = class(TForm)
    CenterPanel: TPanel;
    ViewMainPanel: TPanel;
    BottomPanelView: TPanel;
    MainBottomPanel: TPanel;
    StatusBar: TStatusBar;
    ScrollBarX: TScrollBar;
    ScrollBarZ: TScrollBar;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ActionList: TActionList;
    HelpAbout: TAction;
    ImageList: TImageList;
    MainMenu: TMainMenu;
    FileMenuItem: TMenuItem;
    FileNewItem: TMenuItem;
    FileOpenItem: TMenuItem;
    FileSaveItem: TMenuItem;
    FileSaveAsItem: TMenuItem;
    FileExitItem: TMenuItem;
    EditMenuItem: TMenuItem;
    HelpMenuItem: TMenuItem;
    HelpAboutItem: TMenuItem;
    SpeedButtonCenter: TSpeedButton;
    LayerMenuItem: TMenuItem;
    LayerTerrainItem: TMenuItem;
    LayerPlayersItem: TMenuItem;
    LayerCamerasItem: TMenuItem;
    LayerConstructorItem: TMenuItem;
    AdvancedMenuItem: TMenuItem;
    AdvancedTilesetMenuItem: TMenuItem;
    ViewMenuItem: TMenuItem;
    N2: TMenuItem;
    EditClearItem: TMenuItem;
    EditSelectAllItem: TMenuItem;
    EditSelectAllSpecialItem: TMenuItem;
    N5: TMenuItem;
    EditNudgeSelectionItem: TMenuItem;
    EditMoveLeftItem: TMenuItem;
    EditMoveRightItem: TMenuItem;
    EditMoveUpItem: TMenuItem;
    EditMoveDownItem: TMenuItem;
    N6: TMenuItem;
    EditMoveLeftUpItem: TMenuItem;
    EditMoveLeftDownItem: TMenuItem;
    EditMoveRightUpItem: TMenuItem;
    EditMoveRightDownItem: TMenuItem;
    N7: TMenuItem;
    EditRotateLeftItem: TMenuItem;
    EditRotateRightItem: TMenuItem;
    N8: TMenuItem;
    EditScaleUpItem: TMenuItem;
    EditScaleDownItem: TMenuItem;
    EditScaleUpXYItem: TMenuItem;
    EditScaleDownXYItem: TMenuItem;
    EditScaleUpZItem: TMenuItem;
    EditScaleDownZItem: TMenuItem;
    EditViewSelectionItem: TMenuItem;
    EditCycleMainViewNextItem: TMenuItem;
    EditCycleMainViewPreviousItem: TMenuItem;
    N9: TMenuItem;
    EditViewInObjectManagerItem: TMenuItem;
    EditViewInPropertyEditorItem: TMenuItem;
    EditSelectInToolPaletteItem: TMenuItem;
    ViewTerrainItem: TMenuItem;
    ViewTerrainTexturedItem: TMenuItem;
    ViewTerrainWireframeItem: TMenuItem;
    ViewTerrainHiddenItem: TMenuItem;
    ViewUnitsItem: TMenuItem;
    ViewWaterItem: TMenuItem;
    ViewShadowsItem: TMenuItem;
    ViewLightingItem: TMenuItem;
    ViewSkyItem: TMenuItem;
    ViewCloudItem: TMenuItem;
    ViewSunItem: TMenuItem;
    ViewSedimentItem: TMenuItem;
    ViewFogEffectsItem: TMenuItem;
    N10: TMenuItem;
    ViewGridItem: TMenuItem;
    ViewGridNoneItem: TMenuItem;
    ViewGridLargeItem: TMenuItem;
    ViewGridMediumItem: TMenuItem;
    ToolsMenuItem: TMenuItem;
    ToolsSelectionBrushSpaceItem: TMenuItem;
    N12: TMenuItem;
    ToolsRandomlyRotateItem: TMenuItem;
    ToolsRandomlyScaleItem: TMenuItem;
    ToolsRandomlyDispersitionItem: TMenuItem;
    AdvancedResetHeightFieldItem: TMenuItem;
    AdvancedAdjustCliffLevelsItem: TMenuItem;
    AdvancedReplaceTilesItem: TMenuItem;
    AdvancedReplaceCliffTypeItem: TMenuItem;
    AdvancedReplaceUnitsItem: TMenuItem;
    ModuleMenuItem: TMenuItem;
    AdvancedTriggerEditorItem: TMenuItem;
    ModuleRacesEditorItem: TMenuItem;
    AdvancedObjectManagerItem: TMenuItem;
    FileTestMapItem: TMenuItem;
    WindowMenuItem: TMenuItem;
    N16: TMenuItem;
    HelpEditorHelpItem: TMenuItem;
    ToolsRandomlyMaterialItem: TMenuItem;
    ViewTimeItem: TMenuItem;
    EnvironmentItem: TMenuItem;
    LayerDecalsItem: TMenuItem;
    ViewGLSLShaderItem: TMenuItem;
    AdvancedPlayerEditorItem: TMenuItem;
    ModuleProjectEditorItem: TMenuItem;
    ToolsRandomlyActorItem: TMenuItem;
    EditViewInActorEditorItem: TMenuItem;
    EditViewInMaterialEditorItem: TMenuItem;
    EditViewInChildrenEditorItem: TMenuItem;
    N17: TMenuItem;
    ViewScreenShotItem: TMenuItem;
    AdvancedGroupsEditorItem: TMenuItem;
    AdvancedCameraTrackEditorItem: TMenuItem;
    EditViewInGameObjectEditorItem: TMenuItem;
    ModuleSoundVolumes: TMenuItem;
    ModuleAmbientSound: TMenuItem;
    ModuleSoundCollection: TMenuItem;
    ModuleSoundManager: TMenuItem;
    ModuleDecalCollection: TMenuItem;
    ModuleButtonCollection: TMenuItem;
    AdvancedAIRegion: TMenuItem;
    CollisionViewItem: TMenuItem;
    TopologyViewItem: TMenuItem;
    AdvancedInitMachineEditorItem: TMenuItem;
    ModulePFXEditor: TMenuItem;
    N18: TMenuItem;
    ModuleResourceEditorItem: TMenuItem;
    ModuleMaterialCollectionItem: TMenuItem;
    ModuleLODActorLibraryItem: TMenuItem;
    N1: TMenuItem;
    TilesetEditorItem: TMenuItem;
    ViewMiniMapItem: TMenuItem;
    ViewInTrackPointsItem: TMenuItem;
    LayerCollisionItem: TMenuItem;
    Timer: TTimer;
    AdvancedGUIEditor: TMenuItem;
    N19: TMenuItem;
    EditAddToNewGroupItem: TMenuItem;
    ModuleFontCollection: TMenuItem;
    ModuleCursorCollection: TMenuItem;
    WindowDebugWindow: TMenuItem;
    ModuleArrowBrushEditor: TMenuItem;
    ModuleStretchBrushEditor: TMenuItem;
    ModuleSelectionBrushEditor: TMenuItem;
    AdvancedCameraEditor: TMenuItem;
    ViewGridSectorItem: TMenuItem;
    ViewGridNormalsItem: TMenuItem;
    ViewGridSeparatorItem: TMenuItem;
    ViewGridSmallItem: TMenuItem;
    AdvancedCollisionEditorItem: TMenuItem;
    ModuleTileCollisionTags: TMenuItem;
    ModuleAngleCollisionTags: TMenuItem;
    TwoSideLightingItem: TMenuItem;
    AIRegionViewItem: TMenuItem;
    AdvancedScenariosEditor: TMenuItem;
    PopupMenuSelectedObjects: TPopupMenu;
    EditViewInFrame: TMenuItem;
    ModuleWatersEditor: TMenuItem;
    PopupMenuGameObjectEdit: TPopupMenu;
    PopupMenuGOEditViewInPropertyEditor: TMenuItem;
    PopupMenuGOEditViewInActorEditor: TMenuItem;
    PopupMenuGOEditViewInMaterialEditor: TMenuItem;
    PopupMenuGOEditViewInChildrenEditor: TMenuItem;
    PopupMenuGOEditViewInGameObjectEditor: TMenuItem;
    PopupMenuGOEditViewInTrackPointsEditor: TMenuItem;
    PopupMenuGOEditExecuteGameObjectState: TMenuItem;
    N20: TMenuItem;
    PopupMenuGOEditMainMenu: TMenuItem;
    FileReloadmap: TMenuItem;
    WindowFullScreenMenu: TMenuItem;
    ActionWindowFullScreenWithoutMainMenu: TAction;
    WindowFullScreenWithoutMainMenu: TMenuItem;
    WindowFullScreenWithMenu: TMenuItem;
    ActionFileTestMap: TAction;
    ActionFileReloadMap: TAction;
    N13: TMenuItem;
    ViewPerformances: TMenuItem;
    AdvancedCadencerSetup: TMenuItem;
    PopupMenuGOShowStack: TMenuItem;
    N11: TMenuItem;
    PopupMenuSelectGroup: TMenuItem;
    LayerSelectionItem: TMenuItem;
    AdvancedMemInfo: TMenuItem;
    LayerPalette: TMenuItem;
    N14: TMenuItem;
    ArmiesViewItem: TMenuItem;
    ViewHorizon: TMenuItem;
    LightShaderEditor: TMenuItem;
    ViewBloomItem: TMenuItem;
    ModuleBloomCollection: TMenuItem;
    ModuleStateMachinesCollectionItem: TMenuItem;
    ViewCoverItem: TMenuItem;
    ModuleCoverEditor: TMenuItem;
    ViewCoverPPLItem: TMenuItem;
    ModuleBrushMaterialCollection: TMenuItem;
    ShowSecondViewer: TMenuItem;
    ModuleLocaleTable: TMenuItem;
    MenuItemReloadResources: TMenuItem;
    MenuItemReloadGUIMaterials: TMenuItem;
    MenuItemReloadSounds: TMenuItem;
    MenuItemFonts: TMenuItem;
    ModuleAnimationlibrary: TMenuItem;
    MenuItemRestartProperties: TMenuItem;
    MenuItemSaveReplay: TMenuItem;
    MenuItemMapEdit: TMenuItem;
    MenuItemMapEditCleanReplay: TMenuItem;
    AttachDetachMainMenu1: TMenuItem;
    PopupMenuGOCatchObject: TMenuItem;
    EditViewInCatchObjectItem: TMenuItem;
    N3: TMenuItem;
    MainMenuItemExportSnapShotBitmap: TMenuItem;
    MainMenuItemImportSnapShotBitmap: TMenuItem;
    OpenPictureDialog: TOpenPictureDialog;
    SavePictureDialog: TSavePictureDialog;
    AdvancedMapInfo: TMenuItem;
    ActionCloseApp: TAction;
    N4: TMenuItem;
    MainMenuItemCapture: TMenuItem;
    ViewNoHDRItem: TMenuItem;
    ViewPseudoHDRItem: TMenuItem;
    PopupMenuSelectGroupsUnits: TMenuItem;
    ApplicationEvents: TApplicationEvents;
    SelectGroup1: TMenuItem;
    Selectallunitswithgroup1: TMenuItem;
    AdvancedTerrainBorder: TMenuItem;
    ModuleTrackPointLibrary: TMenuItem;
    MenuItemViewinAnimationViewer: TMenuItem;
    MenuItemShowCameraTarget: TMenuItem;
    MenuItemManipuliator: TMenuItem;
    MenuItemManipuliatorGroupMode: TMenuItem;
    MenuItemManipuliatorWorldTransform: TMenuItem;
    N22: TMenuItem;
    MenuItemManipuliatorScale: TMenuItem;
    MenuItemManipuliatorMove: TMenuItem;
    MenuItemManipuliatorRotate: TMenuItem;
    MenuItemManipuliatorBoundingBox: TMenuItem;
    MenuItemManipuliatorDisabled: TMenuItem;
    FileOpenPauseItem: TMenuItem;
    CreatePattern: TMenuItem;
    PatternMaskViewItem: TMenuItem;
    LayerPatternsItem: TMenuItem;
    AdvancedModifyTilesetSeason1: TMenuItem;
    ViewDOFItem: TMenuItem;
    ViewSelfShadowingTerrainItem: TMenuItem;
    ViewAntiAliasingItem: TMenuItem;
    ViewAADefaultSubItem: TMenuItem;
    ViewAANoneSubItem: TMenuItem;
    ViewAA2xSubItem: TMenuItem;
    ViewAA2xHQSubItem: TMenuItem;
    ViewAA4xSubItem: TMenuItem;
    ViewAA4xHQSubItem: TMenuItem;
    ViewTextureFilteringQualityItem: TMenuItem;
    ViewTFNoneSubItem: TMenuItem;
    ViewTFIsotropicSubItem: TMenuItem;
    ViewTFAnisotropicSubItem: TMenuItem;
    ViewTFAnisotropic4xSubItem: TMenuItem;
    ViewTFAnisotropic8xSubItem: TMenuItem;
    ViewTFAnisotropic16xSubItem: TMenuItem;
    ViewWaterLowSubItem: TMenuItem;
    ViewWaterMediumSubItem: TMenuItem;
    ViewWaterHighSubItem: TMenuItem;
    ViewWaterUltraSubItem: TMenuItem;
    AdvancedDecalRefresh: TMenuItem;
    ModuleWaterFields: TMenuItem;
    MenuItemManipuliatorCustAABBinSP: TMenuItem;
    AdvancedMapGeneratorItem: TMenuItem;
    ModuleLightPatternsLibrary: TMenuItem;
    AdvancedQueryStateMachineItem: TMenuItem;
    ViewVSyncModeItem: TMenuItem;
    AdvancedBehavioursItem: TMenuItem;
    ViewBehavioursItem: TMenuItem;
    ViewPFXSrcEditorItem: TMenuItem;
    PopupMenuBehaviours: TMenuItem;
    PopupMenuPFXSrcEditor: TMenuItem;
    AdvancedCameraBehavioursItem: TMenuItem;
    AdvancedCameraTargetBehavioursItem: TMenuItem;
    ViewSSAOItem: TMenuItem;
    ViewFXAAItem: TMenuItem;
    MenuItemManipuliatorTrackPoints: TMenuItem;
    PopupMenuGOShowArgs: TMenuItem;
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure KeyPress(Sender: TObject; var Key: Char);
    procedure Resize(Sender: TObject);
    procedure FileNewExecute(Sender: TObject);
    procedure FileOpenExecute(Sender: TObject);
    procedure FileSaveExecute(Sender: TObject);
    procedure FileSaveAsExecute(Sender: TObject);
    procedure HelpAboutExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ScrollBarXChange(Sender: TObject);
    procedure ScrollBarZChange(Sender: TObject);
    procedure CenterPanelClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure AdvancedTilesetMenuItemClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ViewGridNoneItemClick(Sender: TObject);
    procedure ViewGridLargeItemClick(Sender: TObject);
    procedure ViewGridMediumItemClick(Sender: TObject);
    procedure ViewGridSectorItemClick(Sender: TObject);
    procedure ViewGridNormalsItemClick(Sender: TObject);
    procedure ViewTerrainTexturedItemClick(Sender: TObject);
    procedure ViewTerrainWireframeItemClick(Sender: TObject);
    procedure ViewTerrainHiddenItemClick(Sender: TObject);
    procedure ToolsSelectionBrushSpaceItemClick(Sender: TObject);
    procedure EditClearItemClick(Sender: TObject);
    procedure EditSelectAllItemClick(Sender: TObject);
    procedure EditSelectAllSpecialItemClick(Sender: TObject);
    procedure EditMoveLeftItemClick(Sender: TObject);
    procedure EditMoveRightItemClick(Sender: TObject);
    procedure EditMoveUpItemClick(Sender: TObject);
    procedure EditMoveDownItemClick(Sender: TObject);
    procedure EditMoveLeftUpItemClick(Sender: TObject);
    procedure EditMoveLeftDownItemClick(Sender: TObject);
    procedure EditMoveRightUpItemClick(Sender: TObject);
    procedure EditMoveRightDownItemClick(Sender: TObject);
    procedure EditRotateLeftItemClick(Sender: TObject);
    procedure EditRotateRightItemClick(Sender: TObject);
    procedure EditScaleUpItemClick(Sender: TObject);
    procedure EditScaleDownItemClick(Sender: TObject);
    procedure EditScaleUpXYItemClick(Sender: TObject);
    procedure EditScaleDownXYItemClick(Sender: TObject);
    procedure EditScaleUpZItemClick(Sender: TObject);
    procedure EditScaleDownZItemClick(Sender: TObject);
    procedure EditCycleMainViewNextItemClick(Sender: TObject);
    procedure EditCycleMainViewPreviousItemClick(Sender: TObject);
    procedure EditViewInPropertyEditorItemClick(Sender: TObject);
    procedure EditSelectInToolPaletteItemClick(Sender: TObject);
    procedure ViewFogEffectsItemClick(Sender: TObject);
    procedure ViewUnitsItemClick(Sender: TObject);
    procedure ViewWaterItemClick(Sender: TObject);
    procedure ViewShadowsItemClick(Sender: TObject);
    procedure ViewLightingItemClick(Sender: TObject);
    procedure ViewSkyItemClick(Sender: TObject);
    procedure ViewCloudItemClick(Sender: TObject);
    procedure ViewSunItemClick(Sender: TObject);
    procedure ViewSedimentItemClick(Sender: TObject);
    procedure ViewTimeItemClick(Sender: TObject);
    procedure EnvironmentItemClick(Sender: TObject);
    procedure ViewGLSLShaderItemClick(Sender: TObject);
    procedure ModuleRacesEditorItemClick(Sender: TObject);
    procedure ModuleActorEditorItemClick(Sender: TObject);
    procedure ModulePropertyEditorItemClick(Sender: TObject);
    procedure ModuleMaterialEditorItemClick(Sender: TObject);
    procedure AdvancedPlayerEditorItemClick(Sender: TObject);
    procedure ProjectRestartItemClick(Sender: TObject);
    procedure EditViewInActorEditorItemClick(Sender: TObject);
    procedure EditViewInMaterialEditorItemClick(Sender: TObject);
    procedure EditViewInChildrenEditorItemClick(Sender: TObject);
    procedure ViewScreenShotItemClick(Sender: TObject);
    procedure AdvancedObjectManagerItemClick(Sender: TObject);
    procedure AdvancedGroupsEditorItemClick(Sender: TObject);
    procedure AdvancedTriggerEditorItemClick(Sender: TObject);
    procedure AdvancedCameraTrackEditorItemClick(Sender: TObject);
    procedure EditViewInGameObjectEditorItemClick(Sender: TObject);
    procedure ModuleSoundVolumesClick(Sender: TObject);
    procedure ModuleAmbientSoundClick(Sender: TObject);
    procedure ModuleSoundCollectionClick(Sender: TObject);
    procedure ModuleSoundManagerClick(Sender: TObject);
    procedure ModuleDecalCollectionClick(Sender: TObject);
    procedure ModuleButtonCollectionClick(Sender: TObject);
    procedure AdvancedAIRegionClick(Sender: TObject);
    procedure CollisionViewItemClick(Sender: TObject);
    procedure TopologyViewItemClick(Sender: TObject);
    procedure AdvancedInitMachineEditorItemClick(Sender: TObject);
    procedure ModulePFXEditorClick(Sender: TObject);
    procedure ResourceItemClick(Sender: TObject);
    procedure ModuleProjectEditorItemClick(Sender: TObject);
    procedure ModuleMaterialCollectionItemClick(Sender: TObject);
    procedure ModuleLODActorLibraryItemClick(Sender: TObject);
    procedure TilesetEditorItemClick(Sender: TObject);
    procedure ViewMiniMapItemClick(Sender: TObject);
    procedure ViewInTrackPointsItemClick(Sender: TObject);
    procedure AdvancedGUIEditorClick(Sender: TObject);
    procedure EditAddToNewGroupItemClick(Sender: TObject);
    procedure ModuleFontCollectionClick(Sender: TObject);
    procedure ModuleCursorCollectionClick(Sender: TObject);
    procedure WindowDebugWindowClick(Sender: TObject);
    procedure ModuleArrowBrushEditorClick(Sender: TObject);
    procedure ModuleStretchBrushEditorClick(Sender: TObject);
    procedure ModuleSelectionBrushEditorClick(Sender: TObject);
    procedure AdvancedCameraEditorClick(Sender: TObject);
    procedure ViewGridSmallItemClick(Sender: TObject);
    procedure AdvancedCollisionEditorItemClick(Sender: TObject);
    procedure ModuleTileCollisionTagsClick(Sender: TObject);
    procedure ModuleAngleCollisionTagsClick(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure TwoSideLightingItemClick(Sender: TObject);
    procedure AIRegionViewItemClick(Sender: TObject);
    procedure AdvancedScenariosEditorClick(Sender: TObject);
    procedure PopupMenuSelectedObjectsItemClick(Sender: TObject);
    procedure EditViewInFrameClick(Sender: TObject);
    procedure ModuleWatersEditorClick(Sender: TObject);
    procedure PopupMenuGOEditExecuteGameObjectStateClick(Sender: TObject);
    procedure ActionWindowFullScreenWithoutMainMenuExecute(Sender: TObject);
    procedure WindowFullScreenWithMenuClick(Sender: TObject);
    procedure ActionFileTestMapExecute(Sender: TObject);
    procedure ActionFileReloadMapExecute(Sender: TObject);
    procedure ViewPerformancesClick(Sender: TObject);
    procedure AdvancedCadencerSetupClick(Sender: TObject);
    procedure PopupMenuGOShowStackClick(Sender: TObject);
    procedure PopupMenuSelectGroupClick(Sender: TObject);
    procedure ModulePFXSrcEditorClick(Sender: TObject);
    procedure LayerItemClick(Sender: TObject);
    procedure AdvancedMemInfoClick(Sender: TObject);
    procedure LayerPaletteClick(Sender: TObject);
    procedure ArmiesViewItemClick(Sender: TObject);
    procedure ViewHorizonClick(Sender: TObject);
    procedure ModuleStateMachinesCollectionItemClick(Sender: TObject);
    procedure LightShaderEditorClick(Sender: TObject);
    procedure ViewBloomItemClick(Sender: TObject);
    procedure ModuleBloomCollectionClick(Sender: TObject);
    procedure ViewCoverItemClick(Sender: TObject);
    procedure ModuleCoverEditorClick(Sender: TObject);
    procedure ViewCoverPPLItemClick(Sender: TObject);
    procedure ModuleBrushMaterialCollectionClick(Sender: TObject);
    procedure ShowSecondViewerClick(Sender: TObject);
    procedure ScriptMenuExecuteClick(Sender: TObject);
    procedure ModuleLocaleTableClick(Sender: TObject);
    procedure MenuItemReloadGUIMaterialsClick(Sender: TObject);
    procedure MenuItemReloadSoundsClick(Sender: TObject);
    procedure MenuItemFontsClick(Sender: TObject);
    procedure ModuleAnimationlibraryClick(Sender: TObject);
    procedure MenuItemRestartPropertiesClick(Sender: TObject);
    procedure MenuItemSaveReplayClick(Sender: TObject);
    procedure MenuItemMapEditCleanReplayClick(Sender: TObject);
    procedure AttachDetachMainMenu1Click(Sender: TObject);
    procedure PopupMenuGOCatchObjectClick(Sender: TObject);
    procedure MainMenuItemExportSnapShotBitmapClick(Sender: TObject);
    procedure MainMenuItemImportSnapShotBitmapClick(Sender: TObject);
    procedure AdvancedMapInfoClick(Sender: TObject);
    procedure ActionCloseAppExecute(Sender: TObject);
    procedure MainMenuItemCaptureClick(Sender: TObject);
    procedure AdvancedResetHeightFieldItemClick(Sender: TObject);
    procedure ModuleHDRClick(Sender: TObject);
    procedure ViewNoHDRItemClick(Sender: TObject);
    procedure ViewPseudoHDRItemClick(Sender: TObject);
    procedure ViewHDRItemClick(Sender: TObject);
    procedure PopupMenuSelectGroupsUnitsClick(Sender: TObject);
    procedure ApplicationEventsActivate(Sender: TObject);
    procedure ApplicationEventsDeactivate(Sender: TObject);
    procedure AdvancedTerrainBorderClick(Sender: TObject);
    procedure ModuleTrackPointLibraryClick(Sender: TObject);
    procedure HelpEditorHelpItemClick(Sender: TObject);
    procedure MenuItemViewinAnimationViewerClick(Sender: TObject);
    procedure MenuItemShowCameraTargetClick(Sender: TObject);
    procedure MenuItemManipuliatorClick(Sender: TObject);
    procedure MenuItemManipuliatorGroupModeClick(Sender: TObject);
    procedure MenuItemManipuliatorWorldTransformClick(Sender: TObject);
    procedure MenuItemManipuliatorBoundingBoxClick(Sender: TObject);
    procedure MenuItemManipuliatorScaleClick(Sender: TObject);
    procedure MenuItemManipuliatorMoveClick(Sender: TObject);
    procedure MenuItemManipuliatorRotateClick(Sender: TObject);
    procedure MenuItemManipuliatorDisabledClick(Sender: TObject);
    procedure FileOpenPauseItemClick(Sender: TObject);
    procedure AdvancedMapGeneratorItemClick(Sender: TObject);
    procedure CreatePatternClick(Sender: TObject);
    procedure PatternMaskViewItemClick(Sender: TObject);
    procedure LayerPatternsItemClick(Sender: TObject);
    procedure AdvancedModifyTilesetSeason1Click(Sender: TObject);
    procedure ModuleLightPatternsLibraryClick(Sender: TObject);
    procedure AdvancedMapMakerItemClick(Sender: TObject);
    procedure ViewDOFItemClick(Sender: TObject);
    procedure ViewSelfShadowingTerrainItemClick(Sender: TObject);
    procedure ViewAADefaultSubItemClick(Sender: TObject);
    procedure ViewAANoneSubItemClick(Sender: TObject);
    procedure ViewAA2xSubItemClick(Sender: TObject);
    procedure ViewAA2xHQSubItemClick(Sender: TObject);
    procedure ViewAA4xSubItemClick(Sender: TObject);
    procedure ViewAA4xHQSubItemClick(Sender: TObject);
    procedure ViewTFNoneSubItemClick(Sender: TObject);
    procedure ViewTFIsotropicSubItemClick(Sender: TObject);
    procedure ViewTFAnisotropicSubItemClick(Sender: TObject);
    procedure ViewTFAnisotropic4xSubItemClick(Sender: TObject);
    procedure ViewTFAnisotropic8xSubItemClick(Sender: TObject);
    procedure ViewTFAnisotropic16xSubItemClick(Sender: TObject);
    procedure ViewMenuItemClick(Sender: TObject);
    procedure ViewWaterLowSubItemClick(Sender: TObject);
    procedure ViewWaterMediumSubItemClick(Sender: TObject);
    procedure ViewWaterHighSubItemClick(Sender: TObject);
    procedure ViewWaterUltraSubItemClick(Sender: TObject);
    procedure AdvancedDecalConnectionItemClick(Sender: TObject);
    procedure AdvancedDecalRefreshClick(Sender: TObject);
    procedure ModuleWaterFieldsClick(Sender: TObject);
    procedure MenuItemManipuliatorCustAABBinSPClick(Sender: TObject);
    procedure MenuItemManipuliatorTrackPointsClick(Sender: TObject);
    procedure AdvancedQueryStateMachineItemClick(Sender: TObject);
    procedure AdvancedReplaceUnitsItemClick(Sender: TObject);
    procedure ReloadCoverLibraryClick(Sender: TObject);
    procedure AdvancedReplaceTilesItemClick(Sender: TObject);
    procedure ViewVSyncModeItemClick(Sender: TObject);
    procedure AdvancedBehavioursItemClick(Sender: TObject);
    procedure AdvancedCameraBehavioursItemClick(Sender: TObject);
    procedure AdvancedCameraTargetBehavioursItemClick(Sender: TObject);
    procedure ViewSSAOItemClick(Sender: TObject);
    procedure ViewFXAAItemClick(Sender: TObject);
    procedure LayerTerrainBrushSizeIncItemClick(Sender: TObject);
    procedure LayerTerrainBrushSizeDecItemClick(Sender: TObject);
    procedure PopupMenuGOShowArgsClick(Sender: TObject);
  private
    FFileName: string;
    FMouseDownX: Integer;
    FMouseDownY: Integer;
    FMenuForm: TForm;
    FProject: TXProject;
    FCaptureForm: TFormCapture;
    procedure WMSysCommand(var Message: TWMSysCommand); message WM_SYSCOMMAND;
    procedure WMHotKey(var Message: TWMHotKey); message WM_HOTKEY;
    procedure CNChar(var Message: TWMChar); message CN_CHAR;
    procedure CNKeyDown(var Message: TWMKeyDown); message CN_KEYDOWN;
    procedure CNKeyUp(var Message: TWMKeyUp); message CN_KEYUP;
    procedure CNSysChar(var Message: TWMSysChar); message CN_SYSCHAR;
    procedure CNSysKeyDown(var Message: TWMSysKeyDown); message CN_SYSKEYDOWN;
    procedure CNSysKeyUp(var Message: TWMSysKeyUp); message CN_BASE + WM_SYSKEYUP;
    procedure DoMoveLeft(Obj: TXGameObject);
    procedure DoMoveRight(Obj: TXGameObject);
    procedure DoMoveUp(Obj: TXGameObject);
    procedure DoMoveDown(Obj: TXGameObject);
    procedure DoRotateLeft(Obj: TXGameObject);
    procedure DoRotateRight(Obj: TXGameObject);
    procedure DoScaleUp(Obj: TXGameObject);
    procedure DoScaleDown(Obj: TXGameObject);
    procedure DoScaleUpXY(Obj: TXGameObject);
    procedure DoScaleUpZ(Obj: TXGameObject);
    procedure DoScaleDownXY(Obj: TXGameObject);
    procedure DoScaleDownZ(Obj: TXGameObject);
  public
    TerrainBrush: TXTerrainBrush;
    BrushGameObject: TXBrushGameObject;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure InitEditor;
    procedure LoadFromFileGameMap(const FileName: string);
    procedure SaveToFileGameMap(const FileName: string);
    procedure FormUpdateMap;
    procedure SetScrollBarZPosition(Value: Integer);
    procedure SetScrollBarXPosition(Value: Integer);
    function GetLastPickedGameObject: TXGameObject;
    procedure OnFilterSelection(Sender: TObject; State: TXBrushStateType);
    procedure ShowExternMenu;
    procedure RegisterHotKeys;
    procedure UnRegisterHotKeys;
    procedure RefreshAntiAliasingGUI;
    procedure RefreshTextureFilteringQualityGUI;
    procedure RefreshWaterGUI;
    procedure RefreshViewMenuItems;
    function IsShortCut(var Message: TWMKey): Boolean; override;
    property CaptureForm: TFormCapture read FCaptureForm write FCaptureForm;
    property Project: TXProject read FProject;
  end;

var
  MainForm: TMainForm;

implementation

procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@0078E434}
begin
end;

procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@0078E470}
begin
end;

procedure TMainForm.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); {@0078E4A8}
begin
end;

procedure TMainForm.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00790004}
begin
end;

procedure TMainForm.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@00790170}
begin
end;

procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); {@0079049C}
begin
end;

procedure TMainForm.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@00790730}
begin
end;

procedure TMainForm.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); {@00790750}
begin
end;

procedure TMainForm.KeyPress(Sender: TObject; var Key: Char); {@00790770}
begin
end;

procedure TMainForm.Resize(Sender: TObject); {@0078FF64}
begin
end;

procedure TMainForm.FileNewExecute(Sender: TObject); {@0078D5EC}
begin
end;

procedure TMainForm.FileOpenExecute(Sender: TObject); {@0078D96C}
begin
end;

procedure TMainForm.FileSaveExecute(Sender: TObject); {@0078DC60}
begin
end;

procedure TMainForm.FileSaveAsExecute(Sender: TObject); {@0078DCF0}
begin
end;

procedure TMainForm.HelpAboutExecute(Sender: TObject); {@0078DE84}
begin
end;

procedure TMainForm.FormCreate(Sender: TObject); {@0078E104}
begin
end;

procedure TMainForm.ScrollBarXChange(Sender: TObject); {@0078E10C}
begin
end;

procedure TMainForm.ScrollBarZChange(Sender: TObject); {@0078E134}
begin
end;

procedure TMainForm.CenterPanelClick(Sender: TObject); {@0078E15C}
begin
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@0078E1C0}
begin
end;

procedure TMainForm.AdvancedTilesetMenuItemClick(Sender: TObject); {@0078E29C}
begin
end;

procedure TMainForm.FormDestroy(Sender: TObject); {@0078E4E0}
begin
end;

procedure TMainForm.ViewGridNoneItemClick(Sender: TObject); {@0078E53C}
begin
end;

procedure TMainForm.ViewGridLargeItemClick(Sender: TObject); {@0078E5A4}
begin
end;

procedure TMainForm.ViewGridMediumItemClick(Sender: TObject); {@0078E6D0}
begin
end;

procedure TMainForm.ViewGridSectorItemClick(Sender: TObject); {@0078E7FC}
begin
end;

procedure TMainForm.ViewGridNormalsItemClick(Sender: TObject); {@0078E928}
begin
end;

procedure TMainForm.ViewTerrainTexturedItemClick(Sender: TObject); {@0078EB80}
begin
end;

procedure TMainForm.ViewTerrainWireframeItemClick(Sender: TObject); {@0078EBDC}
begin
end;

procedure TMainForm.ViewTerrainHiddenItemClick(Sender: TObject); {@0078EC38}
begin
end;

procedure TMainForm.ToolsSelectionBrushSpaceItemClick(Sender: TObject); {@0078ECB0}
begin
end;

procedure TMainForm.EditClearItemClick(Sender: TObject); {@0078ED0C}
begin
end;

procedure TMainForm.EditSelectAllItemClick(Sender: TObject); {@0078ED28}
begin
end;

procedure TMainForm.EditSelectAllSpecialItemClick(Sender: TObject); {@0078ED74}
begin
end;

procedure TMainForm.EditMoveLeftItemClick(Sender: TObject); {@0078EDC0}
begin
end;

procedure TMainForm.EditMoveRightItemClick(Sender: TObject); {@0078EEB0}
begin
end;

procedure TMainForm.EditMoveUpItemClick(Sender: TObject); {@0078EFA0}
begin
end;

procedure TMainForm.EditMoveDownItemClick(Sender: TObject); {@0078F024}
begin
end;

procedure TMainForm.EditMoveLeftUpItemClick(Sender: TObject); {@0078F0A8}
begin
end;

procedure TMainForm.EditMoveLeftDownItemClick(Sender: TObject); {@0078F150}
begin
end;

procedure TMainForm.EditMoveRightUpItemClick(Sender: TObject); {@0078F1F8}
begin
end;

procedure TMainForm.EditMoveRightDownItemClick(Sender: TObject); {@0078F2A0}
begin
end;

procedure TMainForm.EditRotateLeftItemClick(Sender: TObject); {@0078F348}
begin
end;

procedure TMainForm.EditRotateRightItemClick(Sender: TObject); {@0078F448}
begin
end;

procedure TMainForm.EditScaleUpItemClick(Sender: TObject); {@0078F548}
begin
end;

procedure TMainForm.EditScaleDownItemClick(Sender: TObject); {@0078F5BC}
begin
end;

procedure TMainForm.EditScaleUpXYItemClick(Sender: TObject); {@0078F630}
begin
end;

procedure TMainForm.EditScaleDownXYItemClick(Sender: TObject); {@0078F6A4}
begin
end;

procedure TMainForm.EditScaleUpZItemClick(Sender: TObject); {@0078F718}
begin
end;

procedure TMainForm.EditScaleDownZItemClick(Sender: TObject); {@0078F78C}
begin
end;

procedure TMainForm.EditCycleMainViewNextItemClick(Sender: TObject); {@0078F800}
begin
end;

procedure TMainForm.EditCycleMainViewPreviousItemClick(Sender: TObject); {@0078F8B8}
begin
end;

procedure TMainForm.EditViewInPropertyEditorItemClick(Sender: TObject); {@0078F95C}
begin
end;

procedure TMainForm.EditSelectInToolPaletteItemClick(Sender: TObject); {@0078FC50}
begin
end;

procedure TMainForm.ViewFogEffectsItemClick(Sender: TObject); {@0078FC54}
begin
end;

procedure TMainForm.ViewUnitsItemClick(Sender: TObject); {@0078FC90}
begin
end;

procedure TMainForm.ViewWaterItemClick(Sender: TObject); {@0078FCC8}
begin
end;

procedure TMainForm.ViewShadowsItemClick(Sender: TObject); {@0078FCCC}
begin
end;

procedure TMainForm.ViewLightingItemClick(Sender: TObject); {@0078FD1C}
begin
end;

procedure TMainForm.ViewSkyItemClick(Sender: TObject); {@0078FD58}
begin
end;

procedure TMainForm.ViewCloudItemClick(Sender: TObject); {@0078FDA0}
begin
end;

procedure TMainForm.ViewSunItemClick(Sender: TObject); {@0078FDE4}
begin
end;

procedure TMainForm.ViewSedimentItemClick(Sender: TObject); {@0078FEE8}
begin
end;

procedure TMainForm.ViewTimeItemClick(Sender: TObject); {@0078FF2C}
begin
end;

procedure TMainForm.EnvironmentItemClick(Sender: TObject); {@0078FFCC}
begin
end;

procedure TMainForm.ViewGLSLShaderItemClick(Sender: TObject); {@00790784}
begin
end;

procedure TMainForm.ModuleRacesEditorItemClick(Sender: TObject); {@007907F0}
begin
end;

procedure TMainForm.ModuleActorEditorItemClick(Sender: TObject); {@00790830}
begin
end;

procedure TMainForm.ModulePropertyEditorItemClick(Sender: TObject); {@00790834}
begin
end;

procedure TMainForm.ModuleMaterialEditorItemClick(Sender: TObject); {@00790838}
begin
end;

procedure TMainForm.AdvancedPlayerEditorItemClick(Sender: TObject); {@0079083C}
begin
end;

procedure TMainForm.ProjectRestartItemClick(Sender: TObject); {@00790868}
begin
end;

procedure TMainForm.EditViewInActorEditorItemClick(Sender: TObject); {@00790A4C}
begin
end;

procedure TMainForm.EditViewInMaterialEditorItemClick(Sender: TObject); {@00790B48}
begin
end;

procedure TMainForm.EditViewInChildrenEditorItemClick(Sender: TObject); {@00790C84}
begin
end;

procedure TMainForm.ViewScreenShotItemClick(Sender: TObject); {@00790CE0}
begin
end;

procedure TMainForm.AdvancedObjectManagerItemClick(Sender: TObject); {@00791654}
begin
end;

procedure TMainForm.AdvancedGroupsEditorItemClick(Sender: TObject); {@00791694}
begin
end;

procedure TMainForm.AdvancedTriggerEditorItemClick(Sender: TObject); {@007916C0}
begin
end;

procedure TMainForm.AdvancedCameraTrackEditorItemClick(Sender: TObject); {@007916E8}
begin
end;

procedure TMainForm.EditViewInGameObjectEditorItemClick(Sender: TObject); {@00791718}
begin
end;

procedure TMainForm.ModuleSoundVolumesClick(Sender: TObject); {@00791764}
begin
end;

procedure TMainForm.ModuleAmbientSoundClick(Sender: TObject); {@0079179C}
begin
end;

procedure TMainForm.ModuleSoundCollectionClick(Sender: TObject); {@007917C4}
begin
end;

procedure TMainForm.ModuleSoundManagerClick(Sender: TObject); {@007917EC}
begin
end;

procedure TMainForm.ModuleDecalCollectionClick(Sender: TObject); {@00791814}
begin
end;

procedure TMainForm.ModuleButtonCollectionClick(Sender: TObject); {@0079183C}
begin
end;

procedure TMainForm.AdvancedAIRegionClick(Sender: TObject); {@00791864}
begin
end;

procedure TMainForm.CollisionViewItemClick(Sender: TObject); {@0079188C}
begin
end;

procedure TMainForm.TopologyViewItemClick(Sender: TObject); {@00791900}
begin
end;

procedure TMainForm.AdvancedInitMachineEditorItemClick(Sender: TObject); {@007919D0}
begin
end;

procedure TMainForm.ModulePFXEditorClick(Sender: TObject); {@00791C18}
begin
end;

procedure TMainForm.ResourceItemClick(Sender: TObject); {@00791C4C}
begin
end;

procedure TMainForm.ModuleProjectEditorItemClick(Sender: TObject); {@00791C78}
begin
end;

procedure TMainForm.ModuleMaterialCollectionItemClick(Sender: TObject); {@00791CA4}
begin
end;

procedure TMainForm.ModuleLODActorLibraryItemClick(Sender: TObject); {@00791CD0}
begin
end;

procedure TMainForm.TilesetEditorItemClick(Sender: TObject); {@00791CFC}
begin
end;

procedure TMainForm.ViewMiniMapItemClick(Sender: TObject); {@00791D3C}
begin
end;

procedure TMainForm.ViewInTrackPointsItemClick(Sender: TObject); {@00791D94}
begin
end;

procedure TMainForm.AdvancedGUIEditorClick(Sender: TObject); {@007920E4}
begin
end;

procedure TMainForm.EditAddToNewGroupItemClick(Sender: TObject); {@00792120}
begin
end;

procedure TMainForm.ModuleFontCollectionClick(Sender: TObject); {@00792934}
begin
end;

procedure TMainForm.ModuleCursorCollectionClick(Sender: TObject); {@0079295C}
begin
end;

procedure TMainForm.WindowDebugWindowClick(Sender: TObject); {@00792984}
begin
end;

procedure TMainForm.ModuleArrowBrushEditorClick(Sender: TObject); {@007929AC}
begin
end;

procedure TMainForm.ModuleStretchBrushEditorClick(Sender: TObject); {@007929D8}
begin
end;

procedure TMainForm.ModuleSelectionBrushEditorClick(Sender: TObject); {@00792A04}
begin
end;

procedure TMainForm.AdvancedCameraEditorClick(Sender: TObject); {@00792A34}
begin
end;

procedure TMainForm.ViewGridSmallItemClick(Sender: TObject); {@0078EA54}
begin
end;

procedure TMainForm.AdvancedCollisionEditorItemClick(Sender: TObject); {@00792A5C}
begin
end;

procedure TMainForm.ModuleTileCollisionTagsClick(Sender: TObject); {@00792A88}
begin
end;

procedure TMainForm.ModuleAngleCollisionTagsClick(Sender: TObject); {@00792AD0}
begin
end;

procedure TMainForm.TimerTimer(Sender: TObject); {@007922B8}
begin
end;

procedure TMainForm.TwoSideLightingItemClick(Sender: TObject); {@00792828}
begin
end;

procedure TMainForm.AIRegionViewItemClick(Sender: TObject); {@007928C4}
begin
end;

procedure TMainForm.AdvancedScenariosEditorClick(Sender: TObject); {@00792904}
begin
end;

procedure TMainForm.PopupMenuSelectedObjectsItemClick(Sender: TObject); {@00792AFC}
begin
end;

procedure TMainForm.EditViewInFrameClick(Sender: TObject); {@0078FB48}
begin
end;

procedure TMainForm.ModuleWatersEditorClick(Sender: TObject); {@00793284}
begin
end;

procedure TMainForm.PopupMenuGOEditExecuteGameObjectStateClick(Sender: TObject); {@007932B4}
begin
end;

procedure TMainForm.ActionWindowFullScreenWithoutMainMenuExecute(Sender: TObject); {@007932EC}
begin
end;

procedure TMainForm.WindowFullScreenWithMenuClick(Sender: TObject); {@007933FC}
begin
end;

procedure TMainForm.ActionFileTestMapExecute(Sender: TObject); {@007919F8}
begin
end;

procedure TMainForm.ActionFileReloadMapExecute(Sender: TObject); {@00793504}
begin
end;

procedure TMainForm.ViewPerformancesClick(Sender: TObject); {@0079362C}
begin
end;

procedure TMainForm.AdvancedCadencerSetupClick(Sender: TObject); {@00793660}
begin
end;

procedure TMainForm.PopupMenuGOShowStackClick(Sender: TObject); {@00791DD4}
begin
end;

procedure TMainForm.PopupMenuSelectGroupClick(Sender: TObject); {@0079202C}
begin
end;

procedure TMainForm.ModulePFXSrcEditorClick(Sender: TObject); {@00793680}
begin
end;

procedure TMainForm.LayerItemClick(Sender: TObject); {@00793784}
begin
end;

procedure TMainForm.AdvancedMemInfoClick(Sender: TObject); {@00793798}
begin
end;

procedure TMainForm.LayerPaletteClick(Sender: TObject); {@007937A0}
begin
end;

procedure TMainForm.ArmiesViewItemClick(Sender: TObject); {@00791974}
begin
end;

procedure TMainForm.ViewHorizonClick(Sender: TObject); {@007937E0}
begin
end;

procedure TMainForm.ModuleStateMachinesCollectionItemClick(Sender: TObject); {@007937AC}
begin
end;

procedure TMainForm.LightShaderEditorClick(Sender: TObject); {@00793878}
begin
end;

procedure TMainForm.ViewBloomItemClick(Sender: TObject); {@007938AC}
begin
end;

procedure TMainForm.ModuleBloomCollectionClick(Sender: TObject); {@007938B0}
begin
end;

procedure TMainForm.ViewCoverItemClick(Sender: TObject); {@007938E0}
begin
end;

procedure TMainForm.ModuleCoverEditorClick(Sender: TObject); {@00793954}
begin
end;

procedure TMainForm.ViewCoverPPLItemClick(Sender: TObject); {@0079397C}
begin
end;

procedure TMainForm.ModuleBrushMaterialCollectionClick(Sender: TObject); {@007939F0}
begin
end;

procedure TMainForm.ShowSecondViewerClick(Sender: TObject); {@00793A1C}
begin
end;

procedure TMainForm.ScriptMenuExecuteClick(Sender: TObject); {@00793A34}
begin
end;

procedure TMainForm.ModuleLocaleTableClick(Sender: TObject); {@00793A48}
begin
end;

procedure TMainForm.MenuItemReloadGUIMaterialsClick(Sender: TObject); {@00793A80}
begin
end;

procedure TMainForm.MenuItemReloadSoundsClick(Sender: TObject); {@00793A98}
begin
end;

procedure TMainForm.MenuItemFontsClick(Sender: TObject); {@00793ADC}
begin
end;

procedure TMainForm.ModuleAnimationlibraryClick(Sender: TObject); {@00793AF4}
begin
end;

procedure TMainForm.MenuItemRestartPropertiesClick(Sender: TObject); {@00793B48}
begin
end;

procedure TMainForm.MenuItemSaveReplayClick(Sender: TObject); {@00793B6C}
begin
end;

procedure TMainForm.MenuItemMapEditCleanReplayClick(Sender: TObject); {@00793C28}
begin
end;

procedure TMainForm.AttachDetachMainMenu1Click(Sender: TObject); {@00793CD8}
begin
end;

procedure TMainForm.PopupMenuGOCatchObjectClick(Sender: TObject); {@00793DDC}
begin
end;

procedure TMainForm.MainMenuItemExportSnapShotBitmapClick(Sender: TObject); {@00793E04}
begin
end;

procedure TMainForm.MainMenuItemImportSnapShotBitmapClick(Sender: TObject); {@00793EB8}
begin
end;

procedure TMainForm.AdvancedMapInfoClick(Sender: TObject); {@00793F74}
begin
end;

procedure TMainForm.ActionCloseAppExecute(Sender: TObject); {@00793F8C}
begin
end;

procedure TMainForm.MainMenuItemCaptureClick(Sender: TObject); {@00793F94}
begin
end;

procedure TMainForm.AdvancedResetHeightFieldItemClick(Sender: TObject); {@00793FC8}
begin
end;

procedure TMainForm.ModuleHDRClick(Sender: TObject); {@00793FE8}
begin
end;

procedure TMainForm.ViewNoHDRItemClick(Sender: TObject); {@00793FEC}
begin
end;

procedure TMainForm.ViewPseudoHDRItemClick(Sender: TObject); {@00794028}
begin
end;

procedure TMainForm.ViewHDRItemClick(Sender: TObject); {@00794064}
begin
end;

procedure TMainForm.PopupMenuSelectGroupsUnitsClick(Sender: TObject); {@0079408C}
begin
end;

procedure TMainForm.ApplicationEventsActivate(Sender: TObject); {@00794178}
begin
end;

procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject); {@007941AC}
begin
end;

procedure TMainForm.AdvancedTerrainBorderClick(Sender: TObject); {@007941DC}
begin
end;

procedure TMainForm.ModuleTrackPointLibraryClick(Sender: TObject); {@00793B20}
begin
end;

procedure TMainForm.HelpEditorHelpItemClick(Sender: TObject); {@00794214}
begin
end;

procedure TMainForm.MenuItemViewinAnimationViewerClick(Sender: TObject); {@00794268}
begin
end;

procedure TMainForm.MenuItemShowCameraTargetClick(Sender: TObject); {@007942A4}
begin
end;

procedure TMainForm.MenuItemManipuliatorClick(Sender: TObject); {@007942D8}
begin
end;

procedure TMainForm.MenuItemManipuliatorGroupModeClick(Sender: TObject); {@00794404}
begin
end;

procedure TMainForm.MenuItemManipuliatorWorldTransformClick(Sender: TObject); {@0079442C}
begin
end;

procedure TMainForm.MenuItemManipuliatorBoundingBoxClick(Sender: TObject); {@00794454}
begin
end;

procedure TMainForm.MenuItemManipuliatorScaleClick(Sender: TObject); {@0079447C}
begin
end;

procedure TMainForm.MenuItemManipuliatorMoveClick(Sender: TObject); {@00794498}
begin
end;

procedure TMainForm.MenuItemManipuliatorRotateClick(Sender: TObject); {@007944B4}
begin
end;

procedure TMainForm.MenuItemManipuliatorDisabledClick(Sender: TObject); {@007944D0}
begin
end;

procedure TMainForm.FileOpenPauseItemClick(Sender: TObject); {@007944EC}
begin
end;

procedure TMainForm.AdvancedMapGeneratorItemClick(Sender: TObject); {@007945D8}
begin
end;

procedure TMainForm.CreatePatternClick(Sender: TObject); {@00794600}
begin
end;

procedure TMainForm.PatternMaskViewItemClick(Sender: TObject); {@00794604}
begin
end;

procedure TMainForm.LayerPatternsItemClick(Sender: TObject); {@00794644}
begin
end;

procedure TMainForm.AdvancedModifyTilesetSeason1Click(Sender: TObject); {@00794CA4}
begin
end;

procedure TMainForm.ModuleLightPatternsLibraryClick(Sender: TObject); {@00794FE8}
begin
end;

procedure TMainForm.AdvancedMapMakerItemClick(Sender: TObject); {@00795008}
begin
end;

procedure TMainForm.ViewDOFItemClick(Sender: TObject); {@0079503C}
begin
end;

procedure TMainForm.ViewSelfShadowingTerrainItemClick(Sender: TObject); {@0079512C}
begin
end;

procedure TMainForm.ViewAADefaultSubItemClick(Sender: TObject); {@007951A0}
begin
end;

procedure TMainForm.ViewAANoneSubItemClick(Sender: TObject); {@007951C0}
begin
end;

procedure TMainForm.ViewAA2xSubItemClick(Sender: TObject); {@007951E0}
begin
end;

procedure TMainForm.ViewAA2xHQSubItemClick(Sender: TObject); {@00795200}
begin
end;

procedure TMainForm.ViewAA4xSubItemClick(Sender: TObject); {@00795220}
begin
end;

procedure TMainForm.ViewAA4xHQSubItemClick(Sender: TObject); {@00795240}
begin
end;

procedure TMainForm.ViewTFNoneSubItemClick(Sender: TObject); {@00795260}
begin
end;

procedure TMainForm.ViewTFIsotropicSubItemClick(Sender: TObject); {@00795290}
begin
end;

procedure TMainForm.ViewTFAnisotropicSubItemClick(Sender: TObject); {@007952C0}
begin
end;

procedure TMainForm.ViewTFAnisotropic4xSubItemClick(Sender: TObject); {@007952F0}
begin
end;

procedure TMainForm.ViewTFAnisotropic8xSubItemClick(Sender: TObject); {@00795320}
begin
end;

procedure TMainForm.ViewTFAnisotropic16xSubItemClick(Sender: TObject); {@00795350}
begin
end;

procedure TMainForm.ViewMenuItemClick(Sender: TObject); {@00795380}
begin
end;

procedure TMainForm.ViewWaterLowSubItemClick(Sender: TObject); {@00795390}
begin
end;

procedure TMainForm.ViewWaterMediumSubItemClick(Sender: TObject); {@007953E0}
begin
end;

procedure TMainForm.ViewWaterHighSubItemClick(Sender: TObject); {@00795430}
begin
end;

procedure TMainForm.ViewWaterUltraSubItemClick(Sender: TObject); {@00795480}
begin
end;

procedure TMainForm.AdvancedDecalConnectionItemClick(Sender: TObject); {@00795C70}
begin
end;

procedure TMainForm.AdvancedDecalRefreshClick(Sender: TObject); {@00795C90}
begin
end;

procedure TMainForm.ModuleWaterFieldsClick(Sender: TObject); {@00795D78}
begin
end;

procedure TMainForm.MenuItemManipuliatorCustAABBinSPClick(Sender: TObject); {@00795DA0}
begin
end;

procedure TMainForm.MenuItemManipuliatorTrackPointsClick(Sender: TObject); {@00795DC8}
begin
end;

procedure TMainForm.AdvancedQueryStateMachineItemClick(Sender: TObject); {@00795DF0}
begin
end;

procedure TMainForm.AdvancedReplaceUnitsItemClick(Sender: TObject); {@00795E2C}
begin
end;

procedure TMainForm.ReloadCoverLibraryClick(Sender: TObject); {@00795E6C}
begin
end;

procedure TMainForm.AdvancedReplaceTilesItemClick(Sender: TObject); {@00795E4C}
begin
end;

procedure TMainForm.ViewVSyncModeItemClick(Sender: TObject); {@00795EC8}
begin
end;

procedure TMainForm.AdvancedBehavioursItemClick(Sender: TObject); {@007936E0}
begin
end;

procedure TMainForm.AdvancedCameraBehavioursItemClick(Sender: TObject); {@00793714}
begin
end;

procedure TMainForm.AdvancedCameraTargetBehavioursItemClick(Sender: TObject); {@00793748}
begin
end;

procedure TMainForm.ViewSSAOItemClick(Sender: TObject); {@0079508C}
begin
end;

procedure TMainForm.ViewFXAAItemClick(Sender: TObject); {@007950DC}
begin
end;

procedure TMainForm.LayerTerrainBrushSizeIncItemClick(Sender: TObject); {@00795F18}
begin
end;

procedure TMainForm.LayerTerrainBrushSizeDecItemClick(Sender: TObject); {@00795F40}
begin
end;

procedure TMainForm.PopupMenuGOShowArgsClick(Sender: TObject); {@00791F00}
begin
end;

procedure TMainForm.WMSysCommand(var Message: TWMSysCommand); {@00792FA0}
begin
end;

procedure TMainForm.WMHotKey(var Message: TWMHotKey); {@00792FC0}
begin
end;

procedure TMainForm.CNChar(var Message: TWMChar); {@00793010}
begin
end;

procedure TMainForm.CNKeyDown(var Message: TWMKeyDown); {@00793030}
begin
end;

procedure TMainForm.CNKeyUp(var Message: TWMKeyUp); {@00793078}
begin
end;

procedure TMainForm.CNSysChar(var Message: TWMSysChar); {@007930B4}
begin
end;

procedure TMainForm.CNSysKeyDown(var Message: TWMSysKeyDown); {@007930D4}
begin
end;

procedure TMainForm.CNSysKeyUp(var Message: TWMSysKeyUp); {@0079311C}
begin
end;

procedure TMainForm.DoMoveLeft(Obj: TXGameObject); {@00795F68}
begin
end;

procedure TMainForm.DoMoveRight(Obj: TXGameObject); {@00795F90}
begin
end;

procedure TMainForm.DoMoveUp(Obj: TXGameObject); {@00795FB8}
begin
end;

procedure TMainForm.DoMoveDown(Obj: TXGameObject); {@00795FE4}
begin
end;

procedure TMainForm.DoRotateLeft(Obj: TXGameObject); {@00796010}
begin
end;

procedure TMainForm.DoRotateRight(Obj: TXGameObject); {@00796034}
begin
end;

procedure TMainForm.DoScaleUp(Obj: TXGameObject); {@00796058}
begin
end;

procedure TMainForm.DoScaleDown(Obj: TXGameObject); {@00796088}
begin
end;

procedure TMainForm.DoScaleUpXY(Obj: TXGameObject); {@007960B8}
begin
end;

procedure TMainForm.DoScaleUpZ(Obj: TXGameObject); {@007960E4}
begin
end;

procedure TMainForm.DoScaleDownXY(Obj: TXGameObject); {@0079610C}
begin
end;

procedure TMainForm.DoScaleDownZ(Obj: TXGameObject); {@00796138}
begin
end;

constructor TMainForm.Create(AOwner: TComponent); {@0078C3F8}
begin
end;

destructor TMainForm.Destroy; {@0078C444}
begin
end;

procedure TMainForm.InitEditor; {@0078C470}
begin
end;

procedure TMainForm.LoadFromFileGameMap(const FileName: string); {@0078DA48}
begin
end;

procedure TMainForm.SaveToFileGameMap(const FileName: string); {@0078DB8C}
begin
end;

procedure TMainForm.FormUpdateMap; {@0078DE9C}
begin
end;

procedure TMainForm.SetScrollBarZPosition(Value: Integer); {@0078E054}
begin
end;

procedure TMainForm.SetScrollBarXPosition(Value: Integer); {@0078E0AC}
begin
end;

function TMainForm.GetLastPickedGameObject: TXGameObject; {@00790C08}
begin
end;

procedure TMainForm.OnFilterSelection(Sender: TObject; State: TXBrushStateType); {@00792B98}
begin
end;

procedure TMainForm.ShowExternMenu; {@00793C38}
begin
end;

procedure TMainForm.RegisterHotKeys; {@00793D74}
begin
end;

procedure TMainForm.UnRegisterHotKeys; {@00793DB8}
begin
end;

procedure TMainForm.RefreshAntiAliasingGUI; {@007954D0}
begin
end;

procedure TMainForm.RefreshTextureFilteringQualityGUI; {@007955BC}
begin
end;

procedure TMainForm.RefreshWaterGUI; {@007956AC}
begin
end;

procedure TMainForm.RefreshViewMenuItems; {@0079574C}
begin
end;

function TMainForm.IsShortCut(var Message: TWMKey): Boolean; {@00793164}
begin
end;

end.
