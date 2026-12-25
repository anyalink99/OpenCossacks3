object frmGameObjectEditor: TfrmGameObjectEditor
  Left = 796
  Top = 453
  BorderStyle = bsToolWindow
  Caption = 'GameObject Editor'
  ClientHeight = 144
  ClientWidth = 168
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
  object LabelCurrentState: TLabel
    Left = 0
    Top = 0
    Width = 62
    Height = 13
    Caption = 'Current State'
  end
  object LabelStateTargetPosition: TLabel
    Left = 0
    Top = 72
    Width = 71
    Height = 13
    Caption = 'Target Position'
  end
  object SpeedButtonTargetPosition: TSpeedButton
    Left = 139
    Top = 88
    Width = 20
    Height = 21
    Caption = '...'
    OnClick = SpeedButtonTargetPositionClick
  end
  object ButtonStateMachineEdit: TButton
    Left = 0
    Top = 118
    Width = 166
    Height = 25
    Caption = 'State Machine Edit...'
    TabOrder = 0
    OnClick = ButtonStateMachineEditClick
  end
  object ComboBoxCurrentState: TComboBox
    Left = 0
    Top = 16
    Width = 137
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = ComboBoxCurrentStateChange
  end
  object CheckBoxStateMachineActive: TCheckBox
    Left = 0
    Top = 48
    Width = 129
    Height = 17
    Caption = 'StateMachine Active'
    TabOrder = 2
    OnClick = CheckBoxStateMachineActiveClick
  end
  object EditTargetPosition: TEdit
    Left = 0
    Top = 88
    Width = 137
    Height = 21
    ReadOnly = True
    TabOrder = 3
  end
  object ButtonRunState: TButton
    Left = 139
    Top = 16
    Width = 20
    Height = 21
    Caption = '>'
    TabOrder = 4
    OnClick = ButtonRunStateClick
  end
end
