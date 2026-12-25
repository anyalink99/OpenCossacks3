object RColorEditor: TRColorEditor
  Left = 0
  Top = 0
  Width = 289
  Height = 95
  AutoSize = True
  TabOrder = 0
  OnResize = FrameResize
  object ColorEditorPaintBox: TPaintBox
    Left = 0
    Top = 0
    Width = 289
    Height = 95
    Align = alClient
    OnMouseDown = ColorEditorPaintBoxMouseDown
    OnMouseMove = ColorEditorPaintBoxMouseMove
    OnMouseUp = ColorEditorPaintBoxMouseUp
    OnPaint = ColorEditorPaintBoxPaint
  end
  object PAPreview: TPanel
    Left = 220
    Top = 6
    Width = 33
    Height = 73
    Hint = 'Double-click to select with Windows color picker'
    BevelInner = bvRaised
    BevelOuter = bvLowered
    BorderWidth = 1
    Color = clLime
    TabOrder = 0
    Visible = False
    OnDblClick = PAPreviewDblClick
  end
  object RedEdit: TEdit
    Left = 176
    Top = 4
    Width = 33
    Height = 22
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    Text = '0'
    OnChange = RedEditChange
  end
  object GreenEdit: TEdit
    Left = 176
    Top = 26
    Width = 33
    Height = 22
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Text = '0'
    OnChange = GreenEditChange
  end
  object BlueEdit: TEdit
    Left = 176
    Top = 48
    Width = 33
    Height = 22
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    Text = '0'
    OnChange = BlueEditChange
  end
  object AlphaEdit: TEdit
    Left = 176
    Top = 70
    Width = 33
    Height = 22
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    Text = '0'
    OnChange = AlphaEditChange
  end
  object ColorDialog: TColorDialog
    Left = 8
    Top = 8
  end
end
