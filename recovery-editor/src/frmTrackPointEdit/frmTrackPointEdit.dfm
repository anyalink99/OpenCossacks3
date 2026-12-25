object TrackPointEditForm: TTrackPointEditForm
  Left = 457
  Top = 154
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'TrackPointEdit'
  ClientHeight = 358
  ClientWidth = 449
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelMoveStepInterval: TLabel
    Left = 168
    Top = 8
    Width = 84
    Height = 13
    Caption = 'MoveStepInterval'
  end
  object LabelMoveStep: TLabel
    Left = 168
    Top = 32
    Width = 49
    Height = 13
    Caption = 'MoveStep'
  end
  object LabelTurnStepInterval: TLabel
    Left = 168
    Top = 56
    Width = 79
    Height = 13
    Caption = 'TurnStepInterval'
  end
  object LabelTurnStep: TLabel
    Left = 168
    Top = 80
    Width = 44
    Height = 13
    Caption = 'TurnStep'
  end
  object LabelAnimationNameMove: TLabel
    Left = 168
    Top = 120
    Width = 101
    Height = 13
    Caption = 'AnimationNameMove'
  end
  object LabelAnimationNameStand: TLabel
    Left = 168
    Top = 144
    Width = 102
    Height = 13
    Caption = 'AnimationNameStand'
  end
  object LabelCurrentAnimation: TLabel
    Left = 168
    Top = 192
    Width = 80
    Height = 13
    Caption = 'CurrentAnimation'
  end
  object LabelCurrentPointIndex: TLabel
    Left = 168
    Top = 248
    Width = 84
    Height = 13
    Caption = 'CurrentPointIndex'
  end
  object LabelEpsilonDistance: TLabel
    Left = 168
    Top = 272
    Width = 76
    Height = 13
    Caption = 'EpsilonDistance'
  end
  object LabelEpsilonAngle: TLabel
    Left = 168
    Top = 296
    Width = 61
    Height = 13
    Caption = 'EpsilonAngle'
  end
  object LabelMovementMode: TLabel
    Left = 168
    Top = 216
    Width = 77
    Height = 13
    Caption = 'MovementMode'
  end
  object EditMoveStepInterval: TEdit
    Left = 320
    Top = 8
    Width = 121
    Height = 21
    TabOrder = 0
    Text = 'EditMoveStepInterval'
    OnChange = EditMoveStepIntervalChange
  end
  object EditMoveStep: TEdit
    Left = 320
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'EditMoveStep'
    OnChange = EditMoveStepChange
  end
  object EditTurnStepInterval: TEdit
    Left = 320
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 2
    Text = 'EditTurnStepInterval'
    OnChange = EditTurnStepIntervalChange
  end
  object EditTurnStep: TEdit
    Left = 320
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'EditTurnStep'
    OnChange = EditTurnStepChange
  end
  object EditAnimationNameMove: TEdit
    Left = 320
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'EditAnimationNameMove'
    OnChange = EditAnimationNameMoveChange
  end
  object EditAnimationNameStand: TEdit
    Left = 320
    Top = 144
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'EditAnimationNameStand'
    OnChange = EditAnimationNameStandChange
  end
  object CheckBoxUseAnimationCycles: TCheckBox
    Left = 168
    Top = 168
    Width = 121
    Height = 17
    Caption = 'UseAnimationCycles'
    TabOrder = 6
    OnClick = CheckBoxUseAnimationCyclesClick
  end
  object EditCurrentAnimation: TEdit
    Left = 320
    Top = 192
    Width = 121
    Height = 21
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 7
    Text = 'EditCurrentAnimation'
  end
  object ComboBoxMovementMode: TComboBox
    Left = 320
    Top = 216
    Width = 121
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    ItemIndex = 0
    TabOrder = 8
    Text = 'mmNone'
    OnChange = ComboBoxMovementModeChange
    Items.Strings = (
      'mmNone'
      'mmDoTrackOnce'
      'mmDoTrackListLoop'
      'mmDoTrackListBounceForward'
      'mmDoTrackListBounceBackward')
  end
  object EditCurrentPointIndex: TEdit
    Left = 320
    Top = 248
    Width = 121
    Height = 21
    TabOrder = 9
    Text = 'EditCurrentPointIndex'
    OnChange = EditCurrentPointIndexChange
  end
  object EditEpsilonDistance: TEdit
    Left = 320
    Top = 272
    Width = 121
    Height = 21
    TabOrder = 10
    Text = 'EditEpsilonDistance'
    OnChange = EditEpsilonDistanceChange
  end
  object EditEpsilonAngle: TEdit
    Left = 320
    Top = 296
    Width = 121
    Height = 21
    TabOrder = 11
    Text = 'EditEpsilonAngle'
    OnChange = EditEpsilonAngleChange
  end
  object ListBoxPoints: TListBox
    Left = 8
    Top = 8
    Width = 153
    Height = 249
    ItemHeight = 13
    TabOrder = 12
  end
  object ButtonAdd: TButton
    Left = 8
    Top = 265
    Width = 74
    Height = 19
    Caption = 'Add'
    TabOrder = 13
    OnClick = ButtonAddClick
  end
  object ButtonInsert: TButton
    Left = 8
    Top = 287
    Width = 74
    Height = 19
    Caption = 'Insert'
    TabOrder = 14
    OnClick = ButtonInsertClick
  end
  object ButtonDelete: TButton
    Left = 8
    Top = 310
    Width = 152
    Height = 19
    Caption = 'Delete'
    TabOrder = 15
    OnClick = ButtonDeleteClick
  end
  object ButtonClear: TButton
    Left = 8
    Top = 331
    Width = 152
    Height = 19
    Caption = 'Clear'
    TabOrder = 16
    OnClick = ButtonClearClick
  end
  object CheckBoxVisible: TCheckBox
    Left = 320
    Top = 168
    Width = 97
    Height = 17
    Caption = 'Visible'
    TabOrder = 17
    OnClick = CheckBoxVisibleClick
  end
  object EditExtPoint: TEdit
    Left = 321
    Top = 328
    Width = 121
    Height = 21
    TabOrder = 18
    Text = 'EditExtPoint'
    OnChange = EditExtPointChange
  end
  object CheckBoxUseExtPoint: TCheckBox
    Left = 168
    Top = 330
    Width = 145
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Use Extended Point'
    TabOrder = 19
    OnClick = CheckBoxUseExtPointClick
  end
  object ButtonAddCurr: TButton
    Left = 84
    Top = 265
    Width = 76
    Height = 19
    Caption = 'Add Curr'
    TabOrder = 20
    OnClick = ButtonAddCurrClick
  end
  object ButtonInsCurr: TButton
    Left = 84
    Top = 287
    Width = 76
    Height = 19
    Caption = 'Insert Curr'
    TabOrder = 21
    OnClick = ButtonInsCurrClick
  end
end
