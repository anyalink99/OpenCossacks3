object ColorEditorForm: TColorEditorForm
  Left = 417
  Top = 298
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'ColorEditor'
  ClientHeight = 120
  ClientWidth = 320
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButtonStayOnTop: TSpeedButton
    Left = 302
    Top = 2
    Width = 17
    Height = 17
    Hint = 'Stay on top'
    AllowAllUp = True
    GroupIndex = 1
    Caption = '#'
    ParentShowHint = False
    ShowHint = True
    OnClick = SpeedButtonStayOnTopClick
  end
  inline RColorEditor: TRColorEditor
    Left = 1
    Top = 1
    Width = 289
    Height = 95
    AutoSize = True
    TabOrder = 0
  end
  object ButtonApply: TButton
    Left = 241
    Top = 102
    Width = 75
    Height = 17
    Caption = 'Apply'
    ModalResult = 1
    TabOrder = 1
  end
  object ButtonCancel: TButton
    Left = 1
    Top = 102
    Width = 75
    Height = 17
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
end
