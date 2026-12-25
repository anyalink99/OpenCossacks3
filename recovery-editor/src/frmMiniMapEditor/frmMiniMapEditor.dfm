object MiniMapEditor: TMiniMapEditor
  Left = 554
  Top = 251
  BorderStyle = bsToolWindow
  Caption = 'MiniMapEditor'
  ClientHeight = 340
  ClientWidth = 284
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelImageWidth: TLabel
    Left = 8
    Top = 8
    Width = 57
    Height = 13
    Caption = 'ImageWidth'
  end
  object LabelImageHeight: TLabel
    Left = 8
    Top = 48
    Width = 60
    Height = 13
    Caption = 'ImageHeight'
  end
  object LabelWidth: TLabel
    Left = 8
    Top = 104
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelHeight: TLabel
    Left = 8
    Top = 144
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelVAlign: TLabel
    Left = 8
    Top = 184
    Width = 30
    Height = 13
    Caption = 'VAlign'
  end
  object LabelHAlign: TLabel
    Left = 8
    Top = 224
    Width = 31
    Height = 13
    Caption = 'HAlign'
  end
  object LabelPosition: TLabel
    Left = 8
    Top = 264
    Width = 37
    Height = 13
    Caption = 'Position'
  end
  object LabelFrustumLineColor: TLabel
    Left = 152
    Top = 48
    Width = 44
    Height = 13
    Caption = 'LineColor'
  end
  object LabelLinePattern: TLabel
    Left = 152
    Top = 104
    Width = 54
    Height = 13
    Caption = 'LinePattern'
  end
  object LabelFrustumLineWidth: TLabel
    Left = 152
    Top = 144
    Width = 48
    Height = 13
    Caption = 'LineWidth'
  end
  object EditImageWidth: TEdit
    Left = 8
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditImageWidthChange
  end
  object EditImageHeight: TEdit
    Left = 8
    Top = 64
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditImageHeightChange
  end
  object CheckBoxFrustumVisible: TCheckBox
    Left = 8
    Top = 88
    Width = 97
    Height = 17
    Caption = 'FrustumVisible'
    TabOrder = 2
    OnClick = CheckBoxFrustumVisibleClick
  end
  object EditWidth: TEdit
    Left = 8
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditWidthChange
  end
  object EditHeight: TEdit
    Left = 8
    Top = 160
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditHeightChange
  end
  object ComboBoxVAlign: TComboBox
    Left = 8
    Top = 200
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
    OnChange = ComboBoxVAlignChange
    Items.Strings = (
      'valTop'
      'valBottom'
      'valMiddle'
      'valBottomHeight')
  end
  object ComboBoxHAlign: TComboBox
    Left = 8
    Top = 240
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 6
    OnChange = ComboBoxHAlignChange
    Items.Strings = (
      'halLeft'
      'halRight'
      'halMiddle'
      'halRightWidth')
  end
  object EditPosition: TEdit
    Left = 8
    Top = 280
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 7
  end
  object ButtonPosition: TButton
    Left = 104
    Top = 280
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 8
    OnClick = ButtonPositionClick
  end
  object CheckBoxVisible: TCheckBox
    Left = 8
    Top = 312
    Width = 97
    Height = 17
    Caption = 'Visible'
    TabOrder = 9
    OnClick = CheckBoxVisibleClick
  end
  object CheckBoxFrustumAntiAliased: TCheckBox
    Left = 152
    Top = 24
    Width = 121
    Height = 17
    Caption = 'AntiAliased'
    TabOrder = 10
    OnClick = CheckBoxFrustumAntiAliasedClick
  end
  object EditFrustumLineColor: TEdit
    Left = 152
    Top = 64
    Width = 97
    Height = 21
    ReadOnly = True
    TabOrder = 11
  end
  object ButtonFrustumLineColor: TButton
    Left = 248
    Top = 64
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 12
    OnClick = ButtonFrustumLineColorClick
  end
  object EditFrustumLinePattern: TEdit
    Left = 152
    Top = 120
    Width = 121
    Height = 21
    TabOrder = 13
    OnChange = EditFrustumLinePatternChange
  end
  object EditFrustumLineWidth: TEdit
    Left = 152
    Top = 160
    Width = 121
    Height = 21
    TabOrder = 14
    OnChange = EditFrustumLineWidthChange
  end
  object CheckBoxLineVisible: TCheckBox
    Left = 152
    Top = 200
    Width = 97
    Height = 17
    Caption = 'Line Visible'
    TabOrder = 15
    OnClick = CheckBoxLineVisibleClick
  end
  object ButtonSave: TButton
    Left = 216
    Top = 304
    Width = 57
    Height = 25
    Caption = 'Save ...'
    TabOrder = 16
    OnClick = ButtonSaveClick
  end
  object ButtonOpen: TButton
    Left = 152
    Top = 304
    Width = 57
    Height = 25
    Caption = 'Open ...'
    TabOrder = 17
    OnClick = ButtonOpenClick
  end
  object ButtonEditPrimitives: TButton
    Left = 152
    Top = 248
    Width = 121
    Height = 25
    Caption = 'Primitives Collection'
    TabOrder = 18
    OnClick = ButtonEditPrimitivesClick
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 144
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 176
  end
end
