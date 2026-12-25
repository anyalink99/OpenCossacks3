object HeightTileZoneForm: THeightTileZoneForm
  Left = 1008
  Top = 194
  BorderStyle = bsToolWindow
  Caption = 'Height Tile Zone'
  ClientHeight = 119
  ClientWidth = 151
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnDeactivate = FormDeactivate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelMinHeight: TLabel
    Left = 8
    Top = 43
    Width = 51
    Height = 13
    Caption = 'Min Height'
  end
  object LabelMaxHeight: TLabel
    Left = 5
    Top = 67
    Width = 54
    Height = 13
    Caption = 'Max Height'
  end
  object LabelName: TLabel
    Left = 31
    Top = 19
    Width = 28
    Height = 13
    Caption = 'Name'
  end
  object EditMinHeight: TEdit
    Left = 72
    Top = 40
    Width = 73
    Height = 21
    TabOrder = 0
    OnChange = EditChange
  end
  object EditMaxHeight: TEdit
    Left = 72
    Top = 64
    Width = 73
    Height = 21
    TabOrder = 1
    OnChange = EditChange
  end
  object ButtonApply: TButton
    Left = 48
    Top = 96
    Width = 57
    Height = 17
    Caption = 'Apply'
    TabOrder = 2
    OnClick = ButtonApplyClick
  end
  object EditName: TEdit
    Left = 72
    Top = 16
    Width = 73
    Height = 21
    TabOrder = 3
    OnChange = EditChange
  end
end
