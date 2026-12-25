object CollisionForm: TCollisionForm
  Left = 718
  Top = 409
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Collision'
  ClientHeight = 163
  ClientWidth = 129
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelOffset: TLabel
    Left = 88
    Top = 82
    Width = 28
    Height = 13
    Caption = 'Offset'
  end
  object ButtonClearWorld: TButton
    Left = 16
    Top = 0
    Width = 97
    Height = 25
    Caption = 'ClearWorld'
    TabOrder = 0
    OnClick = ButtonClearWorldClick
  end
  object ButtonTileCollisionTag: TButton
    Left = 16
    Top = 112
    Width = 97
    Height = 25
    Caption = 'TileCollisionTag'
    TabOrder = 1
    OnClick = ButtonTileCollisionTagClick
  end
  object ButtonAngleCollisionTag: TButton
    Left = 16
    Top = 136
    Width = 97
    Height = 25
    Caption = 'AngleCollisionTag'
    TabOrder = 2
    OnClick = ButtonAngleCollisionTagClick
  end
  object Button1: TButton
    Left = 16
    Top = 24
    Width = 97
    Height = 25
    Caption = 'RefreshWorld'
    TabOrder = 3
    OnClick = Button1Click
  end
  object CheckBoxWorldView: TCheckBox
    Left = 24
    Top = 56
    Width = 81
    Height = 17
    Caption = 'World View'
    TabOrder = 4
    OnClick = CheckBoxWorldViewClick
  end
  object EditOffset: TEdit
    Left = 16
    Top = 80
    Width = 65
    Height = 21
    TabOrder = 5
    OnChange = EditOffsetChange
  end
end
