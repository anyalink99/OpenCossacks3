object FormStateMachines: TFormStateMachines
  Left = 210
  Top = 180
  Width = 300
  Height = 308
  BorderStyle = bsSizeToolWin
  Caption = 'StateMachines ...'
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
  object ListBoxStateMachines: TListBox
    Left = 0
    Top = 17
    Width = 292
    Height = 214
    Align = alClient
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = ListBoxStateMachinesDblClick
    OnKeyDown = ListBoxStateMachinesKeyDown
  end
  object StaticTextStateMachines: TStaticText
    Left = 0
    Top = 0
    Width = 292
    Height = 17
    Align = alTop
    BorderStyle = sbsSunken
    Caption = ' StateMachines ...'
    TabOrder = 1
  end
  object PanelEdit: TPanel
    Left = 0
    Top = 231
    Width = 292
    Height = 50
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 2
    DesignSize = (
      292
      50)
    object SpeedButtonStayOnTop: TSpeedButton
      Left = 1
      Top = 8
      Width = 15
      Height = 14
      Hint = 'Stay on top'
      AllowAllUp = True
      GroupIndex = 1
      Down = True
      Caption = '#'
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButtonStayOnTopClick
    end
    object ButtonEdit: TButton
      Left = 246
      Top = 6
      Width = 43
      Height = 19
      Anchors = [akTop, akRight]
      Caption = 'Edit...'
      TabOrder = 0
      OnClick = ButtonEditClick
    end
    object ButtonReloadGlobal: TButton
      Left = 16
      Top = 6
      Width = 40
      Height = 19
      Caption = 'reload'
      TabOrder = 1
      OnClick = ButtonReloadGlobalClick
    end
    object ButtonWatchVars: TButton
      Left = 60
      Top = 6
      Width = 40
      Height = 19
      Caption = 'vars...'
      TabOrder = 2
      OnClick = ButtonWatchVarsClick
    end
    object ButtonWatchConsts: TButton
      Left = 60
      Top = 30
      Width = 40
      Height = 19
      Caption = 'consts..'
      TabOrder = 3
      OnClick = ButtonWatchConstsClick
    end
    object CheckBoxArray: TCheckBox
      Left = 104
      Top = 8
      Width = 33
      Height = 17
      Caption = 'Arr.'
      TabOrder = 4
    end
    object CheckBoxExcludePrivate: TCheckBox
      Left = 104
      Top = 32
      Width = 49
      Height = 17
      Caption = 'Ex.Pr.'
      TabOrder = 5
    end
    object CheckBoxModal: TCheckBox
      Left = 160
      Top = 8
      Width = 65
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Mod.Win.'
      TabOrder = 6
    end
    object CheckBoxSeparateWindow: TCheckBox
      Left = 160
      Top = 32
      Width = 65
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Sep.Win.'
      Checked = True
      State = cbChecked
      TabOrder = 7
    end
    object ButtonLibsrc: TButton
      Left = 16
      Top = 30
      Width = 40
      Height = 19
      Caption = 'lib.src...'
      TabOrder = 8
      OnClick = ButtonLibsrcClick
    end
  end
end
