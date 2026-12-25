object FrmMMPrimitivesCollection: TFrmMMPrimitivesCollection
  Left = 412
  Top = 168
  Width = 720
  Height = 382
  Caption = 'FrmMMPrimitivesCollection'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PanelImage: TPanel
    Left = 328
    Top = 0
    Width = 384
    Height = 355
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 0
    object ImageMaterial: TImage
      Left = 2
      Top = 2
      Width = 380
      Height = 351
      Align = alClient
      OnMouseDown = ImageMaterialMouseDown
      OnMouseMove = ImageMaterialMouseMove
    end
  end
  object PanelSetup: TPanel
    Left = 0
    Top = 0
    Width = 328
    Height = 355
    Align = alLeft
    BevelInner = bvLowered
    Constraints.MinHeight = 355
    TabOrder = 1
    object LabelPrimitiveName: TLabel
      Left = 155
      Top = 32
      Width = 34
      Height = 13
      Caption = 'Name :'
    end
    object LabelPrimitiveUV_LT: TLabel
      Left = 155
      Top = 102
      Width = 64
      Height = 13
      Caption = 'UV Left-Top :'
    end
    object LabelPrimitiveUV_BR: TLabel
      Left = 155
      Top = 150
      Width = 85
      Height = 13
      Caption = 'UV Right-Bottom :'
    end
    object LabelCriticalScale: TLabel
      Left = 155
      Top = 222
      Width = 67
      Height = 13
      Caption = 'Critical Scale :'
    end
    object LabelCriticalColor: TLabel
      Left = 155
      Top = 270
      Width = 103
      Height = 13
      Caption = 'Critical Color (RGBA) :'
    end
    object LabelSize: TLabel
      Left = 152
      Top = 200
      Width = 26
      Height = 13
      Caption = 'Size :'
    end
    object Label1: TLabel
      Left = 259
      Top = 101
      Width = 63
      Height = 14
      Caption = '(CTRL+LMB)'
      Font.Charset = RUSSIAN_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'Sylfaen'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 259
      Top = 149
      Width = 63
      Height = 14
      Caption = '(CTRL+LMB)'
      Font.Charset = RUSSIAN_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'Sylfaen'
      Font.Style = []
      ParentFont = False
    end
    object EditPrimitiveName: TEdit
      Left = 155
      Top = 48
      Width = 161
      Height = 21
      TabOrder = 0
      Text = 'EditPrimitiveName'
      OnChange = EditPrimitiveNameChange
    end
    object EditCriticalScale: TEdit
      Left = 155
      Top = 238
      Width = 161
      Height = 21
      TabOrder = 1
      Text = 'EditCriticalScale'
      OnChange = EditCriticalScaleChange
    end
    object PanelSetupBottom: TPanel
      Left = 2
      Top = 320
      Width = 324
      Height = 33
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      object BevelPanelSetupTop: TBevel
        Left = 0
        Top = 0
        Width = 324
        Height = 9
        Align = alTop
        Shape = bsTopLine
      end
      object ButtonLoadImage: TSpeedButton
        Left = 302
        Top = 8
        Width = 17
        Height = 21
        Caption = '>>'
        OnClick = ButtonLoadImageClick
      end
      object ButtonEditMaterial: TButton
        Left = 205
        Top = 8
        Width = 97
        Height = 21
        Caption = 'Edit Material'
        TabOrder = 0
        OnClick = ButtonEditMaterialClick
      end
      object ButtonRemovePrimitive: TButton
        Left = 76
        Top = 9
        Width = 67
        Height = 20
        Caption = 'Remove'
        TabOrder = 1
        OnClick = ButtonRemovePrimitiveClick
      end
      object ButtonAddPrimitive: TButton
        Left = 5
        Top = 9
        Width = 67
        Height = 20
        Caption = 'Add'
        TabOrder = 2
        OnClick = ButtonAddPrimitiveClick
      end
    end
    object PanelSetupTop: TPanel
      Left = 2
      Top = 2
      Width = 324
      Height = 23
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 3
      object BevelPanelSetupBottom: TBevel
        Left = 0
        Top = 14
        Width = 324
        Height = 9
        Align = alBottom
        Shape = bsBottomLine
      end
      object LabelPrimitivesList: TLabel
        Left = 5
        Top = 3
        Width = 69
        Height = 13
        Caption = 'Primitives List :'
      end
    end
    object PanelSetupLeft: TPanel
      Left = 2
      Top = 25
      Width = 143
      Height = 295
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 4
      object ListBoxPrimitives: TListBox
        Left = 0
        Top = 0
        Width = 143
        Height = 295
        Align = alClient
        ItemHeight = 13
        TabOrder = 0
        OnClick = ListBoxPrimitivesClick
      end
    end
    object StaticTextCriticalColor: TStaticText
      Left = 155
      Top = 288
      Width = 134
      Height = 19
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'StaticTextCriticalColor'
      TabOrder = 5
      OnDblClick = StaticTextCriticalColorDblClick
    end
    object StaticTextCriticalColorInd: TStaticText
      Left = 291
      Top = 288
      Width = 22
      Height = 19
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 6
      OnDblClick = StaticTextCriticalColorDblClick
    end
    object EditPrimitiveUV_LTX: TSpinEdit
      Left = 152
      Top = 120
      Width = 65
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 7
      Value = 0
      OnChange = EditPrimitiveUVChange
    end
    object EditPrimitiveUV_LTY: TSpinEdit
      Left = 232
      Top = 120
      Width = 65
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 8
      Value = 0
      OnChange = EditPrimitiveUVChange
    end
    object EditPrimitiveUV_RBX: TSpinEdit
      Left = 152
      Top = 168
      Width = 65
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 9
      Value = 0
      OnChange = EditPrimitiveUVChange
    end
    object EditPrimitiveUV_RBY: TSpinEdit
      Left = 232
      Top = 168
      Width = 65
      Height = 22
      MaxValue = 0
      MinValue = 0
      TabOrder = 10
      Value = 0
      OnChange = EditPrimitiveUVChange
    end
    object StaticTextSize: TStaticText
      Left = 184
      Top = 198
      Width = 113
      Height = 17
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'StaticTextSize'
      TabOrder = 11
    end
  end
  object OpenPictureDialog: TOpenPictureDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Title = 'Select primitives image'
    Left = 26
    Top = 233
  end
end
