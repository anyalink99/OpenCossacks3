object AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm
  Left = 497
  Top = 366
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'AngleCollisionTagCollection'
  ClientHeight = 258
  ClientWidth = 234
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelTag: TLabel
    Left = 128
    Top = 8
    Width = 19
    Height = 13
    Caption = 'Tag'
  end
  object Label1: TLabel
    Left = 128
    Top = 40
    Width = 49
    Height = 13
    Caption = 'StartAngle'
  end
  object Label2: TLabel
    Left = 128
    Top = 64
    Width = 46
    Height = 13
    Caption = 'EndAngle'
  end
  object ListBoxAngleCollisionTagCollection: TListBox
    Left = 0
    Top = 0
    Width = 121
    Height = 233
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListBoxAngleCollisionTagCollectionClick
  end
  object EditTag: TEdit
    Left = 184
    Top = 8
    Width = 33
    Height = 21
    TabOrder = 1
    Text = '0'
    OnChange = EditTagChange
  end
  object UpDownTag: TUpDown
    Left = 217
    Top = 8
    Width = 15
    Height = 21
    Associate = EditTag
    Max = 255
    TabOrder = 2
  end
  object ButtonAdd: TButton
    Left = 144
    Top = 96
    Width = 75
    Height = 25
    Caption = 'Add'
    TabOrder = 3
    OnClick = ButtonAddClick
  end
  object ButtonRemove: TButton
    Left = 144
    Top = 120
    Width = 75
    Height = 25
    Caption = 'Remove'
    TabOrder = 4
    OnClick = ButtonRemoveClick
  end
  object ButtonSave: TButton
    Left = 144
    Top = 160
    Width = 75
    Height = 25
    Caption = 'Save'
    TabOrder = 5
    OnClick = ButtonSaveClick
  end
  object EditStartAngle: TEdit
    Left = 184
    Top = 40
    Width = 33
    Height = 21
    TabOrder = 6
    Text = '0'
    OnChange = EditStartAngleChange
  end
  object UpDownStartAngle: TUpDown
    Left = 217
    Top = 40
    Width = 15
    Height = 21
    Associate = EditStartAngle
    Max = 255
    TabOrder = 7
  end
  object EditEndAngle: TEdit
    Left = 184
    Top = 64
    Width = 33
    Height = 21
    TabOrder = 8
    Text = '0'
    OnChange = EditEndAngleChange
  end
  object UpDownEndAngle: TUpDown
    Left = 217
    Top = 64
    Width = 15
    Height = 21
    Associate = EditEndAngle
    Max = 255
    TabOrder = 9
  end
  object ButtonLoad: TButton
    Left = 144
    Top = 209
    Width = 75
    Height = 25
    Caption = 'Load'
    TabOrder = 10
    OnClick = ButtonLoadClick
  end
  object ButtonSaveAs: TButton
    Left = 144
    Top = 184
    Width = 75
    Height = 25
    Caption = 'SaveAs'
    TabOrder = 11
    OnClick = ButtonSaveAsClick
  end
  object OpenDialog1: TOpenDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 200
    Top = 216
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Parser file (*.cfg)|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 200
    Top = 184
  end
end
