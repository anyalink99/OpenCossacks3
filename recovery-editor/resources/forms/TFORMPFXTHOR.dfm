object FormPFXThor: TFormPFXThor
  Left = 344
  Top = 139
  BorderStyle = bsSingle
  Caption = 'PFX Thor'
  ClientHeight = 61
  ClientWidth = 139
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
  object LabelMaxPoints: TLabel
    Left = 8
    Top = 8
    Width = 49
    Height = 13
    Caption = 'MaxPoints'
  end
  object EditMaxPoints: TEdit
    Left = 8
    Top = 24
    Width = 121
    Height = 21
    TabOrder = 0
    OnChange = EditChange
  end
end
