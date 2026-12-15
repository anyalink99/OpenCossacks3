object FrmScriptFields: TFrmScriptFields
  Left = 300
  Top = 184
  Width = 478
  Height = 201
  BorderIcons = []
  BorderStyle = bsSizeToolWin
  Caption = 'FrmScriptFields'
  Color = clBtnFace
  Constraints.MinHeight = 150
  Constraints.MinWidth = 300
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnDeactivate = FormDeactivate
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object lbAllFields: TListBox
    Left = 0
    Top = 21
    Width = 462
    Height = 142
    Align = alClient
    Color = clSilver
    ItemHeight = 13
    TabOrder = 0
    OnDblClick = lbAllFieldsDblClick
  end
  object PanelEditField: TPanel
    Left = 0
    Top = 0
    Width = 462
    Height = 21
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object EditFieldsText: TEdit
      Left = 0
      Top = 0
      Width = 420
      Height = 21
      BevelInner = bvNone
      BevelOuter = bvNone
      Color = clSilver
      TabOrder = 0
      Text = 'EditFieldsText'
      OnChange = EditFieldsTextChange
      OnKeyDown = EditFieldsTextKeyDown
    end
  end
end
