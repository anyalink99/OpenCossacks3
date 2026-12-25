object PaletteForm: TPaletteForm
  Left = 100
  Top = 100
  Width = 243
  Height = 617
  HorzScrollBar.Visible = False
  VertScrollBar.Visible = False
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSizeToolWin
  BorderWidth = 1
  Caption = 'Tool Palette'
  Color = clBtnFace
  Constraints.MinHeight = 200
  Constraints.MinWidth = 200
  DefaultMonitor = dmMainForm
  DockSite = True
  DragMode = dmAutomatic
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDockDrop = FormDockDrop
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object CollisionPanelDock: TPanel
    Tag = 3
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Collisions'
    Ctl3D = True
    DragKind = dkDock
    DragMode = dmAutomatic
    ParentCtl3D = False
    TabOrder = 3
    object PanelCollision: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object LabelCollisionRadius: TLabel
        Left = 4
        Top = 200
        Width = 74
        Height = 13
        Caption = 'Collision Radius'
      end
      object LabelCollisionTag: TLabel
        Left = 12
        Top = 271
        Width = 57
        Height = 13
        Caption = 'CollisionTag'
      end
      object TreeViewCollision: TTreeView
        Left = 4
        Top = 8
        Width = 224
        Height = 185
        Anchors = [akLeft, akTop, akRight]
        Ctl3D = False
        Indent = 19
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 0
        OnChange = TreeViewCollisionChange
        OnClick = TreeViewCollisionClick
        Items.Data = {
          020000001D0000000000000000000000FFFFFFFFFFFFFFFF0000000000000000
          04447261771E0000000000000000000000FFFFFFFFFFFFFFFF00000000000000
          0005436C656172}
      end
      object TrackBarCollisionRadius: TTrackBar
        Left = 4
        Top = 224
        Width = 150
        Height = 33
        TabOrder = 1
        OnChange = TrackBarCollisionRadiusChange
      end
      object EditCollisionTag: TEdit
        Left = 76
        Top = 267
        Width = 33
        Height = 21
        TabOrder = 2
        Text = '100'
        OnChange = EditCollisionTagChange
      end
      object UpDownCollisionTag: TUpDown
        Left = 109
        Top = 267
        Width = 15
        Height = 21
        Associate = EditCollisionTag
        Max = 255
        Position = 100
        TabOrder = 3
      end
      object CheckBoxCollisionRound: TCheckBox
        Left = 13
        Top = 311
        Width = 97
        Height = 17
        Caption = 'Collision Round'
        TabOrder = 4
        OnClick = CheckBoxCollisionRoundClick
      end
    end
  end
  object DecalPanelDock: TPanel
    Tag = 4
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Decals'
    DragKind = dkDock
    DragMode = dmAutomatic
    TabOrder = 5
    object PanelDecal: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object TreeViewDecals: TTreeView
        Left = 8
        Top = 8
        Width = 217
        Height = 508
        Anchors = [akLeft, akTop, akRight, akBottom]
        Ctl3D = False
        Indent = 19
        ParentCtl3D = False
        ReadOnly = True
        TabOrder = 0
        OnChange = TreeViewDecalsChange
      end
    end
  end
  object PanelTopControls: TPanel
    Left = 0
    Top = 0
    Width = 241
    Height = 28
    Align = alTop
    TabOrder = 7
    DesignSize = (
      241
      28)
    object SelectionBrushButton: TSpeedButton
      Left = 214
      Top = 4
      Width = 22
      Height = 22
      AllowAllUp = True
      Anchors = [akTop, akRight]
      GroupIndex = 1
      Down = True
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000C8D0D4C8D0D4
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4
        000000000000000000C8D0D4000000000000000000C8D0D4C8D0D40000000000
        00000000C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4000000
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4000000C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4000000
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4000000C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4000000
        C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0
        D4000000C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4000000C8D0D4C8D0D4C8D0D4000000
        000000000000C8D0D4C8D0D4000000000000000000C8D0D40000000000000000
        00C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8
        D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4C8D0D4}
      OnClick = SelectionBrushButtonClick
    end
    object BrushesAddSpeedButton: TSpeedButton
      Left = 182
      Top = 6
      Width = 14
      Height = 14
      Anchors = [akTop, akRight]
      Caption = '+'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -8
      Font.Name = 'Default'
      Font.Style = []
      ParentFont = False
      OnClick = BrushesAddSpeedButtonClick
    end
    object BrushesDelSpeedButton: TSpeedButton
      Left = 198
      Top = 6
      Width = 14
      Height = 14
      Anchors = [akTop, akRight]
      Caption = '-'
      OnClick = BrushesDelSpeedButtonClick
    end
    object PaletteComboBox: TComboBox
      Left = 5
      Top = 4
      Width = 84
      Height = 21
      Style = csDropDownList
      Ctl3D = True
      ItemHeight = 13
      ParentCtl3D = False
      TabOrder = 0
      OnClick = PaletteComboBoxClick
      Items.Strings = (
        'Terrain'
        'Players'
        'Cameras'
        'Collisions'
        'Decals'
        'Constructor'
        'Selections'
        'Pattern')
    end
    object BrushesComboBox: TComboBox
      Left = 92
      Top = 4
      Width = 84
      Height = 21
      Style = csDropDownList
      Ctl3D = True
      ItemHeight = 13
      ParentCtl3D = False
      TabOrder = 1
      OnClick = BrushesComboBoxClick
    end
  end
  object ConstructorPanelDock: TPanel
    Tag = 5
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Constructor'
    DragKind = dkDock
    DragMode = dmAutomatic
    TabOrder = 4
    object PanelConstructor: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      object LabelPlayerName: TLabel
        Left = 8
        Top = 8
        Width = 58
        Height = 13
        Caption = 'Player name'
      end
      object LabelRaceName: TLabel
        Left = 8
        Top = 48
        Width = 55
        Height = 13
        Caption = 'Race name'
      end
      object LabelDefaultGatesType: TLabel
        Left = 5
        Top = 268
        Width = 86
        Height = 13
        Caption = 'Default gates type'
      end
      object LabelDefaultWallType: TLabel
        Left = 5
        Top = 236
        Width = 78
        Height = 13
        Caption = 'Default wall type'
      end
      object LabelDefaultTowerType: TLabel
        Left = 5
        Top = 204
        Width = 86
        Height = 13
        Caption = 'Default tower type'
      end
      object LabelCastleType: TLabel
        Left = 5
        Top = 171
        Width = 66
        Height = 13
        Caption = 'Structure type'
      end
      object LabelWallAngle: TLabel
        Left = 88
        Top = 392
        Width = 50
        Height = 13
        Caption = 'Wall angle'
      end
      object LabelObjectAngle: TLabel
        Left = 16
        Top = 392
        Width = 60
        Height = 13
        Caption = 'Object angle'
      end
      object ComboBoxPlayerName: TComboBox
        Left = 8
        Top = 24
        Width = 105
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = ComboBoxPlayerNameChange
      end
      object ComboBoxRaceName: TComboBox
        Left = 8
        Top = 64
        Width = 105
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = ComboBoxRaceNameChange
      end
      object ButtonNewCastle: TButton
        Left = 8
        Top = 96
        Width = 81
        Height = 25
        Caption = 'New structure'
        TabOrder = 2
        OnClick = ButtonNewCastleClick
      end
      object ButtonEditObjects: TButton
        Left = 8
        Top = 128
        Width = 81
        Height = 25
        Caption = 'Edit objects'
        TabOrder = 3
        OnClick = ButtonEditObjectsClick
      end
      object ButtonDeleteObject: TButton
        Left = 96
        Top = 128
        Width = 81
        Height = 25
        Caption = 'Delete object'
        TabOrder = 4
        OnClick = ButtonDeleteObjectClick
      end
      object ButtonAddWall: TButton
        Left = 96
        Top = 96
        Width = 81
        Height = 25
        Caption = 'Add wall'
        TabOrder = 5
        OnClick = ButtonAddWallClick
      end
      object ComboBoxCastleType: TComboBox
        Left = 96
        Top = 168
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 6
        OnChange = ComboBoxCastleTypeChange
      end
      object ComboBoxDefaultTowerType: TComboBox
        Left = 96
        Top = 200
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 7
        OnChange = ComboBoxDefaultTowerTypeChange
      end
      object ComboBoxDefaultWallType: TComboBox
        Left = 96
        Top = 232
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 8
        OnChange = ComboBoxDefaultWallTypeChange
      end
      object ComboBoxDefaultGatesType: TComboBox
        Left = 96
        Top = 264
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 9
        OnChange = ComboBoxDefaultGatesTypeChange
      end
      object RadioGroupConstructorMode: TRadioGroup
        Left = 16
        Top = 296
        Width = 113
        Height = 65
        Caption = 'Constructor mode'
        Items.Strings = (
          'Tower mode'
          'Gates mode')
        TabOrder = 10
        OnClick = RadioGroupConstructorModeClick
      end
      object CheckBoxAddWalls: TCheckBox
        Left = 16
        Top = 368
        Width = 73
        Height = 17
        Caption = 'Add walls'
        TabOrder = 11
        OnClick = CheckBoxAddWallsClick
      end
      object CheckBoxModifyPosition: TCheckBox
        Left = 88
        Top = 368
        Width = 97
        Height = 17
        Caption = 'Modify position'
        TabOrder = 12
        OnClick = CheckBoxModifyPositionClick
      end
      object EditRelativeWallAngle: TEdit
        Left = 88
        Top = 408
        Width = 41
        Height = 21
        TabOrder = 13
        OnChange = EditRelativeWallAngleChange
      end
      object EditRelativeObjectAngle: TEdit
        Left = 16
        Top = 408
        Width = 41
        Height = 21
        TabOrder = 14
        OnChange = EditRelativeObjectAngleChange
      end
      object ButtonExport: TButton
        Left = 120
        Top = 24
        Width = 75
        Height = 25
        Caption = 'Export'
        TabOrder = 15
        OnClick = ButtonExportClick
      end
      object ButtonImport: TButton
        Left = 120
        Top = 48
        Width = 75
        Height = 25
        Caption = 'Import'
        TabOrder = 16
        OnClick = ButtonImportClick
      end
      object ButtonDestroyStructures: TButton
        Left = 8
        Top = 456
        Width = 185
        Height = 25
        Caption = 'Destroy Structures'
        TabOrder = 17
        OnClick = ButtonDestroyStructuresClick
      end
    end
  end
  object GameObjectPanelDock: TPanel
    Tag = 1
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Players'
    DragKind = dkDock
    DragMode = dmAutomatic
    ParentBackground = False
    TabOrder = 2
    Visible = False
    object PanelGameObject: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object BrushSizeLabel: TLabel
        Left = 4
        Top = 30
        Width = 30
        Height = 13
        Caption = 'Brush:'
      end
      object LabelCreateAreaSize: TLabel
        Left = 136
        Top = 27
        Width = 25
        Height = 13
        Anchors = [akRight]
        Caption = 'Area:'
      end
      object PlayersBox: TComboBox
        Left = 4
        Top = 5
        Width = 225
        Height = 21
        Style = csDropDownList
        Anchors = [akLeft, akTop, akRight]
        Ctl3D = True
        ItemHeight = 13
        ParentCtl3D = False
        TabOrder = 0
        OnChange = PlayersBoxChange
      end
      object TreeViewGameObject: TTreeView
        Left = 5
        Top = 72
        Width = 223
        Height = 445
        Anchors = [akLeft, akTop, akRight, akBottom]
        AutoExpand = True
        Ctl3D = False
        Indent = 19
        ParentCtl3D = False
        ReadOnly = True
        RightClickSelect = True
        ShowRoot = False
        TabOrder = 1
        OnChange = TreeViewGameObjectChange
      end
      object BrushSizeGameObject: TSpinEdit
        Left = 4
        Top = 43
        Width = 90
        Height = 22
        MaxValue = 200
        MinValue = 1
        TabOrder = 2
        Value = 1
        OnChange = BrushSizeGameObjectChange
      end
      object AreaGameObjectSize: TSpinEdit
        Left = 135
        Top = 43
        Width = 90
        Height = 22
        Anchors = [akRight]
        MaxValue = 200
        MinValue = 1
        TabOrder = 3
        Value = 1
        OnChange = AreaGameObjectSizeChange
      end
    end
  end
  object SelectionPanelDock: TPanel
    Tag = 6
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Selections'
    DragKind = dkDock
    DragMode = dmAutomatic
    TabOrder = 6
    object PanelSelection: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object SpeedButtonSelectAll: TSpeedButton
        Left = 98
        Top = 193
        Width = 17
        Height = 18
        Anchors = [akTop, akRight]
        Caption = '+'
        OnClick = SpeedButtonSelectAllClick
      end
      object SpeedButtonDeselectAll: TSpeedButton
        Left = 114
        Top = 193
        Width = 17
        Height = 18
        Anchors = [akTop, akRight]
        Caption = '-'
        OnClick = SpeedButtonDeselectAllClick
      end
      object SpeedButtonInverSelection: TSpeedButton
        Left = 130
        Top = 193
        Width = 17
        Height = 18
        Anchors = [akTop, akRight]
        Caption = '*'
        OnClick = SpeedButtonInverSelectionClick
      end
      object LabelSelectPlayers: TLabel
        Left = 16
        Top = 22
        Width = 40
        Height = 13
        Caption = 'Players :'
      end
      object SpeedButtonSelectRefresh: TSpeedButton
        Left = 146
        Top = 193
        Width = 80
        Height = 18
        Anchors = [akTop, akRight]
        Caption = 'Refresh (0)'
        OnClick = SpeedButtonSelectRefreshClick
      end
      object CheckListBoxSelectedGameObjects: TCheckListBox
        Left = 7
        Top = 213
        Width = 219
        Height = 299
        Hint = 'Ctrl+RButton - Serach object; Ctrl+Alt+RButton - Select objects'
        OnClickCheck = CheckListBoxSelectedGameObjectsClickCheck
        Anchors = [akLeft, akTop, akRight, akBottom]
        BevelKind = bkSoft
        BorderStyle = bsNone
        ItemHeight = 13
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnDblClick = CheckListBoxSelectedGameObjectsDblClick
        OnMouseDown = CheckListBoxSelectedGameObjectsMouseDown
      end
      object CheckBoxSelectDecals: TCheckBox
        Left = 8
        Top = 4
        Width = 145
        Height = 17
        Caption = 'Allow Select Decals'
        TabOrder = 1
      end
      object CheckListBoxSelectPlayers: TCheckListBox
        Left = 7
        Top = 38
        Width = 219
        Height = 153
        OnClickCheck = CheckListBoxSelectPlayersClickCheck
        Anchors = [akLeft, akTop, akRight]
        BevelKind = bkSoft
        BorderStyle = bsNone
        ItemHeight = 13
        TabOrder = 2
      end
      object CheckBoxSelectionAutoRefresh: TCheckBox
        Left = 8
        Top = 193
        Width = 83
        Height = 17
        Caption = 'Auto Refresh'
        TabOrder = 3
      end
    end
  end
  object TerrainPanelDock: TPanel
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Terrain'
    DragKind = dkDock
    DragMode = dmAutomatic
    TabOrder = 1
    object PanelTerrain: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object LabelTerrainsGallery: TLabel
        Left = 4
        Top = 255
        Width = 74
        Height = 13
        Caption = 'Terrains gallery:'
      end
      object GroupBoxHeight: TGroupBox
        Left = 1
        Top = 3
        Width = 230
        Height = 244
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Brush Palette'
        TabOrder = 0
        DesignSize = (
          230
          244)
        object LabelRaisingLoweringfactor: TLabel
          Left = 8
          Top = 20
          Width = 147
          Height = 11
          Caption = 'Raising/Lowering/Smoothing factor'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Small Fonts'
          Font.Style = []
          ParentFont = False
        end
        object LabelBrushSize: TLabel
          Left = 8
          Top = 61
          Width = 44
          Height = 11
          Caption = 'Brush Size'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Small Fonts'
          Font.Style = []
          ParentFont = False
        end
        object TrackBarTerrainRaisingFactor: TTrackBar
          Left = 8
          Top = 32
          Width = 215
          Height = 25
          Anchors = [akLeft, akTop, akRight]
          Ctl3D = False
          Max = 200
          Min = 1
          ParentCtl3D = False
          Position = 1
          TabOrder = 0
          OnChange = TrackBarTerrainRaisingFactorChange
        end
        object TrackBarBrushSize: TTrackBar
          Left = 8
          Top = 77
          Width = 215
          Height = 28
          Anchors = [akLeft, akTop, akRight]
          Ctl3D = True
          Max = 100
          ParentCtl3D = False
          TabOrder = 1
          OnChange = TrackBarBrushSizeChange
        end
        object CheckBoxRounding: TCheckBox
          Left = 64
          Top = 112
          Width = 49
          Height = 17
          Caption = 'Round'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -9
          Font.Name = 'Small Fonts'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = CheckBoxRoundingClick
        end
        object CheckBoxColorSmooth: TCheckBox
          Left = 112
          Top = 112
          Width = 64
          Height = 17
          Caption = 'Smooth'
          TabOrder = 3
          OnClick = CheckBoxColorSmoothClick
        end
        object RadioButtonColorNone: TRadioButton
          Left = 8
          Top = 112
          Width = 49
          Height = 17
          Caption = 'None'
          Checked = True
          TabOrder = 4
          TabStop = True
          OnClick = RadioButtonColorClick
        end
        object RadioButtonColorReplace: TRadioButton
          Left = 8
          Top = 128
          Width = 41
          Height = 17
          Caption = 'Rep'
          TabOrder = 5
          OnClick = RadioButtonColorClick
        end
        object RadioButtonColorAdd: TRadioButton
          Left = 178
          Top = 128
          Width = 41
          Height = 17
          Caption = 'Add'
          Enabled = False
          TabOrder = 6
          OnClick = RadioButtonColorClick
        end
        object RadioButtonColorMul: TRadioButton
          Left = 98
          Top = 128
          Width = 41
          Height = 17
          Caption = 'Mul'
          Enabled = False
          TabOrder = 7
          OnClick = RadioButtonColorClick
        end
        object RadioButtonColorMix: TRadioButton
          Left = 138
          Top = 128
          Width = 41
          Height = 17
          Caption = 'Mix'
          Enabled = False
          TabOrder = 8
          OnClick = RadioButtonColorClick
        end
        object RadioButtonColorClear: TRadioButton
          Left = 48
          Top = 128
          Width = 49
          Height = 17
          Caption = 'Clear'
          TabOrder = 9
          OnClick = RadioButtonColorClick
        end
      end
      object TreeViewTerrain: TTreeView
        Left = 4
        Top = 272
        Width = 224
        Height = 285
        Anchors = [akLeft, akTop, akRight, akBottom]
        AutoExpand = True
        Ctl3D = False
        Indent = 19
        ParentCtl3D = False
        ReadOnly = True
        RightClickSelect = True
        ShowRoot = False
        TabOrder = 1
        OnChange = TreeViewTerrainChange
      end
    end
  end
  object CameraPanelDock: TPanel
    Tag = 2
    Left = 8
    Top = 36
    Width = 233
    Height = 522
    Alignment = taLeftJustify
    BevelOuter = bvNone
    Caption = 'Cameras'
    DragKind = dkDock
    DragMode = dmAutomatic
    TabOrder = 0
    object PanelCamera: TPanel
      Left = 0
      Top = 0
      Width = 233
      Height = 522
      Align = alClient
      BevelOuter = bvNone
      DragKind = dkDock
      DragMode = dmAutomatic
      TabOrder = 0
      OnStartDock = PanelStartDock
      DesignSize = (
        233
        522)
      object CameraLabel: TLabel
        Left = 3
        Top = 120
        Width = 47
        Height = 13
        Caption = 'Cameras :'
      end
      object LabelSmoothingTime: TLabel
        Left = 4
        Top = 97
        Width = 73
        Height = 13
        Caption = 'SmoothingTime'
      end
      object CameraListBox: TListBox
        Left = 4
        Top = 139
        Width = 226
        Height = 371
        Anchors = [akLeft, akTop, akRight, akBottom]
        Ctl3D = False
        ItemHeight = 13
        ParentCtl3D = False
        PopupMenu = CameraPopupMenu
        TabOrder = 0
        OnDblClick = CameraListBoxDblClick
        OnMouseDown = CameraListBoxMouseDown
      end
      object EditSmoothingTime: TEdit
        Left = 82
        Top = 93
        Width = 73
        Height = 21
        TabOrder = 1
        OnChange = EditSmoothingTimeChange
      end
      object CheckBoxSmoothingChange: TCheckBox
        Left = 4
        Top = 76
        Width = 121
        Height = 17
        Caption = 'SmoothingChange'
        TabOrder = 2
        OnClick = CheckBoxSmoothingChangeClick
      end
      object SetCameraToCurViewButton: TButton
        Left = 3
        Top = 44
        Width = 226
        Height = 20
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Set Camera To Current View'
        Enabled = False
        TabOrder = 3
        OnClick = SetCameraToCurViewButtonClick
      end
      object ViewSelectedCameraButton: TButton
        Left = 3
        Top = 24
        Width = 226
        Height = 20
        Anchors = [akLeft, akTop, akRight]
        Caption = 'View Selected Camera'
        Enabled = False
        TabOrder = 4
        OnClick = ViewSelectedCameraButtonClick
      end
      object CreateCameraButton: TButton
        Left = 3
        Top = 4
        Width = 226
        Height = 20
        Anchors = [akLeft, akTop, akRight]
        Caption = 'Create Camera'
        TabOrder = 5
        OnClick = CreateCameraButtonClick
      end
    end
  end
  object PanelPatternsDock: TPanel
    Left = 0
    Top = 28
    Width = 241
    Height = 560
    Align = alClient
    TabOrder = 8
    DesignSize = (
      241
      560)
    object LabelMaskSize: TLabel
      Left = 16
      Top = 72
      Width = 49
      Height = 13
      Caption = 'Mask Size'
    end
    object TreeViewPatterns: TTreeView
      Left = 8
      Top = 120
      Width = 217
      Height = 401
      Indent = 19
      ReadOnly = True
      TabOrder = 0
      OnClick = TreeViewPatternsClick
      OnDblClick = TreeViewPatternsDblClick
    end
    object ButtonCreatePattern: TButton
      Left = 2
      Top = 0
      Width = 235
      Height = 21
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Create Pattern'
      TabOrder = 1
      OnClick = ButtonCreatePatternClick
    end
    object ButtonDeletePattern: TButton
      Left = 2
      Top = 22
      Width = 235
      Height = 20
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Delete Pattern'
      TabOrder = 2
      OnClick = ButtonDeletePatternClick
    end
    object ButtonSavePatterns: TButton
      Left = 2
      Top = 42
      Width = 235
      Height = 20
      Anchors = [akLeft, akTop, akRight]
      Caption = 'Save Patterns'
      TabOrder = 3
      OnClick = ButtonSavePatternsClick
    end
    object TrackBarPatternMaskRadius: TTrackBar
      Left = 72
      Top = 64
      Width = 150
      Height = 41
      Max = 15
      TabOrder = 4
      OnChange = TrackBarPatternMaskRadiusChange
    end
    object CheckBoxPatternMaskRound: TCheckBox
      Left = 16
      Top = 104
      Width = 89
      Height = 17
      Caption = 'Mask Round'
      TabOrder = 5
      OnClick = CheckBoxPatternMaskRoundClick
    end
    object CheckBoxPatternGroup: TCheckBox
      Left = 112
      Top = 104
      Width = 97
      Height = 17
      Caption = 'Pattern Group'
      TabOrder = 6
      OnClick = CheckBoxPatternGroupClick
    end
  end
  object CameraPopupMenu: TPopupMenu
    AutoPopup = False
    Left = 264
    Top = 32
    object EditCameraProperties: TMenuItem
      Caption = 'Edit Camera Properties'
      OnClick = EditCameraPropertiesClick
    end
    object ViewCamera: TMenuItem
      Caption = 'View Camera'
      OnClick = ViewCameraClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object RenameCamera: TMenuItem
      Caption = 'Rename Camera'
      OnClick = RenameCameraClick
    end
    object DuplicateCamera: TMenuItem
      Caption = 'Duplicate Camera'
      OnClick = DuplicateCameraClick
    end
    object DeleteCamera: TMenuItem
      Caption = 'Delete Camera'
      OnClick = DeleteCameraClick
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object SortbyName: TMenuItem
      Caption = 'Sort by Name'
      OnClick = SortbyNameClick
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object PopUpMenuItemExportCameras: TMenuItem
      Caption = 'Export Cameras'
      OnClick = PopUpMenuItemExportCamerasClick
    end
    object PopUpMenuItemImportCameras: TMenuItem
      Caption = 'Import Cameras'
      OnClick = PopUpMenuItemImportCamerasClick
    end
    object PopUpMenuItemAddImportCameras: TMenuItem
      Caption = 'Import Add Cameras'
      OnClick = PopUpMenuItemAddImportCamerasClick
    end
  end
  object OpenDialog: TOpenDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 32
  end
  object SaveDialog: TSaveDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 40
    Top = 32
  end
end
