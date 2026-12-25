object LineParametersForm: TLineParametersForm
  Left = 651
  Top = 473
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'LineParameters'
  ClientHeight = 154
  ClientWidth = 300
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelLinePattern: TLabel
    Left = 0
    Top = 4
    Width = 57
    Height = 13
    Caption = 'Line Pattern'
  end
  object LabelLineWidth: TLabel
    Left = 0
    Top = 28
    Width = 51
    Height = 13
    Caption = 'Line Width'
  end
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 281
    Top = 2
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
  object CheckBoxAntiAliased: TCheckBox
    Left = 184
    Top = 2
    Width = 73
    Height = 17
    Caption = 'AntiAliased'
    TabOrder = 0
    OnClick = CheckBoxAntiAliasedClick
  end
  object EditLinePattern: TEdit
    Left = 61
    Top = 0
    Width = 110
    Height = 21
    TabOrder = 1
    Text = 'EditLinePattern'
    OnChange = EditLinePatternChange
  end
  object EditLineWidth: TEdit
    Left = 61
    Top = 24
    Width = 110
    Height = 21
    TabOrder = 2
    Text = 'EditLineWidth'
    OnChange = EditLineWidthChange
  end
  object CheckBoxVisible: TCheckBox
    Left = 184
    Top = 26
    Width = 57
    Height = 17
    Caption = 'Visible'
    TabOrder = 3
    OnClick = CheckBoxVisibleClick
  end
  inline RColorEditorLineColor: TRColorEditor
    Left = 6
    Top = 53
    Width = 289
    Height = 95
    AutoSize = True
    TabOrder = 4
  end
end
