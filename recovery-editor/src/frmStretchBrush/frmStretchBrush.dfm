object FormStretchBrush: TFormStretchBrush
  Left = 656
  Top = 181
  BorderStyle = bsToolWindow
  Caption = 'FormStretchBrush'
  ClientHeight = 487
  ClientWidth = 254
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 347
    Width = 254
    Height = 116
    Shape = bsFrame
  end
  object BevelArrow: TBevel
    Left = 0
    Top = 127
    Width = 254
    Height = 215
    Shape = bsFrame
  end
  object BevelBrush: TBevel
    Left = 0
    Top = 20
    Width = 254
    Height = 102
    Shape = bsFrame
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 235
    Top = 0
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  object LabelArrowOffset: TLabel
    Left = 7
    Top = 158
    Width = 56
    Height = 13
    Caption = 'Arrow offset'
  end
  object LabelArrowLength: TLabel
    Left = 7
    Top = 182
    Width = 59
    Height = 13
    Caption = 'Arrow length'
  end
  object SpeedButtonLoadFromFile: TSpeedButton
    Left = 5
    Top = 468
    Width = 52
    Height = 17
    Caption = 'Load'
    OnClick = SpeedButtonLoadFromFileClick
  end
  object SpeedButtonSaveToFile: TSpeedButton
    Left = 200
    Top = 468
    Width = 52
    Height = 17
    Caption = 'Save'
    OnClick = SpeedButtonSaveToFileClick
  end
  object LabelMatUnitPosName: TLabel
    Left = 7
    Top = 98
    Width = 111
    Height = 13
    Caption = 'Unit Pos Material Name'
  end
  object LabelDefMaterialName: TLabel
    Left = 7
    Top = 74
    Width = 88
    Height = 13
    Caption = 'Def Material Name'
  end
  object LabelArrowMoveMatName: TLabel
    Left = 7
    Top = 214
    Width = 105
    Height = 13
    Caption = 'Arrow move MatName'
  end
  object LabelArrowAttackMatName: TLabel
    Left = 7
    Top = 236
    Width = 109
    Height = 13
    Caption = 'Arrow attack MatName'
  end
  object LabelArrowTestWidth: TLabel
    Left = 7
    Top = 268
    Width = 75
    Height = 13
    Caption = 'Arrow test width'
  end
  object LabelArrowTestHeight: TLabel
    Left = 7
    Top = 290
    Width = 79
    Height = 13
    Caption = 'Arrow test height'
  end
  object LabelFadeTime: TLabel
    Left = 7
    Top = 50
    Width = 50
    Height = 13
    Caption = 'Fade Time'
  end
  object LabelTargetArrowMinAngle: TLabel
    Left = 7
    Top = 361
    Width = 109
    Height = 13
    Caption = 'Target Arrow min angle'
  end
  object LabelTargetArrowOffset: TLabel
    Left = 7
    Top = 385
    Width = 90
    Height = 13
    Caption = 'Target Arrow offset'
  end
  object LabelTargetArrowLength: TLabel
    Left = 7
    Top = 409
    Width = 93
    Height = 13
    Caption = 'Target Arrow length'
  end
  object ButtonBrushArrowSetup: TButton
    Left = 126
    Top = 314
    Width = 121
    Height = 20
    Caption = 'Brush Arrow Setup'
    TabOrder = 0
    OnClick = ButtonBrushArrowSetupClick
  end
  object EditArrowOffset: TEdit
    Left = 125
    Top = 154
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'EditArrowOffset'
    OnChange = EditArrowOffsetChange
  end
  object CheckBoxBrushBorder: TCheckBox
    Left = 8
    Top = 24
    Width = 112
    Height = 17
    Caption = 'Draw brush border'
    TabOrder = 2
    OnClick = CheckBoxBrushBorderClick
  end
  object ButtonLineOption: TButton
    Left = 125
    Top = 24
    Width = 123
    Height = 20
    Caption = 'Line Option'
    TabOrder = 3
    OnClick = ButtonLineOptionClick
  end
  object CheckBoxArrowDraw: TCheckBox
    Left = 8
    Top = 131
    Width = 145
    Height = 17
    Caption = 'Draw arrow'
    TabOrder = 4
    OnClick = CheckBoxArrowDrawClick
  end
  object EditArrowLength: TEdit
    Left = 125
    Top = 178
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'EditArrowLength'
    OnChange = EditArrowLengthChange
  end
  object EditMatUnitPosName: TEdit
    Left = 125
    Top = 94
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'EditMatUnitPosName'
    OnChange = EditMatUnitPosNameChange
  end
  object EditDefMatName: TEdit
    Left = 125
    Top = 70
    Width = 121
    Height = 21
    TabOrder = 7
    Text = 'EditDefMatName'
    OnChange = EditDefMatNameChange
  end
  object EditArrowMoveMatName: TEdit
    Left = 125
    Top = 210
    Width = 121
    Height = 21
    TabOrder = 8
    Text = 'EditArrowMoveMatName'
    OnChange = EditArrowMoveMatNameChange
  end
  object EditArrowAttackMatName: TEdit
    Left = 125
    Top = 232
    Width = 121
    Height = 21
    TabOrder = 9
    Text = 'EditArrowAttackMatName'
    OnChange = EditArrowAttackMatNameChange
  end
  object EditArrowTestWidth: TEdit
    Left = 125
    Top = 264
    Width = 121
    Height = 21
    TabOrder = 10
    Text = 'EditArrowTestWidth'
    OnChange = EditArrowTestWidthChange
  end
  object EditArrowTestHeight: TEdit
    Left = 125
    Top = 286
    Width = 121
    Height = 21
    TabOrder = 11
    Text = 'EditArrowTestHeight'
    OnChange = EditArrowTestHeightChange
  end
  object ButtonTargetArrowSetup: TButton
    Left = 125
    Top = 433
    Width = 121
    Height = 20
    Caption = 'Target Arrow Setup'
    TabOrder = 12
    OnClick = ButtonTargetArrowSetupClick
  end
  object EditFadeTime: TEdit
    Left = 125
    Top = 46
    Width = 121
    Height = 21
    TabOrder = 13
    Text = 'EditFadeTime'
    OnChange = EditFadeTimeChange
  end
  object EditTargetArrowMinAngle: TEdit
    Left = 125
    Top = 357
    Width = 121
    Height = 21
    TabOrder = 14
    Text = 'EditTargetArrowMinAngle'
    OnChange = EditTargetArrowMinAngleChange
  end
  object EditTargetArrowLength: TEdit
    Left = 125
    Top = 405
    Width = 121
    Height = 21
    TabOrder = 15
    Text = 'EditTargetArrowLength'
    OnChange = EditTargetArrowLengthChange
  end
  object EditTargetArrowOffset: TEdit
    Left = 125
    Top = 381
    Width = 121
    Height = 21
    TabOrder = 16
    Text = 'EditTargetArrowOffset'
    OnChange = EditTargetArrowOffsetChange
  end
  object OpenPictureDialog: TOpenPictureDialog
    Left = 192
    Top = 128
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 129
    Top = 128
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 161
    Top = 128
  end
end
