unit WinMain;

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
    procedure CNKeyDown(var Message: TWMKeyDown); message CN_KEYDOWN;
    procedure CNKeyUp(var Message: TWMKeyUp); message CN_KEYUP;
    procedure CNChar(var Message: TWMChar); message CN_CHAR;
    procedure CNSysKeyDown(var Message: TWMSysKeyDown); message CN_SYSKEYDOWN;
    procedure CNSysKeyUp(var Message: TWMSysKeyUp); message CN_BASE + WM_SYSKEYUP;
    procedure CNSysChar(var Message: TWMSysChar); message CN_SYSCHAR;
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
    GroundBrush: TXTerrainBrush;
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
    property Project: TXProject read FProject;
  end;

var
  MainForm: TMainForm;

implementation

uses
  DPIAwareness, DSManager, FastMMUsageTracker, OSWApplicationFileIO, OSWCadencer, OSWCollection, OSWContext,
  OSWCrossPlatform, OSWGeometry, OSWGui, OSWLensFlare, OSWMisc, OSWMod, OSWObjects, OSWPersistentClasses, OSWScene,
  OSWSerializer, OSWSound, OSWState, OSWTexture, OSWUtils, OSWVectorFileObjects, OSWVectorLists, OSWVectorTypes,
  OSWWin32Viewer, XAIRegion, XAIRegionViewer, XAnimation, XArmiesViewer, XArrowBrush, XBaseActor, XButton, XCamera,
  XCameraTrack, XCliff, XClouds, XConst, XCover, XCursor, XDMScript, XDateTimeManager, XDecal, XDecalSet,
  XEditorBrushes, XEnvironment, XFont, XGlobalMap, XGroup, XGui, XGuiLayer, XHeightField, XHorizonRender,
  XLODActor, XLODActorLibrary, XLan, XLanManager, XLightShader, XLocaleTable, XMap, XMaterialLibraryInterface,
  XMiniMap, XParticleFX, XPatternMask, XPicked, XPlayer, XProperty, XQueryMachine, XRace, XRecordManager,
  XRenderer, XResource, XScenario, XSeason, XSeasonType, XSedimentInterface, XSelectionBrush, XShadowMap, XSkyDome,
  XSound, XSoundLibrary, XSpacePartition, XStateMachine, XStateMachineLibrary, XStretchBrush, XTerrain,
  XTerrainBorders, XTerrainDataLite, XTile, XTileSeason, XTrackPoint, XTrackPointPreset, XUnknown, XViewer, XWater,
  XWaterField, XWideTable, XWorldViewer, debug, dsBase, dsUnit, formActorEdit, frmAIRegion, frmAIXArgsEditor,
  frmAIXEditor, frmAIXVarsEditor, frmAboutBox, frmAmbientSound, frmAngleCollisionTagCollection,
  frmAnimationPreview, frmAnimationsLibrary, frmArrowBrush, frmBehaviours, frmButtonCollection, frmCadencerSetup,
  frmCameraEdit, frmCameraTrackListEdit, frmChildEditor, frmCollision, frmConfig, frmCover, frmCursorCollection,
  frmDecalCollection, frmDecalConnection, frmEnvironment, frmFontCollection, frmGUIEditor, frmGameObjectEdit,
  frmGlobalMap, frmGroupsEditor, frmHelloScreen, frmInitMachine, frmLODActorLibrary, frmLightPattern,
  frmLightShader, frmLineParameters, frmLocaleTableList, frmMapGen, frmMapInfo, frmMaterialLibrary,
  frmMaterialLibraryInterfaceCollection, frmNewMap, frmOSWMaterialLibrary, frmObjectManagerEdit, frmPFXManager,
  frmPFXSourceEditor, frmPHDR, frmPalette, frmPlayers, frmProject, frmProperties, frmRaceList, frmReplaceTiles,
  frmReplaceUnits, frmResetHeightField, frmResource, frmRestartProperties, frmScenarios, frmSceneObjectInfo,
  frmSecondViewer, frmSelectionBrushEdit, frmSoundCollection, frmSoundManager, frmSoundVolumes, frmStateMachines,
  frmStretchBrush, frmTerrainBorders, frmTileCollisionTagCollection, frmTrackPointEdit, frmTrackPointLibrary,
  frmTriggerEditor, frmWaterFields, frmWaters, xmisc, xphdr;

{$R *.dfm}

resourcestring
  sUntitled = 'Untitled';
  sOverwrite = 'OK to overwrite %s';
  sCaption = 'Cossacks III Editor';
  sDefaultSaveLocation = 'data\maps';
  sDefaultOpenLocation = 'data\maps';
  sSaveChanges = 'Save changes to %s ?';

function DefaultSaveLocation: string;
begin
  Result := ExtractFilePath(Application.ExeName) + sDefaultSaveLocation;
end;

function DefaultOpenLocation: string;
begin
  Result := ExtractFilePath(Application.ExeName) + sDefaultOpenLocation;
end;

{ TMainForm }

constructor TMainForm.Create(AOwner: TComponent);
begin
  IsPerMonitorDPIAware(True);
  IsSystemDPIAware(True);
  inherited Create(AOwner);
end;

destructor TMainForm.Destroy;
begin
  UnRegisterHotKeys;
  inherited Destroy;
end;

procedure TMainForm.InitEditor;
const
  cEditorIni = 'editor.ini';
  cStartScript = 'startscript';
  cStartThread = 'startthread';
var
  HideHello: Boolean;
  MapName, NameOfIni: string;
  Parser: TOSWParserEx;
  ShowConfig, UpdateConfig: Boolean;
begin
  ShowConfig := GetAppParamCom('showconfig', 1) > 0;
  UpdateConfig := (GetAppParamCom('res', 1) > 0) or (GetAppParamCom('eng', 1) > 0) or (GetAppParamCom('var', 1) > 0);
  if ShowConfig or UpdateConfig then
  begin
    CreateFormConfig;
    if not UpdateConfig then
      vFormConfig.ShowModal
    else
    begin
      vFormConfig.SelectProfile;
      vFormConfig.SaveProfile;
    end;
    ReleaseFormConfig;
  end;
  if GetCurrentColorDepth <> 32 then
    ShowMessage('The users display settings must be set to 32-bit color depth.');
  Parser := TOSWParserEx.Create;
  if FileExists(OSWGetAppSaveDirectoryPath + cEditorIni) then
    NameOfIni := OSWGetAppSaveDirectoryPath + cEditorIni
  else
    NameOfIni := cEditorIni;
  if GetAppParamExist then
    NameOfIni := GetAppParamDef('editorfileini', NameOfIni);
  if Parser.LoadFromFile(NameOfIni) and (Parser.Count > 0) then
  begin
    if Parser.GetSection(0).ReadAsBoolean('FullScreen', False) then
    begin
      Width := Screen.Width;
      Height := Screen.Height;
      Left := 0;
      Top := 0;
      WindowState := wsMaximized;
      Menu := nil;
      MainBottomPanel.Hide;
      ScrollBarZ.Hide;
      BorderStyle := bsNone;
      ActionWindowFullScreenWithoutMainMenu.Checked := True;
      if not Parser.GetSection(0).ReadAsBoolean('NoGUI', False) then
        AttachDetachMainMenu1.Click;
    end
    else
    begin
      if Parser.GetSection(0).ReadAsBoolean('NoGUI', False) then
      begin
        Menu := nil;
        MainBottomPanel.Hide;
        ScrollBarZ.Hide;
        ActionWindowFullScreenWithoutMainMenu.Checked := True;
      end;
      if Parser.GetSection(0).ReadAsBoolean('FixSize', False) then
      begin
        ClientWidth := Parser.GetSection(0).ReadAsInteger('FixSize.Width', ClientWidth);
        ClientHeight := Parser.GetSection(0).ReadAsInteger('FixSize.Height', ClientHeight);
        Left := Parser.GetSection(0).ReadAsInteger('FixSize.Left', 0);
        Top := Parser.GetSection(0).ReadAsInteger('FixSize.Top', 0);
        WindowState := wsNormal;
      end
      else
      begin
        if Parser.GetSection(0).ReadAsBoolean('FixPos', False) then
        begin
          ClientWidth := Parser.GetSection(0).ReadAsInteger('FixSize.Width', ClientWidth);
          ClientHeight := Parser.GetSection(0).ReadAsInteger('FixSize.Height', ClientHeight);
          Left := Parser.GetSection(0).ReadAsInteger('FixSize.Left', 0);
          Top := Parser.GetSection(0).ReadAsInteger('FixSize.Top', 0);
        end
        else
        begin
          Width := Screen.WorkAreaWidth;
          Height := Screen.WorkAreaHeight;
          Left := Screen.WorkAreaLeft;
          Top := Screen.WorkAreaTop;
        end;
        WindowState := wsMaximized;
      end;
    end;
    vConstLODFactor := Parser.GetSection(0).ReadAsSingle('ConstLODFactor', vConstLODFactor);
    HideHello := Parser.GetSection(0).ReadAsBoolean('HideHelloScreen', False);
    gLogFileEnabled := Parser.GetSection(0).ReadAsBoolean('LogFileEnabled', gLogFileEnabled);
    gLogFileRoot := Parser.GetSection(0).ReadAsBoolean('LogFileRoot', gLogFileRoot);
    gLogFileName := Parser.GetSection(0).ReadAsString('LogFileName', gLogFileName);
    if GetAppParamExist then
    begin
      HideHello := GetAppParamDef('hidehello', HideHello);
      gLogFileEnabled := GetAppParamDef('logfileenabled', gLogFileEnabled);
      gLogFileRoot := GetAppParamDef('logfileroot', gLogFileRoot);
      gLogFileName := GetAppParamDef('logfilename', gLogFileName);
    end;
    if Parser.GetSection(0).IsExists('FormStateMachines') and
      (Parser.GetSection(0).GetChild('FormStateMachines').Count > 0) then
    begin
      SetFrmSMDefModal(Parser.GetSection(0).ReadAsBoolean('FormStateMachines.DefModal', GetFrmSMDefModal));
      SetFrmSMDefSepar(Parser.GetSection(0).ReadAsBoolean('FormStateMachines.DefSepar', GetFrmSMDefSepar));
    end;
    if Parser.GetSection(0).ReadAsBoolean('DisableDebug', False) then
      DisabledLogGlobal(True);
    if Parser.GetSection(0).IsExists('FormDebug') and (Parser.GetSection(0).GetChild('FormDebug').Count > 0) then
    begin
      FormDebug.Top := Parser.GetSection(0).ReadAsInteger('FormDebug.Top', FormDebug.Top);
      FormDebug.Left := Parser.GetSection(0).ReadAsInteger('FormDebug.Left', FormDebug.Left);
      FormDebug.ClientWidth := Parser.GetSection(0).ReadAsInteger('FormDebug.Width', FormDebug.ClientWidth);
      FormDebug.ClientHeight := Parser.GetSection(0).ReadAsInteger('FormDebug.Height', FormDebug.ClientHeight);
    end;
  end
  else
  begin
    Width := Screen.WorkAreaWidth;
    Height := Screen.WorkAreaHeight;
    Left := Screen.WorkAreaLeft;
    Top := Screen.WorkAreaTop;
    WindowState := wsMaximized;
  end;
  if not HideHello then
    FormHelloScreen.Show;
  Application.ProcessMessages;
  Randomize;
  SetNullBrush(GroundBrush);
  SaveDialog.InitialDir := DefaultSaveLocation;
  OpenDialog.InitialDir := DefaultOpenLocation;
  FProject := TXProject.CreateInitialized(ViewMainPanel, '.\data\projects\project.main.prj', True,
    ViewMainPanel.Handle, Self);
  if DMScript.HasErrors and (vApplicationFileIO <> nil) and (vApplicationFileIO.ModLibrary.FileCount > 0) then
    ShowMessage('Warning. Error compiling scripts. Try to disable some mods via Mod Manager or verify steam cache.')
  else if DMScript.HasErrors then
    ShowMessage('Warning. Error compiling scripts. Try to verify steam cache.');
  Application.Title := FProject.Resource.LocaleTable.GetValueByKey('CORE.APP.TITLE');
  if Application.Title = '' then
  begin
    Application.Title := Application.ExeName;
    if FProject.Resource.WideTable.GetValueByKey('CORE.APP.TITLE') <> '' then
      SetWindowTextW(Application.Handle, PWideChar(FProject.Resource.WideTable.GetValueByKey('CORE.APP.TITLE')));
  end;
  if FileExists('update.bin') then
    MoveFileEx('update.bin', 'update.exe', MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED);
  FProject.Viewer.Left := 0;
  FProject.Viewer.Top := 0;
  FProject.Viewer.SetSize(ClientWidth, ClientHeight);
  if FProject.Viewer.Buffer <> nil then
  begin
    FProject.Viewer.Buffer.FogEnvironment.FogStart := 25;
    FProject.Viewer.Buffer.FogEnvironment.FogEnd := 50;
    FProject.Viewer.Buffer.FogEnvironment.FogDistance := fdEyeRadial;
    FProject.Viewer.Buffer.BackgroundColor := clBlack;
    FProject.Viewer.Buffer.AmbientColor.SetColorVector(clrWhite);
    FProject.Viewer.Buffer.FogEnable := True;
    FProject.Viewer.Buffer.ShadeModel := smSmooth;
    if not (roTwoSideLighting in FProject.Viewer.Buffer.ContextOptions) then
      FProject.Viewer.Buffer.ContextOptions := FProject.Viewer.Buffer.ContextOptions + [roTwoSideLighting];
  end;
  FProject.Viewer.Align := alClient;
  FProject.Viewer.OnMouseUp := MouseUp;
  FProject.Viewer.OnMouseDown := MouseDown;
  FProject.Viewer.OnMouseMove := MouseMove;
  FProject.Viewer.OnMouseWheel := MouseWheel;
  ViewMainPanel.OnResize := Resize;
  ReleaseFormHelloScreen;
  FProject.NewGameMap(128, 128, 0, 0);
  FProject.Mode := pmEdit;
  FProject.EditManager.OnPicked := OnFilterSelection;
  FormUpdateMap;
  Caption := sCaption + ' - ' + '[' + sUntitled + ']';
  FFileName := sUntitled;
  if FProject.Viewer.Buffer <> nil then
    RefreshViewMenuItems;
  FormPaletteForm;
  if Parser.Count > 0 then
    MapName := Parser.GetSection(0).ReadAsString('EditorMap', '');
  if GetAppParamExist then
    MapName := GetAppParamDef('startmapfile', MapName);
  if MapName <> '' then
    LoadFromFileGameMap(MapName);
  if (Parser.Count > 0) and (FormDebug <> nil) then
    FormDebug.ExecuteState(Parser.GetSection(0).ReadAsString('AutoRunState', ''));
  Parser.Free;
  RegisterHotKeys;
  if (Menu = nil) or (WindowState = wsNormal) then
    Resize(Self);
  if GetAppParamExist then
  begin
    if GetAppParamCom(cStartScript, 1) > 0 then
      FProject.EvaluateScript(GetAppParamDef(cStartScript, ''));
    if GetAppParamCom(cStartThread, 1) > 0 then
      FProject.EvaluateThread(GetAppParamDef(cStartThread, ''));
  end;
