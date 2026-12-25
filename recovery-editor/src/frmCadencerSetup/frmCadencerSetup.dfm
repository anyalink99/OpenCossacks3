object FormCandencerSetup: TFormCandencerSetup
  Left = 585
  Top = 453
  BorderStyle = bsToolWindow
  Caption = 'FormCandencerSetup'
  ClientHeight = 201
  ClientWidth = 297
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
  object SpeedButtonTimeSlot4: TSpeedButton
    Tag = 1000
    Left = 48
    Top = 176
    Width = 113
    Height = 22
    Caption = 'Time : 2.000'
    OnClick = SpeedButtonTimeSlotClick
    OnMouseUp = SpeedButtonTimeSlotMouseUp
  end
  object LabelCadencerTime: TLabel
    Left = 176
    Top = 13
    Width = 95
    Height = 13
    Caption = 'LabelCadencerTime'
  end
  object LabelSlot1: TLabel
    Left = 8
    Top = 109
    Width = 30
    Height = 13
    Caption = 'Slot1 :'
  end
  object SpeedButtonTimeSlot1: TSpeedButton
    Left = 48
    Top = 104
    Width = 113
    Height = 22
    Caption = 'Time : 0.000'
    OnClick = SpeedButtonTimeSlotClick
    OnMouseUp = SpeedButtonTimeSlotMouseUp
  end
  object LabelSlot2: TLabel
    Left = 8
    Top = 133
    Width = 30
    Height = 13
    Caption = 'Slot2 :'
  end
  object SpeedButtonTimeSlot2: TSpeedButton
    Tag = 250
    Left = 48
    Top = 128
    Width = 113
    Height = 22
    Caption = 'Time : 0.500'
    OnClick = SpeedButtonTimeSlotClick
    OnMouseUp = SpeedButtonTimeSlotMouseUp
  end
  object LabelSlot3: TLabel
    Left = 8
    Top = 157
    Width = 30
    Height = 13
    Caption = 'Slot3 :'
  end
  object SpeedButtonTimeSlot3: TSpeedButton
    Tag = 500
    Left = 48
    Top = 152
    Width = 113
    Height = 22
    Caption = 'Time : 1.000'
    OnClick = SpeedButtonTimeSlotClick
    OnMouseUp = SpeedButtonTimeSlotMouseUp
  end
  object LabelSlot4: TLabel
    Left = 8
    Top = 181
    Width = 30
    Height = 13
    Caption = 'Slot4 :'
  end
  object LabelTimeSlotHint: TLabel
    Left = 8
    Top = 86
    Width = 219
    Height = 13
    Caption = 'To get time press right MB, to set press left MB'
  end
  object LabelSleepLength: TLabel
    Left = 176
    Top = 104
    Width = 60
    Height = 13
    Caption = 'SleepLength'
  end
  object TrackBarCadencerTime: TTrackBar
    Left = 5
    Top = 13
    Width = 160
    Height = 13
    Max = 1000
    Position = 500
    TabOrder = 0
    TabStop = False
    ThumbLength = 10
    OnChange = TrackBarCadencerTimeChange
  end
  object CheckBoxEnabledCadencer: TCheckBox
    Left = 8
    Top = 40
    Width = 153
    Height = 17
    Caption = 'Enabled Cadencer'
    TabOrder = 1
    OnClick = CheckBoxEnabledCadencerClick
  end
  object CheckBoxPauseCadencer: TCheckBox
    Left = 8
    Top = 56
    Width = 153
    Height = 17
    Caption = 'Pause Cadencer'
    TabOrder = 2
    OnClick = CheckBoxPauseCadencerClick
  end
  object ButtonUnlockScene: TButton
    Left = 174
    Top = 40
    Width = 107
    Height = 21
    Caption = 'Unlock Scene'
    TabOrder = 3
    OnClick = ButtonUnlockSceneClick
  end
  object EditSleepLength: TEdit
    Left = 240
    Top = 104
    Width = 41
    Height = 21
    TabOrder = 4
    OnChange = EditSleepLengthChange
  end
end
