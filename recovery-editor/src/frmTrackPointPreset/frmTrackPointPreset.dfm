object FormTrackPointPreset: TFormTrackPointPreset
  Left = 549
  Top = 21
  BorderStyle = bsToolWindow
  Caption = 'TrackPointSetup'
  ClientHeight = 661
  ClientWidth = 584
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = TrackPointMainMenu
  OldCreateOrder = False
  DesignSize = (
    584
    661)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelAnimationIdleTLeft: TLabel
    Left = 243
    Top = 193
    Width = 112
    Height = 13
    Caption = 'Animation Idle Turn-Left'
  end
  object LabelAnimationIdleTRight: TLabel
    Left = 243
    Top = 216
    Width = 119
    Height = 13
    Caption = 'Animation Idle Turn-Right'
  end
  object LabelAnimationIdle: TLabel
    Left = 243
    Top = 140
    Width = 66
    Height = 13
    Caption = 'Animation Idle'
  end
  object LabelAnimationStepForward: TLabel
    Left = 243
    Top = 246
    Width = 112
    Height = 13
    Caption = 'Animation Step Forward'
  end
  object LabelAnimationStepRight: TLabel
    Left = 243
    Top = 315
    Width = 99
    Height = 13
    Caption = 'Animation Step Right'
  end
  object LabelAnimationStepLeft: TLabel
    Left = 243
    Top = 292
    Width = 92
    Height = 13
    Caption = 'Animation Step Left'
  end
  object LabelAnimationStepBackward: TLabel
    Left = 243
    Top = 269
    Width = 122
    Height = 13
    Caption = 'Animation Step Backward'
  end
  object LabelMaxTurnAngle: TLabel
    Left = 243
    Top = 8
    Width = 75
    Height = 13
    Caption = 'Max Turn Angle'
  end
  object LabelAnimationMaxStrafeDist: TLabel
    Left = 243
    Top = 32
    Width = 71
    Height = 13
    Caption = 'Max Strafs Dist'
  end
  object LabelAnimationStrafeMoveStep: TLabel
    Left = 243
    Top = 56
    Width = 83
    Height = 13
    Caption = 'Strafe Move Step'
  end
  object LabelAnimationMinMoveStep: TLabel
    Left = 243
    Top = 87
    Width = 75
    Height = 13
    Caption = 'MIN Move Step'
  end
  object LabelAnimationMaxMoveStep: TLabel
    Left = 243
    Top = 111
    Width = 78
    Height = 13
    Caption = 'MAX Move Step'
  end
  object LabelSlowSpeedDist: TLabel
    Left = 243
    Top = 367
    Width = 100
    Height = 13
    Caption = 'Slow Move From Dist'
  end
  object LabelAnimationIdleStop: TLabel
    Left = 243
    Top = 164
    Width = 108
    Height = 13
    Caption = 'Animation Move to Idle'
  end
  object ListBoxMoves: TListBox
    Left = 6
    Top = 56
    Width = 227
    Height = 329
    ItemHeight = 13
    TabOrder = 1
    OnClick = ListBoxMovesClick
  end
  object GroupBoxAnimations: TGroupBox
    Left = 8
    Top = 386
    Width = 570
    Height = 240
    Caption = 'Current Speed Animations'
    TabOrder = 7
    object LabelAnimationMoveCycle: TLabel
      Left = 287
      Top = 81
      Width = 105
      Height = 13
      Caption = 'Animation Move Cycle'
    end
    object LabelAnimationMoveStart: TLabel
      Left = 8
      Top = 21
      Width = 101
      Height = 13
      Caption = 'Animation Move Start'
    end
    object LabelAnimationMoveStop: TLabel
      Left = 8
      Top = 44
      Width = 101
      Height = 13
      Caption = 'Animation Move Stop'
    end
    object LabelAnimationTurnLeft: TLabel
      Left = 8
      Top = 72
      Width = 92
      Height = 13
      Caption = 'Animation Turn Left'
    end
    object LabelAnimationTurnRight: TLabel
      Left = 8
      Top = 95
      Width = 99
      Height = 13
      Caption = 'Animation Turn Right'
    end
    object LabelAnimationMoveInc: TLabel
      Left = 287
      Top = 21
      Width = 94
      Height = 13
      Caption = 'Animation Move Inc'
    end
    object LabelAnimationMoveDec: TLabel
      Left = 287
      Top = 44
      Width = 99
      Height = 13
      Caption = 'Animation Move Dec'
    end
    object LabelAnimationMoveStartAccel: TLabel
      Left = 287
      Top = 128
      Width = 84
      Height = 13
      Caption = 'Start Acceleration'
    end
    object LabelAnimationMoveStopAccel: TLabel
      Left = 287
      Top = 151
      Width = 84
      Height = 13
      Caption = 'Stop Acceleration'
    end
    object LabelAnimationIntervalMin: TLabel
      Left = 7
      Top = 182
      Width = 84
      Height = 13
      Caption = 'Anim Interval MIN'
    end
    object LabelTurnRadius: TLabel
      Left = 7
      Top = 151
      Width = 58
      Height = 13
      Caption = 'Turn Radius'
    end
    object LabelMoveStep: TLabel
      Left = 7
      Top = 128
      Width = 52
      Height = 13
      Caption = 'Move Step'
    end
    object Bevel1: TBevel
      Left = 8
      Top = 117
      Width = 553
      Height = 3
      Shape = bsTopLine
    end
    object LabelAnimationIntervalMax: TLabel
      Left = 287
      Top = 182
      Width = 87
      Height = 13
      Caption = 'Anim Interval MAX'
    end
    object LabelAnimationMaxTurnAngle: TLabel
      Left = 7
      Top = 213
      Width = 75
      Height = 13
      Caption = 'Max Turn Angle'
    end
    object CBoxAnimationMoveCycle: TComboBox
      Left = 403
      Top = 77
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 6
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationMoveStart: TComboBox
      Left = 124
      Top = 17
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 0
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationMoveStop: TComboBox
      Left = 124
      Top = 40
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 1
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationTurnLeft: TComboBox
      Left = 124
      Top = 68
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 4
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationTurnRight: TComboBox
      Left = 124
      Top = 91
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 5
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationMoveDec: TComboBox
      Left = 403
      Top = 40
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 3
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object CBoxAnimationMoveInc: TComboBox
      Left = 403
      Top = 17
      Width = 155
      Height = 21
      ItemHeight = 13
      TabOrder = 2
      OnChange = OnControInfoChange
      OnClick = OnControInfoChange
    end
    object EditAnimationMoveStartAccel: TEdit
      Left = 403
      Top = 124
      Width = 155
      Height = 21
      TabOrder = 9
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditAnimationMoveStopAccel: TEdit
      Left = 403
      Top = 147
      Width = 155
      Height = 21
      TabOrder = 10
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditAnimationIntervalMin: TEdit
      Left = 123
      Top = 178
      Width = 155
      Height = 21
      TabOrder = 11
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditTurnRadius: TEdit
      Left = 123
      Top = 147
      Width = 155
      Height = 21
      TabOrder = 8
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditMoveStep: TEdit
      Left = 123
      Top = 124
      Width = 155
      Height = 21
      TabOrder = 7
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditAnimationIntervalMax: TEdit
      Left = 403
      Top = 178
      Width = 155
      Height = 21
      TabOrder = 12
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
    object EditAnimationMaxTurnAngle: TEdit
      Left = 123
      Top = 209
      Width = 155
      Height = 21
      TabOrder = 13
      OnChange = OnControInfoChange
      OnKeyPress = EditFloatControInfoKeyPress
    end
  end
  object EditPresetName: TEdit
    Left = 6
    Top = 5
    Width = 227
    Height = 21
    TabOrder = 0
    OnChange = OnControInfoChange
  end
  object StaticTextSpeedList: TStaticText
    Left = 8
    Top = 34
    Width = 93
    Height = 17
    Caption = '   Move speed list :'
    Color = clBtnFace
    ParentColor = False
    TabOrder = 8
  end
  object CBoxAnimationIdleTRight: TComboBox
    Left = 411
    Top = 212
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 12
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationIdleTLeft: TComboBox
    Left = 411
    Top = 189
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 11
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationIdle: TComboBox
    Left = 411
    Top = 136
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 9
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationStepForward: TComboBox
    Left = 411
    Top = 242
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 13
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationStepBackward: TComboBox
    Left = 411
    Top = 265
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 14
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationStepLeft: TComboBox
    Left = 411
    Top = 288
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 15
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object CBoxAnimationStepRight: TComboBox
    Left = 411
    Top = 311
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 16
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object EditAnimationMaxStrafeDist: TEdit
    Left = 411
    Top = 28
    Width = 164
    Height = 21
    TabOrder = 3
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object EditMaxTurnAngle: TEdit
    Left = 411
    Top = 4
    Width = 164
    Height = 21
    TabOrder = 2
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object ButtonMoveAdd: TButton
    Left = 6
    Top = 632
    Width = 95
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Add new'
    TabOrder = 17
    OnClick = ButtonMoveAddClick
  end
  object ButtonMoveRemove: TButton
    Left = 103
    Top = 632
    Width = 95
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Remove'
    TabOrder = 18
    OnClick = ButtonMoveRemoveClick
  end
  object ButtonLoadAAF: TButton
    Left = 367
    Top = 632
    Width = 209
    Height = 25
    Anchors = [akLeft, akBottom]
    Caption = 'Load AAF'
    TabOrder = 19
    OnClick = ButtonLoadAAFClick
  end
  object EditAnimationStrafeMoveStep: TEdit
    Left = 411
    Top = 52
    Width = 164
    Height = 21
    TabOrder = 4
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object EditAnimationMinMoveStep: TEdit
    Left = 411
    Top = 83
    Width = 164
    Height = 21
    TabOrder = 5
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object EditAnimationMaxMoveStep: TEdit
    Left = 411
    Top = 107
    Width = 164
    Height = 21
    TabOrder = 6
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object CheckBoxZeroStart: TCheckBox
    Left = 243
    Top = 343
    Width = 181
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Start Move With 0 Speed'
    TabOrder = 20
    OnClick = OnControInfoChange
  end
  object EditSlowSpeedDist: TEdit
    Left = 411
    Top = 363
    Width = 164
    Height = 21
    TabOrder = 21
    OnChange = OnControInfoChange
    OnKeyPress = EditFloatControInfoKeyPress
  end
  object CBoxAnimationIdleStop: TComboBox
    Left = 411
    Top = 160
    Width = 167
    Height = 21
    ItemHeight = 13
    TabOrder = 10
    OnChange = OnControInfoChange
    OnClick = OnControInfoChange
  end
  object TrackPointMainMenu: TMainMenu
    Left = 56
    Top = 242
    object File1: TMenuItem
      Caption = 'File'
      object MenuItemExport: TMenuItem
        Caption = 'Export ...'
        OnClick = MenuItemExportClick
      end
      object MenuItemImport: TMenuItem
        Caption = 'Import ...'
        OnClick = MenuItemImportClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object MenuItemClose: TMenuItem
        Caption = 'Close'
        OnClick = MenuItemCloseClick
      end
    end
  end
  object OpenDialogAAF: TOpenDialog
    DefaultExt = 'aaf'
    Filter = 'aaf (*.aaf)|*.aaf|All files|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 88
    Top = 242
  end
  object TPointExportDialog: TSaveDialog
    Left = 56
    Top = 210
  end
  object TPointImportDialog: TOpenDialog
    Left = 88
    Top = 210
  end
end
