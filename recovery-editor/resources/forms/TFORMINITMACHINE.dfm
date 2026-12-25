object FormInitMachine: TFormInitMachine
  Left = 395
  Top = 279
  BorderStyle = bsSingle
  Caption = 'Init Machine'
  ClientHeight = 272
  ClientWidth = 220
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelInitState: TLabel
    Left = 8
    Top = 8
    Width = 39
    Height = 13
    Caption = 'InitState'
  end
  object LabelSaveState: TLabel
    Left = 8
    Top = 48
    Width = 50
    Height = 13
    Caption = 'SaveState'
  end
  object LabelLoadState: TLabel
    Left = 8
    Top = 88
    Width = 49
    Height = 13
    Caption = 'LoadState'
  end
  object LabelLoadFullState: TLabel
    Left = 8
    Top = 128
    Width = 65
    Height = 13
    Caption = 'LoadFullState'
  end
  object LabelStateMachineFileName: TLabel
    Left = 8
    Top = 256
    Width = 3
    Height = 13
  end
  object ButtonAIXEditor: TButton
    Left = 136
    Top = 24
    Width = 75
    Height = 25
    Caption = 'AIX Editor ...'
    TabOrder = 0
    OnClick = ButtonAIXEditorClick
  end
  object EditInitState: TEdit
    Left = 8
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditInitStateChange
  end
  object EditSaveState: TEdit
    Left = 8
    Top = 64
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditSaveStateChange
  end
  object EditLoadState: TEdit
    Left = 8
    Top = 104
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditLoadStateChange
  end
  object CheckBoxStateMachineStore: TCheckBox
    Left = 8
    Top = 168
    Width = 121
    Height = 17
    Caption = 'StateMachineStore'
    TabOrder = 4
    OnClick = CheckBoxStateMachineStoreClick
  end
  object CheckBoxStackStore: TCheckBox
    Left = 8
    Top = 184
    Width = 121
    Height = 17
    Caption = 'StackStore'
    TabOrder = 5
    OnClick = CheckBoxStackStoreClick
  end
  object CheckBoxStateMachineReset: TCheckBox
    Left = 8
    Top = 200
    Width = 121
    Height = 17
    Caption = 'StateMachineReset'
    TabOrder = 6
    OnClick = CheckBoxStateMachineResetClick
  end
  object CheckBoxInfoStructStore: TCheckBox
    Left = 8
    Top = 216
    Width = 121
    Height = 17
    Caption = 'InfoStructStore'
    TabOrder = 7
    OnClick = CheckBoxInfoStructStoreClick
  end
  object CheckBoxInfoStructReset: TCheckBox
    Left = 8
    Top = 232
    Width = 121
    Height = 17
    Caption = 'InfoStructReset'
    TabOrder = 8
    OnClick = CheckBoxInfoStructResetClick
  end
  object ButtonInfoStruct: TButton
    Left = 136
    Top = 64
    Width = 75
    Height = 25
    Caption = 'InfoStruct ...'
    TabOrder = 9
    OnClick = ButtonInfoStructClick
  end
  object ButtonRecordStruct: TButton
    Left = 136
    Top = 104
    Width = 75
    Height = 25
    Caption = 'RecStruct ...'
    TabOrder = 10
    OnClick = ButtonRecordStructClick
  end
  object ButtonGlobalStruct: TButton
    Left = 136
    Top = 144
    Width = 75
    Height = 25
    Caption = 'GlobStruct ...'
    TabOrder = 11
    OnClick = ButtonGlobalStructClick
  end
  object EditLoadFullState: TEdit
    Left = 8
    Top = 144
    Width = 121
    Height = 21
    TabOrder = 12
    OnChange = EditLoadFullStateChange
  end
end
