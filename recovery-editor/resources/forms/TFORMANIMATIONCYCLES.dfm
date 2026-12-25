object FormAnimationCycles: TFormAnimationCycles
  Left = 23
  Top = 17
  Width = 1232
  Height = 740
  Caption = 'FormAnimationCycles'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object PanelEditAnimationCycle: TPanel
    Tag = 100
    Left = 973
    Top = 0
    Width = 251
    Height = 694
    Align = alRight
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 0
    DesignSize = (
      251
      694)
    object LabelCycleAnimationsList: TLabel
      Left = 8
      Top = 8
      Width = 99
      Height = 13
      Caption = 'Cycle Animations List'
    end
    object ListBoxAnimations: TListBox
      Tag = 100
      Left = 8
      Top = 24
      Width = 235
      Height = 191
      Style = lbOwnerDrawFixed
      Anchors = [akLeft, akTop, akRight, akBottom]
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxAnimationsClick
      OnDrawItem = ListBoxAnimationsDrawItem
    end
    object PanelAnimationItemSetup: TPanel
      Left = 2
      Top = 218
      Width = 247
      Height = 474
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 1
      object BevelAnimationItemPanel: TBevel
        Left = 0
        Top = 0
        Width = 247
        Height = 65
        Align = alTop
        Shape = bsBottomLine
      end
      object ButtonRemoveAnimation: TButton
        Tag = 100
        Left = 8
        Top = 6
        Width = 73
        Height = 21
        Caption = 'Remove'
        TabOrder = 0
        OnClick = ButtonRemoveAnimationClick
      end
      object ButtonLoadAAF: TButton
        Tag = 100
        Left = 93
        Top = 6
        Width = 75
        Height = 21
        Caption = 'LoadAAF'
        TabOrder = 1
        OnClick = ButtonLoadAAFClick
      end
      object ButtonAnimationMoveUp: TButton
        Tag = 100
        Left = 192
        Top = 6
        Width = 21
        Height = 21
        Hint = 'Move up'
        Caption = '<<'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = ButtonAnimationMoveUpClick
      end
      object ButtonAnimationMoveDown: TButton
        Tag = 100
        Left = 216
        Top = 6
        Width = 21
        Height = 21
        Hint = 'Move down'
        Caption = '>>'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = ButtonAnimationMoveDownClick
      end
      object ButtonAddAnimation: TButton
        Tag = 100
        Left = 7
        Top = 33
        Width = 116
        Height = 21
        Caption = 'Add new'
        TabOrder = 4
        OnClick = ButtonAddAnimationClick
      end
      object PageControlAnimation: TPageControl
        Left = 0
        Top = 73
        Width = 247
        Height = 401
        ActivePage = TabSheetAnimationGlobal
        Align = alBottom
        TabOrder = 5
        object TabSheetAnimationItem: TTabSheet
          Caption = 'Item setup'
          object LabelAnimationName: TLabel
            Left = 8
            Top = 28
            Width = 77
            Height = 13
            Caption = 'Animation Name'
          end
          object LabelAnimationTPTurnStep: TLabel
            Left = 8
            Top = 160
            Width = 44
            Height = 13
            Caption = 'TurnStep'
          end
          object LabelAnimationTPMoveStep: TLabel
            Left = 8
            Top = 136
            Width = 49
            Height = 13
            Caption = 'MoveStep'
          end
          object LabelAnimationTPNameStend: TLabel
            Left = 10
            Top = 184
            Width = 122
            Height = 13
            Caption = 'Idle cycle-animation name'
          end
          object LabelAnimationTPPPresetName: TLabel
            Left = 10
            Top = 275
            Width = 59
            Height = 13
            Caption = 'Preset name'
          end
          object LabelAnimationTPMovementMode: TLabel
            Left = 10
            Top = 227
            Width = 56
            Height = 13
            Caption = 'Move mode'
          end
          object SpeedButtonEditItemPresset: TSpeedButton
            Left = 212
            Top = 293
            Width = 23
            Height = 21
            OnClick = SpeedButtonEditItemPressetClick
          end
          object RadioButtonAnimationPlayAnimation: TRadioButton
            Left = 3
            Top = 8
            Width = 234
            Height = 17
            Caption = '------------- Play Animation -------------------'
            TabOrder = 0
            OnClick = RadioButtonAnimationPlayAnimationClick
          end
          object SpinEditAnimationPlayCount: TSpinEdit
            Left = 101
            Top = 26
            Width = 132
            Height = 22
            MaxValue = 1024
            MinValue = 1
            TabOrder = 1
            Value = 1
            OnChange = ComboBoxAnimationNameChange
          end
          object ComboBoxAnimationName: TComboBox
            Left = 6
            Top = 50
            Width = 227
            Height = 21
            ItemHeight = 0
            TabOrder = 2
            Text = 'ComboBoxAnimationName'
            OnChange = ComboBoxAnimationNameChange
          end
          object RadioButtonAnimationSetupTrackPoint: TRadioButton
            Left = 3
            Top = 85
            Width = 234
            Height = 17
            Caption = '------------- Setup TrackPoint -------------------'
            TabOrder = 3
            OnClick = RadioButtonAnimationSetupTrackPointClick
          end
          object EditAnimationTPMoveStep: TEdit
            Left = 64
            Top = 132
            Width = 68
            Height = 21
            TabOrder = 5
            Text = '0'
            OnChange = EditAnimationTPMoveStepChange
            OnKeyPress = EditAnimationTPMoveStepKeyPress
          end
          object EditAnimationTPTurnStep: TEdit
            Left = 64
            Top = 156
            Width = 68
            Height = 21
            TabOrder = 6
            Text = '0'
            OnChange = EditAnimationTPTurnStepChange
            OnKeyPress = EditAnimationTPMoveStepKeyPress
          end
          object EditAnimationTPNameStend: TEdit
            Left = 6
            Top = 202
            Width = 227
            Height = 21
            TabOrder = 7
            OnChange = EditAnimationTPNameStendChange
          end
          object ComboBoxAnimationTPMovementMode: TComboBox
            Left = 6
            Top = 247
            Width = 227
            Height = 22
            Style = csOwnerDrawFixed
            ItemHeight = 16
            ItemIndex = 0
            TabOrder = 8
            Text = 'mmNone'
            OnChange = ComboBoxAnimationTPMovementModeChange
            Items.Strings = (
              'mmNone'
              'mmDoTrackOnce'
              'mmDoTrackListLoop'
              'mmDoTrackListBounceForward'
              'mmDoTrackListBounceBackward')
          end
          object RadioButtonAnimationExecuteState: TRadioButton
            Left = 3
            Top = 324
            Width = 234
            Height = 17
            Caption = '------------- ExecuteState -------------------'
            TabOrder = 10
            OnClick = RadioButtonAnimationExecuteStateClick
          end
          object EditAnimationExecuteStateName: TEdit
            Left = 6
            Top = 345
            Width = 227
            Height = 21
            TabOrder = 11
            OnChange = EditAnimationExecuteStateNameChange
          end
          object RadioButtonAnimationSetupTrackPointPreset: TRadioButton
            Left = 3
            Top = 105
            Width = 234
            Height = 17
            Caption = '------------- Setup TrackPoint Preset ---------'
            Checked = True
            TabOrder = 4
            TabStop = True
            OnClick = RadioButtonAnimationSetupTrackPointPresetClick
          end
          object ComboBoxAnimationTPPPresetName: TComboBox
            Left = 6
            Top = 293
            Width = 203
            Height = 21
            ItemHeight = 0
            TabOrder = 9
            OnChange = ComboBoxAnimationTPPPresetNameChange
          end
        end
        object TabSheetAnimationGlobal: TTabSheet
          Caption = 'Cycles global setup'
          ImageIndex = 1
          object LabelAnimationGlobalTPMoveStep: TLabel
            Left = 8
            Top = 136
            Width = 49
            Height = 13
            Caption = 'MoveStep'
          end
          object LabelAnimationGlobalTPTurnStep: TLabel
            Left = 8
            Top = 160
            Width = 44
            Height = 13
            Caption = 'TurnStep'
          end
          object LabelAnimationGlobalTPNameStend: TLabel
            Left = 10
            Top = 184
            Width = 122
            Height = 13
            Caption = 'Idle cycle-animation name'
          end
          object LabelAnimationGlobalTPPPresetName: TLabel
            Left = 10
            Top = 275
            Width = 59
            Height = 13
            Caption = 'Preset name'
          end
          object LabelAnimationGlobalTPMovementMode: TLabel
            Left = 10
            Top = 227
            Width = 56
            Height = 13
            Caption = 'Move mode'
          end
          object SpeedButtonEditGlobalPreset: TSpeedButton
            Left = 212
            Top = 294
            Width = 23
            Height = 20
            OnClick = SpeedButtonEditGlobalPresetClick
          end
          object RadioButtonAnimationGlobalDisabled: TRadioButton
            Left = 3
            Top = 49
            Width = 234
            Height = 17
            Caption = '------------- Disabled ---------------------------------'
            TabOrder = 0
            OnClick = RadioButtonAnimationGlobalDisabledClick
          end
          object RadioButtonAnimationGlobalSetupTrackPoint: TRadioButton
            Left = 3
            Top = 85
            Width = 234
            Height = 17
            Caption = '------------- Setup TrackPoint -------------------'
            Checked = True
            TabOrder = 1
            TabStop = True
            OnClick = RadioButtonAnimationGlobalSetupTrackPointClick
          end
          object EditAnimationGlobalTPMoveStep: TEdit
            Left = 64
            Top = 132
            Width = 68
            Height = 21
            TabOrder = 3
            Text = '0'
            OnChange = EditAnimationGlobalTPMoveStepChange
            OnKeyPress = EditAnimationTPMoveStepKeyPress
          end
          object EditAnimationGlobalTPTurnStep: TEdit
            Left = 64
            Top = 156
            Width = 68
            Height = 21
            TabOrder = 4
            Text = '0'
            OnChange = EditAnimationGlobalTPTurnStepChange
            OnKeyPress = EditAnimationTPMoveStepKeyPress
          end
          object EditAnimationGlobalTPNameStend: TEdit
            Left = 6
            Top = 202
            Width = 227
            Height = 21
            TabOrder = 5
            OnChange = EditAnimationGlobalTPNameStendChange
          end
          object ComboBoxAnimationGlobalTPMovementMode: TComboBox
            Left = 6
            Top = 247
            Width = 227
            Height = 22
            Style = csOwnerDrawFixed
            ItemHeight = 16
            ItemIndex = 0
            TabOrder = 6
            Text = 'mmNone'
            OnChange = ComboBoxAnimationGlobalTPMovementModeChange
            Items.Strings = (
              'mmNone'
              'mmDoTrackOnce'
              'mmDoTrackListLoop'
              'mmDoTrackListBounceForward'
              'mmDoTrackListBounceBackward')
          end
          object RadioButtonAnimationGlobalExecuteState: TRadioButton
            Left = 3
            Top = 324
            Width = 234
            Height = 17
            Caption = '------------- ExecuteState -------------------'
            TabOrder = 8
            OnClick = RadioButtonAnimationGlobalExecuteStateClick
          end
          object EditAnimationGlobalExecuteStateName: TEdit
            Left = 6
            Top = 345
            Width = 227
            Height = 21
            TabOrder = 9
            OnChange = EditAnimationGlobalExecuteStateNameChange
          end
          object CheckBoxAnimationSkipActions: TCheckBox
            Left = 4
            Top = 4
            Width = 192
            Height = 17
            Caption = 'Allow Skip Actions (random cycle)'
            TabOrder = 10
            OnClick = CheckBoxAnimationSkipActionsClick
          end
          object CheckBoxAnimationRandomCycle: TCheckBox
            Left = 4
            Top = 22
            Width = 97
            Height = 17
            Caption = 'Rnd Cycle'
            TabOrder = 11
            OnClick = CheckBoxAnimationRandomCycleClick
          end
          object CheckBoxAnimationRandomFrame: TCheckBox
            Left = 83
            Top = 22
            Width = 84
            Height = 17
            Caption = 'Rnd Frame'
            TabOrder = 12
            OnClick = CheckBoxAnimationRandomFrameClick
          end
          object RadioButtonAnimationGlobalCyclesList: TRadioButton
            Left = 3
            Top = 67
            Width = 234
            Height = 17
            Caption = '------------- Cycles list -------------------------------'
            TabOrder = 14
            OnClick = RadioButtonAnimationGlobalCyclesListClick
          end
          object CheckBoxAnimationSmoothAnimation: TCheckBox
            Left = 164
            Top = 22
            Width = 69
            Height = 17
            Caption = 'Smooth'
            TabOrder = 13
            OnClick = CheckBoxAnimationSmoothAnimationClick
          end
          object ComboBoxAnimationGlobalTPPPresetName: TComboBox
            Left = 6
            Top = 293
            Width = 203
            Height = 21
            ItemHeight = 13
            TabOrder = 7
            OnChange = ComboBoxAnimationGlobalTPPPresetNameChange
          end
          object RadioButtonAnimationGlobalSetupTrackPointPreset: TRadioButton
            Left = 3
            Top = 105
            Width = 234
            Height = 17
            Caption = '------------- Setup TrackPoint Preset ---------'
            TabOrder = 2
            OnClick = RadioButtonAnimationGlobalSetupTrackPointPresetClick
          end
        end
      end
      object ButtonInsertAnimation: TButton
        Tag = 100
        Left = 122
        Top = 33
        Width = 113
        Height = 21
        Caption = 'Insert'
        TabOrder = 6
        OnClick = ButtonAddAnimationClick
      end
    end
  end
  object PanelCyclesTree: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 694
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 1
    object StaticTextCyclesList: TStaticText
      Tag = 100
      Left = 1
      Top = 1
      Width = 971
      Height = 17
      Align = alTop
      Caption = '    Cycles list'
      TabOrder = 0
    end
    object PanelEditCyclesTree: TPanel
      Tag = 100
      Left = 1
      Top = 656
      Width = 971
      Height = 37
      Align = alBottom
      BevelInner = bvRaised
      BevelOuter = bvLowered
      TabOrder = 1
      DesignSize = (
        971
        37)
      object ButtonAddNewCycle: TButton
        Tag = 100
        Left = 8
        Top = 6
        Width = 121
        Height = 25
        Caption = 'Add New Cycle'
        TabOrder = 0
        OnClick = ButtonAddNewCycleClick
      end
      object ButtonCycleMoveUp: TButton
        Tag = 100
        Left = 919
        Top = 8
        Width = 21
        Height = 21
        Hint = 'Move up'
        Anchors = [akRight, akBottom]
        Caption = '<<'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 1
        OnClick = ButtonCycleMoveUpClick
      end
      object ButtonCycleMoveDown: TButton
        Tag = 100
        Left = 943
        Top = 8
        Width = 21
        Height = 21
        Hint = 'Move down'
        Anchors = [akRight, akBottom]
        Caption = '>>'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = ButtonCycleMoveDownClick
      end
      object ButtonRemoveCellCycle: TButton
        Tag = 100
        Left = 336
        Top = 6
        Width = 118
        Height = 25
        Caption = 'Remove Cell Cycle'
        TabOrder = 3
        OnClick = ButtonRemoveCellCycleClick
      end
      object ButtonRemoveRowCycle: TButton
        Tag = 100
        Left = 456
        Top = 6
        Width = 118
        Height = 25
        Caption = 'Remove Row Cycles'
        TabOrder = 4
        OnClick = ButtonRemoveRowCycleClick
      end
      object ButtonChangeRowNameCycle: TButton
        Tag = 100
        Left = 136
        Top = 6
        Width = 153
        Height = 25
        Caption = 'Change Row Name Cycles'
        TabOrder = 5
        OnClick = ButtonChangeRowNameCycleClick
      end
    end
    object StringGridCycles: TStringGrid
      Tag = 100
      Left = 1
      Top = 18
      Width = 971
      Height = 638
      Align = alClient
      ColCount = 2
      DefaultColWidth = 130
      DefaultRowHeight = 60
      DefaultDrawing = False
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goColSizing, goThumbTracking]
      TabOrder = 2
      OnClick = StringGridCyclesClick
      OnDblClick = StringGridCyclesDblClick
      OnDrawCell = StringGridCyclesDrawCell
    end
  end
  object OpenDialogAAF: TOpenDialog
    DefaultExt = 'aaf'
    Filter = 'aaf (*.aaf)|*.aaf|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 652
    Top = 32
  end
  object MainMenu: TMainMenu
    Left = 20
    Top = 32
    object MenuItemFile: TMenuItem
      Caption = 'File'
      object MenuItemLoad: TMenuItem
        Caption = 'Load'
        OnClick = MenuItemLoadClick
      end
      object MenuItemSave: TMenuItem
        Caption = 'Save'
        ShortCut = 16467
        OnClick = MenuItemSaveClick
      end
    end
    object MenuItemEdit: TMenuItem
      Caption = 'Edit'
      object MenuCopyAnimationItem: TMenuItem
        AutoHotkeys = maAutomatic
        Caption = 'Copy animation item'
        ShortCut = 16451
        OnClick = MenuCopyAnimationItemClick
      end
      object MenuCopyAnimationCycle: TMenuItem
        Caption = 'Copy animation cycle'
        ShortCut = 24643
        OnClick = MenuCopyAnimationCycleClick
      end
      object MenuCopyAnimationGlobal: TMenuItem
        Caption = 'Copy animation global'
        ShortCut = 49219
        OnClick = MenuCopyAnimationGlobalClick
      end
      object MenuItemN2: TMenuItem
        Caption = '-'
      end
      object MenuPast: TMenuItem
        AutoHotkeys = maAutomatic
        Caption = 'Past'
        ShortCut = 16470
        OnClick = MenuPastClick
      end
      object MenuItemInsert: TMenuItem
        Caption = 'Insert'
        ShortCut = 16429
        OnClick = MenuPastClick
      end
      object MenuItemN3: TMenuItem
        Caption = '-'
      end
      object MenuItemDeleteAnimationItem: TMenuItem
        Caption = 'Delete animation item'
        ShortCut = 16430
        OnClick = MenuItemDeleteAnimationItemClick
      end
      object MenuItemN4: TMenuItem
        Caption = '-'
      end
      object MenuItemSelectUpAnimation: TMenuItem
        Caption = 'Select top animation item'
        ShortCut = 16422
        OnClick = MenuItemSelectUpAnimationClick
      end
      object MenuItemSelectDownAnimation: TMenuItem
        Caption = 'Select bottom animation item'
        ShortCut = 16424
        OnClick = MenuItemSelectDownAnimationClick
      end
      object MenuItemN5: TMenuItem
        Caption = '-'
      end
      object MenuItemSelectItemSetup: TMenuItem
        Caption = 'Select Item Setup'
        ShortCut = 16421
        OnClick = MenuItemSelectItemSetupClick
      end
      object MenuItemSelectGlobalSetup: TMenuItem
        Caption = 'Select Global Setup'
        ShortCut = 16423
        OnClick = MenuItemSelectGlobalSetupClick
      end
    end
  end
  object OpenDialogCycles: TOpenDialog
    DefaultExt = 'acl'
    Filter = 'Animation cycles lib(*.acl)|*.acl|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 76
    Top = 32
  end
  object SaveDialogCycles: TSaveDialog
    DefaultExt = 'acl'
    Filter = 'Animation cycles lib(*.acl)|*.acl|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 108
    Top = 32
  end
end
