object AIXVarsEditor: TAIXVarsEditor
  Left = 521
  Top = 189
  Width = 358
  Height = 258
  BorderStyle = bsSizeToolWin
  Caption = 'AIX Variables Editor'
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
    ColCount = 3
    DefaultColWidth = 23
    DefaultRowHeight = 16
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSizing, goColSizing, goEditing, goThumbTracking]
    PopupMenu = PopupMenu
    TabOrder = 0
    ColWidths = (
      23
      182
      112)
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
    DesignSize = (
      350
      28)
    object ButtonRefresh: TButton
      Left = 9
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Refresh'
      TabOrder = 0
      OnClick = ButtonRefreshClick
    end
    object ButtonApply: TButton
      Left = 265
      Top = 4
      Width = 75
      Height = 20
      Anchors = [akTop, akRight]
      Caption = 'Apply'
      TabOrder = 1
      OnClick = ButtonApplyClick
    end
    object ButtonData: TButton
      Left = 89
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Data ...'
      TabOrder = 2
      OnClick = ButtonDataClick
    end
  end
  object PopupMenu: TPopupMenu
    Left = 48
    Top = 48
    object RemoveAll: TMenuItem
      Caption = 'Remove All'
      OnClick = RemoveAllClick
    end
  end
end
