object FormSecondViewer: TFormSecondViewer
  Left = 245
  Top = 106
  AutoScroll = False
  Caption = 'FormSecondViewer'
  ClientHeight = 613
  ClientWidth = 862
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PopupMenu = PopupMenu
  OnClose = FormClose
  OnMouseWheel = FormMouseWheel
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object PopupMenu: TPopupMenu
    AutoPopup = False
    OnPopup = PopupMenuPopup
    Left = 192
    Top = 96
    object MenuItemCameras: TMenuItem
      Caption = 'Cameras'
      object MenuItemCameraMain: TMenuItem
        Caption = 'Main'
        OnClick = MenuItemCameraMainClick
      end
      object MenuItemCameraSecond: TMenuItem
        Caption = 'Second'
        OnClick = MenuItemCameraSecondClick
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object SecondCopyfromMain1: TMenuItem
        Caption = 'Second Copy from Main'
        OnClick = SecondCopyfromMain1Click
      end
    end
  end
end
