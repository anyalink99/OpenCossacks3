object FormSceneObjectInfo: TFormSceneObjectInfo
  Left = 286
  Top = 157
  BorderStyle = bsToolWindow
  Caption = 'FormSceneObjectInfo'
  ClientHeight = 425
  ClientWidth = 362
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPositionX: TLabel
    Left = 2
    Top = 12
    Width = 58
    Height = 13
    Caption = 'Position.X'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelPositionY: TLabel
    Left = 2
    Top = 36
    Width = 58
    Height = 13
    Caption = 'Position.Y'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelPositionZ: TLabel
    Left = 2
    Top = 60
    Width = 58
    Height = 13
    Caption = 'Position.Z'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelUpX: TLabel
    Left = 2
    Top = 92
    Width = 29
    Height = 13
    Caption = 'Up.X'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelUpY: TLabel
    Left = 2
    Top = 116
    Width = 29
    Height = 13
    Caption = 'Up.Y'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelUpZ: TLabel
    Left = 2
    Top = 140
    Width = 29
    Height = 13
    Caption = 'Up.Z'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelDirectionX: TLabel
    Left = 2
    Top = 172
    Width = 64
    Height = 13
    Caption = 'Direction.X'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelDirectionY: TLabel
    Left = 2
    Top = 196
    Width = 64
    Height = 13
    Caption = 'Direction.Y'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelDirectionZ: TLabel
    Left = 2
    Top = 220
    Width = 64
    Height = 13
    Caption = 'Direction.Z'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object SpeedButtonRefresh: TSpeedButton
    Left = 256
    Top = 393
    Width = 100
    Height = 22
    Caption = 'Refresh'
    OnClick = SpeedButtonRefreshClick
  end
  object SpeedButtonApply: TSpeedButton
    Left = 8
    Top = 393
    Width = 100
    Height = 22
    Caption = 'Apply'
    OnClick = SpeedButtonApplyClick
  end
  object SpeedButtonInteractive: TSpeedButton
    Left = 4
    Top = 358
    Width = 354
    Height = 22
    AllowAllUp = True
    GroupIndex = 1
    Caption = 'Interactive Manipulate'
    OnClick = SpeedButtonInteractiveClick
  end
  object LabelChangeSpeed: TLabel
    Left = 8
    Top = 339
    Width = 31
    Height = 13
    Caption = 'Speed'
  end
  object SpeedButtonPositionXY: TSpeedButton
    Left = 194
    Top = 44
    Width = 40
    Height = 22
    GroupIndex = 10
    Caption = 'XY'
  end
  object SpeedButtonPositionYZ: TSpeedButton
    Left = 233
    Top = 44
    Width = 40
    Height = 22
    GroupIndex = 10
    Caption = 'YZ'
  end
  object SpeedButtonPositionXZ: TSpeedButton
    Left = 272
    Top = 44
    Width = 40
    Height = 22
    GroupIndex = 10
    Down = True
    Caption = 'XZ'
  end
  object Label1: TLabel
    Left = 192
    Top = 20
    Width = 158
    Height = 13
    Caption = 'Use Ctrl + Left /Right /Up /Down'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object SpeedButtonUpXY: TSpeedButton
    Left = 194
    Top = 124
    Width = 40
    Height = 22
    GroupIndex = 20
    Caption = 'XY'
  end
  object SpeedButtonUpYZ: TSpeedButton
    Left = 233
    Top = 124
    Width = 40
    Height = 22
    GroupIndex = 20
    Caption = 'YZ'
  end
  object SpeedButtonUpXZ: TSpeedButton
    Left = 272
    Top = 124
    Width = 40
    Height = 22
    GroupIndex = 20
    Down = True
    Caption = 'XZ'
  end
  object Label2: TLabel
    Left = 192
    Top = 100
    Width = 164
    Height = 13
    Caption = 'Use Shift + Left /Right /Up /Down'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object SpeedButtonDirXY: TSpeedButton
    Left = 194
    Top = 201
    Width = 40
    Height = 22
    GroupIndex = 30
    Caption = 'XY'
  end
  object SpeedButtonDirYZ: TSpeedButton
    Left = 233
    Top = 201
    Width = 40
    Height = 22
    GroupIndex = 30
    Caption = 'YZ'
  end
  object SpeedButtonDirXZ: TSpeedButton
    Left = 272
    Top = 201
    Width = 40
    Height = 22
    GroupIndex = 30
    Down = True
    Caption = 'XZ'
  end
  object Label3: TLabel
    Left = 192
    Top = 177
    Width = 155
    Height = 13
    Caption = 'Use Alt + Left /Right /Up /Down'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
  end
  object LabelScaleX: TLabel
    Left = 2
    Top = 251
    Width = 45
    Height = 13
    Caption = 'Scale.X'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelScaleY: TLabel
    Left = 2
    Top = 275
    Width = 45
    Height = 13
    Caption = 'Scale.Y'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object LabelScaleZ: TLabel
    Left = 2
    Top = 299
    Width = 45
    Height = 13
    Caption = 'Scale.Z'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label4: TLabel
    Left = 192
    Top = 248
    Width = 117
    Height = 13
    Caption = 'Use Ctrl+Shift+Up/Down'
  end
  object EditPositionX: TEdit
    Left = 71
    Top = 8
    Width = 114
    Height = 21
    TabOrder = 0
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditPositionY: TEdit
    Left = 71
    Top = 32
    Width = 114
    Height = 21
    TabOrder = 1
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditPositionZ: TEdit
    Left = 71
    Top = 56
    Width = 114
    Height = 21
    TabOrder = 2
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditUpX: TEdit
    Left = 71
    Top = 88
    Width = 114
    Height = 21
    TabOrder = 3
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditUpY: TEdit
    Left = 71
    Top = 112
    Width = 114
    Height = 21
    TabOrder = 4
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditUpZ: TEdit
    Left = 71
    Top = 136
    Width = 114
    Height = 21
    TabOrder = 5
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditDirectionX: TEdit
    Left = 71
    Top = 168
    Width = 114
    Height = 21
    TabOrder = 6
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditDirectionY: TEdit
    Left = 71
    Top = 192
    Width = 114
    Height = 21
    TabOrder = 7
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditDirectionZ: TEdit
    Left = 71
    Top = 216
    Width = 114
    Height = 21
    TabOrder = 8
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object CheckBoxShowAxis: TCheckBox
    Left = 142
    Top = 395
    Width = 97
    Height = 17
    Caption = 'ShowAxis'
    TabOrder = 9
    OnClick = CheckBoxShowAxisClick
  end
  object TrackBarSpeed: TTrackBar
    Left = 40
    Top = 341
    Width = 321
    Height = 13
    Max = 1000
    Min = 1
    Position = 500
    TabOrder = 10
    TabStop = False
    ThumbLength = 10
  end
  object EditScaleX: TEdit
    Left = 72
    Top = 248
    Width = 113
    Height = 21
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    TabOrder = 11
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditScaleY: TEdit
    Left = 72
    Top = 272
    Width = 113
    Height = 21
    TabOrder = 12
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
  object EditScaleZ: TEdit
    Left = 72
    Top = 296
    Width = 113
    Height = 21
    TabOrder = 13
    OnChange = EditChange
    OnKeyPress = EditKeyPress
  end
end
