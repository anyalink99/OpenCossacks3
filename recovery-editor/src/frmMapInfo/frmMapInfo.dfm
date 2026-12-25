object FormMapInfo: TFormMapInfo
  Left = 555
  Top = 436
  Width = 325
  Height = 300
  Caption = 'MapInfo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    317
    273)
  PixelsPerInch = 96
  TextHeight = 13
  object Memo: TMemo
    Left = 0
    Top = 0
    Width = 317
    Height = 249
    Anchors = [akLeft, akTop, akRight, akBottom]
    ScrollBars = ssBoth
    TabOrder = 0
  end
  object ButtonRefresh: TButton
    Left = 0
    Top = 248
    Width = 317
    Height = 25
    Anchors = [akLeft, akRight, akBottom]
    Caption = 'Refresh'
    TabOrder = 1
    OnClick = ButtonRefreshClick
  end
end