end;

procedure TMainForm.FileNewExecute(Sender: TObject);
var
  SetIndex, SeasonTerrain: Integer;
  Season: TXSeasonType;
begin
  FormNewMapDlg.SeasonSetLibrary := FProject.Resource.SeasonSetLibrary;
  FormNewMapDlg.Terrain := FProject.Terrain;
  FormNewMapDlg.SetMap(nil);
  SetIndex := FProject.Resource.SeasonSetLibrary.DefaultIndex;
  Season := FProject.Resource.SeasonSetLibrary.DefaultSet.SeasonIndex;
  SeasonTerrain := FProject.Resource.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.SetEditAllowed(False);
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if FProject.EditManager.Modified then
      case MessageDlg(Format(sSaveChanges, [FFileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    with FormNewMapDlg do
    begin
      FProject.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
      GroundBrush.TileBlock := FProject.Map.SeasonSet.DefaultSeason.DefaultIndex;
      FProject.NewGameMap(cMapSizeN[MapWidth], cMapSizeN[MapHeight], GroundBrush.TileBlock,
        Ord(FProject.Map.SeasonSet.SeasonIndex));
    end;
    FProject.Mode := pmEdit;
    FormPaletteForm.PrepareList;
    if FormNewMapDlg.RandomHeight then
      FProject.Terrain.ResetRandomHeight;
    FormPaletteForm.BuildSelectionPalette(Sender);
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
    FFileName := sUntitled;
    Caption := sCaption + ' - ' + '[' + FFileName + ']';
    FProject.Terrain.Update;
    FProject.EditManager.Modified := False;
    CameraEditForm.RefreshCamera;
  end
  else
  begin
    if SetIndex <> FormNewMapDlg.SeasonSetLibrary.DefaultIndex then
    begin
      FProject.Map.SeasonSet.TerrainSetLibrary.TileBlockLibrary.Unload;
      FProject.Map.SeasonSet.TerrainSetLibrary.CliffBlockSetLibrary.Unload;
      FormNewMapDlg.SeasonSetLibrary.SetDefaultIndex(SetIndex);
    end;
    FormNewMapDlg.SeasonSetLibrary.SetDefaultIndex(SetIndex);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.SetDefaultIndex(Season);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.SetDefaultIndex(SeasonTerrain);
    FProject.Terrain.Update;
  end;
end;

procedure TMainForm.FileOpenExecute(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    if FProject.EditManager.Modified then
      case MessageDlg(Format(sSaveChanges, [FFileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    LoadFromFileGameMap(OpenDialog.FileName);
  end;
end;

procedure TMainForm.LoadFromFileGameMap(const FileName: string);
begin
  SetNullBrush(GroundBrush);
  FFileName := FileName;
  FProject.LoadFromFileGameMap(FFileName, '', False);
  FProject.Mode := pmEdit;
  FormNewMapDlg.SetSeasonSet(FProject.Map.SeasonSet);
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildSelectionPalette(Self);
  FormPaletteForm.BuildTerrainsGallery(Self);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Self);
  Caption := sCaption + ' - ' + '[' + FFileName + ']';
  FProject.EditManager.Modified := False;
  CameraEditForm.RefreshCamera;
end;

procedure TMainForm.SaveToFileGameMap(const FileName: string);
begin
  FFileName := FileName;
  FProject.SaveToFileGameMap(FFileName);
  Caption := sCaption + ' - ' + '[' + FFileName + ']';
  FProject.EditManager.Modified := False;
end;

procedure TMainForm.FileSaveExecute(Sender: TObject);
begin
  if (FFileName = sUntitled) or (FFileName = '') then
    FileSaveAsExecute(Sender)
  else
  begin
    FProject.SaveToFileGameMap(FFileName);
    FProject.EditManager.Modified := False;
  end;
end;

procedure TMainForm.FileSaveAsExecute(Sender: TObject);
begin
  with SaveDialog do
  begin
    FileName := FFileName;
    if Execute then
    begin
      if FileStreamExists(FileName) then
        if MessageDlg(Format(sOverwrite, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) <> mrYes then
          Exit;
      FFileName := FileName;
      FProject.SaveToFileGameMap(FFileName);
      Self.Caption := sCaption + ' - ' + '[' + FFileName + ']';
      FProject.EditManager.Modified := False;
    end;
  end;
end;

procedure TMainForm.HelpAboutExecute(Sender: TObject);
begin
  FormAboutBox(FProject).ShowModal;
end;

procedure TMainForm.FormUpdateMap;
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarZ.OnChange := nil;
    ScrollBarX.OnChange := nil;
    ScrollBarX.Max := FProject.Terrain.Width div 2;
    ScrollBarX.Min := (-FProject.Terrain.Width) div 2;
    ScrollBarX.Position := Round(FProject.RenderTree.CameraList.MainCamera.TargetX /
      FProject.Terrain.HeightField.ScaleX);
    ScrollBarZ.Max := FProject.Terrain.Height div 2;
    ScrollBarZ.Min := (-FProject.Terrain.Height) div 2;
    ScrollBarZ.Position := Round(FProject.RenderTree.CameraList.MainCamera.TargetY /
      FProject.Terrain.HeightField.ScaleY);
    ScrollBarZ.OnChange := ScrollBarZChange;
    ScrollBarX.OnChange := ScrollBarXChange;
  end;
end;

procedure TMainForm.SetScrollBarZPosition(Value: Integer);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarZ.OnChange := nil;
    ScrollBarZ.Position := Value;
    ScrollBarZ.OnChange := ScrollBarZChange;
  end;
end;

procedure TMainForm.SetScrollBarXPosition(Value: Integer);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarX.OnChange := nil;
    ScrollBarX.Position := Value;
    ScrollBarX.OnChange := ScrollBarXChange;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  InitEditor;
end;

procedure TMainForm.ScrollBarXChange(Sender: TObject);
begin
  FProject.Camera.TargetX := ScrollBarX.Position;
end;

procedure TMainForm.ScrollBarZChange(Sender: TObject);
begin
  FProject.Camera.TargetY := ScrollBarZ.Position;
end;

procedure TMainForm.CenterPanelClick(Sender: TObject);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarX.Position := 0;
    ScrollBarZ.Position := 0;
  end;
  FProject.Camera.TargetX := 0;
  FProject.Camera.TargetY := 0;
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FProject.EditManager.Modified then
    case MessageDlg(Format(sSaveChanges, [FFileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FileSaveExecute(Self);
      mrCancel: CanClose := False;
    end;
  if CanClose then
  begin
    Timer.Enabled := False;
    Timer.OnTimer := nil;
  end;
end;

procedure TMainForm.AdvancedTilesetMenuItemClick(Sender: TObject);
var
  SetIndex, SeasonTerrain: Integer;
  Season: TXSeasonType;
begin
  FormNewMapDlg.SeasonSetLibrary := FProject.Resource.SeasonSetLibrary;
  FormNewMapDlg.Terrain := FProject.Terrain;
  FormNewMapDlg.SetMap(FProject.Map);
  SetIndex := FProject.Resource.SeasonSetLibrary.DefaultIndex;
  Season := FProject.Resource.SeasonSetLibrary.DefaultSet.SeasonIndex;
  SeasonTerrain := FProject.Resource.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.SetEditAllowed(True);
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if FormNewMapDlg.RandomHeight then
      FProject.Terrain.ResetRandomHeight;
    FProject.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
    if FormNewMapDlg.ChooseTerrainBlock then
      FProject.Terrain.Reset(FormNewMapDlg.ComboBoxInitialTerrainBlock.ItemIndex);
    FProject.Terrain.Update;
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
  end
  else
  begin
    FormNewMapDlg.SeasonSetLibrary.SetDefaultIndex(SetIndex);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.SetDefaultIndex(Season);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.SetDefaultIndex(SeasonTerrain);
    FProject.Terrain.Update;
  end;
end;

procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  if FProject <> nil then
    FProject.MouseWheel(Sender, Shift, WheelDelta, MousePos, Handled);
end;

procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if FProject <> nil then
    FProject.MouseWheelUp(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if FProject <> nil then
    FProject.MouseWheelDown(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  ReleasePaletteForm;
  if IsCreatedFormSecondViewer then
    ReleaseFormSecondViewer;
  if FCaptureForm <> nil then
    FreeAndNil(FCaptureForm);
  Timer.Enabled := False;
  Timer.OnTimer := nil;
  if FProject <> nil then
    FreeAndNil(FProject);
end;

procedure TMainForm.ViewGridNoneItemClick(Sender: TObject);
begin
  ViewGridNoneItem.Checked := True;
  ViewGridLargeItem.Checked := False;
  ViewGridMediumItem.Checked := False;
  ViewGridSectorItem.Checked := False;
  ViewGridNormalsItem.Checked := False;
  FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewGridLargeItemClick(Sender: TObject);
begin
  ViewGridLargeItem.Checked := not ViewGridLargeItem.Checked;
  FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgNone];
  if ViewGridLargeItem.Checked then
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids + [hgCells4]
  else
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgCells4];
  ViewGridNoneItem.Checked := FProject.Terrain.HeightField.Grids = [];
  if ViewGridNoneItem.Checked then
    FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewGridMediumItemClick(Sender: TObject);
begin
  ViewGridMediumItem.Checked := not ViewGridMediumItem.Checked;
  FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgNone];
  if ViewGridMediumItem.Checked then
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids + [hgCells2]
  else
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgCells2];
  ViewGridNoneItem.Checked := FProject.Terrain.HeightField.Grids = [];
  if ViewGridNoneItem.Checked then
    FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewGridSectorItemClick(Sender: TObject);
begin
  ViewGridSectorItem.Checked := not ViewGridSectorItem.Checked;
  FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgNone];
  if ViewGridSectorItem.Checked then
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids + [hgStep]
  else
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgStep];
  ViewGridNoneItem.Checked := FProject.Terrain.HeightField.Grids = [];
  if ViewGridNoneItem.Checked then
    FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewGridNormalsItemClick(Sender: TObject);
begin
  ViewGridNormalsItem.Checked := not ViewGridNormalsItem.Checked;
  FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgNone];
  if ViewGridNormalsItem.Checked then
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids + [hgOverlay]
  else
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgOverlay];
  ViewGridNoneItem.Checked := FProject.Terrain.HeightField.Grids = [];
  if ViewGridNoneItem.Checked then
    FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewGridSmallItemClick(Sender: TObject);
begin
  ViewGridSmallItem.Checked := not ViewGridSmallItem.Checked;
  FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgNone];
  if ViewGridSmallItem.Checked then
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids + [hgCells1]
  else
    FProject.Terrain.HeightField.Grids := FProject.Terrain.HeightField.Grids - [hgCells1];
  ViewGridNoneItem.Checked := FProject.Terrain.HeightField.Grids = [];
  if ViewGridNoneItem.Checked then
    FProject.Terrain.HeightField.Grids := [hgNone];
end;

procedure TMainForm.ViewTerrainTexturedItemClick(Sender: TObject);
begin
  FProject.Terrain.HeightField.DrawMode := hdmTextured;
  FProject.Terrain.HeightField.Visible := True;
  ViewTerrainTexturedItem.Checked := True;
  ViewTerrainWireframeItem.Checked := False;
  ViewTerrainHiddenItem.Checked := False;
end;

procedure TMainForm.ViewTerrainWireframeItemClick(Sender: TObject);
begin
  FProject.Terrain.HeightField.DrawMode := hdmWireframe;
  FProject.Terrain.HeightField.Visible := True;
  ViewTerrainTexturedItem.Checked := False;
  ViewTerrainWireframeItem.Checked := True;
  ViewTerrainHiddenItem.Checked := False;
end;

procedure TMainForm.ViewTerrainHiddenItemClick(Sender: TObject);
begin
  FProject.Terrain.HeightField.TriangleCount := 0;
  FProject.Terrain.HeightField.DrawMode := hdmHidden;
  FProject.Terrain.HeightField.Visible := False;
  ViewTerrainTexturedItem.Checked := False;
  ViewTerrainWireframeItem.Checked := False;
  ViewTerrainHiddenItem.Checked := True;
end;

procedure TMainForm.ToolsSelectionBrushSpaceItemClick(Sender: TObject);
begin
  if FProject.Mode = pmEdit then
  begin
    ToolsSelectionBrushSpaceItem.Checked := True;
    FProject.EditManager.SetEditBrushType(mbtNone);
    FormPaletteForm.SelectionBrushButton.Down := ToolsSelectionBrushSpaceItem.Checked;
    FormPaletteForm.RadioButtonColorNone.Checked := True;
  end;
end;

procedure TMainForm.EditClearItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Mode = pmEdit) then
    FProject.EditManager.DestroyPickedGameObjects;
end;

procedure TMainForm.EditSelectAllItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Mode = pmEdit) then
  begin
    FProject.EditManager.PickedObjects.PickAllGameObjects;
    OnFilterSelection(Sender, bstProcess);
    OnFilterSelection(Sender, bstEnd);
    FProject.EditManager.UpdatePicked;
  end;
end;

procedure TMainForm.EditSelectAllSpecialItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Mode = pmEdit) then
  begin
    FProject.EditManager.PickedObjects.PickSpecialGameObjectsByLast;
    OnFilterSelection(Sender, bstProcess);
    OnFilterSelection(Sender, bstEnd);
    FProject.EditManager.UpdatePicked;
  end;
