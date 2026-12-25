object CameraInfoEditForm: TCameraInfoEditForm
  Left = 607
  Top = 201
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'CameraInfo Edit'
  ClientHeight = 487
  ClientWidth = 246
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnMouseWheel = FormMouseWheel
  PixelsPerInch = 96
  TextHeight = 13
  object BevelButtonsPanel: TBevel
    Left = 0
    Top = 429
    Width = 246
    Height = 58
    Align = alBottom
  end
  object BevelCameraInfo: TBevel
    Left = 0
    Top = 0
    Width = 246
    Height = 429
    Align = alClient
  end
  object LabelCameraName: TLabel
    Left = 7
    Top = 12
    Width = 64
    Height = 13
    Caption = 'CameraName'
  end
  object LabelFocalLength: TLabel
    Left = 7
    Top = 100
    Width = 59
    Height = 13
    Caption = 'FocalLength'
  end
  object LabelDepthOfView: TLabel
    Left = 7
    Top = 124
    Width = 63
    Height = 13
    Caption = 'DepthOfView'
  end
  object LabelMarkObject: TLabel
    Left = 7
    Top = 180
    Width = 55
    Height = 13
    Caption = 'MarkObject'
  end
  object LabelPlayer: TLabel
    Left = 7
    Top = 156
    Width = 29
    Height = 13
    Caption = 'Player'
  end
  object LabelRelativeMarkQuarter: TLabel
    Left = 7
    Top = 404
    Width = 98
    Height = 13
    Caption = 'RelativeMarkQuarter'
  end
  object LabelMoveSpeedToMark: TLabel
    Left = 7
    Top = 212
    Width = 95
    Height = 13
    Caption = 'MoveSpeedToMark'
  end
  object LabelTurnSpeedToMark: TLabel
    Left = 7
    Top = 236
    Width = 90
    Height = 13
    Caption = 'TurnSpeedToMark'
  end
  object LabelRadPerSec: TLabel
    Left = 178
    Top = 235
    Width = 44
    Height = 13
    Caption = 'Rad/Sec'
  end
  object LabelMetersPerSec: TLabel
    Left = 178
    Top = 211
    Width = 56
    Height = 13
    Caption = 'Meters/Sec'
  end
  object Label1: TLabel
    Left = 7
    Top = 347
    Width = 84
    Height = 13
    Caption = 'TrackingDistance'
  end
  object SpeedButtonTargetPosition: TSpeedButton
    Left = 220
    Top = 39
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonTargetPositionClick
  end
  object LabelTargetPosition: TLabel
    Left = 7
    Top = 44
    Width = 68
    Height = 13
    Caption = 'TargetPosition'
  end
  object SpeedButtonPosition: TSpeedButton
    Left = 220
    Top = 63
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonPositionClick
  end
  object Position: TLabel
    Left = 7
    Top = 68
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object SpeedButtonTrackingOffset: TSpeedButton
    Left = 220
    Top = 367
    Width = 15
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonTrackingOffsetClick
  end
  object LabelTrackingOffset: TLabel
    Left = 7
    Top = 371
    Width = 70
    Height = 13
    Caption = 'TrackingOffset'
  end
  object EditCameraName: TEdit
    Left = 113
    Top = 8
    Width = 122
    Height = 21
    TabOrder = 0
  end
  object EditFocalLength: TEdit
    Left = 113
    Top = 96
    Width = 105
    Height = 21
    TabOrder = 1
    Text = '0'
  end
  object EditDepthOfView: TEdit
    Left = 113
    Top = 120
    Width = 105
    Height = 21
    TabOrder = 2
    Text = '0'
  end
  object UpDownFocalLength: TUpDown
    Left = 218
    Top = 96
    Width = 15
    Height = 21
    Associate = EditFocalLength
    Max = 4096
    TabOrder = 3
  end
  object UpDownDepthOfView: TUpDown
    Left = 218
    Top = 120
    Width = 15
    Height = 21
    Associate = EditDepthOfView
    Max = 4096
    TabOrder = 4
  end
  object ButtonOK: TButton
    Left = 164
    Top = 436
    Width = 75
    Height = 21
    Caption = 'OK'
    TabOrder = 5
    OnClick = ButtonOKClick
  end
  object ButtonCancel: TButton
    Left = 164
    Top = 460
    Width = 75
    Height = 21
    Caption = 'Cancel'
    TabOrder = 6
    OnClick = ButtonCancelClick
  end
  object ButtonSet: TButton
    Left = 11
    Top = 436
    Width = 75
    Height = 21
    Caption = 'Set'
    TabOrder = 7
    OnClick = ButtonSetClick
  end
  object ButtonGet: TButton
    Left = 11
    Top = 460
    Width = 75
    Height = 21
    Caption = 'Get'
    TabOrder = 8
    OnClick = ButtonGetClick
  end
  object ComboBoxMarkObject: TComboBox
    Left = 113
    Top = 176
    Width = 122
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 9
  end
  object ComboBoxPlayer: TComboBox
    Left = 113
    Top = 152
    Width = 122
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 10
    OnChange = ComboBoxPlayerChange
  end
  object CheckBoxMoveToMarkObject: TCheckBox
    Left = 7
    Top = 264
    Width = 119
    Height = 17
    Alignment = taLeftJustify
    Caption = 'MoveToMarkObject'
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 11
  end
  object CheckBoxTurnToMarkObject: TCheckBox
    Left = 7
    Top = 280
    Width = 119
    Height = 17
    Alignment = taLeftJustify
    Caption = 'TurnToMarkObject'
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 12
  end
  object ComboBoxRelativeMarkQuarter: TComboBox
    Left = 113
    Top = 399
    Width = 122
    Height = 22
    Style = csOwnerDrawFixed
    ItemHeight = 16
    TabOrder = 13
    Items.Strings = (
      'rqBack'
      'rqLeft'
      'rqFront'
      'rqRight')
  end
  object CheckBoxAutoRayCast: TCheckBox
    Left = 7
    Top = 296
    Width = 119
    Height = 17
    Alignment = taLeftJustify
    Caption = 'AutoRayCast'
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 14
  end
  object EditMoveSpeedToMark: TEdit
    Left = 113
    Top = 208
    Width = 60
    Height = 21
    TabOrder = 15
  end
  object EditTurnSpeedToMark: TEdit
    Left = 113
    Top = 232
    Width = 60
    Height = 21
    TabOrder = 16
  end
  object CheckBoxTracking: TCheckBox
    Left = 7
    Top = 312
    Width = 119
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Tracking'
    TabOrder = 17
  end
  object EditTrackingDistance: TEdit
    Tag = 100
    Left = 113
    Top = 343
    Width = 122
    Height = 21
    TabOrder = 18
  end
  object EditTargetPosition: TEdit
    Left = 113
    Top = 40
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 19
  end
  object EditPosition: TEdit
    Left = 113
    Top = 64
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 20
  end
  object EditTrackingOffset: TEdit
    Left = 113
    Top = 367
    Width = 105
    Height = 21
    ReadOnly = True
    TabOrder = 21
  end
end
