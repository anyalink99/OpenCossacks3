object DOFShaderForm: TDOFShaderForm
  Left = 416
  Top = 255
  BorderStyle = bsToolWindow
  Caption = 'DOFShader'
  ClientHeight = 362
  ClientWidth = 220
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
  object LabelFocalLength: TLabel
    Left = 8
    Top = 8
    Width = 59
    Height = 13
    Caption = 'FocalLength'
  end
  object LabelFocalDNear: TLabel
    Left = 8
    Top = 32
    Width = 57
    Height = 13
    Caption = 'FocalDNear'
  end
  object LabelFocalDFar: TLabel
    Left = 8
    Top = 56
    Width = 49
    Height = 13
    Caption = 'FocalDFar'
  end
  object LabelSSAOCap: TLabel
    Left = 8
    Top = 160
    Width = 48
    Height = 13
    Caption = 'SSAOCap'
  end
  object LabelSSAOMultiplier: TLabel
    Left = 8
    Top = 184
    Width = 70
    Height = 13
    Caption = 'SSAOMultiplier'
  end
  object LabelSSAORange: TLabel
    Left = 8
    Top = 208
    Width = 61
    Height = 13
    Caption = 'SSAORange'
  end
  object LabelSSAODepthTolerance: TLabel
    Left = 8
    Top = 136
    Width = 76
    Height = 13
    Caption = 'SSAODepthTol.'
  end
  object LabelSSAODepthMul: TLabel
    Left = 8
    Top = 112
    Width = 75
    Height = 13
    Caption = 'SSAODepthMul'
  end
  object LabelSSAOToneHDRIntMul: TLabel
    Left = 8
    Top = 232
    Width = 107
    Height = 13
    Caption = 'SSAOToneHDRIntMul'
  end
  object SpeedButtonSSAOColor: TSpeedButton
    Left = 184
    Top = 280
    Width = 23
    Height = 22
    Caption = '...'
    OnClick = SpeedButtonSSAOColorClick
  end
  object LabelSSAOColor: TLabel
    Left = 8
    Top = 280
    Width = 53
    Height = 13
    Caption = 'SSAOColor'
  end
  object CheckBoxDOFEnable: TCheckBox
    Left = 8
    Top = 80
    Width = 81
    Height = 17
    Caption = 'DOFEnable'
    TabOrder = 0
    OnClick = CheckBoxDOFEnableClick
  end
  object EditFocalLength: TEdit
    Left = 88
    Top = 8
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditFocalLengthChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditFocalDNear: TEdit
    Left = 88
    Top = 32
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditFocalDNearChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditFocalDFar: TEdit
    Left = 88
    Top = 56
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditFocalDFarChange
    OnKeyPress = EditFloatKeyPress
  end
  object CheckBoxSSAOEnable: TCheckBox
    Left = 8
    Top = 304
    Width = 81
    Height = 17
    Caption = 'SSAOEnable'
    TabOrder = 4
    OnClick = CheckBoxSSAOEnableClick
  end
  object EditSSAOCap: TEdit
    Left = 88
    Top = 152
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditSSAOCapChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAOMultiplier: TEdit
    Left = 88
    Top = 176
    Width = 121
    Height = 21
    TabOrder = 6
    OnChange = EditSSAOMultiplierChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAORange: TEdit
    Left = 88
    Top = 200
    Width = 121
    Height = 21
    TabOrder = 7
    OnChange = EditSSAORangeChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAODepthTolerance: TEdit
    Left = 88
    Top = 128
    Width = 121
    Height = 21
    TabOrder = 8
    OnChange = EditSSAODepthToleranceChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAODepthMul: TEdit
    Left = 88
    Top = 104
    Width = 121
    Height = 21
    TabOrder = 9
    OnChange = EditSSAODepthMulChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAOToneHDRIntMul: TEdit
    Left = 88
    Top = 248
    Width = 121
    Height = 21
    TabOrder = 10
    OnChange = EditSSAOToneHDRIntMulChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSSAOColor: TEdit
    Left = 88
    Top = 280
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 11
  end
  object CheckBoxFXAAEnable: TCheckBox
    Left = 8
    Top = 336
    Width = 81
    Height = 17
    Caption = 'FXAAEnable'
    TabOrder = 12
    OnClick = CheckBoxFXAAEnableClick
  end
end
