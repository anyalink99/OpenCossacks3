object CameraTrackPointEdit: TCameraTrackPointEdit
  Left = 658
  Top = 290
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CameraTrackPointEdit'
  ClientHeight = 259
  ClientWidth = 394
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
  object LabelRotationMode: TLabel
    Left = 176
    Top = 0
    Width = 67
    Height = 13
    Caption = 'RotationMode'
  end
  object ComboBoxRotationMode: TComboBox
    Left = 248
    Top = 0
    Width = 145
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    ItemIndex = 0
    TabOrder = 0
    Text = 'rmNone'
    OnChange = ComboBoxRotationModeChange
    Items.Strings = (
      'rmNone'
      'rmBeforeMove'
      'rmAfterMove'
      'rmSameTimeMove')
  end
  object GroupBoxMove: TGroupBox
    Left = 0
    Top = 24
    Width = 193
    Height = 233
    Caption = 'TargetMove'
    TabOrder = 1
    object LabelAccelerationModeMove: TLabel
      Left = 48
      Top = 16
      Width = 113
      Height = 13
      Caption = 'AccelerationModeMove'
    end
    object LabelTargetCoord: TLabel
      Left = 24
      Top = 96
      Width = 59
      Height = 13
      Caption = 'TargetCoord'
    end
    object SpeedButtonTargetCoord: TSpeedButton
      Left = 104
      Top = 112
      Width = 23
      Height = 22
      Caption = '...'
      OnClick = SpeedButtonTargetCoordClick
    end
    object LabelMoveStepInterval: TLabel
      Left = 48
      Top = 144
      Width = 115
      Height = 13
      Caption = 'TargetMoveStepInterval'
    end
    object LabelMoveStep: TLabel
      Left = 64
      Top = 184
      Width = 80
      Height = 13
      Caption = 'TargetMoveStep'
    end
    object LabelLerpModeMove: TLabel
      Left = 64
      Top = 56
      Width = 75
      Height = 13
      Caption = 'LerpModeMove'
    end
    object ComboBoxAccelerationModeMove: TComboBox
      Left = 62
      Top = 32
      Width = 89
      Height = 22
      Style = csOwnerDrawFixed
      ItemHeight = 16
      ItemIndex = 0
      TabOrder = 0
      Text = 'amLinear'
      OnChange = ComboBoxAccelerationModeMoveChange
      Items.Strings = (
        'amLinear'
        'amSin'
        'amSqr'
        'amSqrt')
    end
    object EditTargetCoord: TEdit
      Left = 8
      Top = 112
      Width = 97
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object ButtonGetCurrentTargetCoord: TButton
      Left = 128
      Top = 112
      Width = 57
      Height = 25
      Caption = 'GetCurrent'
      TabOrder = 2
      OnClick = ButtonGetCurrentTargetCoordClick
    end
    object EditMoveStepInterval: TEdit
      Left = 40
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 3
      OnChange = EditMoveStepIntervalChange
    end
    object EditMoveStep: TEdit
      Left = 40
      Top = 200
      Width = 121
      Height = 21
      TabOrder = 4
      OnChange = EditMoveStepChange
    end
    object ComboBoxLerpModeMove: TComboBox
      Left = 56
      Top = 72
      Width = 89
      Height = 22
      Style = csOwnerDrawFixed
      ItemHeight = 16
      ItemIndex = 0
      TabOrder = 5
      Text = 'lmLerp'
      OnChange = ComboBoxLerpModeMoveChange
      Items.Strings = (
        'lmLerp'
        'lmSpline')
    end
  end
  object GroupBoxLocalMove: TGroupBox
    Left = 200
    Top = 24
    Width = 193
    Height = 233
    Caption = 'CameraMove'
    TabOrder = 2
    object LabelAccelerationModeLocalMove: TLabel
      Left = 24
      Top = 16
      Width = 149
      Height = 13
      Caption = 'AccelerationModeCameraMove'
    end
    object LabelLocalEyeCoord: TLabel
      Left = 24
      Top = 96
      Width = 64
      Height = 13
      Caption = 'CameraCoord'
    end
    object SpeedButtonLocalEyeCoord: TSpeedButton
      Left = 104
      Top = 112
      Width = 23
      Height = 22
      Caption = '...'
      OnClick = SpeedButtonLocalEyeCoordClick
    end
    object LabelLocalMoveStepInterval: TLabel
      Left = 37
      Top = 144
      Width = 120
      Height = 13
      Caption = 'CameraMoveStepInterval'
    end
    object LabelLocalMoveStep: TLabel
      Left = 64
      Top = 184
      Width = 85
      Height = 13
      Caption = 'CameraMoveStep'
    end
    object LabelLerpModeLocalMove: TLabel
      Left = 48
      Top = 56
      Width = 111
      Height = 13
      Caption = 'LerpModeCameraMove'
    end
    object ComboBoxAccelerationModeLocalMove: TComboBox
      Left = 54
      Top = 32
      Width = 89
      Height = 22
      Style = csOwnerDrawFixed
      ItemHeight = 16
      ItemIndex = 0
      TabOrder = 0
      Text = 'amLinear'
      OnChange = ComboBoxAccelerationModeLocalMoveChange
      Items.Strings = (
        'amLinear'
        'amSin'
        'amSqr'
        'amSqrt')
    end
    object EditLocalEyeCoord: TEdit
      Left = 8
      Top = 112
      Width = 97
      Height = 21
      ReadOnly = True
      TabOrder = 1
    end
    object ButtonGetCurrentLocalEyeCoord: TButton
      Left = 128
      Top = 112
      Width = 57
      Height = 25
      Caption = 'GetCurrent'
      TabOrder = 2
      OnClick = ButtonGetCurrentLocalEyeCoordClick
    end
    object EditLocalMoveStepInterval: TEdit
      Left = 40
      Top = 160
      Width = 121
      Height = 21
      TabOrder = 3
      OnChange = EditLocalMoveStepIntervalChange
    end
    object EditLocalMoveStep: TEdit
      Left = 40
      Top = 200
      Width = 121
      Height = 21
      TabOrder = 4
      OnChange = EditLocalMoveStepChange
    end
    object ComboBoxLerpModeLocalMove: TComboBox
      Left = 56
      Top = 72
      Width = 89
      Height = 22
      Style = csOwnerDrawFixed
      ItemHeight = 16
      ItemIndex = 0
      TabOrder = 5
      Text = 'lmLerp'
      OnChange = ComboBoxLerpModeLocalMoveChange
      Items.Strings = (
        'lmLerp'
        'lmSpline')
    end
  end
end
