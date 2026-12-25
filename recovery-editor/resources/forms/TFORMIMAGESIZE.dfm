object FormImageSize: TFormImageSize
  Left = 279
  Top = 137
  Width = 792
  Height = 606
  Caption = 'FormImageSize'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar: TToolBar
    Left = 0
    Top = 0
    Width = 784
    Height = 29
    ButtonHeight = 21
    ButtonWidth = 52
    Caption = 'ToolBar'
    EdgeBorders = [ebLeft, ebTop, ebRight, ebBottom]
    ShowCaptions = True
    TabOrder = 0
    object ToolButtonOk: TToolButton
      Left = 0
      Top = 2
      Caption = '  Ok  '
      ImageIndex = 0
      OnClick = ToolButtonOkClick
    end
    object ToolButtonCancel: TToolButton
      Left = 52
      Top = 2
      Caption = '  Cancel  '
      ImageIndex = 1
      OnClick = ToolButtonCancelClick
    end
    object Label1: TLabel
      Left = 104
      Top = 2
      Width = 19
      Height = 21
      Caption = '  X  '
      Layout = tlCenter
    end
    object EditX: TEdit
      Left = 123
      Top = 2
      Width = 86
      Height = 21
      TabOrder = 0
      Text = 'EditX'
      OnChange = EditXChange
    end
    object Label2: TLabel
      Left = 209
      Top = 2
      Width = 19
      Height = 21
      Caption = '  Y  '
      Layout = tlCenter
    end
    object EditY: TEdit
      Left = 228
      Top = 2
      Width = 86
      Height = 21
      TabOrder = 1
      Text = 'EditY'
      OnChange = EditYChange
    end
    object Label3: TLabel
      Left = 314
      Top = 2
      Width = 23
      Height = 21
      Caption = '  W  '
      Layout = tlCenter
    end
    object EditW: TEdit
      Left = 337
      Top = 2
      Width = 86
      Height = 21
      TabOrder = 2
      Text = 'EditW'
      OnChange = EditWChange
    end
    object Label4: TLabel
      Left = 423
      Top = 2
      Width = 20
      Height = 21
      Caption = '  H  '
      Layout = tlCenter
    end
    object EditH: TEdit
      Left = 443
      Top = 2
      Width = 86
      Height = 21
      TabOrder = 3
      Text = 'EditH'
      OnChange = EditHChange
    end
  end
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 29
    Width = 784
    Height = 550
    HorzScrollBar.Tracking = True
    VertScrollBar.Tracking = True
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    TabOrder = 1
    object Image: TImage
      Left = 0
      Top = -1
      Width = 553
      Height = 465
      AutoSize = True
      OnMouseDown = ImageMouseDown
      OnMouseMove = ImageMouseMove
      OnMouseUp = ImageMouseUp
    end
  end
end
