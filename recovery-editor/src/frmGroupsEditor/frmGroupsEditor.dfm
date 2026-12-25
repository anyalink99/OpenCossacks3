object FormGroups: TFormGroups
  Left = 561
  Top = 206
  BorderStyle = bsToolWindow
  Caption = 'Groups'
  ClientHeight = 460
  ClientWidth = 600
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPlayer: TLabel
    Left = 4
    Top = 0
    Width = 29
    Height = 13
    Caption = 'Player'
  end
  object LabelGroups: TLabel
    Left = 4
    Top = 40
    Width = 34
    Height = 13
    Caption = 'Groups'
  end
  object LabelGameObjectOfGroup: TLabel
    Left = 148
    Top = 0
    Width = 78
    Height = 13
    Caption = 'Objects of group'
  end
  object LabelGameObjectsOfPlayer: TLabel
    Left = 388
    Top = 0
    Width = 79
    Height = 13
    Caption = 'Objects of player'
  end
  object LabelName: TLabel
    Left = 4
    Top = 184
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelPriority: TLabel
    Left = 132
    Top = 184
    Width = 31
    Height = 13
    Caption = 'Priority'
  end
  object DeltaTime: TLabel
    Left = 132
    Top = 232
    Width = 48
    Height = 13
    Caption = 'DeltaTime'
  end
  object LabelStateTargetObject: TLabel
    Left = 260
    Top = 184
    Width = 65
    Height = 13
    Caption = 'Target Object'
  end
  object SpeedButtonStateTargetObject: TSpeedButton
    Left = 359
    Top = 200
    Width = 16
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonStateTargetObjectClick
  end
  object LabelStateTargetPosition: TLabel
    Left = 260
    Top = 232
    Width = 71
    Height = 13
    Caption = 'Target Position'
  end
  object SpeedButtonStateTargetPosition: TSpeedButton
    Left = 359
    Top = 248
    Width = 16
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonStateTargetPositionClick
  end
  object LabelInterval: TLabel
    Left = 196
    Top = 184
    Width = 35
    Height = 13
    Caption = 'Interval'
  end
  object LabelMinX: TLabel
    Left = 205
    Top = 330
    Width = 24
    Height = 13
    Caption = 'MinX'
  end
  object LabelMinY: TLabel
    Left = 205
    Top = 374
    Width = 24
    Height = 13
    Caption = 'MinY'
  end
  object LabelOffsetX: TLabel
    Left = 125
    Top = 330
    Width = 35
    Height = 13
    Caption = 'OffsetX'
  end
  object LabelOffsetY: TLabel
    Left = 125
    Top = 374
    Width = 35
    Height = 13
    Caption = 'OffsetY'
  end
  object LabelAngle: TLabel
    Left = 290
    Top = 371
    Width = 27
    Height = 13
    Caption = 'Angle'
  end
  object LabelObjectsDirection: TLabel
    Left = 5
    Top = 419
    Width = 78
    Height = 13
    Caption = 'ObjectsDirection'
  end
  object LabelPosition: TLabel
    Left = 5
    Top = 330
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object LabelDirection: TLabel
    Left = 5
    Top = 374
    Width = 42
    Height = 13
    Caption = 'Direction'
  end
  object Label1: TLabel
    Left = 513
    Top = 330
    Width = 69
    Height = 13
    Caption = 'CollisionPriority'
  end
  object LabelStretchFactor: TLabel
    Left = 513
    Top = 374
    Width = 64
    Height = 13
    Caption = 'StretchFactor'
  end
  object LabelGroupTag: TLabel
    Left = 388
    Top = 184
    Width = 55
    Height = 13
    Caption = 'Integer Tag'
  end
  object LabelGroupStringTag: TLabel
    Left = 388
    Top = 232
    Width = 49
    Height = 13
    Caption = 'String Tag'
  end
  object LabelTagControl: TLabel
    Left = 125
    Top = 422
    Width = 52
    Height = 13
    Caption = 'TagControl'
  end
  object ComboBoxPlayers: TComboBox
    Left = 4
    Top = 16
    Width = 137
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = ComboBoxPlayersChange
  end
  object ListBoxGroups: TListBox
    Left = 4
    Top = 56
    Width = 137
    Height = 89
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 1
    OnClick = ListBoxGroupsClick
  end
  object ButtonAddGroup: TButton
    Left = 4
    Top = 152
    Width = 65
    Height = 17
    Caption = 'Add'
    TabOrder = 2
    OnClick = ButtonAddGroupClick
  end
  object ButtonRemoveGroup: TButton
    Left = 76
    Top = 152
    Width = 65
    Height = 17
    Caption = 'Remove'
    TabOrder = 3
    OnClick = ButtonRemoveGroupClick
  end
  object ListBoxGameObjectsOfGroup: TListBox
    Left = 148
    Top = 16
    Width = 209
    Height = 129
    ItemHeight = 13
    MultiSelect = True
    ScrollWidth = 500
    TabOrder = 4
  end
  object ButtonSelectObjectsOfGroup: TButton
    Left = 236
    Top = 152
    Width = 57
    Height = 17
    Caption = 'Select'
    TabOrder = 5
    OnClick = ButtonSelectObjectsOfGroupClick
  end
  object ButtonShowObjectsOfGroup: TButton
    Left = 300
    Top = 152
    Width = 57
    Height = 17
    Caption = 'Show'
    TabOrder = 6
    OnClick = ButtonShowObjectsOfGroupClick
  end
  object ListBoxGameObjectsOfPlayer: TListBox
    Left = 388
    Top = 16
    Width = 209
    Height = 129
    ItemHeight = 13
    MultiSelect = True
    ScrollWidth = 500
    TabOrder = 7
  end
  object ButtonExclude: TButton
    Left = 359
    Top = 40
    Width = 28
    Height = 17
    Caption = '>'
    TabOrder = 8
    OnClick = ButtonExcludeClick
  end
  object ButtonInclude: TButton
    Left = 359
    Top = 16
    Width = 28
    Height = 17
    Caption = '<'
    TabOrder = 9
    OnClick = ButtonIncludeClick
  end
  object EditName: TEdit
    Left = 4
    Top = 200
    Width = 121
    Height = 21
    TabOrder = 10
    OnChange = EditNameChange
  end
  object ButtonStateMachine: TButton
    Left = 4
    Top = 230
    Width = 93
    Height = 17
    Caption = 'State Machine ...'
    TabOrder = 11
    OnClick = ButtonStateMachineClick
    OnMouseUp = ButtonStateMachineMouseUp
  end
  object EditPriority: TEdit
    Left = 132
    Top = 200
    Width = 57
    Height = 21
    TabOrder = 12
    OnChange = EditPriorityChange
  end
  object EditDeltaTime: TEdit
    Left = 132
    Top = 248
    Width = 121
    Height = 21
    TabOrder = 13
    OnChange = EditDeltaTimeChange
  end
  object CheckBoxEnabled: TCheckBox
    Left = 4
    Top = 285
    Width = 97
    Height = 17
    Caption = 'Enabled'
    TabOrder = 14
    OnClick = CheckBoxEnabledClick
  end
  object EditStateTargetObject: TEdit
    Left = 260
    Top = 200
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 15
  end
  object EditStateTargetPosition: TEdit
    Left = 260
    Top = 248
    Width = 97
    Height = 21
    TabOrder = 16
  end
  object CheckBoxStateTemporary: TCheckBox
    Left = 84
    Top = 285
    Width = 97
    Height = 17
    Caption = 'Temporary'
    TabOrder = 17
  end
  object SelectObjectsOfPlayer: TButton
    Left = 476
    Top = 152
    Width = 57
    Height = 17
    Caption = 'Select'
    TabOrder = 18
    OnClick = SelectObjectsOfPlayerClick
  end
  object ButtonShowObjectsOfPlayer: TButton
    Left = 540
    Top = 152
    Width = 57
    Height = 17
    Caption = 'Show'
    TabOrder = 19
    OnClick = ButtonShowObjectsOfPlayerClick
  end
  object ComboBoxCurrentState: TComboBox
    Left = 4
    Top = 248
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 20
    OnChange = ComboBoxCurrentStateChange
  end
  object EditInterval: TEdit
    Left = 196
    Top = 200
    Width = 57
    Height = 21
    TabOrder = 21
    OnChange = EditIntervalChange
  end
  object EditOffsetX: TEdit
    Left = 125
    Top = 343
    Width = 73
    Height = 21
    TabOrder = 22
    OnChange = EditOffsetXChange
  end
  object EditOffsetY: TEdit
    Left = 125
    Top = 387
    Width = 73
    Height = 21
    TabOrder = 23
    OnChange = EditOffsetYChange
  end
  object EditAngle: TEdit
    Left = 285
    Top = 385
    Width = 73
    Height = 21
    TabOrder = 24
    OnChange = EditAngleChange
  end
  object EditMinX: TEdit
    Left = 205
    Top = 343
    Width = 73
    Height = 21
    TabOrder = 25
    OnChange = EditMinXChange
  end
  object EditMinY: TEdit
    Left = 205
    Top = 387
    Width = 73
    Height = 21
    TabOrder = 26
    OnChange = EditMinYChange
  end
  object ButtonApply: TButton
    Left = 497
    Top = 430
    Width = 97
    Height = 25
    Caption = 'Apply'
    TabOrder = 27
    OnClick = ButtonApplyClick
  end
  object CheckBoxDesignTime: TCheckBox
    Left = 4
    Top = 305
    Width = 97
    Height = 17
    Caption = 'DesignTime'
    TabOrder = 28
    OnClick = CheckBoxDesignTimeClick
  end
  object EditObjectsDirection: TEdit
    Left = 5
    Top = 433
    Width = 89
    Height = 21
    TabOrder = 29
  end
  object ButtonObjectsDirection: TButton
    Left = 96
    Top = 434
    Width = 16
    Height = 22
    Caption = '...'
    TabOrder = 30
    OnClick = ButtonObjectsDirectionClick
  end
  object EditPosition: TEdit
    Left = 5
    Top = 343
    Width = 89
    Height = 21
    TabOrder = 31
  end
  object ButtonPosition: TButton
    Left = 96
    Top = 343
    Width = 16
    Height = 22
    Caption = '...'
    TabOrder = 32
    OnClick = ButtonPositionClick
  end
  object EditDirection: TEdit
    Left = 5
    Top = 387
    Width = 89
    Height = 21
    TabOrder = 33
  end
  object ButtonDirection: TButton
    Left = 96
    Top = 388
    Width = 16
    Height = 22
    Caption = '...'
    TabOrder = 34
    OnClick = ButtonDirectionClick
  end
  object CheckBoxRandomOffset: TCheckBox
    Left = 84
    Top = 305
    Width = 97
    Height = 17
    Caption = 'RandomOffset'
    TabOrder = 35
    OnClick = CheckBoxRandomOffsetClick
  end
  object ComboBoxMovementMode: TComboBox
    Left = 285
    Top = 343
    Width = 73
    Height = 21
    ItemHeight = 13
    ItemIndex = 0
    TabOrder = 36
    Text = 'mmNone'
    OnChange = ComboBoxMovementModeChange
    Items.Strings = (
      'mmNone'
      'mmDoTrackOnce'
      'mmDoTrackListLoop'
      'mmDoTrackListBounceForward'
      'mmDoTrackListBounceBackward')
  end
  object GameObjectsGrid: TButton
    Left = 393
    Top = 430
    Width = 97
    Height = 25
    Caption = 'GameObjectsGrid'
    TabOrder = 37
    OnClick = GameObjectsGridClick
  end
  object CheckBoxNearestPoint: TCheckBox
    Left = 318
    Top = 305
    Width = 97
    Height = 17
    Caption = 'NearestPoint'
    TabOrder = 38
    OnClick = CheckBoxNearestPointClick
  end
  object CheckBoxPermitWidthReflection: TCheckBox
    Left = 182
    Top = 285
    Width = 129
    Height = 17
    Caption = 'PermitWidthReflection'
    TabOrder = 39
    OnClick = CheckBoxPermitWidthReflectionClick
  end
  object CheckBoxPermitHeightReflection: TCheckBox
    Left = 182
    Top = 305
    Width = 129
    Height = 17
    Caption = 'PermitHeightReflection'
    TabOrder = 40
    OnClick = CheckBoxPermitHeightReflectionClick
  end
  object CheckBoxNeedDefragmentation: TCheckBox
    Left = 318
    Top = 285
    Width = 129
    Height = 17
    Caption = 'NeedDefragmentation'
    TabOrder = 41
    OnClick = CheckBoxNeedDefragmentationClick
  end
  object EditCollisionPriority: TEdit
    Left = 513
    Top = 343
    Width = 65
    Height = 21
    TabOrder = 42
    Text = '0'
    OnChange = EditCollisionPriorityChange
  end
  object UpDownCollisionPriority: TUpDown
    Left = 578
    Top = 343
    Width = 15
    Height = 21
    Associate = EditCollisionPriority
    Max = 255
    TabOrder = 43
  end
  object CheckBoxUseArrowAngle: TCheckBox
    Left = 373
    Top = 391
    Width = 97
    Height = 17
    Caption = 'UseArrowAngle'
    TabOrder = 44
    OnClick = CheckBoxUseArrowAngleClick
  end
  object CheckBoxMakeCollectingPoints: TCheckBox
    Left = 373
    Top = 342
    Width = 121
    Height = 17
    Caption = 'MakeCollectingPoints'
    TabOrder = 45
    OnClick = CheckBoxMakeCollectingPointsClick
  end
  object CheckBoxSmoothPointsStart: TCheckBox
    Left = 373
    Top = 359
    Width = 113
    Height = 17
    Caption = 'SmoothPointsStart'
    TabOrder = 46
    OnClick = CheckBoxSmoothPointsStartClick
  end
  object CheckBoxSmoothPointsEnd: TCheckBox
    Left = 373
    Top = 375
    Width = 113
    Height = 17
    Caption = 'SmoothPointsEnd'
    TabOrder = 47
    OnClick = CheckBoxSmoothPointsEndClick
  end
  object EditStretchFactor: TEdit
    Left = 513
    Top = 395
    Width = 65
    Height = 21
    TabOrder = 48
    Text = '0,8'
    OnChange = EditStretchFactorChange
  end
  object EditGroupTag: TEdit
    Left = 388
    Top = 200
    Width = 106
    Height = 21
    TabOrder = 50
    OnChange = EditGroupTagChange
  end
  object CheckBoxCircular: TCheckBox
    Left = 373
    Top = 407
    Width = 81
    Height = 17
    Caption = 'Circular'
    TabOrder = 49
    OnClick = CheckBoxCircularClick
  end
  object EditGroupStringTag: TEdit
    Left = 388
    Top = 248
    Width = 106
    Height = 21
    TabOrder = 51
    OnChange = EditGroupStringTagChange
  end
  object ButtonStateRun: TButton
    Left = 97
    Top = 230
    Width = 26
    Height = 17
    Hint = 'Execute state'
    Caption = '>'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 52
    OnClick = ButtonStateRunClick
  end
  object CheckBoxGroupShowTrackPoint: TCheckBox
    Left = 454
    Top = 285
    Width = 129
    Height = 17
    Caption = 'Show TrackPoints'
    TabOrder = 53
    OnClick = CheckBoxGroupShowTrackPointClick
  end
  object EditTagControl: TEdit
    Left = 125
    Top = 435
    Width = 73
    Height = 21
    TabOrder = 54
    OnChange = EditTagControlChange
  end
  object ButtonCollisionMask: TButton
    Left = 265
    Top = 430
    Width = 97
    Height = 25
    Caption = 'CollisionMask'
    TabOrder = 55
    OnClick = ButtonCollisionMaskClick
  end
end
