object MainForm: TMainForm
  Left = 851
  Top = 372
  Width = 418
  Height = 218
  Caption = 'Editor'
  Color = clBlack
  ParentFont = True
  Menu = MainMenu
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnMouseWheelDown = MouseWheelDown
  OnMouseWheelUp = MouseWheelUp
  PixelsPerInch = 96
  TextHeight = 13
  object MainBottomPanel: TPanel
    Left = 0
    Top = 126
    Width = 410
    Height = 36
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object BottomPanelView: TPanel
      Left = 0
      Top = 0
      Width = 410
      Height = 17
      Align = alBottom
      BevelOuter = bvNone
      Ctl3D = False
      ParentCtl3D = False
      TabOrder = 0
      object CenterPanel: TPanel
        Left = 392
        Top = 0
        Width = 18
        Height = 17
        Hint = 'Center'
        Align = alRight
        TabOrder = 0
        OnClick = CenterPanelClick
        object SpeedButtonCenter: TSpeedButton
          Left = 0
          Top = 0
          Width = 18
          Height = 17
          OnClick = CenterPanelClick
        end
      end
      object ScrollBarX: TScrollBar
        Left = 0
        Top = 0
        Width = 392
        Height = 17
        Hint = 'X'
        Align = alClient
        Ctl3D = False
        PageSize = 0
        ParentCtl3D = False
        TabOrder = 1
        OnChange = ScrollBarXChange
      end
    end
    object StatusBar: TStatusBar
      Left = 0
      Top = 17
      Width = 410
      Height = 19
      AutoHint = True
      Panels = <
        item
          Width = 200
        end
        item
          Width = 750
        end
        item
          Width = 200
        end
        item
          Width = 200
        end>
    end
  end
  object ScrollBarZ: TScrollBar
    Left = 394
    Top = 0
    Width = 16
    Height = 126
    Hint = 'Z'
    Align = alRight
    Kind = sbVertical
    PageSize = 0
    TabOrder = 1
    OnChange = ScrollBarZChange
  end
  object ViewMainPanel: TPanel
    Left = 0
    Top = 0
    Width = 394
    Height = 126
    Align = alClient
    BevelOuter = bvNone
    Color = clBlack
    TabOrder = 2
    OnResize = Resize
  end
  object MainMenu: TMainMenu
    Images = ImageList
    Left = 72
    Top = 16
    object FileMenuItem: TMenuItem
      Caption = '&File'
      Hint = 'File related commands'
      object FileNewItem: TMenuItem
        Caption = '&New'
        Hint = 'New|Create a new file'
        ImageIndex = 6
        ShortCut = 16462
        OnClick = FileNewExecute
      end
      object FileOpenItem: TMenuItem
        Caption = '&Open'
        Hint = 'Open|Open a file'
        ImageIndex = 7
        ShortCut = 16463
        OnClick = FileOpenExecute
      end
      object FileSaveItem: TMenuItem
        Caption = '&Save'
        Hint = 'Save|Save current file'
        ImageIndex = 8
        ShortCut = 16467
        OnClick = FileSaveExecute
      end
      object FileSaveAsItem: TMenuItem
        Caption = 'Save &As...'
        Hint = 'Save As|Save current file with different name'
        OnClick = FileSaveAsExecute
      end
      object MenuItemSaveReplay: TMenuItem
        Caption = 'Save Replay ...'
        OnClick = MenuItemSaveReplayClick
      end
      object FileReloadmap: TMenuItem
        Action = ActionFileReloadMap
        ShortCut = 49234
      end
      object N18: TMenuItem
        Caption = '-'
      end
      object FileOpenPauseItem: TMenuItem
        Caption = 'Open and pause'
        OnClick = FileOpenPauseItemClick
      end
      object FileTestMapItem: TMenuItem
        Action = ActionFileTestMap
        AutoHotkeys = maAutomatic
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object FileExitItem: TMenuItem
        Action = ActionCloseApp
      end
    end
    object EditMenuItem: TMenuItem
      Caption = '&Edit'
      Hint = 'Edit commands'
      object EditClearItem: TMenuItem
        Caption = 'Clear'
        ShortCut = 46
        OnClick = EditClearItemClick
      end
      object EditSelectAllItem: TMenuItem
        Caption = 'Select All'
        ShortCut = 16449
        OnClick = EditSelectAllItemClick
      end
      object EditSelectAllSpecialItem: TMenuItem
        Caption = 'Select All Special'
        ShortCut = 49217
        OnClick = EditSelectAllSpecialItemClick
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object EditNudgeSelectionItem: TMenuItem
        Caption = 'Nudge Selection'
        object EditMoveLeftItem: TMenuItem
          Caption = 'Move Left'
          ShortCut = 16421
          OnClick = EditMoveLeftItemClick
        end
        object EditMoveRightItem: TMenuItem
          Caption = 'Move Right'
          ShortCut = 16423
          OnClick = EditMoveRightItemClick
        end
        object EditMoveUpItem: TMenuItem
          Caption = 'Move Up'
          ShortCut = 16422
          OnClick = EditMoveUpItemClick
        end
        object EditMoveDownItem: TMenuItem
          Caption = 'Move Down'
          ShortCut = 16424
          OnClick = EditMoveDownItemClick
        end
        object N6: TMenuItem
          Caption = '-'
        end
        object EditMoveLeftUpItem: TMenuItem
          Caption = 'Move Left+Up'
          OnClick = EditMoveLeftUpItemClick
        end
        object EditMoveLeftDownItem: TMenuItem
          Caption = 'Move Left+Down'
          OnClick = EditMoveLeftDownItemClick
        end
        object EditMoveRightUpItem: TMenuItem
          Caption = 'Move Right+Up'
          OnClick = EditMoveRightUpItemClick
        end
        object EditMoveRightDownItem: TMenuItem
          Caption = 'Move Right+Down'
          OnClick = EditMoveRightDownItemClick
        end
        object N7: TMenuItem
          Caption = '-'
        end
        object EditRotateLeftItem: TMenuItem
          Caption = 'Rotate Left'
          ShortCut = 24613
          OnClick = EditRotateLeftItemClick
        end
        object EditRotateRightItem: TMenuItem
          Caption = 'Rotate Right'
          ShortCut = 24615
          OnClick = EditRotateRightItemClick
        end
        object N8: TMenuItem
          Caption = '-'
        end
        object EditScaleUpItem: TMenuItem
          Caption = 'Scale Up'
          ShortCut = 24614
          OnClick = EditScaleUpItemClick
        end
        object EditScaleDownItem: TMenuItem
          Caption = 'Scale Down'
          ShortCut = 24616
          OnClick = EditScaleDownItemClick
        end
        object EditScaleUpXYItem: TMenuItem
          Caption = 'Scale Up XY'
          OnClick = EditScaleUpXYItemClick
        end
        object EditScaleDownXYItem: TMenuItem
          Caption = 'Scale Down XY'
          OnClick = EditScaleDownXYItemClick
        end
        object EditScaleUpZItem: TMenuItem
          Caption = 'Scale Up Z'
          OnClick = EditScaleUpZItemClick
        end
        object EditScaleDownZItem: TMenuItem
          Caption = 'Scale Down Z'
          OnClick = EditScaleDownZItemClick
        end
        object N19: TMenuItem
          Caption = '-'
        end
        object EditAddToNewGroupItem: TMenuItem
          Caption = 'Add to New Group'
          OnClick = EditAddToNewGroupItemClick
        end
      end
      object EditViewSelectionItem: TMenuItem
        Caption = 'View Selection'
        object EditCycleMainViewNextItem: TMenuItem
          Caption = 'Cycle Main View - Next'
          ShortCut = 8382
          OnClick = EditCycleMainViewNextItemClick
        end
        object EditCycleMainViewPreviousItem: TMenuItem
          Caption = 'Cycle Main View - Previous      Shift+~'
          ShortCut = 8380
          OnClick = EditCycleMainViewPreviousItemClick
        end
        object N9: TMenuItem
          Caption = '-'
        end
        object SelectGroup1: TMenuItem
          Caption = 'Select Group'
          OnClick = PopupMenuSelectGroupClick
        end
        object Selectallunitswithgroup1: TMenuItem
          Caption = 'Select all units with group'
          OnClick = PopupMenuSelectGroupsUnitsClick
        end
        object EditViewInFrame: TMenuItem
          Caption = 'View Frame'
          ShortCut = 8224
          OnClick = EditViewInFrameClick
        end
        object EditViewInObjectManagerItem: TMenuItem
          Caption = 'View Object Manager'
          ShortCut = 112
        end
        object EditViewInPropertyEditorItem: TMenuItem
          Caption = 'View Property Editor'
          ShortCut = 16496
          OnClick = EditViewInPropertyEditorItemClick
        end
        object EditViewInActorEditorItem: TMenuItem
          Caption = 'View Actor Editor'
          ShortCut = 16497
          OnClick = EditViewInActorEditorItemClick
        end
        object EditViewInMaterialEditorItem: TMenuItem
          Caption = 'View Material Editor'
          ShortCut = 16498
          OnClick = EditViewInMaterialEditorItemClick
        end
        object EditViewInChildrenEditorItem: TMenuItem
          Caption = 'View Children Editor'
          ShortCut = 16499
          OnClick = EditViewInChildrenEditorItemClick
        end
        object EditViewInGameObjectEditorItem: TMenuItem
          Caption = 'View GameObject Editor'
          ShortCut = 16500
          OnClick = EditViewInGameObjectEditorItemClick
        end
        object ViewInTrackPointsItem: TMenuItem
          Caption = 'View TrackPoints Editor'
          ShortCut = 16501
          OnClick = ViewInTrackPointsItemClick
        end
        object EditViewInCatchObjectItem: TMenuItem
          Caption = 'Catch object'
          ShortCut = 16502
          OnClick = PopupMenuGOCatchObjectClick
        end
        object EditSelectInToolPaletteItem: TMenuItem
          Caption = 'Select Tool Palette'
          ShortCut = 16464
          OnClick = EditSelectInToolPaletteItemClick
        end
        object MenuItemViewinAnimationViewer: TMenuItem
          Caption = 'View Animation Viewer'
          ShortCut = 16503
          OnClick = MenuItemViewinAnimationViewerClick
        end
        object ViewBehavioursItem: TMenuItem
          Caption = 'View Behaviours'
          OnClick = AdvancedBehavioursItemClick
        end
        object ViewPFXSrcEditorItem: TMenuItem
          Caption = 'View PFX Source'
          OnClick = ModulePFXSrcEditorClick
        end
      end
      object MenuItemReloadResources: TMenuItem
        Caption = 'Reload Resources'
        object MenuItemReloadGUIMaterials: TMenuItem
          Caption = 'GUI Materials'
          OnClick = MenuItemReloadGUIMaterialsClick
        end
        object MenuItemReloadSounds: TMenuItem
          Caption = 'Sound collections'
          OnClick = MenuItemReloadSoundsClick
        end
        object MenuItemFonts: TMenuItem
          Caption = 'Fonts'
          OnClick = MenuItemFontsClick
        end
        object MenuItemRestartProperties: TMenuItem
          Caption = 'RestartProperties for selected objects'
          OnClick = MenuItemRestartPropertiesClick
        end
      end
      object MenuItemMapEdit: TMenuItem
        Caption = 'Map'
        object MenuItemMapEditCleanReplay: TMenuItem
          Caption = 'Clean replay actions'
          OnClick = MenuItemMapEditCleanReplayClick
        end
        object N3: TMenuItem
          Caption = '-'
        end
        object MainMenuItemExportSnapShotBitmap: TMenuItem
          Caption = 'Export SnapShot Bitmap'
          OnClick = MainMenuItemExportSnapShotBitmapClick
        end
        object MainMenuItemImportSnapShotBitmap: TMenuItem
          Caption = 'Import SnapShot Bitmap'
          OnClick = MainMenuItemImportSnapShotBitmapClick
        end
      end
    end
    object ViewMenuItem: TMenuItem
      Caption = 'View'
      OnClick = ViewMenuItemClick
      object ViewTerrainItem: TMenuItem
        Caption = 'Terrain'
        ShortCut = 16468
        object ViewTerrainTexturedItem: TMenuItem
          Caption = 'Textured'
          Checked = True
          OnClick = ViewTerrainTexturedItemClick
        end
        object ViewTerrainWireframeItem: TMenuItem
          Caption = 'Wireframe'
          RadioItem = True
          OnClick = ViewTerrainWireframeItemClick
        end
        object ViewTerrainHiddenItem: TMenuItem
          Caption = 'Hidden'
          RadioItem = True
          OnClick = ViewTerrainHiddenItemClick
        end
      end
      object ViewMiniMapItem: TMenuItem
        Caption = 'MiniMap'
        OnClick = ViewMiniMapItemClick
      end
      object ViewUnitsItem: TMenuItem
        Caption = 'Units'
        Checked = True
        ShortCut = 16469
        OnClick = ViewUnitsItemClick
      end
      object ViewWaterItem: TMenuItem
        Caption = 'Water'
        OnClick = ViewWaterItemClick
        object ViewWaterLowSubItem: TMenuItem
          Caption = 'wrmLow'
          OnClick = ViewWaterLowSubItemClick
        end
        object ViewWaterMediumSubItem: TMenuItem
          Caption = 'wrmMedium'
          OnClick = ViewWaterMediumSubItemClick
        end
        object ViewWaterHighSubItem: TMenuItem
          Caption = 'wrmHigh'
          OnClick = ViewWaterHighSubItemClick
        end
        object ViewWaterUltraSubItem: TMenuItem
          Caption = 'wrmUltra'
          OnClick = ViewWaterUltraSubItemClick
        end
      end
      object ViewCoverItem: TMenuItem
        Caption = 'Cover'
        OnClick = ViewCoverItemClick
      end
      object ViewCoverPPLItem: TMenuItem
        Caption = 'Cover PPL'
        OnClick = ViewCoverPPLItemClick
      end
      object ViewShadowsItem: TMenuItem
        Caption = 'Shadows'
        Checked = True
        OnClick = ViewShadowsItemClick
      end
      object ViewGLSLShaderItem: TMenuItem
        Caption = 'Shader 2.0'
        OnClick = ViewGLSLShaderItemClick
      end
      object ViewHorizon: TMenuItem
        Caption = 'Horizon'
        OnClick = ViewHorizonClick
      end
      object ViewBloomItem: TMenuItem
        Caption = 'HDR'
        OnClick = ViewBloomItemClick
        object ViewNoHDRItem: TMenuItem
          Caption = 'No HDR'
          OnClick = ViewNoHDRItemClick
        end
        object ViewPseudoHDRItem: TMenuItem
          Caption = 'Pseudo HDR'
          OnClick = ViewPseudoHDRItemClick
        end
      end
      object ViewDOFItem: TMenuItem
        Caption = 'Depth of field'
        OnClick = ViewDOFItemClick
      end
      object ViewSSAOItem: TMenuItem
        Caption = 'SSAO'
        OnClick = ViewSSAOItemClick
      end
      object ViewFXAAItem: TMenuItem
        Caption = 'FXAA'
        OnClick = ViewFXAAItemClick
      end
      object ViewSelfShadowingTerrainItem: TMenuItem
        Caption = 'Self-Shadowing Terrain'
        OnClick = ViewSelfShadowingTerrainItemClick
      end
      object ViewLightingItem: TMenuItem
        Caption = 'Lighting'
        Checked = True
        ShortCut = 16460
        OnClick = ViewLightingItemClick
      end
      object TwoSideLightingItem: TMenuItem
        Caption = 'Two side lighting'
        Checked = True
        OnClick = TwoSideLightingItemClick
      end
      object ViewSkyItem: TMenuItem
        Caption = 'Sky'
        Checked = True
        ShortCut = 16459
        OnClick = ViewSkyItemClick
      end
      object ViewCloudItem: TMenuItem
        Caption = 'Cloud'
        Checked = True
        ShortCut = 49228
        OnClick = ViewCloudItemClick
      end
      object ViewSunItem: TMenuItem
        Caption = 'Sun'
        Checked = True
        ShortCut = 49230
        OnClick = ViewSunItemClick
      end
      object ViewSedimentItem: TMenuItem
        Caption = 'Sediment'
        Checked = True
        ShortCut = 16452
        OnClick = ViewSedimentItemClick
      end
      object ViewFogEffectsItem: TMenuItem
        Caption = 'Fog Effects'
        Checked = True
        ShortCut = 16454
        OnClick = ViewFogEffectsItemClick
      end
      object AIRegionViewItem: TMenuItem
        Caption = 'AI Region'
        OnClick = AIRegionViewItemClick
      end
      object PatternMaskViewItem: TMenuItem
        Caption = 'Pattern Mask'
        OnClick = PatternMaskViewItemClick
      end
      object CollisionViewItem: TMenuItem
        Caption = 'Collision'
        OnClick = CollisionViewItemClick
      end
      object TopologyViewItem: TMenuItem
        Caption = 'Topology'
        OnClick = TopologyViewItemClick
      end
      object ArmiesViewItem: TMenuItem
        Caption = 'Armies'
        OnClick = ArmiesViewItemClick
      end
      object ViewTimeItem: TMenuItem
        Caption = 'Time'
        Checked = True
        OnClick = ViewTimeItemClick
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object MenuItemManipuliator: TMenuItem
        Caption = 'Universal Manipuliator'
        OnClick = MenuItemManipuliatorClick
        object MenuItemManipuliatorGroupMode: TMenuItem
          Caption = 'Group Mode'
          OnClick = MenuItemManipuliatorGroupModeClick
        end
        object MenuItemManipuliatorWorldTransform: TMenuItem
          Caption = 'World Transform'
          OnClick = MenuItemManipuliatorWorldTransformClick
        end
        object MenuItemManipuliatorBoundingBox: TMenuItem
          Caption = 'Bounding Box'
          OnClick = MenuItemManipuliatorBoundingBoxClick
        end
        object MenuItemManipuliatorCustAABBinSP: TMenuItem
          Caption = 'CustAABBinSP'
          OnClick = MenuItemManipuliatorCustAABBinSPClick
        end
        object MenuItemManipuliatorTrackPoints: TMenuItem
          Caption = 'Track Points'
          OnClick = MenuItemManipuliatorTrackPointsClick
        end
        object N22: TMenuItem
          Caption = '-'
        end
        object MenuItemManipuliatorScale: TMenuItem
          Caption = 'Scale'
          OnClick = MenuItemManipuliatorScaleClick
        end
        object MenuItemManipuliatorMove: TMenuItem
          Caption = 'Move'
          OnClick = MenuItemManipuliatorMoveClick
        end
        object MenuItemManipuliatorRotate: TMenuItem
          Caption = 'Rotate'
          OnClick = MenuItemManipuliatorRotateClick
        end
        object MenuItemManipuliatorDisabled: TMenuItem
          Caption = 'Disabled'
          OnClick = MenuItemManipuliatorDisabledClick
        end
      end
      object ViewGridItem: TMenuItem
        Caption = 'Grid'
        ShortCut = 16455
        object ViewGridNoneItem: TMenuItem
          Caption = 'None'
          Checked = True
          OnClick = ViewGridNoneItemClick
        end
        object ViewGridSmallItem: TMenuItem
          Caption = '1 Small'
          OnClick = ViewGridSmallItemClick
        end
        object ViewGridMediumItem: TMenuItem
          Caption = '2 Medium'
          OnClick = ViewGridMediumItemClick
        end
        object ViewGridLargeItem: TMenuItem
          Caption = '4 Large'
          OnClick = ViewGridLargeItemClick
        end
        object ViewGridSectorItem: TMenuItem
          Caption = 'Sector'
          OnClick = ViewGridSectorItemClick
        end
        object ViewGridSeparatorItem: TMenuItem
          Caption = '-'
        end
        object ViewGridNormalsItem: TMenuItem
          Caption = 'Normals'
          OnClick = ViewGridNormalsItemClick
        end
      end
      object MenuItemShowCameraTarget: TMenuItem
        Caption = 'Show Camera Target'
        OnClick = MenuItemShowCameraTargetClick
      end
      object ViewPerformances: TMenuItem
        Caption = 'Performances'
        OnClick = ViewPerformancesClick
      end
      object N17: TMenuItem
        Caption = '-'
      end
      object ViewScreenShotItem: TMenuItem
        Caption = 'Create Screen Shot'
        OnClick = ViewScreenShotItemClick
      end
      object ViewAntiAliasingItem: TMenuItem
        Caption = 'Anti Aliasing'
        object ViewAADefaultSubItem: TMenuItem
          Caption = 'aaDefault'
          OnClick = ViewAADefaultSubItemClick
        end
        object ViewAANoneSubItem: TMenuItem
          Caption = 'aaNone'
          OnClick = ViewAANoneSubItemClick
        end
        object ViewAA2xSubItem: TMenuItem
          Caption = 'aa2x'
          OnClick = ViewAA2xSubItemClick
        end
        object ViewAA2xHQSubItem: TMenuItem
          Caption = 'aa2xHQ'
          OnClick = ViewAA2xHQSubItemClick
        end
        object ViewAA4xSubItem: TMenuItem
          Caption = 'aa4x'
          OnClick = ViewAA4xSubItemClick
        end
        object ViewAA4xHQSubItem: TMenuItem
          Caption = 'aa4xHQ'
          OnClick = ViewAA4xHQSubItemClick
        end
      end
      object ViewTextureFilteringQualityItem: TMenuItem
        Caption = 'Texture Filtering Quality'
        object ViewTFNoneSubItem: TMenuItem
          Caption = 'tfNone'
          OnClick = ViewTFNoneSubItemClick
        end
        object ViewTFIsotropicSubItem: TMenuItem
          Caption = 'tfIsotropic'
          OnClick = ViewTFIsotropicSubItemClick
        end
        object ViewTFAnisotropicSubItem: TMenuItem
          Caption = 'tfAnisotropic'
          OnClick = ViewTFAnisotropicSubItemClick
        end
        object ViewTFAnisotropic4xSubItem: TMenuItem
          Caption = 'tfAnisotropic4x'
          OnClick = ViewTFAnisotropic4xSubItemClick
        end
        object ViewTFAnisotropic8xSubItem: TMenuItem
          Caption = 'tfAnisotropic8x'
          OnClick = ViewTFAnisotropic8xSubItemClick
        end
        object ViewTFAnisotropic16xSubItem: TMenuItem
          Caption = 'tfAnisotropic16x'
          OnClick = ViewTFAnisotropic16xSubItemClick
        end
      end
      object ViewVSyncModeItem: TMenuItem
        Caption = 'Vertical Sync'
        OnClick = ViewVSyncModeItemClick
      end
    end
    object LayerMenuItem: TMenuItem
      Caption = 'Layer'
      object LayerTerrainItem: TMenuItem
        Caption = 'Terrain'
        RadioItem = True
        ShortCut = 49236
        OnClick = LayerItemClick
      end
      object LayerPlayersItem: TMenuItem
        Tag = 1
        Caption = 'Players'
        ShortCut = 49237
        OnClick = LayerItemClick
      end
      object LayerCamerasItem: TMenuItem
        Tag = 2
        Caption = 'Cameras'
        ShortCut = 49219
        OnClick = LayerItemClick
      end
      object LayerDecalsItem: TMenuItem
        Tag = 4
        Caption = 'Decals'
        ShortCut = 49220
        OnClick = LayerItemClick
      end
      object LayerCollisionItem: TMenuItem
        Tag = 3
        Caption = 'Collision'
        ShortCut = 49225
        OnClick = LayerItemClick
      end
      object LayerConstructorItem: TMenuItem
        Tag = 5
        Caption = 'Constructor'
        ShortCut = 49231
        OnClick = LayerItemClick
      end
      object LayerSelectionItem: TMenuItem
        Tag = 6
        Caption = 'Selection'
        OnClick = LayerItemClick
      end
      object LayerPatternsItem: TMenuItem
        Tag = 7
        Caption = 'Patterns'
        ShortCut = 49232
        OnClick = LayerPatternsItemClick
      end
      object N14: TMenuItem
        Caption = '-'
      end
      object LayerPalette: TMenuItem
        Caption = 'Show Palette'
        OnClick = LayerPaletteClick
      end
    end
    object ToolsMenuItem: TMenuItem
      Caption = 'Tools'
      object ToolsSelectionBrushSpaceItem: TMenuItem
        Caption = 'Selection Brush'
        Checked = True
        ShortCut = 32
        OnClick = ToolsSelectionBrushSpaceItemClick
      end
      object N12: TMenuItem
        Caption = '-'
      end
      object ToolsRandomlyRotateItem: TMenuItem
        Caption = 'Randomly Rotate'
      end
      object ToolsRandomlyScaleItem: TMenuItem
        Caption = 'Randomly Scale'
      end
      object ToolsRandomlyDispersitionItem: TMenuItem
        Caption = 'Randomly Dispersition'
      end
      object ToolsRandomlyActorItem: TMenuItem
        Caption = 'Randomly Actor'
      end
      object ToolsRandomlyMaterialItem: TMenuItem
        Caption = 'Randomly Material'
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object MainMenuItemCapture: TMenuItem
        Caption = 'Capture ...'
        OnClick = MainMenuItemCaptureClick
      end
    end
    object AdvancedMenuItem: TMenuItem
      Caption = 'Advanced'
      object AdvancedPlayerEditorItem: TMenuItem
        Caption = '&Player...'
        OnClick = AdvancedPlayerEditorItemClick
      end
      object AdvancedGroupsEditorItem: TMenuItem
        Caption = '&Groups...'
        OnClick = AdvancedGroupsEditorItemClick
      end
      object AdvancedInitMachineEditorItem: TMenuItem
        Caption = 'Init Map...'
        OnClick = AdvancedInitMachineEditorItemClick
      end
      object AdvancedMapGeneratorItem: TMenuItem
        Caption = 'Map Generator...'
        OnClick = AdvancedMapGeneratorItemClick
      end
      object AdvancedTilesetMenuItem: TMenuItem
        Caption = 'Modify Tileset...'
        OnClick = AdvancedTilesetMenuItemClick
      end
      object AdvancedModifyTilesetSeason1: TMenuItem
        Caption = 'Modify Tileset Season...'
        OnClick = AdvancedModifyTilesetSeason1Click
      end
      object AdvancedResetHeightFieldItem: TMenuItem
        Caption = 'Reset Height Field...'
        OnClick = AdvancedResetHeightFieldItemClick
      end
      object AdvancedAdjustCliffLevelsItem: TMenuItem
        Caption = 'Adjust Cliff Levels...'
      end
      object AdvancedReplaceTilesItem: TMenuItem
        Caption = 'Replace Tiles...'
        OnClick = AdvancedReplaceTilesItemClick
      end
      object AdvancedReplaceCliffTypeItem: TMenuItem
        Caption = 'Replace Cliff Type...'
      end
      object AdvancedReplaceUnitsItem: TMenuItem
        Caption = 'Replace Units...'
        OnClick = AdvancedReplaceUnitsItemClick
      end
      object AdvancedMapMakerItem: TMenuItem
        Caption = 'Make Global Map...'
        OnClick = AdvancedMapMakerItemClick
      end
      object AdvancedDecalConnectionItem: TMenuItem
        Caption = 'Decal Connection...'
        OnClick = AdvancedDecalConnectionItemClick
      end
      object AdvancedDecalRefresh: TMenuItem
        Caption = 'Refresh Decals...'
        ShortCut = 49234
        OnClick = AdvancedDecalRefreshClick
      end
      object AdvancedCadencerSetup: TMenuItem
        Caption = 'Cadencer...'
        OnClick = AdvancedCadencerSetupClick
      end
      object AdvancedTerrainBorder: TMenuItem
        Caption = 'Terrain Border...'
        OnClick = AdvancedTerrainBorderClick
      end
      object AdvancedCameraEditor: TMenuItem
        Caption = 'Camera...'
        OnClick = AdvancedCameraEditorClick
      end
      object AdvancedCameraTrackEditorItem: TMenuItem
        Caption = 'Camera Track...'
        OnClick = AdvancedCameraTrackEditorItemClick
      end
      object AdvancedScenariosEditor: TMenuItem
        Caption = 'Scenario...'
        OnClick = AdvancedScenariosEditorClick
      end
      object AdvancedCollisionEditorItem: TMenuItem
        Caption = 'Collision...'
        OnClick = AdvancedCollisionEditorItemClick
      end
      object AdvancedMemInfo: TMenuItem
        Caption = 'Memory Info...'
        OnClick = AdvancedMemInfoClick
      end
      object AdvancedMapInfo: TMenuItem
        Caption = 'Map Info...'
        OnClick = AdvancedMapInfoClick
      end
      object AdvancedQueryStateMachineItem: TMenuItem
        Caption = 'Query State Machine...'
        OnClick = AdvancedQueryStateMachineItemClick
      end
      object AdvancedTriggerEditorItem: TMenuItem
        Caption = 'Trigger'
        OnClick = AdvancedTriggerEditorItemClick
      end
      object AdvancedAIRegion: TMenuItem
        Caption = 'AI Region...'
        OnClick = AdvancedAIRegionClick
      end
      object AdvancedBehavioursItem: TMenuItem
        Caption = 'Behaviours...'
        OnClick = AdvancedBehavioursItemClick
      end
      object AdvancedCameraBehavioursItem: TMenuItem
        Caption = 'Camera behaviours...'
        OnClick = AdvancedCameraBehavioursItemClick
      end
      object AdvancedCameraTargetBehavioursItem: TMenuItem
        Caption = 'Target behaviours...'
        OnClick = AdvancedCameraTargetBehavioursItemClick
      end
      object AdvancedObjectManagerItem: TMenuItem
        Caption = 'Object Manager...'
        ShortCut = 122
        OnClick = AdvancedObjectManagerItemClick
      end
      object AdvancedGUIEditor: TMenuItem
        Caption = 'G&UI...'
        OnClick = AdvancedGUIEditorClick
      end
    end
    object ModuleMenuItem: TMenuItem
      Caption = 'Module'
      object ModuleAmbientSound: TMenuItem
        Caption = 'Ambient Sound'
        OnClick = ModuleAmbientSoundClick
      end
      object ModuleSoundVolumes: TMenuItem
        Caption = 'Sound Volumes'
        OnClick = ModuleSoundVolumesClick
      end
      object ModulePFXEditor: TMenuItem
        Caption = 'PFX Manager'
        OnClick = ModulePFXEditorClick
      end
      object ModulePFXSrcEditor: TMenuItem
        Caption = 'PFX Source'
        OnClick = ModulePFXSrcEditorClick
      end
      object TilesetEditorItem: TMenuItem
        Caption = 'Tileset'
        OnClick = TilesetEditorItemClick
      end
      object EnvironmentItem: TMenuItem
        Caption = 'Environment'
        OnClick = EnvironmentItemClick
      end
      object ModuleArrowBrushEditor: TMenuItem
        Caption = 'Arrow Brush'
        OnClick = ModuleArrowBrushEditorClick
      end
      object ModuleStretchBrushEditor: TMenuItem
        Caption = 'Stretch Brush'
        OnClick = ModuleStretchBrushEditorClick
      end
      object ModuleSelectionBrushEditor: TMenuItem
        Caption = 'Selection Brush'
        OnClick = ModuleSelectionBrushEditorClick
      end
      object ModuleTileCollisionTags: TMenuItem
        Caption = 'Tile Collision Tags'
        OnClick = ModuleTileCollisionTagsClick
      end
      object ModuleAngleCollisionTags: TMenuItem
        Caption = 'Angle Collision Tags'
        OnClick = ModuleAngleCollisionTagsClick
      end
      object ModuleWatersEditor: TMenuItem
        Caption = 'Waters'
        OnClick = ModuleWatersEditorClick
      end
      object ModuleWaterFields: TMenuItem
        Caption = 'Water Fields'
        OnClick = ModuleWaterFieldsClick
      end
      object ModuleBloomCollection: TMenuItem
        Caption = 'Pseudo HDR'
        OnClick = ModuleBloomCollectionClick
      end
      object LightShaderEditor: TMenuItem
        Caption = 'Light Shader'
        OnClick = LightShaderEditorClick
      end
      object ModuleCoverEditor: TMenuItem
        Caption = 'Cover'
        OnClick = ModuleCoverEditorClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ModuleProjectEditorItem: TMenuItem
        Caption = 'Project Library'
        OnClick = ModuleProjectEditorItemClick
      end
      object ModuleResourceEditorItem: TMenuItem
        Caption = 'Resource Library'
        OnClick = ResourceItemClick
      end
      object ModuleMaterialCollectionItem: TMenuItem
        Caption = 'Material Collection'
        OnClick = ModuleMaterialCollectionItemClick
      end
      object ModuleLODActorLibraryItem: TMenuItem
        Caption = 'LODActor Library'
        OnClick = ModuleLODActorLibraryItemClick
      end
      object ModuleRacesEditorItem: TMenuItem
        Caption = 'Races Library'
        OnClick = ModuleRacesEditorItemClick
      end
      object ModuleSoundManager: TMenuItem
        Caption = 'Sound Manager'
        OnClick = ModuleSoundManagerClick
      end
      object ModuleSoundCollection: TMenuItem
        Caption = 'Sound Collection'
        OnClick = ModuleSoundCollectionClick
      end
      object ModuleButtonCollection: TMenuItem
        Caption = 'Button Collection'
        OnClick = ModuleButtonCollectionClick
      end
      object ModuleBrushMaterialCollection: TMenuItem
        Caption = 'Brush Material Collection'
        OnClick = ModuleBrushMaterialCollectionClick
      end
      object ModuleDecalCollection: TMenuItem
        Caption = 'Decal Collection'
        OnClick = ModuleDecalCollectionClick
      end
      object ModuleFontCollection: TMenuItem
        Caption = 'Font Collection'
        OnClick = ModuleFontCollectionClick
      end
      object ModuleCursorCollection: TMenuItem
        Caption = 'Cursor Collection'
        OnClick = ModuleCursorCollectionClick
      end
      object ModuleAnimationlibrary: TMenuItem
        Caption = 'Animation library'
        OnClick = ModuleAnimationlibraryClick
      end
      object ModuleTrackPointLibrary: TMenuItem
        Caption = 'TrackPoint Library'
        OnClick = ModuleTrackPointLibraryClick
      end
      object ModuleLightPatternsLibrary: TMenuItem
        Caption = 'LightPatterns Library'
        OnClick = ModuleLightPatternsLibraryClick
      end
      object ModuleStateMachinesCollectionItem: TMenuItem
        Caption = 'StateMachines Collection'
        OnClick = ModuleStateMachinesCollectionItemClick
      end
      object ModuleLocaleTable: TMenuItem
        Caption = 'Locale Table'
        OnClick = ModuleLocaleTableClick
      end
    end
    object WindowMenuItem: TMenuItem
      Caption = 'Window'
      object WindowDebugWindow: TMenuItem
        Caption = 'Show Debug'
        OnClick = WindowDebugWindowClick
      end
      object WindowFullScreenMenu: TMenuItem
        Caption = 'Full Screen'
        object WindowFullScreenWithoutMainMenu: TMenuItem
          Action = ActionWindowFullScreenWithoutMainMenu
          Caption = 'Without MainMenu'
        end
        object WindowFullScreenWithMenu: TMenuItem
          Caption = 'With MainMenu'
          OnClick = WindowFullScreenWithMenuClick
        end
      end
      object ShowSecondViewer: TMenuItem
        Caption = 'Show Second Viewer'
        OnClick = ShowSecondViewerClick
      end
      object AttachDetachMainMenu1: TMenuItem
        Caption = 'Attach/Detach MainMenu'
        ShortCut = 32800
        OnClick = AttachDetachMainMenu1Click
      end
    end
    object HelpMenuItem: TMenuItem
      Caption = '&Help'
      Hint = 'Help topics'
      object HelpEditorHelpItem: TMenuItem
        Caption = 'Editor Help...'
        OnClick = HelpEditorHelpItemClick
      end
      object N16: TMenuItem
        Caption = '-'
      end
      object HelpAboutItem: TMenuItem
        Action = HelpAbout
      end
    end
  end
  object ActionList: TActionList
    Images = ImageList
    Left = 104
    Top = 16
    object HelpAbout: TAction
      Category = 'Help'
      Caption = '&About...'
      Hint = 
        'About|Displays program information, version number, and copyrigh' +
        't'
      OnExecute = HelpAboutExecute
    end
    object ActionWindowFullScreenWithoutMainMenu: TAction
      Category = 'Window'
      Caption = 'Full Screen'
      ShortCut = 16507
      OnExecute = ActionWindowFullScreenWithoutMainMenuExecute
    end
    object ActionFileTestMap: TAction
      Category = 'File'
      Caption = '&Test Map'
      ShortCut = 16468
      OnExecute = ActionFileTestMapExecute
    end
    object ActionFileReloadMap: TAction
      Category = 'File'
      Caption = 'Reload Map'
      OnExecute = ActionFileReloadMapExecute
    end
    object ActionCloseApp: TAction
      Category = 'File'
      Caption = 'Exit'
      ShortCut = 32883
      OnExecute = ActionCloseAppExecute
    end
  end
  object ImageList: TImageList
    Left = 136
    Top = 16
    Bitmap = {
      494C010110001400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000005000000001002000000000000050
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000C6C6C6008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000084000000C6C6
      C600840000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      0000000000000000000000000000000000000000000000000000C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      0000C6C6C6000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000C6C6C6008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000008400000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C60000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      8400848484008484840000000000000000000000000000000000000000000000
      00000000000000000000000000000000000084000000C6C6C600840000008400
      000084000000000000000000000000000000000000000000000084848400C6C6
      C600FFFFFF008484840000000000840000000000000000000000000000000000
      00000000840000000000000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C60000FFFF0000FFFF0000FFFF00C6C6C600C6C6
      C60000000000000000000000000000000000000000008484840000FFFF000000
      000000FFFF000000000000FFFF000000000000FFFF000000000000FFFF000000
      000000FFFF008484840000000000000000000000000000000000000000000000
      0000C6C6C600C6C6C600C6C6C600FFFFFF008484840084000000840000008400
      0000000000000000000000000000000000000000000084848400C6C6C600C6C6
      C600C6C6C600FFFFFF0084848400000000000000000000000000000000000000
      84000000840000000000000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600848484008484840084848400C6C6C600C6C6
      C60000000000C6C6C600000000000000000000000000848484000000000000FF
      FF000000000000FFFF000000000000FFFF000000000000FFFF000000000000FF
      FF0000000000848484000000000000000000000000000000000084848400C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600FFFFFF0084848400000000000000
      00000000000000000000000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600FFFFFF00000000000000000000000000000084000000
      8400000084000000840000008400000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C600C6C6C60000000000000000008484840000FFFF000000
      000000FFFF000000000000FFFF000000000000FFFF000000000000FFFF000000
      000000FFFF008484840000000000000000000000000000000000C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600FFFFFF00000000000000
      00000000000000000000000000000000000000000000C6C6C600FFFFFF00FFFF
      0000C6C6C600C6C6C600C6C6C600000000000000000000000000000000000000
      84000000840000000000000000000000840000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      0000C6C6C60000000000C6C6C600000000000000000084848400FFFFFF0000FF
      FF000000000000FFFF000000000000FFFF000000000000FFFF000000000000FF
      FF000000000084848400000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      0000000000000000000000000000000000000000000084848400FFFFFF00FFFF
      FF00C6C6C600C6C6C60084848400000000000000000000000000000000000000
      0000000084000000000000000000000084000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000C6C6
      C60000000000C6C6C6000000000000000000000000008484840000FFFF000000
      000000FFFF000000000000FFFF000000000000FFFF000000000000FFFF000000
      000000FFFF0084848400000000000000000000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      000000000000000000000000000000000000000000000000000084848400C6C6
      C600C6C6C6008484840000000000000000000000000000000000000000000000
      000000000000000000000000000000008400000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000C6C6C60000000000C6C6C600000000000000000084848400FFFFFF0000FF
      FF000000000000FFFF000000000000FFFF000000000000FFFF000000000000FF
      FF000000000084848400000000000000000000000000C6C6C600FFFFFF00FFFF
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      000000000000000000000000000000000000000000008484840000FFFF000000
      000000FFFF000000000000FFFF000000000000FFFF000000000000FFFF000000
      000000FFFF0084848400000000000000000000000000C6C6C600FFFFFF00FFFF
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008400000000000000
      0000000084000000000000000000000000000000000000000000000000000000
      0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000848484000000000000FF
      FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FF
      FF00000000008484840000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFF0000FFFF0000C6C6C600C6C6C600C6C6C600C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000008400000000000000
      0000000084000000840000000000000000000000000000000000000000000000
      000000000000FFFFFF000000000000000000000000000000000000000000FFFF
      FF00000000000000000000000000000000000000000084848400848484008484
      8400848484008484840084848400848484008484840084848400848484008484
      840084848400848484000000000000000000000000000000000084848400FFFF
      FF00FFFFFF00FFFFFF00C6C6C600C6C6C600C6C6C60084848400000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000084000000
      8400000084000000840000008400000000000000000000000000000000000000
      000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000C6C6C600C6C6C600C6C6C600C6C6C6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000084000000840000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000084000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000084848400C6C6C600C6C6C6008484
      84000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      00000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000084848400C6C6C600C6C6C600FFFF00008484
      84008484840000000000000000000000000000000000FFFFFF00000000000000
      0000FFFFFF000000000000000000000000000000000000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000084
      84000084840000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6C6C600C6C6C600C6C6C600C6C6C6008484
      8400C6C6C60000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000008484000084
      8400000000000000000000000000000000000000000000000000000000000000
      00000084840000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000C6C6C600FFFF0000C6C6C600C6C6C6008484
      8400C6C6C60000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF000000000084848400FFFF0000FFFF0000C6C6C6008484
      84008484840000000000000000000000000000000000FFFFFF00000000000000
      0000FFFFFF00FFFFFF00FFFFFF0000000000C6C6C60000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000000000000000000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF000000000084848400C6C6C600C6C6C6008484
      84000000000000000000000000000000000000000000FFFFFF0000000000C6C6
      C60000000000FFFFFF0000000000C6C6C60000000000C6C6C600000000000000
      0000000000000000000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000084000000000000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF000000
      0000C6C6C60000000000C6C6C60000000000C6C6C60000000000C6C6C600C6C6
      C600C6C6C6000000000084000000840000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      0000000000008400000084000000840000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C6000000000000848400000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000C6C6C60000000000C6C6C60000000000C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C60084000000840000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      0000000000008400000084000000840000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C6000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000C6C6C60000000000C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C600C6C6C60084000000840000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000000000000000
      0000000000008400000084000000840000000000000000000000008484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C60000000000C6C6C600000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000C6C6C600000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C6C6C600C6C6C600C6C6C600C6C6C600C6C6
      C600C6C6C6000000000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000840000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000000000008484000084
      8400008484000084840000848400008484000084840000848400008484000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000FFFF00000000000084
      8400008484000084840000848400008484000084840000848400008484000084
      8400000000000000000000000000000000000000000000000000000000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FFFFFF0000FFFF000000
      0000008484000084840000848400008484000084840000848400008484000084
      8400008484000000000000000000000000000000000000000000000000008400
      0000000000000000000000000000000000000000000084000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00000000000084840000848400008484000084840000848400008484000084
      8400008484000084840000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FFFFFF0000FFFF00FFFF
      FF0000FFFF000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00000000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000000000000000000000000000000000000000000000000000840000000000
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF000000000000000000000000000000000000000000FFFFFF0000FFFF00FFFF
      FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000008400
      0000000000000000000000000000000000008400000084000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00000000000000000000000000000000000000000000FFFF00FFFFFF0000FF
      FF00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000008400000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000FFFFFF000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008400000084000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000084000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000840000000000000000000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000008400000084000000840000008400
      0000840000008400000084000000840000000000000000000000000000000000
      0000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000840000000000000084000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084848400008484008484
      8400008484008484840084000000FFFFFF000000000000000000000000000000
      00000000000000000000FFFFFF00840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000840000000000000084000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000084000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF00840000000000000000848400848484000084
      8400848484000084840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008400000084000000840000000000000084000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084848400008484008484
      8400008484008484840084000000FFFFFF00000000000000000000000000FFFF
      FF00840000008400000084000000840000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000000000000084000000840000008400
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0084000000FFFFFF0000000000000000000000
      00000000000000000000FFFFFF00840000000000000000848400848484000084
      8400848484000084840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0084000000FFFFFF0084000000000000000000000000000000840000008400
      0000840000008400000084000000000000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000840000000000000084000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF000000
      000000000000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00840000000000000084848400008484008484
      8400008484008484840084000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00840000008400000000000000000000000000000000000000840000008400
      0000840000008400000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0084000000FFFFFF000000000000000000FFFF
      FF00840000008400000084000000840000000000000000848400848484000084
      8400848484000084840084000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000000000000840000008400
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF000000
      000000000000000000000000000084000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF0084000000FFFFFF0084000000000000000000000084848400008484008484
      8400008484008484840000848400848484000084840084848400008484008484
      8400008484000000000000000000000000000000000000000000840000008400
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000008400000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF0084000000FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00840000008400000000000000000000000000000000848400848484000000
      0000000000000000000000000000000000000000000000000000000000008484
      8400848484000000000000000000000000000000000000000000840000000000
      0000000000000000000084000000840000000000000000000000000000000000
      0000840000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF000000
      000000000000FFFFFF0000000000840000008400000084000000840000008400
      0000840000000000000000000000000000000000000084848400848484000000
      0000C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600C6C6C600000000008484
      8400008484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000008400000084000000840000008400
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000848400848484000084
      84000000000000FFFF00000000000000000000FFFF0000000000848484000084
      8400848484000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFFFF00FFFF
      FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000FFFF0000FFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000500000000100010000000000800200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFF3FFFFFFFFFFFFFFE1FF3FC007FFFF
      FFC1FE3F8003C001FF83C07F00018001F00780F700019551C00F00E700018AA1
      801F00C100008441801F00E600008009000F00F680009111000F81FEC0008289
      000FC3BFE0018541000FFFB7E0078001801FFFB3F0078003801FFFC1F003FFFF
      C03FFFF3F803FFFFF0FFFFF7FFFFFFFFFFFFFFFFFFFFFFFFC001000C000FF9FF
      80010008000FF9FF80010001000FF3C780010003000F73C780010003000F27FF
      80010003000F07C780010003000F00C780010003000F01E380010007000403F1
      8001000F000006388001000F00000E388001000FF8001E388001001FFC003F01
      8001003FFE047F83FFFF007FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFEFFDC007001FFFFFC7FFC007000FFFFFC3FBC0070007EFFFE3F7C0070003
      EF83F1E7C0070001DFC3F8CFC0070000DFE3FC1FC007001FDFD3FE3FC007001F
      EF3BFC1FC007001FF0FFF8CFC0078FF1FFFFE1E7C00FFFF9FFFFC3F3C01FFF75
      FFFFC7FDC03FFF8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9FFFFFFFC00FFFF
      F6CFFE008000FFFFF6B7FE000000FFFFF6B7FE000000FFFFF8B780000000FFF7
      FE8F80000001C1F7FE3F80000003C3FBFF7F80000003C7FBFE3F80010003CBFB
      FEBF80030003DCF7FC9F80070003FF0FFDDF807F0003FFFFFDDF80FF8007FFFF
      FDDF81FFF87FFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'map'
    Filter = 'All Files (*.*)|*.*|Map Files (*.map)|*.map'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 168
    Top = 16
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'map'
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 200
    Top = 16
  end
  object Timer: TTimer
    OnTimer = TimerTimer
    Left = 232
    Top = 16
  end
  object PopupMenuSelectedObjects: TPopupMenu
    Left = 8
    Top = 16
  end
  object PopupMenuGameObjectEdit: TPopupMenu
    Left = 40
    Top = 16
    object PopupMenuGOEditExecuteGameObjectState: TMenuItem
      AutoHotkeys = maManual
      Caption = 'name'
      Default = True
    end
    object N20: TMenuItem
      Caption = '-'
    end
    object PopupMenuGOShowArgs: TMenuItem
      Caption = 'Show StateMachine Args'
      OnClick = PopupMenuGOShowArgsClick
    end
    object PopupMenuGOShowStack: TMenuItem
      Caption = 'Show StateMachine Stack'
      OnClick = PopupMenuGOShowStackClick
    end
    object PopupMenuSelectGroup: TMenuItem
      Caption = 'Select Group'
      OnClick = PopupMenuSelectGroupClick
    end
    object PopupMenuSelectGroupsUnits: TMenuItem
      Caption = 'Select all units with group'
      OnClick = PopupMenuSelectGroupsUnitsClick
    end
    object N11: TMenuItem
      Caption = '-'
    end
    object PopupMenuGOEditViewInPropertyEditor: TMenuItem
      Caption = 'View In Property Editor'
      ShortCut = 16496
      OnClick = EditViewInPropertyEditorItemClick
    end
    object PopupMenuGOEditViewInActorEditor: TMenuItem
      Caption = 'View In Actor Editor'
      ShortCut = 16497
      OnClick = EditViewInActorEditorItemClick
    end
    object PopupMenuGOEditViewInMaterialEditor: TMenuItem
      Caption = 'View In Material Editor'
      ShortCut = 16498
      OnClick = EditViewInMaterialEditorItemClick
    end
    object PopupMenuGOEditViewInChildrenEditor: TMenuItem
      Caption = 'View In Children Editor'
      ShortCut = 16499
      OnClick = EditViewInChildrenEditorItemClick
    end
    object PopupMenuGOEditViewInGameObjectEditor: TMenuItem
      Caption = 'View In GameObject Editor'
      ShortCut = 16500
      OnClick = EditViewInGameObjectEditorItemClick
    end
    object PopupMenuGOEditViewInTrackPointsEditor: TMenuItem
      Caption = 'View In TrackPoints Editor'
      ShortCut = 16501
      OnClick = ViewInTrackPointsItemClick
    end
    object PopupMenuGOCatchObject: TMenuItem
      Caption = 'Catch Object'
      ShortCut = 16502
      OnClick = PopupMenuGOCatchObjectClick
    end
    object PopupMenuBehaviours: TMenuItem
      Caption = 'Behaviours...'
      OnClick = AdvancedBehavioursItemClick
    end
    object PopupMenuPFXSrcEditor: TMenuItem
      Caption = 'PFX Source...'
      OnClick = ModulePFXSrcEditorClick
    end
    object N13: TMenuItem
      Caption = '-'
    end
    object PopupMenuGOEditMainMenu: TMenuItem
      Caption = 'Main Menu'
    end
    object CreatePattern: TMenuItem
      Caption = 'Create Pattern'
      OnClick = CreatePatternClick
    end
  end
  object OpenPictureDialog: TOpenPictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 96
    Top = 80
  end
  object SavePictureDialog: TSavePictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
    Top = 80
  end
  object ApplicationEvents: TApplicationEvents
    OnActivate = ApplicationEventsActivate
    OnDeactivate = ApplicationEventsDeactivate
    Left = 336
    Top = 16
  end
end