end;

procedure TMainForm.EditMoveLeftItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveLeft(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)))
      else if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).Position.Translate(VectorScale(ZVector, 0.5));
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveRightItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveRight(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)))
      else if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).Position.Translate(VectorScale(ZVector, -0.5));
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveUp(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveDown(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveLeftUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveLeft(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
        DoMoveUp(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
      end;
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveLeftDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveLeft(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
        DoMoveDown(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
      end;
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveRightUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveRight(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
        DoMoveUp(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
      end;
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditMoveRightDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveRight(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
        DoMoveDown(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
      end;
    FProject.EditManager.BrushObjectsMoved := False;
  end;
end;

procedure TMainForm.EditRotateLeftItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoRotateLeft(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)))
      else if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).TexRollAngle := TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).TexRollAngle + 1;
    FProject.EditManager.BrushObjectsMoved := True;
  end;
end;

procedure TMainForm.EditRotateRightItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoRotateRight(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)))
      else if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).TexRollAngle := TXDecal(FProject.EditManager.PickedObjects.GetPickedObject(I)).TexRollAngle - 1;
    FProject.EditManager.BrushObjectsMoved := True;
  end;
end;

procedure TMainForm.EditScaleUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUp(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditScaleDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDown(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditScaleUpXYItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUpXY(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditScaleDownXYItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDownXY(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditScaleUpZItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUpZ(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditScaleDownZItemClick(Sender: TObject);
var
  I: Integer;
begin
  if FProject <> nil then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDownZ(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
end;

procedure TMainForm.EditCycleMainViewNextItemClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  Obj := GetLastPickedGameObject;
  if Obj <> nil then
    for I := Obj.Index + 1 to FProject.SpacePartition.Count - 1 do
      if FProject.SpacePartition.Get(I) is TXGameObject then
      begin
        FProject.EditManager.PickedObjects.ClearPickedObjects;
        FProject.EditManager.PickedObjects.PickObject(FProject.SpacePartition.Get(I));
        FProject.EditManager.UpdatePicked;
        EditViewInFrame.Click;
        Break;
      end;
end;

procedure TMainForm.EditCycleMainViewPreviousItemClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  Obj := GetLastPickedGameObject;
  if Obj <> nil then
    for I := Obj.Index - 1 downto 0 do
      if FProject.SpacePartition.Get(I) is TXGameObject then
      begin
        FProject.EditManager.PickedObjects.ClearPickedObjects;
        FProject.EditManager.PickedObjects.PickObject(FProject.SpacePartition.Get(I));
        FProject.EditManager.UpdatePicked;
        EditViewInFrame.Click;
        Break;
      end;
end;

procedure TMainForm.EditViewInPropertyEditorItemClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if FProject.Mode <> pmEdit then
    Exit;
  Obj := GetLastPickedGameObject;
  if (Obj <> nil) and (Obj.ObjectData <> nil) then
  begin
    FormProperties.ClassProperties := Obj.ObjectData;
    FormProperties.AnimationsLibrary := FProject.Resource.AnimationsLibrary;
    FormProperties.DisabledBaseFields;
    FormProperties.ShowModal;
    FormProperties.EnabledBaseFields;
    FormProperties.ClassProperties := nil;
    Obj.SetRunProperties(Obj.ObjectData, Obj.Position.AsAffineVector, nil, nil, nil, nil, nil, nil, nil);
    for I := FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 downto 0 do
      if (FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject) and
        (FProject.EditManager.PickedObjects.GetPickedObject(I) <> Obj) and
        (TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).ObjectData <> nil) and
        (TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).ObjectData.Owner = Obj.ObjectData.Owner) then
        TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).SetRunProperties(
          TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).ObjectData,
          TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).Position.AsAffineVector,
          nil, nil, nil, nil, nil, nil, nil);
  end;
end;

procedure TMainForm.EditViewInFrameClick(Sender: TObject);
var
  I, Count: Integer;
  Obj: TXGameObject;
  Center: TVector4f;
begin
  if FProject.Mode = pmEdit then
  begin
    Count := 0;
    Center := NullHmgVector;
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        Obj := TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I));
        Inc(Count);
        Center := VectorAdd(Center, Obj.AbsolutePosition);
      end;
    if Count > 0 then
      FProject.Camera.TargetObject.Position.SetAsVector(VectorScale(Center, 1 / Count));
  end;
end;

procedure TMainForm.EditSelectInToolPaletteItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewFogEffectsItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewFogEffectsItem.Checked := not ViewFogEffectsItem.Checked;
    FProject.Viewer.Buffer.FogEnable := ViewFogEffectsItem.Checked;
  end;
end;

procedure TMainForm.ViewUnitsItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewUnitsItem.Checked := not ViewUnitsItem.Checked;
    FProject.SpacePartition.Visible := ViewUnitsItem.Checked;
  end;
end;

procedure TMainForm.ViewWaterItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewShadowsItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.ShadowEnable := not FProject.RenderTree.ShadowEnable;
    ViewShadowsItem.Checked := FProject.RenderTree.ShadowEnable;
  end;
end;

procedure TMainForm.ViewLightingItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewLightingItem.Checked := not ViewLightingItem.Checked;
    FProject.Viewer.Buffer.Lighting := ViewLightingItem.Checked;
  end;
end;

procedure TMainForm.ViewSkyItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewSkyItem.Checked := not ViewSkyItem.Checked;
    FProject.RenderTree.Environment.SkyDome.Visible := ViewSkyItem.Checked;
  end;
end;

procedure TMainForm.ViewCloudItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewCloudItem.Checked := not ViewCloudItem.Checked;
    FProject.RenderTree.Environment.CloudsBlock.Visible := ViewCloudItem.Checked;
  end;
end;

procedure TMainForm.ViewSunItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewSunItem.Checked := not ViewSunItem.Checked;
    if not ViewSunItem.Checked then
    begin
      FProject.RenderTree.Environment.LensFlare.Visible := False;
      FProject.RenderTree.Environment.TexturedLensFlare.Visible := False;
    end
    else if FProject.RenderTree.Environment.LensFlareTextured then
    begin
      FProject.RenderTree.Environment.LensFlare.Visible := False;
      FProject.RenderTree.Environment.TexturedLensFlare.Visible := True;
    end
    else
    begin
      FProject.RenderTree.Environment.LensFlare.Visible := True;
      FProject.RenderTree.Environment.TexturedLensFlare.Visible := False;
    end;
  end;
end;

procedure TMainForm.ViewSedimentItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewSedimentItem.Checked := not ViewSedimentItem.Checked;
    FProject.RenderTree.Environment.ParticleCubeManager.Visible := ViewSedimentItem.Checked;
  end;
end;

procedure TMainForm.ViewTimeItemClick(Sender: TObject);
begin
  ViewTimeItem.Checked := not ViewTimeItem.Checked;
  if FProject <> nil then
    FProject.DateTimeManager.Enabled := ViewTimeItem.Checked;
end;

procedure TMainForm.Resize(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.BeginUpdate;
    FProject.Viewer.SetSize(ViewMainPanel.ClientWidth, ViewMainPanel.ClientHeight);
    FProject.Viewer.EndUpdate;
    FProject.Resize(Sender);
    RegisterHotKeys;
  end;
end;

procedure TMainForm.EnvironmentItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    EnvironmentForm.SetEnvironment(FProject.RenderTree.Environment);
    EnvironmentForm.Show;
  end;
end;

procedure TMainForm.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if FProject <> nil then
    FProject.MouseDown(Sender, Button, Shift, X, Y);
  FMouseDownX := X;
  FMouseDownY := Y;
end;

procedure TMainForm.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

  procedure CopyMenuItem(Dest, Source: TMenuItem);
  var
    I: Integer;
    Item: TMenuItem;
  begin
    Dest.Caption := Source.Caption;
    Dest.OnClick := Source.OnClick;
    Dest.ShortCut := Source.ShortCut;
    Dest.Default := Source.Default;
    Dest.Visible := Source.Visible;
    Dest.Checked := Source.Checked;
    Dest.RadioItem := Source.RadioItem;
    Dest.Enabled := Source.Enabled;
    Dest.GroupIndex := Source.GroupIndex;
    Dest.Tag := Source.Tag;
    Dest.AutoCheck := Source.AutoCheck;
    Dest.Action := Source.Action;
    Dest.AutoHotkeys := Source.AutoHotkeys;
    Dest.AutoLineReduction := Source.AutoLineReduction;
    Dest.Break := Source.Break;
    Dest.ImageIndex := Source.ImageIndex;
    Dest.Hint := Source.Hint;
    for I := 0 to Source.Count - 1 do
    begin
      Item := TMenuItem.Create(nil);
      Dest.Add(Item);
      CopyMenuItem(Item, Source.Items[I]);
    end;
  end;

var
  I: Integer;
  Obj: TXGameObject;
  Item: TMenuItem;
begin
  if FProject <> nil then
  begin
    FProject.MouseUp(Sender, Button, Shift, X, Y);
    if ([] = Shift) and (Button = mbRight) and (X = FMouseDownX) and (Y = FMouseDownY) and
      (FProject.Mode = pmEdit) then
    begin
      Obj := GetLastPickedGameObject;
      PopupMenuGOEditExecuteGameObjectState.Clear;
      if Obj <> nil then
      begin
        PopupMenuGOEditExecuteGameObjectState.Caption := Obj.BaseName + '  [' + Obj.CustomName + ']';
        PopupMenuGOEditExecuteGameObjectState.Enabled := True;
        PopupMenuGOEditViewInPropertyEditor.Enabled := True;
        PopupMenuGOEditViewInActorEditor.Enabled := True;
        PopupMenuGOEditViewInMaterialEditor.Enabled := True;
        PopupMenuGOEditViewInChildrenEditor.Enabled := True;
        PopupMenuGOEditViewInGameObjectEditor.Enabled := True;
        PopupMenuGOEditViewInTrackPointsEditor.Enabled := True;
        if Obj.StateMachineEnabled then
          for I := 0 to Obj.StateMachine.StateCount - 1 do
          begin
            Item := TMenuItem.Create(nil);
            Item.Caption := Obj.StateMachine.GetStates(I).Name;
            Item.Tag := Integer(Obj);
            Item.OnClick := PopupMenuGOEditExecuteGameObjectStateClick;
            PopupMenuGOEditExecuteGameObjectState.Add(Item);
          end;
      end
      else
      begin
        PopupMenuGOEditExecuteGameObjectState.Caption := '<none>';
        PopupMenuGOEditExecuteGameObjectState.Enabled := False;
        PopupMenuGOEditViewInPropertyEditor.Enabled := False;
        PopupMenuGOEditViewInActorEditor.Enabled := False;
        PopupMenuGOEditViewInMaterialEditor.Enabled := False;
        PopupMenuGOEditViewInChildrenEditor.Enabled := False;
        PopupMenuGOEditViewInGameObjectEditor.Enabled := False;
        PopupMenuGOEditViewInTrackPointsEditor.Enabled := False;
      end;
      PopupMenuGOEditMainMenu.Clear;
      for I := 0 to MainMenu.Items.Count - 1 do
      begin
        Item := TMenuItem.Create(nil);
        PopupMenuGOEditMainMenu.Add(Item);
        CopyMenuItem(Item, MainMenu.Items[I]);
      end;
      PopupMenuGameObjectEdit.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
    end;
  end;
end;

procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  TileBlock: TXTileBlock;
begin
  if (FProject <> nil) and (X >= 0) and (Y >= 0) and (X < FProject.Viewer.Width) and
    (Y < FProject.Viewer.Height) then
  begin
    FProject.MouseMove(Sender, Shift, X, Y);
    if Round(FProject.Camera.TargetX) <> ScrollBarX.Position then
      SetScrollBarXPosition(Round(FProject.Camera.TargetX));
    if Round(FProject.Camera.TargetY) <> ScrollBarZ.Position then
      SetScrollBarZPosition(Round(FProject.Camera.TargetY));
    StatusBar.Panels[0].Text := Format('(x:%0.3f y:%0.3f Z:%0.3f)',
      [FProject.MouseRayX, FProject.MouseRayY, -FProject.MouseRayZ]);
    if FProject.Terrain.HeightField.IsCachedInfo then
    begin
      TileBlock := FProject.Terrain.HeightField.GetNoCachedTileBlock(FProject.MouseRayX, -FProject.MouseRayZ);
      if TileBlock <> nil then
        StatusBar.Panels[3].Text := TileBlock.TileBlockName
      else
        StatusBar.Panels[3].Text := '';
    end
    else
      StatusBar.Panels[3].Text := '';
  end;
end;

procedure TMainForm.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if FProject <> nil then
    FProject.KeyDown(Sender, Key, Shift);
end;

procedure TMainForm.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if FProject <> nil then
    FProject.KeyUp(Sender, Key, Shift);
end;

procedure TMainForm.KeyPress(Sender: TObject; var Key: Char);
begin
  if FProject <> nil then
    FProject.KeyPress(Sender, Key);
end;

procedure TMainForm.ViewGLSLShaderItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.ShadowMap.LightShader.Enabled := not FProject.RenderTree.ShadowMap.LightShader.Enabled;
    ViewGLSLShaderItem.Checked := FProject.RenderTree.ShadowMap.LightShader.Enabled;
  end;
end;

procedure TMainForm.ModuleRacesEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormRaceList.ClassRaces := FProject.Races;
    FormRaceList.ShowModal;
    FormRaceList.ClassRaces := nil;
  end;
end;

procedure TMainForm.ModuleActorEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModulePropertyEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModuleMaterialEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.AdvancedPlayerEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormPlayers.SetPlayers(FProject.Players);
    FormPlayers.Show;
  end;
end;

procedure TMainForm.ProjectRestartItemClick(Sender: TObject);
begin
  FormNewMapDlg.SetEditAllowed(False);
  if FProject.EditManager.Modified then
    case MessageDlg(Format(sSaveChanges, [FFileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FileSaveExecute(Self);
      mrCancel: Exit;
    end;
  SetNullBrush(GroundBrush);
  FProject.LoadFromFileProject('.\data\projects\project.main.prj');
  FProject.NewGameMap(128, 128, 0, 0);
  FProject.Mode := pmEdit;
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildTerrainsGallery(Sender);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Sender);
  FFileName := sUntitled;
  Caption := sCaption + ' - ' + '[' + FFileName + ']';
  FProject.EditManager.Modified := False;
end;

procedure TMainForm.EditViewInActorEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
  I: Integer;
begin
  if FProject.Mode <> pmEdit then
    Exit;
  Obj := GetLastPickedGameObject;
  if (Obj <> nil) and (Obj.LODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := Obj.LODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
    for I := FProject.SpacePartition.Count - 1 to 0 do
      if FProject.SpacePartition.Get(I) is TXGameObject then
        if TXGameObject(FProject.SpacePartition.Get(I)).LODActor = Obj.LODActor then
          Obj.SetRunProperties(Obj.ObjectData, Obj.Position.AsAffineVector, nil, nil, nil, nil, nil, nil, nil);
  end;
end;

procedure TMainForm.EditViewInMaterialEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject.Mode = pmEdit then
  begin
    Obj := GetLastPickedGameObject;
    if Obj <> nil then
    begin
      FormMaterialLibrary.ClassMaterialLibrary :=
        GProject.Resource.LODActorLibrary.GetLibItemsByName(Obj.LODActor.LibActorName).MaterialLibraryInterface;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.ItemIndex := Obj.LibMaterial.Index;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.Selected[Obj.LibMaterial.Index] := True;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender);
      FormMaterialLibrary.ShowModal;
      FormMaterialLibrary.ClassMaterialLibrary := nil;
    end;
  end;
end;

function TMainForm.GetLastPickedGameObject: TXGameObject;
begin
  Result := nil;
  if (FProject <> nil) and (FProject.EditManager.PickedObjects.CountOfPickedObjects > 0) and
    (FProject.EditManager.PickedObjects.GetPickedObject(
      FProject.EditManager.PickedObjects.CountOfPickedObjects - 1) is TXGameObject) then
    Result := TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(
      FProject.EditManager.PickedObjects.CountOfPickedObjects - 1));
end;

procedure TMainForm.EditViewInChildrenEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
  Editor: TfrmChildrenEditor;
begin
  if FProject.Mode = pmEdit then
  begin
    Obj := GetLastPickedGameObject;
    Editor := TfrmChildrenEditor.Create(nil);
    if (Editor <> nil) and (Obj <> nil) then
    begin
      Editor := TfrmChildrenEditor.Create(nil);
      Editor.SetGameObject(Obj);
      Editor.ShowModal;
      Editor.Destroy;
    end;
  end;
end;

procedure TMainForm.ViewScreenShotItemClick(Sender: TObject);
var
  FileName: string;
  SceneScaleX, SceneScaleY: Single;
  OldCamera: TOSWCamera;
  OldWidth, OldHeight: Integer;
  FogColor: TVector4f;
  FogStart, FogEnd: Single;
  FogMode: TFogMode;
  FogDistance: TFogDistance;
  BackgroundColor: TColor;
  AmbientColor: TVector4f;
  ContextOptions: TContextOptions;
  FaceCulling, FogEnable, Lighting: Boolean;
  ShadeModel: TOSWShadeModel;
  Bitmap: TBitmap;
begin
  if FProject <> nil then
  begin
    DateTimeToString(FileName, 'yy.mm.dd.hh.nn.ss', Now);
    FileName := 'screenshots\' + FileName + '.bmp';
    SceneScaleX := FProject.Camera.SceneScaleX;
    SceneScaleY := FProject.Camera.SceneScaleY;
    OldCamera := FProject.RenderTree.MiniMap.PBuffer.Camera;
    OldWidth := FProject.RenderTree.MiniMap.PBuffer.Width;
    OldHeight := FProject.RenderTree.MiniMap.PBuffer.Height;
    FogColor := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.Color;
    FogStart := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart;
    FogEnd := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd;
    FogMode := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode;
    FogDistance := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance;
    BackgroundColor := FProject.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor;
    AmbientColor := FProject.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.Color;
    ContextOptions := FProject.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions;
    FaceCulling := FProject.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling;
    FogEnable := FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnable;
    Lighting := FProject.RenderTree.MiniMap.PBuffer.Buffer.Lighting;
    ShadeModel := FProject.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel;
    FProject.Camera.SceneScaleX := FProject.Viewer.Width * 2 / FProject.Viewer.Width * SceneScaleX;
    FProject.Camera.SceneScaleY := FProject.Viewer.Height * 2 / FProject.Viewer.Height * SceneScaleY;
    FProject.RenderTree.MiniMap.PBuffer.Camera := FProject.Camera;
    FProject.RenderTree.MiniMap.PBuffer.Width := FProject.Viewer.Width * 2;
    FProject.RenderTree.MiniMap.PBuffer.Height := FProject.Viewer.Height * 2;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.SetColorVector(
      FProject.Viewer.Buffer.FogEnvironment.FogColor.Color);
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart :=
      FProject.Viewer.Buffer.FogEnvironment.FogStart;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd :=
      FProject.Viewer.Buffer.FogEnvironment.FogEnd;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode :=
      FProject.Viewer.Buffer.FogEnvironment.FogMode;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance :=
      FProject.Viewer.Buffer.FogEnvironment.FogDistance;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor := FProject.Viewer.Buffer.BackgroundColor;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.SetColorVector(FProject.Viewer.Buffer.AmbientColor.Color);
    FProject.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions := FProject.Viewer.Buffer.ContextOptions;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling := FProject.Viewer.Buffer.FaceCulling;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnable := FProject.Viewer.Buffer.FogEnable;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.Lighting := FProject.Viewer.Buffer.Lighting;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel := FProject.Viewer.Buffer.ShadeModel;
    FProject.RenderTree.MiniMap.PBuffer.Render(nil);
    Bitmap := FProject.RenderTree.MiniMap.PBuffer.Buffer.CreateSnapShotBitmap;
    Bitmap.SaveToFile(FileName);
    Bitmap.Free;
    FProject.Camera.SceneScaleX := SceneScaleX;
    FProject.Camera.SceneScaleY := SceneScaleY;
    FProject.RenderTree.MiniMap.PBuffer.Camera := OldCamera;
    FProject.RenderTree.MiniMap.PBuffer.Width := OldWidth;
    FProject.RenderTree.MiniMap.PBuffer.Height := OldHeight;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.SetColorVector(FogColor);
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart := FogStart;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd := FogEnd;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode := FogMode;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance := FogDistance;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor := BackgroundColor;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.SetColorVector(AmbientColor);
    FProject.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions := ContextOptions;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling := FaceCulling;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.FogEnable := FogEnable;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.Lighting := Lighting;
    FProject.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel := ShadeModel;
  end;
end;

procedure TMainForm.AdvancedObjectManagerItemClick(Sender: TObject);
begin
  if FProject.Mode = pmEdit then
  begin
    FrmObjectManager.Players := FProject.Players;
    FrmObjectManager.ShowModal;
    FrmObjectManager.Players := nil;
  end;
end;

procedure TMainForm.AdvancedGroupsEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormGroups.Players := FProject.Players;
    FormGroups.Show;
  end;
end;

procedure TMainForm.AdvancedTriggerEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormTriggerEditor.Project := FProject;
    FormTriggerEditor.Show;
  end;
end;

procedure TMainForm.AdvancedCameraTrackEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    CameraTrackListEditForm.CameraTrackList := FProject.CameraTrackList;
    CameraTrackListEditForm.Show;
  end;
end;

procedure TMainForm.EditViewInGameObjectEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject.Mode = pmEdit then
  begin
    Obj := GetLastPickedGameObject;
    if (FProject <> nil) and (Obj <> nil) and Obj.StateMachineEnabled then
    begin
      FrmGameObjectEditor.GameObject := Obj;
      FrmGameObjectEditor.Show;
    end;
  end;
end;

procedure TMainForm.ModuleSoundVolumesClick(Sender: TObject);
begin
  FormSoundVolumes.SetClassSoundVolumes(FProject.SoundVolumes);
  FormSoundVolumes.Project := FProject;
  FormSoundVolumes.Show;
end;

procedure TMainForm.ModuleAmbientSoundClick(Sender: TObject);
begin
  FormAmbientSound.ClassAmbientSound := FProject.AmbientSound;
  FormAmbientSound.Show;
end;

procedure TMainForm.ModuleSoundCollectionClick(Sender: TObject);
begin
  FormSoundCollection.ClassSoundCollection := FProject.Resource.SoundLibraryCollection;
  FormSoundCollection.Show;
end;

procedure TMainForm.ModuleSoundManagerClick(Sender: TObject);
begin
  FormSoundManager.SoundManager := FProject.SoundManager;
  FormSoundManager.Show;
end;

procedure TMainForm.ModuleDecalCollectionClick(Sender: TObject);
begin
  FormDecalCollection.DecalCollection := FProject.Resource.DecalCollection;
  FormDecalCollection.Show;
end;

procedure TMainForm.ModuleButtonCollectionClick(Sender: TObject);
begin
  FormButtonCollection.ClassButtonCollection := FProject.Resource.ButtonCollection;
  FormButtonCollection.ShowModal;
end;

procedure TMainForm.AdvancedAIRegionClick(Sender: TObject);
begin
  FormAIRegion.AIRegionManager := FProject.AIRegionManager;
  FormAIRegion.Show;
end;

procedure TMainForm.CollisionViewItemClick(Sender: TObject);
begin
  CollisionViewItem.Checked := not CollisionViewItem.Checked;
  if FProject <> nil then
  begin
    FProject.RenderTree.WorldViewer.Visible := CollisionViewItem.Checked or TopologyViewItem.Checked;
    FProject.RenderTree.WorldViewer.CollisionVisible := CollisionViewItem.Checked;
  end;
end;

procedure TMainForm.TopologyViewItemClick(Sender: TObject);
begin
  TopologyViewItem.Checked := not TopologyViewItem.Checked;
  if FProject <> nil then
  begin
    FProject.RenderTree.WorldViewer.Visible := CollisionViewItem.Checked or TopologyViewItem.Checked;
    FProject.RenderTree.WorldViewer.TopologyVisible := TopologyViewItem.Checked;
  end;
end;

procedure TMainForm.ArmiesViewItemClick(Sender: TObject);
begin
  ArmiesViewItem.Checked := not ArmiesViewItem.Checked;
  if FProject <> nil then
  begin
    FProject.RenderTree.ArmiesViewer.Visible := ArmiesViewItem.Checked;
    FProject.RenderTree.ArmiesViewer.Players := FProject.Players;
  end;
end;

procedure TMainForm.AdvancedInitMachineEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormInitMachine.SetProject(FProject);
    FormInitMachine.Show;
  end;
end;

procedure TMainForm.ActionFileTestMapExecute(Sender: TObject);
var
  I: Integer;
  Pause: Boolean;
  Targets: TPersistentObjectList;
  Obj: TOSWBaseSceneObject;
begin
  if FProject <> nil then
  begin
    { the objects the manipulator shows track points of survive the change of the mode }
    if FProject.EditManager.EditorBrush.Visible and FProject.EditManager.EditorBrush.ShowTrackPoints and
      (FProject.EditManager.EditorBrush.TargetsCount > 0) then
    begin
      Targets := TPersistentObjectList.Create;
      Targets.OwnsObjects := False;
      for I := 0 to FProject.EditManager.EditorBrush.TargetsCount - 1 do
      begin
        Obj := FProject.EditManager.EditorBrush.GetTargetObjectByIndex(I).SceneObject;
        if (Obj is TXGameObject) and TXGameObject(Obj).TrackPoint.Enabled then
          Targets.Add(Obj);
      end;
    end
    else
      Targets := nil;
    FileTestMapItem.Checked := not FileTestMapItem.Checked;
    if FileTestMapItem.Checked then
    begin
      if FProject.GameManager.Player = nil then
        FProject.GameManager.SetPlayer(FProject.Players.GetGameManagerPlayer(''));
      FProject.Mode := pmRun;
      ScrollBarX.Enabled := False;
      ScrollBarZ.Enabled := False;
    end
    else
    begin
      Pause := FProject.ProgressPauseMode;
      FProject.Mode := pmEdit;
      FProject.ProgressPauseMode := Pause;
      ScrollBarX.Enabled := True;
      ScrollBarZ.Enabled := True;
    end;
    CameraEditForm.RefreshCamera;
    RegisterHotKeys;
    if Targets <> nil then
    begin
      for I := 0 to Targets.Count - 1 do
        FProject.EditManager.EditorBrush.AddTargetObject(TOSWBaseSceneObject(Targets.Get(I)));
      if Targets.Count > 0 then
      begin
        FProject.EditManager.EditorBrush.Visible := True;
        FProject.EditManager.EditorBrush.ShowTrackPoints := True;
      end;
      Targets.Free;
    end;
  end;
end;

procedure TMainForm.ModulePFXEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormPFXManager.PFXCollection := FProject.Resource.PFXCollection;
    FormPFXManager.Show;
  end;
end;

procedure TMainForm.ResourceItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormResource.SetProject(FProject);
    FormResource.ShowModal;
  end;
end;

procedure TMainForm.ModuleProjectEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormProject.Project := FProject;
    FormProject.ShowModal;
  end;
end;

procedure TMainForm.ModuleMaterialCollectionItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibraryInterfaceCollection.Project := FProject;
    FormMaterialLibraryInterfaceCollection.ShowModal;
  end;
end;

procedure TMainForm.ModuleLODActorLibraryItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormLODActorLibrary.Project := FProject;
    FormLODActorLibrary.ShowModal;
  end;
end;

procedure TMainForm.TilesetEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := FProject.Terrain.HeightField.MaterialLibrary;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TMainForm.ViewMiniMapItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewMiniMapItem.Checked := not ViewMiniMapItem.Checked;
    FProject.RenderTree.MiniMap.Changed := False;
    FProject.RenderTree.MiniMap.Visible := ViewMiniMapItem.Checked;
  end;
end;

procedure TMainForm.ViewInTrackPointsItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject.Mode = pmEdit then
  begin
    Obj := GetLastPickedGameObject;
    if (Obj <> nil) and (Obj.TrackPoint <> nil) then
    begin
      TrackPointEditForm.SetTrackPoint(Obj.TrackPoint);
      TrackPointEditForm.Show;
    end;
  end;
end;

procedure TMainForm.PopupMenuGOShowStackClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject.Mode <> pmEdit then
    Exit;
  Obj := GetLastPickedGameObject;
  if (FProject <> nil) and (Obj <> nil) and Obj.StateMachineEnabled then
  begin
    ReleaseAIXVarsEditor;
    AIXVarsEditor.SetVariables(Obj.StateMachine.Stack);
    AIXVarsEditor.Caption := AIXVarsEditor.Caption + ' [' + Obj.CustomName + ' :: ' + Obj.BaseName + ']';
    AIXVarsEditor.Show;
  end;
end;

procedure TMainForm.PopupMenuGOShowArgsClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject.Mode <> pmEdit then
    Exit;
  Obj := GetLastPickedGameObject;
  if (FProject <> nil) and (Obj <> nil) and Obj.StateMachineEnabled then
  begin
    ReleaseAIXArgsEditor;
    AIXArgsEditor.SetArguments(Obj.StateMachine.Args);
    AIXArgsEditor.Caption := AIXArgsEditor.Caption + ' [' + Obj.CustomName + ' :: ' + Obj.BaseName + ']';
    AIXArgsEditor.Show;
  end;
end;

procedure TMainForm.PopupMenuSelectGroupClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if FProject.Mode = pmEdit then
  begin
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
    begin
      if not (FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject) then
        Continue;
      Obj := TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I));
      if Obj.Group <> nil then
      begin
        FormGroups.Players := FProject.Players;
        FormGroups.SelectedGroup := Obj.Group;
        FormGroups.Show;
        Exit;
      end;
    end;
    AdvancedGroupsEditorItem.Click;
  end;
end;

procedure TMainForm.AdvancedGUIEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.EditManager.Modified := True;
    FormGUIEditor.BaseControl := FProject.GuiBaseControl;
    FormGUIEditor.Show;
  end;
end;

procedure TMainForm.EditAddToNewGroupItemClick(Sender: TObject);
var
  I: Integer;
  Group: TXGroup;
  Player: TXPlayer;
  GroupName: string;
begin
  if FProject <> nil then
  begin
    Group := nil;
    Player := nil;
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        if Player = nil then
          Player := TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)).Player;
        if (Group = nil) and (Player <> nil) then
        begin
          GroupName := 'group' + IntToStr(Player.Groups.Count);
          Group := Player.AddNewGroup;
          Group.Name := GroupName;
        end;
        if Group <> nil then
          Group.AddGameObject(TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I)));
      end;
    if Group <> nil then
    begin
      Group.CalcCentralPosition;
      FormGroups.Players := FProject.Players;
      FormGroups.SelectedGroup := Group;
      if FormGroups.Showing then
        FormGroups.Close;
      FormGroups.Show;
    end;
  end;
