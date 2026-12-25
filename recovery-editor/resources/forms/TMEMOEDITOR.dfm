object MemoEditor: TMemoEditor
  Left = 521
  Top = 189
  Width = 350
  Height = 259
  BorderStyle = bsSizeToolWin
  Caption = 'Memo Editor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDeactivate = FormDeactivate
  PixelsPerInch = 96
  TextHeight = 13
  object PanelControls: TPanel
    Left = 0
    Top = 193
    Width = 334
    Height = 28
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    PopupMenu = PopupMenu
    TabOrder = 0
    DesignSize = (
      334
      28)
    object ButtonApply: TButton
      Left = 257
      Top = 4
      Width = 75
      Height = 20
      Anchors = [akTop, akRight]
      Caption = 'Apply'
      TabOrder = 0
      OnClick = ButtonApplyClick
    end
    object ButtonOpen: TButton
      Left = 8
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Open...'
      TabOrder = 1
      OnClick = PopupOpenItemClick
    end
    object ButtonSave: TButton
      Left = 88
      Top = 4
      Width = 75
      Height = 20
      Caption = 'Save...'
      TabOrder = 2
      OnClick = PopupSaveItemClick
    end
  end
  object Memo: TMemo
    Left = 0
    Top = 0
    Width = 334
    Height = 193
    Align = alClient
    ScrollBars = ssBoth
    TabOrder = 1
    WordWrap = False
  end
  object PopupMenu: TPopupMenu
    Left = 8
    Top = 8
    object PopupOpenItem: TMenuItem
      Caption = 'Open...'
      OnClick = PopupOpenItemClick
    end
    object PopupSaveItem: TMenuItem
      Caption = 'Save...'
      OnClick = PopupSaveItemClick
    end
  end
end
