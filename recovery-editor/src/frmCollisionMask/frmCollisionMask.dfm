object formCollisionMask: TformCollisionMask
  Left = 423
  Top = 447
  Width = 440
  Height = 308
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSizeToolWin
  Caption = 'Collision Mask'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    432
    281)
  PixelsPerInch = 96
  TextHeight = 13
  object StringGridCollisionMask: TStringGrid
    Left = 0
    Top = 0
    Width = 303
    Height = 277
    Anchors = [akLeft, akTop, akRight, akBottom]
    ColCount = 10
    DefaultColWidth = 10
    DefaultRowHeight = 10
    FixedCols = 0
    RowCount = 10
    FixedRows = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    TabOrder = 0
    OnSelectCell = StringGridCollisionMaskSelectCell
  end
  object GroupBoxMaskSize: TGroupBox
    Left = 310
    Top = 0
    Width = 121
    Height = 73
    Anchors = [akTop, akRight]
    Caption = 'Mask Size'
    TabOrder = 1
    object LabelCollisionMaskWidth: TLabel
      Left = 8
      Top = 16
      Width = 28
      Height = 13
      Caption = 'Width'
    end
    object LabelCollisionMaskHeight: TLabel
      Left = 8
      Top = 40
      Width = 31
      Height = 13
      Caption = 'Height'
    end
    object EditCollisionMaskWidth: TEdit
      Left = 48
      Top = 16
      Width = 49
      Height = 21
      TabOrder = 0
      Text = '1'
    end
    object EditCollisionMaskHeight: TEdit
      Left = 48
      Top = 40
      Width = 49
      Height = 21
      TabOrder = 1
      Text = '1'
    end
    object UpDownCollisionMaskWidth: TUpDown
      Left = 97
      Top = 16
      Width = 15
      Height = 21
      Associate = EditCollisionMaskWidth
      Min = 1
      Position = 1
      TabOrder = 2
      OnClick = UpDownCollisionMaskWidthClick
    end
    object UpDownCollisionMaskHeight: TUpDown
      Left = 97
      Top = 40
      Width = 15
      Height = 21
      Associate = EditCollisionMaskHeight
      Min = 1
      Position = 1
      TabOrder = 3
      OnClick = UpDownCollisionMaskHeightClick
    end
  end
  object ButtonClear: TButton
    Left = 334
    Top = 80
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Clear'
    TabOrder = 2
    OnClick = ButtonClearClick
  end
  object ButtonClose: TButton
    Left = 334
    Top = 104
    Width = 75
    Height = 25
    Anchors = [akTop, akRight]
    Caption = 'Close'
    TabOrder = 3
    OnClick = ButtonCloseClick
  end
end