end;

procedure TMainForm.TimerTimer(Sender: TObject);
var
  MapName: string;
begin
  if FProject <> nil then
  begin
    StatusBar.Panels[1].Text := Format('%.*f', [1, FProject.Viewer.WindowViewer.FramesPerSecond]) +
      ' T:' + IntToStr(vMeshesTriangleCount + vBordersTriangleCount) +
      ' TB:' + IntToStr(vBindTextureCount + vBordersMeshCount) +
      ' MB:' + IntToStr(vMeshesRenderCount + vBordersMeshCount) +
      ' UI:' + IntToStr(vImposterUniqCount) +
      ' I:' + IntToStr(vImposterRenderCount) +
      ' MPT:' + IntToStr(vMeshPoolTotalCount) +
      ' MP:' + IntToStr(vMeshPoolCount) +
      ' MPR:' + IntToStr(vMeshPoolRenderCount) +
      ' TPT:' + IntToStr(vMatPoolTotalCount) +
      ' TP:' + IntToStr(vMatPoolCount) +
      ' TPR:' + IntToStr(vMatPoolRenderCount) +
      ' SM:' + IntToStr(vSkinnedMeshesCount) + '+' + IntToStr(vGPUSkinnedMeshesCount) +
      ' SML:' + IntToStr(vSkinnedMeshesLerpCount) + '+' + IntToStr(vGPUSkinnedMeshesLerpCount) +
      ' BC:' + IntToStr(vBonesCount) + '+' + IntToStr(vGPUBonesCount) +
      ' BS:' + IntToStr(vSkinnedMeshesBlendCount) + '+' + IntToStr(vSkinnedMeshesLerpBlendCount) +
      ' BT:' + IntToStr(vTransformMeshesBlendCount) + '+' + IntToStr(vTransformMeshesLerpBlendCount);
    StatusBar.Panels[2].Text := Format('Send: %0.3f  Receive: %0.3f',
      [FProject.RecordManager.BytesSent / 1024, FProject.RecordManager.BytesReceived / 1024]);
    FProject.CalcPerformanceLan;
    FProject.Viewer.WindowViewer.ResetPerformanceMonitor;
    if FProject.FileNameGameMap <> '' then
    begin
      MapName := OptimizeFilePath(Application.ExeName, FProject.FileNameGameMap);
      if not SameText(FFileName, MapName) then
      begin
        FFileName := MapName;
        Caption := sCaption + ' - ' + '[' + FFileName + ']';
      end;
    end;
  end;
