object FormArrowBrush: TFormArrowBrush
  Left = 496
  Top = 166
  BorderStyle = bsToolWindow
  Caption = 'FormArrowBrush'
  ClientHeight = 375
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
  object BevelSetup: TBevel
    Left = 0
    Top = 0
    Width = 254
    Height = 321
    Align = alTop
    Shape = bsBottomLine
  end
  object LabelArrowWidth: TLabel
    Left = 8
    Top = 56
    Width = 58
    Height = 13
    Caption = 'Arrow Width'
  end
  object LabelArrowHeight: TLabel
    Left = 8
    Top = 81
    Width = 61
    Height = 13
    Caption = 'Arrow Height'
  end
  object LabelArrowThickBase: TLabel
    Left = 8
    Top = 174
    Width = 84
    Height = 13
    Caption = 'Arrow Thick Base'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 236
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
  object LabelArrowThickTop: TLabel
    Left = 8
    Top = 222
    Width = 79
    Height = 13
    Caption = 'Arrow Thick Top'
  end
  object LabelArrowThickMiddle: TLabel
    Left = 8
    Top = 198
    Width = 91
    Height = 13
    Caption = 'Arrow Thick Middle'
  end
  object LabelArrowOffsetBase: TLabel
    Left = 8
    Top = 120
    Width = 85
    Height = 13
    Caption = 'Arrow Offset Base'
  end
  object LabelArrowOffsetTop: TLabel
    Left = 8
    Top = 144
    Width = 80
    Height = 13
    Caption = 'Arrow Offset Top'
  end
  object LabelArrowMaterialWidth: TLabel
    Left = 8
    Top = 262
    Width = 98
    Height = 13
    Caption = 'Arrow Material Width'
  end
  object SpeedButtonLoadFromFile: TSpeedButton
    Left = 7
    Top = 325
    Width = 90
    Height = 20
    Caption = 'Load'
    OnClick = SpeedButtonLoadFromFileClick
  end
  object SpeedButtonSaveToFile: TSpeedButton
    Left = 7
    Top = 349
    Width = 90
    Height = 20
    Caption = 'Save'
    OnClick = SpeedButtonSaveToFileClick
  end
  object LabelArrowMaterialName: TLabel
    Left = 8
    Top = 294
    Width = 98
    Height = 13
    Caption = 'Arrow Material Name'
  end
  object EditArrowWidth: TEdit
    Left = 128
    Top = 52
    Width = 121
    Height = 21
    TabOrder = 0
    Text = 'EditArrowWidth'
    OnChange = EditArrowWidthChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowHeight: TEdit
    Left = 128
    Top = 77
    Width = 121
    Height = 21
    TabOrder = 1
    Text = 'EditArrowHeight'
    OnChange = EditArrowHeightChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowThickBase: TEdit
    Left = 128
    Top = 170
    Width = 121
    Height = 21
    TabOrder = 4
    Text = 'EditArrowThickBase'
    OnChange = EditArrowThickBaseChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object ButtonLineOption: TButton
    Left = 160
    Top = 325
    Width = 90
    Height = 20
    Caption = 'Line Option'
    TabOrder = 7
    OnClick = ButtonLineOptionClick
  end
  object EditArrowThickTop: TEdit
    Left = 128
    Top = 218
    Width = 121
    Height = 21
    TabOrder = 6
    Text = 'EditArrowThickTop'
    OnChange = EditArrowThickTopChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowThickMiddle: TEdit
    Left = 128
    Top = 194
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'EditArrowThickMiddle'
    OnChange = EditArrowThickMiddleChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowOffsetBase: TEdit
    Left = 128
    Top = 112
    Width = 121
    Height = 21
    TabOrder = 2
    Text = 'EditArrowOffsetBase'
    OnChange = EditArrowOffsetBaseChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowOffsetTop: TEdit
    Left = 128
    Top = 136
    Width = 121
    Height = 21
    TabOrder = 3
    Text = 'EditArrowOffsetTop'
    OnChange = EditArrowOffsetTopChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object CheckBoxArrowProcedural: TCheckBox
    Left = 8
    Top = 24
    Width = 145
    Height = 17
    Caption = 'Use Procedural arrow'
    TabOrder = 8
    OnClick = CheckBoxArrowProceduralClick
  end
  object EditArrowMaterialWidth: TEdit
    Left = 128
    Top = 258
    Width = 121
    Height = 21
    TabOrder = 9
    Text = 'EditArrowMaterialWidth'
    OnChange = EditArrowMaterialWidthChange
    OnKeyPress = EditArrowWidthKeyPress
  end
  object EditArrowMaterialName: TEdit
    Left = 128
    Top = 290
    Width = 121
    Height = 21
    TabOrder = 10
    Text = 'EditArrowMaterialName'
    OnChange = EditArrowMaterialNameChange
  end
  object OpenPictureDialog: TOpenPictureDialog
    Left = 216
    Top = 8
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 96
    Top = 325
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 128
    Top = 325
  end
end
