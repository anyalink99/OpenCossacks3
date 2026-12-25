object AIXArgsEditor: TAIXArgsEditor
  Left = 521
  Top = 189
  Width = 358
  Height = 258
  BorderStyle = bsSizeToolWin
  Caption = 'AIX Arguments Editor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object StringGrid: TStringGrid
    Left = 0
    Top = 0
    Width = 350
    Height = 203
    Align = alClient
    ColCount = 4
    DefaultColWidth = 23
    DefaultRowHeight = 16
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goColSizing, goRowSelect, goThumbTracking]
    TabOrder = 0
    OnDblClick = StringGridDblClick
    ColWidths = (
      23
      95
      87
      130)
  end
  object PanelControls: TPanel
    Left = 0
    Top = 203
    Width = 350
    Height = 28
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    object ButtonRefresh: TButton
      Left = 9
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Refresh'
      TabOrder = 0
      OnClick = ButtonRefreshClick
    end
    object ButtonWatcher: TButton
      Left = 88
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Watch value...'
      TabOrder = 1
      OnClick = StringGridDblClick
    end
  end
end