end;

procedure TMainForm.TwoSideLightingItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    TwoSideLightingItem.Checked := not TwoSideLightingItem.Checked;
    if TwoSideLightingItem.Checked then
      FProject.Viewer.Buffer.ContextOptions := FProject.Viewer.Buffer.ContextOptions + [roTwoSideLighting]
    else
      FProject.Viewer.Buffer.ContextOptions := FProject.Viewer.Buffer.ContextOptions - [roTwoSideLighting];
  end;
end;

procedure TMainForm.AIRegionViewItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    AIRegionViewItem.Checked := not AIRegionViewItem.Checked;
    FProject.RenderTree.AIRegionViewer.Visible := AIRegionViewItem.Checked;
  end;
end;

procedure TMainForm.AdvancedScenariosEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormScenarios.ScenarioList := FProject.Players.Scenarios;
    FormScenarios.Show;
  end;
end;

procedure TMainForm.ModuleFontCollectionClick(Sender: TObject);
begin
  FormFontCollection.FontCollection := FProject.Resource.FontCollection;
  FormFontCollection.Show;
end;

procedure TMainForm.ModuleCursorCollectionClick(Sender: TObject);
begin
  FormCursorCollection.CursorCollection := FProject.Resource.CursorsCollection;
  FormCursorCollection.Show;
end;

procedure TMainForm.WindowDebugWindowClick(Sender: TObject);
begin
  WindowDebugWindow.Checked := not WindowDebugWindow.Checked;
  DisabledLogGlobal(not WindowDebugWindow.Checked);
end;

procedure TMainForm.ModuleArrowBrushEditorClick(Sender: TObject);
begin
  FormArrowBrush.SetArrowBrush(FProject.RenderTree.ArrowBrush);
  FormArrowBrush.Show;
end;

procedure TMainForm.ModuleStretchBrushEditorClick(Sender: TObject);
begin
  FormStretchBrush.SetStretchBrush(FProject.RenderTree.StretchBrush);
  FormStretchBrush.Show;
end;

procedure TMainForm.ModuleSelectionBrushEditorClick(Sender: TObject);
begin
  SelectionBrushForm.SetSelectionBrush(FProject.RenderTree.SelectionBrush);
  SelectionBrushForm.ShowModal;
end;

procedure TMainForm.AdvancedCameraEditorClick(Sender: TObject);
begin
  CameraEditForm.SetCamera(FProject.Camera);
  CameraEditForm.Show;
end;

procedure TMainForm.AdvancedCollisionEditorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    CollisionForm.Map := FProject.Map;
    CollisionForm.Show;
  end;
end;

procedure TMainForm.ModuleTileCollisionTagsClick(Sender: TObject);
begin
  TileCollisionTagCollectionForm.SetTileBlockLibrary(MainForm.Project.Resource.TileBlockLibrary);
  TileCollisionTagCollectionForm.SetTileCollisionTagCollection(MainForm.Project.Resource.TileCollisionTagCollection);
  TileCollisionTagCollectionForm.Show;
end;

procedure TMainForm.ModuleAngleCollisionTagsClick(Sender: TObject);
begin
  AngleCollisionTagCollectionForm.SetAngleCollisionTagCollection(
    MainForm.Project.Resource.AngleCollisionTagCollection);
  AngleCollisionTagCollectionForm.Show;
end;

procedure TMainForm.PopupMenuSelectedObjectsItemClick(Sender: TObject);
begin
  if (FProject.Mode = pmEdit) and (Sender is TMenuItem) and (TObject(TMenuItem(Sender).Tag) is TXGameObject) then
  begin
    FProject.EditManager.PickedObjects.ClearPickedObjects;
    FProject.EditManager.PickedObjects.PickObject(TObject(TMenuItem(Sender).Tag));
    FProject.EditManager.UpdatePicked;
    if FormPaletteForm.CheckBoxSelectionAutoRefresh.Checked then
      FormPaletteForm.SpeedButtonSelectRefresh.Click;
  end;
end;

procedure TMainForm.OnFilterSelection(Sender: TObject; State: TXBrushStateType);
var
  I, Index: Integer;
  Item: TMenuItem;
begin
  if FProject.Mode = pmEdit then
    if State = bstEnd then
    begin
      if ssShift in FProject.EditManager.BrushModifiers then
      begin
        PopupMenuSelectedObjects.Items.Clear;
        for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
          if FProject.EditManager.PickedObjects.Objects.Get(I) is TXGameObject then
          begin
            Item := TMenuItem.Create(Self);
            Item.Caption := TXGameObject(FProject.EditManager.PickedObjects.Objects.Get(I)).BaseName + '  [' +
              TXGameObject(FProject.EditManager.PickedObjects.Objects.Get(I)).CustomName + ']';
            Item.Tag := Integer(FProject.EditManager.PickedObjects.Objects.Get(I));
            Item.OnClick := PopupMenuSelectedObjectsItemClick;
            PopupMenuSelectedObjects.Items.Add(Item);
          end;
        if PopupMenuSelectedObjects.Items.Count > 0 then
        begin
          Item := TMenuItem.Create(Self);
          Item.Caption := 'Selected ' + IntToStr(PopupMenuSelectedObjects.Items.Count) + ' Objects';
          Item.Default := True;
          Item.OnClick := nil;
          PopupMenuSelectedObjects.Items.Insert(0, Item);
          PopupMenuSelectedObjects.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
        end;
      end;
      if FormPaletteForm.CheckBoxSelectionAutoRefresh.Checked then
        FormPaletteForm.SpeedButtonSelectRefresh.Click;
    end
    else if State = bstProcess then
      for I := FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 downto 0 do
        if FProject.EditManager.PickedObjects.Objects.Get(I) is TXGameObject then
        begin
          Index := FormPaletteForm.CheckListBoxSelectPlayers.Items.IndexOf(
            TXGameObject(FProject.EditManager.PickedObjects.Objects.Get(I)).PlayerName);
          if (Index >= 0) and not FormPaletteForm.CheckListBoxSelectPlayers.Checked[Index] then
            with FProject.EditManager.PickedObjects do
              UnpickObject(Objects.Get(I));
        end
        else if FProject.EditManager.PickedObjects.Objects.Get(I) is TXDecal then
          if not FormPaletteForm.CheckBoxSelectDecals.Checked then
            with FProject.EditManager.PickedObjects do
              UnpickObject(Objects.Get(I));
end;

procedure TMainForm.WMSysCommand(var Message: TWMSysCommand);
begin
  if (Message.CmdType = SC_SCREENSAVE) or (Message.CmdType = SC_MONITORPOWER) then
    Message.Result := 0
  else
    inherited;
end;

procedure TMainForm.WMHotKey(var Message: TWMHotKey);
var
  Key: Word;
begin
  Message.Result := 0;
  if (FProject <> nil) and (FProject.Mode = pmRun) then
  begin
    if (Message.HotKey >= 101) and (Message.HotKey <= 102) then
    begin
      Key := VK_SNAPSHOT;
      FProject.KeyDown(Self, Key, KeyboardStateToShiftState);
    end;
  end
  else
    inherited;
end;

procedure TMainForm.CNChar(var Message: TWMChar);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
    Message.Result := 1
  else
    inherited;
end;

procedure TMainForm.CNKeyDown(var Message: TWMKeyDown);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
  begin
    FProject.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    ActionList.IsShortCut(Message);
  end
  else
    inherited;
end;

procedure TMainForm.CNKeyUp(var Message: TWMKeyUp);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
    FProject.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData))
  else
    inherited;
end;

procedure TMainForm.CNSysChar(var Message: TWMSysChar);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
    Message.Result := 1
  else
    inherited;
end;

procedure TMainForm.CNSysKeyDown(var Message: TWMSysKeyDown);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
  begin
    Message.Result := 1;
    FProject.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
  end
  else
    inherited;
end;

procedure TMainForm.CNSysKeyUp(var Message: TWMSysKeyUp);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
  begin
    Message.Result := 1;
    FProject.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
  end
  else
    inherited;
end;

