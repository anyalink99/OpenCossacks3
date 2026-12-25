object CameraTrackEditForm: TCameraTrackEditForm
  Left = 831
  Top = 276
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CameraTrackEdit'
  ClientHeight = 510
  ClientWidth = 213
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnHide = FormHide
  PixelsPerInch = 96
  TextHeight = 13
  object LabelMovementMode: TLabel
    Left = 8
    Top = 8
    Width = 77
    Height = 13
    Caption = 'MovementMode'
  end
  object LabelName: TLabel
    Left = 56
    Top = 32
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object LabelAccelerationFactor: TLabel
    Left = 56
    Top = 264
    Width = 89
    Height = 13
    Caption = 'AccelerationFactor'
  end
  object LabelSmoothMoveStepInterval: TLabel
    Left = 0
    Top = 360
    Width = 151
    Height = 13
    Caption = 'SmoothTargetMoveStepInterval'
  end
  object LabelSmoothMoveStep: TLabel
    Left = 32
    Top = 384
    Width = 116
    Height = 13
    Caption = 'SmoothTargetMoveStep'
  end
  object LabelSmoothLocalMoveStepInterval: TLabel
    Left = 0
    Top = 440
    Width = 156
    Height = 13
    Caption = 'SmoothCameraMoveStepInterval'
  end
  object LabelSmoothLocalMoveStep: TLabel
    Left = 32
    Top = 464
    Width = 121
    Height = 13
    Caption = 'SmoothCameraMoveStep'
  end
  object LabelSmoothEndPoint: TLabel
    Left = 72
    Top = 323
    Width = 79
    Height = 13
    Caption = 'SmoothEndPoint'
  end
  object LabelSmoothStartPoint: TLabel
    Left = 72
    Top = 299
    Width = 82
    Height = 13
    Caption = 'SmoothStartPoint'
  end
  object LabelSmoothMoveTime: TLabel
    Left = 72
    Top = 408
    Width = 86
    Height = 13
    Caption = 'SmoothMoveTime'
  end
  object Label1: TLabel
    Left = 40
    Top = 488
    Width = 122
    Height = 13
    Caption = 'SmoothCameraMoveTime'
  end
  object ListBoxCameraTrackPoints: TListBox
    Left = 2
    Top = 56
    Width = 126
    Height = 169
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxCameraTrackPointsClick
    OnDblClick = ListBoxCameraTrackPointsDblClick
  end
  object ButtonAdd: TButton
    Left = 136
    Top = 56
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonAddClick
  end
  object ButtonDelete: TButton
    Left = 136
    Top = 80
    Width = 75
    Height = 25
    Caption = 'Delete'
    TabOrder = 2
    OnClick = ButtonDeleteClick
  end
  object ButtonIncert: TButton
    Left = 136
    Top = 104
    Width = 75
    Height = 25
    Caption = 'Insert'
    TabOrder = 3
    OnClick = ButtonIncertClick
  end
  object ButtonClear: TButton
    Left = 136
    Top = 136
    Width = 75
    Height = 25
    Caption = 'Clear'
    TabOrder = 4
    OnClick = ButtonClearClick
  end
  object ComboBoxMovementMode: TComboBox
    Left = 88
    Top = 8
    Width = 121
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    ItemIndex = 0
    TabOrder = 5
    Text = 'mmNone'
    OnChange = ComboBoxMovementModeChange
    Items.Strings = (
      'mmNone'
      'mmDoTrackOnce'
      'mmDoTrackListLoop'
      'mmDoTrackListBounceForward'
      'mmDoTrackListBounceBackward')
  end
  object ButtonEdit: TButton
    Left = 136
    Top = 168
    Width = 75
    Height = 25
    Caption = 'Edit'
    TabOrder = 6
    OnClick = ButtonEditClick
  end
  object ButtonView: TButton
    Left = 136
    Top = 200
    Width = 75
    Height = 25
    Caption = 'View'
    TabOrder = 7
    OnClick = ButtonViewClick
  end
  object EditName: TEdit
    Left = 88
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 8
    OnChange = EditNameChange
  end
  object EditAccelerationFactor: TEdit
    Left = 160
    Top = 264
    Width = 49
    Height = 21
    TabOrder = 9
    OnChange = EditAccelerationFactorChange
  end
  object EditSmoothMoveStepInterval: TEdit
    Left = 160
    Top = 360
    Width = 49
    Height = 21
    TabOrder = 10
    OnChange = EditSmoothMoveStepIntervalChange
  end
  object EditSmoothMoveStep: TEdit
    Left = 160
    Top = 384
    Width = 49
    Height = 21
    TabOrder = 11
    OnChange = EditSmoothMoveStepChange
  end
  object EditSmoothLocalMoveStepInterval: TEdit
    Left = 160
    Top = 440
    Width = 49
    Height = 21
    TabOrder = 12
    OnChange = EditSmoothLocalMoveStepIntervalChange
  end
  object EditSmoothLocalMoveStep: TEdit
    Left = 160
    Top = 464
    Width = 49
    Height = 21
    TabOrder = 13
    OnChange = EditSmoothLocalMoveStepChange
  end
  object CheckBoxSmooth: TCheckBox
    Left = 152
    Top = 240
    Width = 57
    Height = 17
    Caption = 'Smooth'
    TabOrder = 14
    OnClick = CheckBoxSmoothClick
  end
  object EditSmoothStartPoint: TEdit
    Left = 160
    Top = 299
    Width = 33
    Height = 21
    TabOrder = 15
    Text = '0'
    OnChange = EditSmoothStartPointChange
  end
  object EditSmoothEndPoint: TEdit
    Left = 160
    Top = 323
    Width = 33
    Height = 21
    TabOrder = 16
    Text = '0'
    OnChange = EditSmoothEndPointChange
  end
  object UpDownSmoothStartPoint: TUpDown
    Left = 193
    Top = 299
    Width = 15
    Height = 21
    Associate = EditSmoothStartPoint
    TabOrder = 17
  end
  object UpDownSmoothEndPoint: TUpDown
    Left = 193
    Top = 323
    Width = 15
    Height = 21
    Associate = EditSmoothEndPoint
    TabOrder = 18
  end
  object EditSmoothMoveTime: TEdit
    Left = 160
    Top = 408
    Width = 49
    Height = 21
    TabOrder = 19
    OnChange = EditSmoothMoveTimeChange
  end
  object EditSmoothLocalMoveTime: TEdit
    Left = 160
    Top = 488
    Width = 49
    Height = 21
    TabOrder = 20
    OnChange = EditSmoothLocalMoveTimeChange
  end
end
