inherited SelectionBrushForm: TSelectionBrushForm
  Left = 538
  Top = 281
  Caption = 'SelectionBrushForm'
  ClientHeight = 213
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel [0]
    Left = 0
    Top = 154
    Width = 300
    Height = 33
    Align = alTop
    Shape = bsBottomLine
  end
  object BevelLineSetup: TBevel [4]
    Left = 0
    Top = 0
    Width = 300
    Height = 154
    Align = alTop
    Shape = bsBottomLine
  end
  object LabelLineStep: TLabel [5]
    Left = 8
    Top = 163
    Width = 45
    Height = 13
    Caption = 'Line Step'
  end
  object SpeedButtonSaveToFile: TSpeedButton [6]
    Left = 247
    Top = 193
    Width = 52
    Height = 17
    Caption = 'Save'
    OnClick = SpeedButtonSaveToFileClick
  end
  object SpeedButtonLoadFromFile: TSpeedButton [7]
    Left = 7
    Top = 193
    Width = 52
    Height = 17
    Caption = 'Load'
    OnClick = SpeedButtonLoadFromFileClick
  end
  object EditLineStep: TEdit
    Left = 61
    Top = 159
    Width = 121
    Height = 21
    TabOrder = 5
    Text = 'EditLineStep'
    OnChange = EditLineStepChange
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 208
    Top = 152
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 240
    Top = 152
  end
end