function TMainForm.IsShortCut(var Message: TWMKey): Boolean;
var
  Item: TMenuItem;
  ShortCut: TShortCut;
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
    Result := ActionList.IsShortCut(Message)
  else
  begin
    if Active then
      Result := inherited IsShortCut(Message)
    else
      Result := ActionList.IsShortCut(Message);
    if not Result and (Menu = nil) then
    begin
      ShortCut := Byte(Message.CharCode);
      if ShortCut <> 0 then
      begin
        if GetKeyState(VK_SHIFT) < 0 then
          Inc(ShortCut, scShift);
        if GetKeyState(VK_CONTROL) < 0 then
          Inc(ShortCut, scCtrl);
        if Message.KeyData and $20000000 <> 0 then
          Inc(ShortCut, scAlt);
        Item := MainMenu.FindItem(ShortCut, fkShortCut);
        if Item <> nil then
        begin
          Item.Click;
          Result := True;
        end;
      end;
      if not Result and (Message.KeyData and $20000000 <> 0) and (Message.CharCode <> VK_F4) and
        (Message.CharCode <> 0) and (Message.CharCode <> VK_MENU) then
        if FMenuForm = nil then
          ShowExternMenu
        else
        begin
          Menu := nil;
          FMenuForm.Menu := MainMenu;
          FMenuForm.BringToFront;
          FMenuForm.Show;
        end;
    end;
  end;
end;

procedure TMainForm.ModuleWatersEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormWaters.WaterManager := FProject.Map.WaterManager;
    FormWaters.Show;
  end;
end;

procedure TMainForm.PopupMenuGOEditExecuteGameObjectStateClick(Sender: TObject);
begin
  if (Sender is TMenuItem) and (TObject(TMenuItem(Sender).Tag) is TXGameObject) then
    TXGameObject(TMenuItem(Sender).Tag).ExecuteState(TMenuItem(Sender).Caption);
end;

procedure TMainForm.ActionWindowFullScreenWithoutMainMenuExecute(Sender: TObject);
begin
  if WindowFullScreenWithMenu.Checked then
    ActionWindowFullScreenWithoutMainMenu.Checked := False
  else
    ActionWindowFullScreenWithoutMainMenu.Checked := not ActionWindowFullScreenWithoutMainMenu.Checked;
  WindowFullScreenWithMenu.Checked := False;
  ViewMainPanel.OnResize := nil;
  FProject.Viewer.Handle := 0;
  if ActionWindowFullScreenWithoutMainMenu.Checked then
  begin
    Menu := nil;
    MainBottomPanel.Hide;
    ScrollBarZ.Hide;
    BorderStyle := bsNone;
  end
  else
  begin
    if FMenuForm <> nil then
      FMenuForm.Menu := nil;
    Menu := MainMenu;
    MainBottomPanel.Show;
    ScrollBarZ.Show;
    BorderStyle := bsSizeable;
  end;
  FProject.Viewer.Handle := ViewMainPanel.Handle;
  ViewMainPanel.OnResize := Resize;
  Resize(ViewMainPanel);
end;

procedure TMainForm.WindowFullScreenWithMenuClick(Sender: TObject);
begin
  if ActionWindowFullScreenWithoutMainMenu.Checked then
    WindowFullScreenWithMenu.Checked := False
  else
    WindowFullScreenWithMenu.Checked := not WindowFullScreenWithMenu.Checked;
  ActionWindowFullScreenWithoutMainMenu.Checked := False;
  ViewMainPanel.OnResize := nil;
  FProject.Viewer.Handle := 0;
  if FMenuForm <> nil then
    FMenuForm.Menu := nil;
  Menu := MainMenu;
  if WindowFullScreenWithMenu.Checked then
  begin
    MainBottomPanel.Hide;
    ScrollBarZ.Hide;
    BorderStyle := bsNone;
  end
  else
  begin
    MainBottomPanel.Show;
    ScrollBarZ.Show;
    BorderStyle := bsSizeable;
  end;
  FProject.Viewer.Handle := ViewMainPanel.Handle;
  ViewMainPanel.OnResize := Resize;
  Resize(ViewMainPanel);
end;

procedure TMainForm.ActionFileReloadMapExecute(Sender: TObject);
begin
  SetNullBrush(GroundBrush);
  FProject.LoadFromFileGameMap(FFileName, '', False);
  FormNewMapDlg.SetSeasonSet(FProject.Map.SeasonSet);
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildSelectionPalette(Sender);
  FormPaletteForm.BuildTerrainsGallery(Sender);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Sender);
  Caption := sCaption + ' - ' + '[' + FFileName + ']';
  FProject.EditManager.Modified := False;
  CameraEditForm.RefreshCamera;
end;

procedure TMainForm.ViewPerformancesClick(Sender: TObject);
begin
  ViewPerformances.Checked := not ViewPerformances.Checked;
  FProject.ShowPerformance(ViewPerformances.Checked, ViewPerformances.Checked, ViewPerformances.Checked,
    ViewPerformances.Checked, ViewPerformances.Checked);
end;

procedure TMainForm.AdvancedCadencerSetupClick(Sender: TObject);
begin
  FormCandencerSetup.SetProject(FProject);
  FormCandencerSetup.Show;
end;

procedure TMainForm.ModulePFXSrcEditorClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject <> nil then
  begin
    FormPFXSourceEditor.PFXSourceLibrary := FProject.Resource.PFXSourceLibrary;
    Obj := GetLastPickedGameObject;
    if Obj <> nil then
      FormPFXSourceEditor.ObjectEffects := Obj.Effects
    else
      FormPFXSourceEditor.ObjectEffects := nil;
    FormPFXSourceEditor.Show;
  end;
end;

procedure TMainForm.AdvancedBehavioursItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if FProject <> nil then
  begin
    Obj := GetLastPickedGameObject;
    if Obj <> nil then
    begin
      FormBehaviours.Behaviours := Obj.Behaviours;
      FormBehaviours.Show;
    end;
  end;
end;

procedure TMainForm.AdvancedCameraBehavioursItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormBehaviours.Behaviours := FProject.Camera.Behaviours;
    FormBehaviours.Show;
  end;
end;

procedure TMainForm.AdvancedCameraTargetBehavioursItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormBehaviours.Behaviours := FProject.Camera.TargetObject.Behaviours;
    FormBehaviours.Show;
  end;
end;

procedure TMainForm.LayerItemClick(Sender: TObject);
begin
  FormPaletteForm.PanelsCheck(TMenuItem(Sender).Tag);
end;

procedure TMainForm.AdvancedMemInfoClick(Sender: TObject);
begin
  ShowFastMMUsageTracker;
end;

procedure TMainForm.LayerPaletteClick(Sender: TObject);
begin
  FormPaletteForm.Show;
end;

procedure TMainForm.ModuleStateMachinesCollectionItemClick(Sender: TObject);
begin
  FormStateMachines.Project := FProject;
  FormStateMachines.SetStateMachineLibrary(FProject.MachineLibrary);
  FormStateMachines.Show;
end;

procedure TMainForm.ViewHorizonClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.HorizonRender.Enabled := not FProject.RenderTree.HorizonRender.Enabled;
    ViewHorizon.Checked := FProject.RenderTree.HorizonRender.Enabled;
    if FProject.RenderTree.HorizonRender.Enabled then
      FProject.RenderTree.HorizonRender.UpdateHorizonTexture;
  end;
end;

procedure TMainForm.LightShaderEditorClick(Sender: TObject);
begin
  LightShaderForm.SetLightShader(FProject.RenderTree.ShadowMap.LightShader);
  LightShaderForm.Show;
end;

procedure TMainForm.ViewBloomItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModuleBloomCollectionClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    PHDRForm.SetPHDRCollection(FProject.Map.PHDRCollection);
    PHDRForm.Show;
  end;
end;

procedure TMainForm.ViewCoverItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.Terrain.HeightField.CoverEnabled := not FProject.RenderTree.Terrain.HeightField.CoverEnabled;
    ViewCoverItem.Checked := FProject.RenderTree.Terrain.HeightField.CoverEnabled;
  end;
end;

procedure TMainForm.ModuleCoverEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormCover.Project := FProject;
    FormCover.Show;
  end;
end;

procedure TMainForm.ViewCoverPPLItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.Terrain.HeightField.CoverPPLEnabled := not FProject.RenderTree.Terrain.HeightField.CoverPPLEnabled;
    ViewCoverPPLItem.Checked := FProject.RenderTree.Terrain.HeightField.CoverPPLEnabled;
  end;
end;

procedure TMainForm.ModuleBrushMaterialCollectionClick(Sender: TObject);
begin
  FormMaterialLibrary.ClassMaterialLibrary := FProject.Resource.BrushMaterialLibrary;
  FormMaterialLibrary.ShowModal;
end;

procedure TMainForm.ShowSecondViewerClick(Sender: TObject);
begin
  FormSecondViewer(FProject).Show;
end;

procedure TMainForm.ScriptMenuExecuteClick(Sender: TObject);
begin
  FormDebug.ExecuteState(TMenuItem(Sender).Hint);
end;

procedure TMainForm.ModuleLocaleTableClick(Sender: TObject);
begin
  if FProject <> nil then
    FormLocaleTableList(FProject.Resource.LocaleTable, FProject.Resource.LocaleTableList).ShowModal;
end;

procedure TMainForm.MenuItemReloadGUIMaterialsClick(Sender: TObject);
begin
  FProject.Resource.ButtonCollection.MaterialLibraryInterface.MaterialLibrary.ReloadTextures;
end;

procedure TMainForm.MenuItemReloadSoundsClick(Sender: TObject);
var
  I: Integer;
begin
  for I := FProject.Resource.SoundLibraryCollection.Count - 1 downto 0 do
    FProject.Resource.SoundLibraryCollection.GetItems(I).SoundLibrary.Samples.ReloadSoundSamples;
end;

procedure TMainForm.MenuItemFontsClick(Sender: TObject);
begin
  FProject.Resource.FontCollection.ReloadFonts;
end;

procedure TMainForm.ModuleAnimationlibraryClick(Sender: TObject);
begin
  FormAnimationsLibrary.SetAnimationsLib(FProject.Resource.AnimationsLibrary);
  FormAnimationsLibrary.ShowModal;
end;

procedure TMainForm.ModuleTrackPointLibraryClick(Sender: TObject);
begin
  FormTrackPointLibrary.Execute(FProject.Resource.TrackPointLibrary).ShowModal;
end;

procedure TMainForm.MenuItemRestartPropertiesClick(Sender: TObject);
begin
  FormRestartProperties.Project := FProject;
  FormRestartProperties.ShowModal;
end;

