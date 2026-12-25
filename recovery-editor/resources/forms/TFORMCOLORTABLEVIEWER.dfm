object FormColorTableViewer: TFormColorTableViewer
  Left = 352
  Top = 348
  Width = 461
  Height = 352
  Caption = 'Color table viewer'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object StringGrid: TStringGrid
    Left = 0
    Top = 0
    Width = 453
    Height = 325
    Align = alClient
    DefaultDrawing = False
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goColSizing]
    TabOrder = 0
    OnClick = StringGridClick
    OnDblClick = StringGridDblClick
    OnDrawCell = StringGridDrawCell
  end
end
