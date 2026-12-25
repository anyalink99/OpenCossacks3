object FormTriggerEditor: TFormTriggerEditor
  Left = 554
  Top = 243
  BorderStyle = bsSingle
  Caption = 'Trigger Editor'
  ClientHeight = 314
  ClientWidth = 515
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTrigger: TLabel
    Left = 0
    Top = 0
    Width = 33
    Height = 13
    Caption = 'Trigger'
  end
  object LabelTriggerEvents: TLabel
    Left = 0
    Top = 144
    Width = 68
    Height = 13
    Caption = 'Trigger events'
  end
  object LabelTriggerName: TLabel
    Left = 272
    Top = 96
    Width = 62
    Height = 13
    Caption = 'Trigger name'
  end
  object LabelTriggerDescription: TLabel
    Left = 392
    Top = 8
    Width = 87
    Height = 13
    Caption = 'Trigger description'
  end
  object LabelEventStartTime: TLabel
    Left = 272
    Top = 184
    Width = 73
    Height = 13
    Caption = 'Event start time'
  end
  object LabelEventEndTime: TLabel
    Left = 272
    Top = 224
    Width = 71
    Height = 13
    Caption = 'Event end time'
  end
  object LabelEventName: TLabel
    Left = 272
    Top = 144
    Width = 57
    Height = 13
    Caption = 'Event name'
  end
  object LabelEventPeriod: TLabel
    Left = 392
    Top = 144
    Width = 60
    Height = 13
    Caption = 'Event period'
  end
  object LabelEventType: TLabel
    Left = 392
    Top = 184
    Width = 51
    Height = 13
    Caption = 'Event type'
  end
  object LabelEventMode: TLabel
    Left = 392
    Top = 224
    Width = 57
    Height = 13
    Caption = 'Event mode'
  end
  object LabelOnEventState: TLabel
    Left = 392
    Top = 264
    Width = 70
    Height = 13
    Caption = 'On event state'
  end
  object ListBoxTrigger: TListBox
    Left = 0
    Top = 16
    Width = 265
    Height = 97
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxTriggerClick
  end
  object ButtonTriggerAdd: TButton
    Left = 144
    Top = 120
    Width = 57
    Height = 21
    Caption = 'Add'
    TabOrder = 1
    OnClick = ButtonTriggerAddClick
  end
  object ButtonTriggerRemove: TButton
    Left = 208
    Top = 120
    Width = 57
    Height = 21
    Caption = 'Remove'
    TabOrder = 2
    OnClick = ButtonTriggerRemoveClick
  end
  object ListBoxTriggerEvents: TListBox
    Left = 0
    Top = 160
    Width = 265
    Height = 113
    ItemHeight = 13
    TabOrder = 3
    OnClick = ListBoxTriggerEventsClick
  end
  object ButtonAddTriggerEvent: TButton
    Left = 144
    Top = 272
    Width = 57
    Height = 21
    Caption = 'Add'
    TabOrder = 4
    OnClick = ButtonAddTriggerEventClick
  end
  object ButtonRemoveTriggerEvent: TButton
    Left = 208
    Top = 272
    Width = 57
    Height = 21
    Caption = 'Remove'
    TabOrder = 5
    OnClick = ButtonRemoveTriggerEventClick
  end
  object CheckBoxEnabled: TCheckBox
    Left = 272
    Top = 16
    Width = 97
    Height = 17
    Caption = 'Enabled'
    TabOrder = 6
    OnClick = CheckBoxEnabledClick
  end
  object CheckBoxFreeEventOnEnd: TCheckBox
    Left = 272
    Top = 40
    Width = 113
    Height = 17
    Caption = 'Free event on end'
    TabOrder = 7
    OnClick = CheckBoxFreeEventOnEndClick
  end
  object ButtonStateMachine: TButton
    Left = 272
    Top = 64
    Width = 113
    Height = 25
    Caption = 'State machine ...'
    TabOrder = 8
    OnClick = ButtonStateMachineClick
  end
  object EditTriggerName: TEdit
    Left = 272
    Top = 112
    Width = 113
    Height = 21
    TabOrder = 9
    OnChange = EditTriggerNameChange
  end
  object MemoTriggerDescription: TMemo
    Left = 392
    Top = 24
    Width = 121
    Height = 109
    TabOrder = 10
    OnChange = MemoTriggerDescriptionChange
  end
  object EditEventStartTime: TEdit
    Left = 272
    Top = 200
    Width = 89
    Height = 21
    TabOrder = 11
    OnChange = EditEventStartTimeChange
  end
  object EditEventName: TEdit
    Left = 272
    Top = 160
    Width = 113
    Height = 21
    TabOrder = 12
    OnChange = EditEventNameChange
  end
  object EditEventEndTime: TEdit
    Left = 272
    Top = 240
    Width = 89
    Height = 21
    TabOrder = 13
    OnChange = EditEventEndTimeChange
  end
  object EditEventPeriod: TEdit
    Left = 392
    Top = 160
    Width = 97
    Height = 21
    TabOrder = 14
    OnChange = EditEventPeriodChange
  end
  object ComboBoxEventType: TComboBox
    Left = 392
    Top = 200
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 15
    OnChange = ComboBoxEventTypeChange
    Items.Strings = (
      'tetOneShot'
      'tetContinuous'
      'tetPeriodic')
  end
  object ComboBoxEventMode: TComboBox
    Left = 392
    Top = 240
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 16
    OnChange = ComboBoxEventModeChange
    Items.Strings = (
      'temCadencer')
  end
  object EditEventOnEventState: TEdit
    Left = 392
    Top = 280
    Width = 121
    Height = 21
    TabOrder = 17
    OnChange = EditEventOnEventStateChange
  end
  object CheckBoxEventEnabled: TCheckBox
    Left = 272
    Top = 280
    Width = 113
    Height = 17
    Caption = 'Event enabled'
    TabOrder = 18
    OnClick = CheckBoxEventEnabledClick
  end
  object ButtonExportBin: TButton
    Left = 0
    Top = 296
    Width = 65
    Height = 17
    Caption = 'Export bin ...'
    TabOrder = 19
    OnClick = ButtonExportBinClick
  end
  object ButtonImportBin: TButton
    Left = 64
    Top = 296
    Width = 65
    Height = 17
    Caption = 'Import bin ...'
    TabOrder = 20
    OnClick = ButtonImportBinClick
  end
  object ButtonExportText: TButton
    Left = 136
    Top = 296
    Width = 75
    Height = 17
    Caption = 'Export text ...'
    TabOrder = 21
    OnClick = ButtonExportTextClick
  end
  object ButtonImportText: TButton
    Left = 208
    Top = 296
    Width = 75
    Height = 17
    Caption = 'Import text ...'
    TabOrder = 22
    OnClick = ButtonImportTextClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Top = 120
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 32
    Top = 120
  end
end