procedure TMainForm.MenuItemSaveReplayClick(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    ShowMessage('Select original map file');
    if OpenDialog.Execute then
      FProject.ReplaySaveToFile(SaveDialog.FileName, OpenDialog.FileName);
  end;
end;

procedure TMainForm.MenuItemMapEditCleanReplayClick(Sender: TObject);
begin
  FProject.RecordManager.Initialize;
end;

procedure TMainForm.ShowExternMenu;
begin
  if FMenuForm = nil then
  begin
    FMenuForm := TForm.Create(Self);
    FMenuForm.FormStyle := fsStayOnTop;
    FMenuForm.BorderStyle := bsSizeToolWin;
    FMenuForm.ClientWidth := 437;
    FMenuForm.ClientHeight := 18;
    FMenuForm.AutoScroll := False;
  end;
  Menu := nil;
  FMenuForm.Menu := MainMenu;
  FMenuForm.Show;
  FMenuForm.BringToFront;
  RegisterHotKeys;
end;

procedure TMainForm.AttachDetachMainMenu1Click(Sender: TObject);
begin
  if BorderStyle = bsNone then
  begin
    ViewMainPanel.OnResize := nil;
    FProject.Viewer.Handle := 0;
    if (FMenuForm <> nil) and FMenuForm.Visible then
    begin
      FMenuForm.Hide;
      FMenuForm.Menu := nil;
    end
    else
      ShowExternMenu;
    FProject.Viewer.Handle := ViewMainPanel.Handle;
    ViewMainPanel.OnResize := Resize;
    Resize(ViewMainPanel);
  end;
end;

procedure TMainForm.RegisterHotKeys;
begin
  UnRegisterHotKeys;
  if (FProject <> nil) and (FProject.Mode <> pmEdit) then
  begin
    Windows.RegisterHotKey(Handle, 101, 0, VK_SNAPSHOT);
    Windows.RegisterHotKey(Handle, 102, MOD_ALT, VK_SNAPSHOT);
  end;
end;

procedure TMainForm.UnRegisterHotKeys;
begin
  Windows.UnregisterHotKey(Handle, 101);
  Windows.UnregisterHotKey(Handle, 102);
end;

procedure TMainForm.PopupMenuGOCatchObjectClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := GetLastPickedGameObject;
  if Obj <> nil then
    TFormSceneObjectInfo.Execute(Obj, FProject.Cadencer);
end;

procedure TMainForm.MainMenuItemExportSnapShotBitmapClick(Sender: TObject);
var
  Picture: TPicture;
begin
  if SavePictureDialog.Execute then
  begin
    Picture := TPicture.Create;
    try
      Picture.Assign(FProject.SnapShotBitmap);
      Picture.SaveToFile(SavePictureDialog.FileName);
    finally
      Picture.Free;
    end;
  end;
end;

procedure TMainForm.MainMenuItemImportSnapShotBitmapClick(Sender: TObject);
var
  Picture: TPicture;
begin
  if OpenPictureDialog.Execute then
  begin
    Picture := TPicture.Create;
    try
      Picture.LoadFromFile(OpenPictureDialog.FileName);
      FProject.SnapShotBitmap.Assign(Picture.Bitmap);
    finally
      Picture.Free;
    end;
  end;
end;

procedure TMainForm.AdvancedMapInfoClick(Sender: TObject);
begin
  FormMapInfo(FProject).Show;
end;

procedure TMainForm.ActionCloseAppExecute(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.MainMenuItemCaptureClick(Sender: TObject);
begin
  if FCaptureForm = nil then
    FCaptureForm := TFormCapture.Create(Self, FProject);
  FCaptureForm.Show;
end;

procedure TMainForm.AdvancedResetHeightFieldItemClick(Sender: TObject);
begin
  FormResetHeightFieldDlg.Project := FProject;
  FormResetHeightFieldDlg.Show;
end;

procedure TMainForm.ModuleHDRClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewNoHDRItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.HDRType := htNone;
    ViewNoHDRItem.Checked := True;
    ViewPseudoHDRItem.Checked := False;
  end;
end;

procedure TMainForm.ViewPseudoHDRItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.HDRType := htPseudoHDR;
    ViewNoHDRItem.Checked := False;
    ViewPseudoHDRItem.Checked := True;
  end;
end;

procedure TMainForm.ViewHDRItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewNoHDRItem.Checked := False;
    ViewPseudoHDRItem.Checked := False;
  end;
end;

procedure TMainForm.PopupMenuSelectGroupsUnitsClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if FProject.Mode = pmEdit then
    for I := 0 to FProject.EditManager.PickedObjects.CountOfPickedObjects - 1 do
      if FProject.EditManager.PickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        Obj := TXGameObject(FProject.EditManager.PickedObjects.GetPickedObject(I));
        if Obj.Group <> nil then
        begin
          FProject.EditManager.PickedObjects.ClearPickedObjects;
          for J := 0 to Obj.Group.CountGameObjects - 1 do
            FProject.EditManager.PickedObjects.PickObject(Obj.Group.GetGameObject(J));
          FProject.EditManager.UpdatePicked;
          Exit;
        end;
      end;
end;

procedure TMainForm.ApplicationEventsActivate(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) then
  begin
    if FProject.Cadencer.Enabled then
      FProject.DoClipCursor(FProject.ClipCursor);
    FProject.DoOnActivate;
  end;
end;

procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Mode = pmRun) and (FProject.RecordManager.Mode = 0) then
    FProject.DoOnDeactivate
  else if FProject <> nil then
    FProject.DoClipCursor(False);
end;

procedure TMainForm.AdvancedTerrainBorderClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormTerrainBorders.SetTerrainBorders(FProject.RenderTree.TerrainBorders);
    FormTerrainBorders.Show;
  end;
end;

procedure TMainForm.HelpEditorHelpItemClick(Sender: TObject);
begin
  if DirectoryExists('help\') then
    ShowHTMLUrl('help\')
  else
    ShowMessage('Help files not found');
end;

procedure TMainForm.MenuItemViewinAnimationViewerClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := GetLastPickedGameObject;
  if Obj <> nil then
  begin
    FormAnimationPreview.SetProject(FProject);
    FormAnimationPreview.SetAnimateObject(Obj);
    FormAnimationPreview.Show;
  end;
end;

procedure TMainForm.MenuItemShowCameraTargetClick(Sender: TObject);
begin
  FProject.Camera.TargetObject.ShowAxes := not FProject.Camera.TargetObject.ShowAxes;
end;

procedure TMainForm.MenuItemManipuliatorClick(Sender: TObject);
begin
  MenuItemManipuliatorGroupMode.Checked := FProject.EditManager.EditorBrush.ShowGroupTransform;
  MenuItemManipuliatorWorldTransform.Checked := FProject.EditManager.EditorBrush.ShowWorldTransform;
  MenuItemManipuliatorBoundingBox.Checked := FProject.EditManager.EditorBrush.ShowBoundingBox;
  MenuItemManipuliatorScale.Checked := FProject.EditManager.EditorBrush.Mode = ebmScale;
  MenuItemManipuliatorMove.Checked := FProject.EditManager.EditorBrush.Mode = ebmMove;
  MenuItemManipuliatorRotate.Checked := FProject.EditManager.EditorBrush.Mode = ebmRotate;
  MenuItemManipuliatorDisabled.Checked := FProject.EditManager.EditorBrush.Mode = ebmNone;
  MenuItemManipuliatorCustAABBinSP.Checked := FProject.EditManager.EditorBrush.ShowCustAABBinSP;
  MenuItemManipuliatorTrackPoints.Checked := FProject.EditManager.EditorBrush.ShowTrackPoints;
end;

procedure TMainForm.MenuItemManipuliatorGroupModeClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.ShowGroupTransform := not MenuItemManipuliatorGroupMode.Checked;
end;

procedure TMainForm.MenuItemManipuliatorWorldTransformClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.ShowWorldTransform := not MenuItemManipuliatorWorldTransform.Checked;
end;

procedure TMainForm.MenuItemManipuliatorBoundingBoxClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.ShowBoundingBox := not MenuItemManipuliatorBoundingBox.Checked;
end;

procedure TMainForm.MenuItemManipuliatorScaleClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.Mode := ebmScale;
end;

procedure TMainForm.MenuItemManipuliatorMoveClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.Mode := ebmMove;
end;

procedure TMainForm.MenuItemManipuliatorRotateClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.Mode := ebmRotate;
end;

procedure TMainForm.MenuItemManipuliatorDisabledClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.Mode := ebmNone;
end;

procedure TMainForm.FileOpenPauseItemClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    if FProject.EditManager.Modified then
      case MessageDlg(Format(sSaveChanges, [FFileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    LoadFromFileGameMap(OpenDialog.FileName);
    FProject.ProgressPauseMode := True;
  end;
end;

procedure TMainForm.AdvancedMapGeneratorItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMapGen.Project := FProject;
    FormMapGen.Show;
  end;
end;

procedure TMainForm.CreatePatternClick(Sender: TObject);
begin
end;

procedure TMainForm.PatternMaskViewItemClick(Sender: TObject);
begin
  PatternMaskViewItem.Checked := not PatternMaskViewItem.Checked;
  if FProject <> nil then
    FProject.RenderTree.PatternMask.Visible := PatternMaskViewItem.Checked;
end;

procedure TMainForm.LayerPatternsItemClick(Sender: TObject);
begin
  FormPaletteForm.PanelsCheck(TMenuItem(Sender).Tag);
  FormPaletteForm.Show;
end;

procedure TMainForm.AdvancedModifyTilesetSeason1Click(Sender: TObject);

  { cell (Row, Col) relative to the center of the map; the cells outside the map belong to the eight border grids }
  function GetTileInf(Row, Col: Integer): TXTileInf;
  var
    HalfWidth, HalfHeight, BorderSize: Integer;
  begin
    HalfHeight := FProject.Terrain.TerrainData.Height div 2;
    HalfWidth := FProject.Terrain.TerrainData.Width div 2;
    BorderSize := FProject.Terrain.TerrainBorders.Grids[3].Width;
    if Row < -HalfHeight then
    begin
      if Col < -HalfWidth then
        Result := FProject.Terrain.TerrainBorders.Grids[0].GetTileInf(-Row - HalfHeight - 1, BorderSize + Col + HalfWidth)
      else if Col < HalfWidth then
        Result := FProject.Terrain.TerrainBorders.Grids[1].GetTileInf(-Row - HalfHeight - 1, Col + HalfWidth)
      else
        Result := FProject.Terrain.TerrainBorders.Grids[2].GetTileInf(-Row - HalfHeight - 1, Col - HalfWidth);
    end
    else if Row < HalfHeight then
    begin
      if Col < -HalfWidth then
        Result := FProject.Terrain.TerrainBorders.Grids[3].GetTileInf(-Row + HalfHeight - 1, BorderSize + Col + HalfWidth)
      else if Col < HalfWidth then
        Result := FProject.Terrain.TerrainData.GetTileInf(Col + HalfWidth, Row + HalfHeight)
      else
        Result := FProject.Terrain.TerrainBorders.Grids[4].GetTileInf(-Row + HalfHeight - 1, Col - HalfWidth);
    end
    else
    begin
      if Col < -HalfWidth then
        Result := FProject.Terrain.TerrainBorders.Grids[5].GetTileInf(-Row + BorderSize + HalfHeight - 1,
          BorderSize + Col + HalfWidth)
      else if Col < HalfWidth then
        Result := FProject.Terrain.TerrainBorders.Grids[6].GetTileInf(-Row + BorderSize + HalfHeight - 1, Col + HalfWidth)
      else
        Result := FProject.Terrain.TerrainBorders.Grids[7].GetTileInf(-Row + BorderSize + HalfHeight - 1, Col - HalfWidth);
    end;
  end;

  procedure SetTileInf(Row, Col: Integer; Value: TXTileInf);
  var
    HalfWidth, HalfHeight, BorderSize: Integer;
  begin
    HalfHeight := FProject.Terrain.TerrainData.Height div 2;
    HalfWidth := FProject.Terrain.TerrainData.Width div 2;
    BorderSize := FProject.Terrain.TerrainBorders.Grids[3].Width;
    if Row < -HalfHeight then
    begin
      if Col < -HalfWidth then
        FProject.Terrain.TerrainBorders.Grids[0].SetTileInf(-Row - HalfHeight - 1, BorderSize + Col + HalfWidth, Value)
      else if Col < HalfWidth then
        FProject.Terrain.TerrainBorders.Grids[1].SetTileInf(-Row - HalfHeight - 1, Col + HalfWidth, Value)
      else
        FProject.Terrain.TerrainBorders.Grids[2].SetTileInf(-Row - HalfHeight - 1, Col - HalfWidth, Value);
    end
    else if Row < HalfHeight then
    begin
      if Col < -HalfWidth then
        FProject.Terrain.TerrainBorders.Grids[3].SetTileInf(-Row + HalfHeight - 1, BorderSize + Col + HalfWidth, Value)
      else if Col < HalfWidth then
        FProject.Terrain.TerrainData.SetTileInf(Col + HalfWidth, Row + HalfHeight, Value)
      else
        FProject.Terrain.TerrainBorders.Grids[4].SetTileInf(-Row + HalfHeight - 1, Col - HalfWidth, Value);
    end
    else
    begin
      if Col < -HalfWidth then
        FProject.Terrain.TerrainBorders.Grids[5].SetTileInf(-Row + BorderSize + HalfHeight - 1,
          BorderSize + Col + HalfWidth, Value)
      else if Col < HalfWidth then
        FProject.Terrain.TerrainBorders.Grids[6].SetTileInf(-Row + BorderSize + HalfHeight - 1, Col + HalfWidth, Value)
      else
        FProject.Terrain.TerrainBorders.Grids[7].SetTileInf(-Row + BorderSize + HalfHeight - 1, Col - HalfWidth, Value);
    end;
  end;

  { the tile block of the current season that replaces a tile block of the season OldSeason }
  function GetSeasonTile(Tile: Integer; OldSeason: TXSeasonType): Integer;
  var
    TexName: string;
    TileBlock: TXTileBlock;
    TileSeason: TXTileSeason;
    Index: Integer;
  begin
    Result := Tile;
    if OldSeason <> FProject.Map.SeasonSet.SeasonIndex then
    begin
      TileBlock := FProject.Map.SeasonSet.GetSeason(OldSeason).GetTileBlock(Tile);
      if TileBlock <> nil then
      begin
        TileSeason := FProject.Resource.TileSeasonLibrary.GetTileSeasonByTexName(TileBlock.TileBlockName);
        if TileSeason <> nil then
          TexName := TileSeason.GetTexNameBySeason(FProject.Map.SeasonSet.SeasonIndex);
      end;
      if TexName <> '' then
      begin
        Index := FProject.Map.SeasonSet.GetSeason(FProject.Map.SeasonSet.SeasonIndex).FindTileBlock(TexName);
        if Index >= 0 then
          Result := Index;
      end;
    end;
  end;

var
  SetIndex, SeasonTerrain, Row, Col: Integer;
  Season: TXSeasonType;
  TileInf: TXTileInf;
begin
  FormNewMapDlg.SeasonSetLibrary := FProject.Resource.SeasonSetLibrary;
  FormNewMapDlg.Terrain := FProject.Terrain;
  FormNewMapDlg.SetMap(FProject.Map);
  SetIndex := FProject.Resource.SeasonSetLibrary.DefaultIndex;
  Season := FProject.Resource.SeasonSetLibrary.DefaultSet.SeasonIndex;
  SeasonTerrain := FProject.Resource.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.SetEditAllowed(True);
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if FormNewMapDlg.RandomHeight then
      FProject.Terrain.ResetRandomHeight;
    FProject.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
    if FormNewMapDlg.ChooseTerrainBlock then
      FProject.Terrain.Reset(FormNewMapDlg.ComboBoxInitialTerrainBlock.ItemIndex);
    for Row := -(FProject.Terrain.TerrainData.Height div 2 + FProject.Terrain.TerrainBorders.Grids[3].Width) to
      FProject.Terrain.TerrainData.Height div 2 + FProject.Terrain.TerrainBorders.Grids[3].Width do
      for Col := -(FProject.Terrain.TerrainData.Width div 2 + FProject.Terrain.TerrainBorders.Grids[3].Width) to
        FProject.Terrain.TerrainData.Width div 2 + FProject.Terrain.TerrainBorders.Grids[3].Width do
      begin
        TileInf := GetTileInf(Row, Col);
        TileInf.Tiles[0] := GetSeasonTile(TileInf.Tiles[0], Season);
        TileInf.Tiles[1] := GetSeasonTile(TileInf.Tiles[1], Season);
        TileInf.Tiles[2] := GetSeasonTile(TileInf.Tiles[2], Season);
        TileInf.Tiles[3] := GetSeasonTile(TileInf.Tiles[3], Season);
        SetTileInf(Row, Col, TileInf);
      end;
    FProject.Terrain.Update;
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
  end
  else
  begin
    FormNewMapDlg.SeasonSetLibrary.SetDefaultIndex(SetIndex);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.SetDefaultIndex(Season);
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.SetDefaultIndex(SeasonTerrain);
    FProject.Terrain.Update;
  end;
end;

procedure TMainForm.ModuleLightPatternsLibraryClick(Sender: TObject);
begin
  LightPatternForm.Project := FProject;
  LightPatternForm.Show;
end;

procedure TMainForm.AdvancedMapMakerItemClick(Sender: TObject);
begin
  if GlobalMapForm.Project <> FProject then
    GlobalMapForm.Project := FProject;
  GlobalMapForm.Show;
end;

procedure TMainForm.ViewDOFItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.DOFEnable := not FProject.RenderTree.DOFEnable;
    ViewDOFItem.Checked := FProject.RenderTree.DOFEnable;
  end;
end;

procedure TMainForm.ViewSSAOItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.SSAOEnable := not FProject.RenderTree.SSAOEnable;
    ViewSSAOItem.Checked := FProject.RenderTree.SSAOEnable;
  end;
end;

procedure TMainForm.ViewFXAAItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.FXAAEnable := not FProject.RenderTree.FXAAEnable;
    ViewFXAAItem.Checked := FProject.RenderTree.FXAAEnable;
  end;
end;

procedure TMainForm.ViewSelfShadowingTerrainItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.RenderTree.Terrain.HeightField.SelfShadowing := not FProject.RenderTree.Terrain.HeightField.SelfShadowing;
    ViewSelfShadowingTerrainItem.Checked := FProject.RenderTree.Terrain.HeightField.SelfShadowing;
  end;
end;

procedure TMainForm.ViewAADefaultSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aaDefault;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAANoneSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aaNone;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA2xSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aa2x;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA2xHQSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aa2xHQ;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA4xSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aa4x;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA4xHQSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.AntiAliasing := aa4xHQ;
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewTFNoneSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfNone;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFIsotropicSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfIsotropic;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropicSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfAnisotropic;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic4xSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfAnisotropic4x;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic8xSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfAnisotropic8x;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic16xSubItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Viewer.TextureFilteringQuality := tfAnisotropic16x;
    FProject.Resource.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewMenuItemClick(Sender: TObject);
begin
  if FProject <> nil then
    RefreshViewMenuItems;
end;

procedure TMainForm.ViewWaterLowSubItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Map.WaterManager.ReflectionMode <> wrmLow) then
  begin
    FProject.Map.WaterManager.ReflectionMode := wrmLow;
    FProject.RenderTree.Terrain.HeightField.CacheDirty := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterMediumSubItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Map.WaterManager.ReflectionMode <> wrmMedium) then
  begin
    FProject.Map.WaterManager.ReflectionMode := wrmMedium;
    FProject.RenderTree.Terrain.HeightField.CacheDirty := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterHighSubItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Map.WaterManager.ReflectionMode <> wrmHigh) then
  begin
    FProject.Map.WaterManager.ReflectionMode := wrmHigh;
    FProject.RenderTree.Terrain.HeightField.CacheDirty := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterUltraSubItemClick(Sender: TObject);
begin
  if (FProject <> nil) and (FProject.Map.WaterManager.ReflectionMode <> wrmUltra) then
  begin
    FProject.Map.WaterManager.ReflectionMode := wrmUltra;
    FProject.RenderTree.Terrain.HeightField.CacheDirty := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.RefreshAntiAliasingGUI;
begin
  if FProject <> nil then
  begin
    ViewAADefaultSubItem.Checked := False;
    ViewAANoneSubItem.Checked := False;
    ViewAA2xSubItem.Checked := False;
    ViewAA2xHQSubItem.Checked := False;
    ViewAA4xSubItem.Checked := False;
    ViewAA4xHQSubItem.Checked := False;
    case FProject.AntiAliasing of
      aaDefault: ViewAADefaultSubItem.Checked := True;
      aaNone: ViewAANoneSubItem.Checked := True;
      aa2x: ViewAA2xSubItem.Checked := True;
      aa2xHQ: ViewAA2xHQSubItem.Checked := True;
      aa4x: ViewAA4xSubItem.Checked := True;
      aa4xHQ: ViewAA4xHQSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshTextureFilteringQualityGUI;
begin
  if FProject <> nil then
  begin
    ViewTFNoneSubItem.Checked := False;
    ViewTFIsotropicSubItem.Checked := False;
    ViewTFAnisotropicSubItem.Checked := False;
    ViewTFAnisotropic4xSubItem.Checked := False;
    ViewTFAnisotropic8xSubItem.Checked := False;
    ViewTFAnisotropic16xSubItem.Checked := False;
    case FProject.Viewer.TextureFilteringQuality of
      tfNone: ViewTFNoneSubItem.Checked := True;
      tfIsotropic: ViewTFIsotropicSubItem.Checked := True;
      tfAnisotropic: ViewTFAnisotropicSubItem.Checked := True;
      tfAnisotropic4x: ViewTFAnisotropic4xSubItem.Checked := True;
      tfAnisotropic8x: ViewTFAnisotropic8xSubItem.Checked := True;
      tfAnisotropic16x: ViewTFAnisotropic16xSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshWaterGUI;
begin
  if FProject <> nil then
  begin
    ViewWaterLowSubItem.Checked := False;
    ViewWaterMediumSubItem.Checked := False;
    ViewWaterHighSubItem.Checked := False;
    ViewWaterUltraSubItem.Checked := False;
    case FProject.Map.WaterManager.ReflectionMode of
      wrmLow: ViewWaterLowSubItem.Checked := True;
      wrmMedium: ViewWaterMediumSubItem.Checked := True;
      wrmHigh: ViewWaterHighSubItem.Checked := True;
      wrmUltra: ViewWaterUltraSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshViewMenuItems;
begin
  if FProject <> nil then
  begin
    if not FProject.Terrain.HeightField.Visible or (FProject.Terrain.HeightField.DrawMode = hdmHidden) then
    begin
      ViewTerrainTexturedItem.Checked := False;
      ViewTerrainWireframeItem.Checked := False;
      ViewTerrainHiddenItem.Checked := True;
    end
    else if FProject.Terrain.HeightField.Visible and (FProject.Terrain.HeightField.DrawMode = hdmWireframe) then
    begin
      ViewTerrainTexturedItem.Checked := False;
      ViewTerrainWireframeItem.Checked := True;
      ViewTerrainHiddenItem.Checked := False;
    end
    else if FProject.Terrain.HeightField.Visible and (FProject.Terrain.HeightField.DrawMode = hdmTextured) then
    begin
      ViewTerrainTexturedItem.Checked := True;
      ViewTerrainWireframeItem.Checked := False;
      ViewTerrainHiddenItem.Checked := False;
    end;
    ViewMiniMapItem.Checked := FProject.RenderTree.MiniMap.Visible;
    ViewUnitsItem.Checked := FProject.SpacePartition.Visible;
    if roTwoSideLighting in FProject.Viewer.Buffer.ContextOptions then
      TwoSideLightingItem.Checked := True
    else
      TwoSideLightingItem.Checked := False;
    ViewCoverItem.Checked := FProject.RenderTree.Terrain.HeightField.CoverEnabled;
    ViewCoverPPLItem.Checked := FProject.RenderTree.Terrain.HeightField.CoverPPLEnabled;
    ViewShadowsItem.Checked := FProject.RenderTree.ShadowEnable;
    ViewGLSLShaderItem.Checked := FProject.RenderTree.ShadowMap.LightShader.Enabled;
    ViewHorizon.Checked := FProject.RenderTree.HorizonRender.Enabled;
    ViewNoHDRItem.Checked := FProject.RenderTree.HDRType = htNone;
    ViewPseudoHDRItem.Checked := FProject.RenderTree.HDRType = htPseudoHDR;
    ViewDOFItem.Checked := FProject.RenderTree.DOFEnable;
    ViewSSAOItem.Checked := FProject.RenderTree.SSAOEnable;
    ViewFXAAItem.Checked := FProject.RenderTree.FXAAEnable;
    ViewSelfShadowingTerrainItem.Checked := FProject.RenderTree.Terrain.HeightField.SelfShadowing;
    ViewLightingItem.Checked := FProject.Viewer.Buffer.Lighting;
    ViewSkyItem.Checked := FProject.RenderTree.Environment.SkyDome.Visible;
    ViewCloudItem.Checked := FProject.RenderTree.Environment.CloudsBlock.Visible;
    ViewSunItem.Checked := FProject.RenderTree.Environment.LensFlare.Visible or
      FProject.RenderTree.Environment.TexturedLensFlare.Visible;
    ViewSedimentItem.Checked := FProject.RenderTree.Environment.ParticleCubeManager.Visible;
    ViewFogEffectsItem.Checked := FProject.Viewer.Buffer.FogEnable;
    AIRegionViewItem.Checked := FProject.RenderTree.AIRegionViewer.Visible;
    PatternMaskViewItem.Checked := FProject.RenderTree.PatternMask.Visible;
    CollisionViewItem.Checked := FProject.RenderTree.WorldViewer.Visible and
      FProject.RenderTree.WorldViewer.CollisionVisible;
    TopologyViewItem.Checked := FProject.RenderTree.WorldViewer.Visible and
      FProject.RenderTree.WorldViewer.TopologyVisible;
    ArmiesViewItem.Checked := FProject.RenderTree.ArmiesViewer.Visible;
    ViewTimeItem.Checked := FProject.DateTimeManager.Enabled;
    RefreshAntiAliasingGUI;
    RefreshTextureFilteringQualityGUI;
    RefreshWaterGUI;
    ViewVSyncModeItem.Checked := FProject.Viewer.VSyncMode = vsmSync;
  end;
end;

procedure TMainForm.AdvancedDecalConnectionItemClick(Sender: TObject);
begin
  DecalConnectionForm.Project := FProject;
  DecalConnectionForm.Show;
end;

procedure TMainForm.AdvancedDecalRefreshClick(Sender: TObject);
begin
  FProject.DecalSetManager.DecalSetList.LoadFromFile(FProject.Resource.DecalSetListFileName);
  FProject.DecalManager.Clear;
  if DecalConnectionForm.SameRoad then
    FProject.GlobalMapGen.RandKey := DecalConnectionForm.RandKey;
  DecalConnectionForm.RandKey := FProject.GlobalMapGen.RandKey;
  if DecalConnectionForm.DecalSet <> nil then
    with FProject do
    begin
      DecalSetManager.BuildConnections(DecalConnectionForm.DecalSet.Name, DecalConnectionForm.Positions);
      RenderTree.HorizonRender.UpdateHorizonTexture;
    end;
end;

procedure TMainForm.ModuleWaterFieldsClick(Sender: TObject);
begin
  WaterFieldsForm.SetWaterFields(FProject.Map.WaterFields);
  WaterFieldsForm.Show;
end;

procedure TMainForm.MenuItemManipuliatorCustAABBinSPClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.ShowCustAABBinSP := not MenuItemManipuliatorCustAABBinSP.Checked;
end;

procedure TMainForm.MenuItemManipuliatorTrackPointsClick(Sender: TObject);
begin
  FProject.EditManager.EditorBrush.ShowTrackPoints := not MenuItemManipuliatorTrackPoints.Checked;
end;

procedure TMainForm.AdvancedQueryStateMachineItemClick(Sender: TObject);
begin
  AIXEditor.SetStateMachine(DMScript.QueryMachine.StateMachine);
  AIXEditor.SetOnEnter(nil);
  AIXEditor.SetOnExit(nil);
  AIXEditorShowModal;
end;

procedure TMainForm.AdvancedReplaceUnitsItemClick(Sender: TObject);
begin
  FormReplaceUnitsDlg.Project := FProject;
  FormReplaceUnitsDlg.Show;
end;

procedure TMainForm.AdvancedReplaceTilesItemClick(Sender: TObject);
begin
  FormReplaceTilesDlg.SetProject(FProject);
  FormReplaceTilesDlg.Show;
end;

procedure TMainForm.ReloadCoverLibraryClick(Sender: TObject);
begin
  with FProject do
    Map.CoverManager.LoadFromTextFile(Resource.DirPath + Resource.CoverManagerFileName);
end;

procedure TMainForm.ViewVSyncModeItemClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    ViewVSyncModeItem.Checked := not ViewVSyncModeItem.Checked;
    if ViewVSyncModeItem.Checked then
      FProject.Viewer.VSyncMode := vsmSync
    else
      FProject.Viewer.VSyncMode := vsmNoSync;
  end;
end;

procedure TMainForm.LayerTerrainBrushSizeIncItemClick(Sender: TObject);
begin
  FormPaletteForm.TrackBarBrushSize.Position := FormPaletteForm.TrackBarBrushSize.Position + 1;
end;

procedure TMainForm.LayerTerrainBrushSizeDecItemClick(Sender: TObject);
begin
  FormPaletteForm.TrackBarBrushSize.Position := FormPaletteForm.TrackBarBrushSize.Position - 1;
end;

procedure TMainForm.DoMoveLeft(Obj: TXGameObject);
begin
  Obj.Position.X := Obj.Position.X - 0.1;
end;

procedure TMainForm.DoMoveRight(Obj: TXGameObject);
begin
  Obj.Position.X := Obj.Position.X + 0.1;
end;

procedure TMainForm.DoMoveUp(Obj: TXGameObject);
begin
  Obj.Position.Z := Obj.Position.Z - 0.1;
end;

procedure TMainForm.DoMoveDown(Obj: TXGameObject);
begin
  Obj.Position.Z := Obj.Position.Z + 0.1;
end;

procedure TMainForm.DoRotateLeft(Obj: TXGameObject);
begin
  Obj.RollAngle := Obj.RollAngle - 10;
end;

procedure TMainForm.DoRotateRight(Obj: TXGameObject);
begin
  Obj.RollAngle := Obj.RollAngle + 10;
end;

procedure TMainForm.DoScaleUp(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0.001, 0.001, 0.001);
  Obj.Scale.Translate(V);
end;

procedure TMainForm.DoScaleDown(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, -0.001, -0.001, -0.001);
  Obj.Scale.Translate(V);
end;

procedure TMainForm.DoScaleUpXY(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0.001, 0.001, 0);
  Obj.Scale.Translate(V);
end;

procedure TMainForm.DoScaleUpZ(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0, 0, 0.001);
  Obj.Scale.Translate(V);
end;

procedure TMainForm.DoScaleDownXY(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, -0.001, -0.001, 0);
  Obj.Scale.Translate(V);
end;

procedure TMainForm.DoScaleDownZ(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0, 0, -0.001);
  Obj.Scale.Translate(V);
end;

end.
