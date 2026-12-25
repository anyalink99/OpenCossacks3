object FormDecalEdit: TFormDecalEdit
  Left = 753
  Top = 312
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'Decal  Edit'
  ClientHeight = 523
  ClientWidth = 254
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object LabelDecalWidth: TLabel
    Left = 0
    Top = 8
    Width = 28
    Height = 13
    Caption = 'Width'
  end
  object LabelDecalHeight: TLabel
    Left = 0
    Top = 32
    Width = 31
    Height = 13
    Caption = 'Height'
  end
  object LabelDecalHFPositionX: TLabel
    Left = 0
    Top = 56
    Width = 47
    Height = 13
    Caption = 'Position.X'
  end
  object LabelDecalHFPositionY: TLabel
    Left = 0
    Top = 80
    Width = 47
    Height = 13
    Caption = 'Position.Y'
  end
  object LabelDecalTexOffsetX: TLabel
    Left = 0
    Top = 104
    Width = 59
    Height = 13
    Caption = 'Tex Offset.X'
  end
  object LabelDecalTexOffsetY: TLabel
    Left = 0
    Top = 128
    Width = 59
    Height = 13
    Caption = 'Tex Offset.Y'
  end
  object LabelDecalScaleFactorX: TLabel
    Left = 0
    Top = 152
    Width = 70
    Height = 13
    Caption = 'Scale Factor.X'
  end
  object LabelDecalScaleFactorY: TLabel
    Left = 0
    Top = 176
    Width = 70
    Height = 13
    Caption = 'Scale Factor.Y'
  end
  object LabelDecalTexScaleX: TLabel
    Left = 0
    Top = 200
    Width = 58
    Height = 13
    Caption = 'Tex Scale.X'
  end
  object LabelDecalTexScaleY: TLabel
    Left = 0
    Top = 224
    Width = 58
    Height = 13
    Caption = 'Tex Scale.Y'
  end
  object Label1DecalTexRollAngle: TLabel
    Left = 0
    Top = 248
    Width = 69
    Height = 13
    Caption = 'Tex Roll Angle'
  end
  object LabelDecalEpsilon: TLabel
    Left = 0
    Top = 272
    Width = 34
    Height = 13
    Caption = 'Epsilon'
  end
  object LabelDecalMaterialLibMaterialName: TLabel
    Left = 0
    Top = 294
    Width = 122
    Height = 13
    Caption = 'Material LibMaterial Name'
  end
  object LabelSelectionColorR: TLabel
    Left = 0
    Top = 320
    Width = 76
    Height = 13
    Caption = 'SelectionColorR'
  end
  object LabelSelectionColorG: TLabel
    Left = 0
    Top = 344
    Width = 76
    Height = 13
    Caption = 'SelectionColorG'
  end
  object LabelSelectionColorB: TLabel
    Left = 0
    Top = 368
    Width = 75
    Height = 13
    Caption = 'SelectionColorB'
  end
  object LabelSelectionColorA: TLabel
    Left = 1
    Top = 392
    Width = 75
    Height = 13
    Caption = 'SelectionColorA'
  end
  object EditDecalWidth: TEdit
    Left = 130
    Top = 7
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditDecalWidthChange
  end
  object EditDecalHeight: TEdit
    Left = 130
    Top = 31
    Width = 121
    Height = 21
    TabOrder = 1
    OnChange = EditDecalHeightChange
  end
  object EditDecalHFPositionX: TEdit
    Left = 130
    Top = 55
    Width = 121
    Height = 21
    TabOrder = 2
    OnChange = EditDecalHFPositionXChange
  end
  object EditDecalHFPositionY: TEdit
    Left = 130
    Top = 79
    Width = 121
    Height = 21
    TabOrder = 3
    OnChange = EditDecalHFPositionYChange
  end
  object EditDecalTexOffsetX: TEdit
    Left = 130
    Top = 103
    Width = 121
    Height = 21
    TabOrder = 4
    OnChange = EditDecalTexOffsetXChange
  end
  object EditDecalTexOffsetY: TEdit
    Left = 130
    Top = 127
    Width = 121
    Height = 21
    TabOrder = 5
    OnChange = EditDecalTexOffsetYChange
  end
  object EditDecalScaleFactorX: TEdit
    Left = 130
    Top = 151
    Width = 121
    Height = 21
    TabOrder = 6
    OnChange = EditDecalScaleFactorXChange
  end
  object EditDecalScaleFactorY: TEdit
    Left = 130
    Top = 175
    Width = 121
    Height = 21
    TabOrder = 7
    OnChange = EditDecalScaleFactorYChange
  end
  object EditTexScaleX: TEdit
    Left = 130
    Top = 199
    Width = 121
    Height = 21
    TabOrder = 8
    OnChange = EditTexScaleXChange
  end
  object EditTexScaleY: TEdit
    Left = 130
    Top = 223
    Width = 121
    Height = 21
    TabOrder = 9
    OnChange = EditTexScaleYChange
  end
  object EditDecalTexRollAngle: TEdit
    Left = 130
    Top = 247
    Width = 121
    Height = 21
    TabOrder = 10
    OnChange = EditDecalTexRollAngleChange
  end
  object EditDecalEpsilon: TEdit
    Left = 130
    Top = 271
    Width = 121
    Height = 21
    TabOrder = 11
    OnChange = EditDecalEpsilonChange
  end
  object CheckBoxDecalSelected: TCheckBox
    Left = 0
    Top = 420
    Width = 143
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Selected'
    TabOrder = 12
    OnClick = CheckBoxDecalSelectedClick
  end
  object CheckBoxTexRotateEnable: TCheckBox
    Left = 0
    Top = 436
    Width = 143
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Tex Rotate Enable'
    TabOrder = 13
    OnClick = CheckBoxTexRotateEnableClick
  end
  object CheckBoxTexScaleEnable: TCheckBox
    Left = 0
    Top = 452
    Width = 143
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Tex Scale Enable'
    TabOrder = 14
    OnClick = CheckBoxTexScaleEnableClick
  end
  object CheckBoxTexOffsetEnable: TCheckBox
    Left = 0
    Top = 468
    Width = 143
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Tex Offset Enable'
    TabOrder = 15
    OnClick = CheckBoxTexOffsetEnableClick
  end
  object CheckBoxTexOffsetByRotate: TCheckBox
    Left = 0
    Top = 484
    Width = 143
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Tex Offset By Rotate'
    TabOrder = 16
    OnClick = CheckBoxTexOffsetByRotateClick
  end
  object EditDecalMaterialLibMaterialName: TEdit
    Left = 130
    Top = 294
    Width = 121
    Height = 21
    TabOrder = 17
    OnChange = EditDecalMaterialLibMaterialNameChange
  end
  object EditSelectionColorR: TEdit
    Left = 130
    Top = 319
    Width = 121
    Height = 21
    TabOrder = 18
    OnChange = EditSelectionColorRChange
  end
  object EditSelectionColorG: TEdit
    Left = 130
    Top = 343
    Width = 121
    Height = 21
    TabOrder = 19
    OnChange = EditSelectionColorGChange
  end
  object EditSelectionColorB: TEdit
    Left = 130
    Top = 367
    Width = 121
    Height = 21
    TabOrder = 20
    OnChange = EditSelectionColorBChange
  end
  object EditSelectionColorA: TEdit
    Left = 130
    Top = 391
    Width = 121
    Height = 21
    TabOrder = 21
    OnChange = EditSelectionColorAChange
  end
end
