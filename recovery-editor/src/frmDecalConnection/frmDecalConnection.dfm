object DecalConnectionForm: TDecalConnectionForm
  Left = 361
  Top = 203
  Width = 301
  Height = 288
  BorderStyle = bsSizeToolWin
  Caption = 'Decal Connection'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBoxPositions: TGroupBox
    Left = 8
    Top = 8
    Width = 137
    Height = 241
    Caption = 'Positions'
    TabOrder = 0
    object LabelX: TLabel
      Left = 8
      Top = 171
      Width = 7
      Height = 13
      Caption = 'X'
    end
    object LabelZ: TLabel
      Left = 8
      Top = 195
      Width = 7
      Height = 13
      Caption = 'Z'
    end
    object ListBoxPositions: TListBox
      Left = 8
      Top = 16
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxPositionsClick
    end
    object ButtonLoadPositions: TButton
      Left = 16
      Top = 120
      Width = 49
      Height = 17
      Caption = 'Load'
      TabOrder = 1
      OnClick = ButtonLoadPositionsClick
    end
    object EditX: TEdit
      Left = 24
      Top = 168
      Width = 57
      Height = 21
      TabOrder = 2
    end
    object EditZ: TEdit
      Left = 24
      Top = 192
      Width = 57
      Height = 21
      TabOrder = 3
    end
    object ButtonSavePositions: TButton
      Left = 72
      Top = 120
      Width = 49
      Height = 17
      Caption = 'Save'
      TabOrder = 4
      OnClick = ButtonSavePositionsClick
    end
    object ButtonEdit: TButton
      Left = 16
      Top = 216
      Width = 49
      Height = 17
      Caption = 'Edit'
      TabOrder = 5
      OnClick = ButtonEditClick
    end
    object ButtonAdd: TButton
      Left = 72
      Top = 216
      Width = 49
      Height = 17
      Caption = 'Add'
      TabOrder = 6
      OnClick = ButtonAddClick
    end
  end
  object GroupBoxDecals: TGroupBox
    Left = 152
    Top = 8
    Width = 137
    Height = 145
    Caption = 'Decals'
    TabOrder = 1
    object ListBoxDecals: TListBox
      Left = 8
      Top = 16
      Width = 121
      Height = 97
      ItemHeight = 13
      TabOrder = 0
      OnClick = ListBoxDecalsClick
    end
    object ButtonLoadDecals: TButton
      Left = 40
      Top = 120
      Width = 49
      Height = 17
      Caption = 'Load'
      TabOrder = 1
      OnClick = ButtonLoadDecalsClick
    end
  end
  object ButtonPutDecals: TButton
    Left = 184
    Top = 184
    Width = 81
    Height = 33
    Caption = 'Put Decals'
    TabOrder = 2
    OnClick = ButtonPutDecalsClick
  end
  object ButtonClearDecals: TButton
    Left = 184
    Top = 224
    Width = 81
    Height = 25
    Caption = 'Clear decals'
    TabOrder = 3
    OnClick = ButtonClearDecalsClick
  end
  object ButtonDeletePosition: TButton
    Left = 24
    Top = 152
    Width = 49
    Height = 17
    Caption = 'Delete'
    TabOrder = 4
    OnClick = ButtonDeletePositionClick
  end
  object CheckBoxSameRoad: TCheckBox
    Left = 152
    Top = 160
    Width = 81
    Height = 17
    Caption = 'Same Road'
    TabOrder = 5
    OnClick = CheckBoxSameRoadClick
  end
end
