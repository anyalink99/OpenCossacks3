object MaterialEditorForm: TMaterialEditorForm
  Left = 267
  Top = 203
  BorderStyle = bsDialog
  Caption = 'Material Editor'
  ClientHeight = 289
  ClientWidth = 560
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  ShowHint = True
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 8
    Top = 232
    Width = 71
    Height = 13
    Caption = 'Blending Mode'
  end
  object Label2: TLabel
    Left = 8
    Top = 256
    Width = 58
    Height = 13
    Caption = 'Face Culling'
  end
  object Label3: TLabel
    Left = 224
    Top = 232
    Width = 76
    Height = 13
    Caption = 'Material Options'
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 8
    Width = 313
    Height = 217
    ActivePage = TSTexture
    Style = tsButtons
    TabOrder = 0
    object TSFront: TTabSheet
      Caption = 'Front'
      inline FEFront: TRFaceEditor
        Left = 0
        Top = 0
        Width = 305
        Height = 186
        AutoSize = True
        TabOrder = 0
        inherited ImageList: TImageList
          Top = 0
        end
      end
    end
    object TSBack: TTabSheet
      Caption = 'Back'
      ImageIndex = 1
      inline FEBack: TRFaceEditor
        Left = 0
        Top = 0
        Width = 305
        Height = 180
        AutoSize = True
        TabOrder = 0
      end
    end
    object TSTexture: TTabSheet
      Caption = 'Texture'
      ImageIndex = 2
      inline RTextureEdit: TRTextureEdit
        Left = 0
        Top = 0
        Width = 305
        Height = 186
        Align = alClient
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        DesignSize = (
          305
          186)
        inherited SBEditImage: TSpeedButton
          Left = 120
          Width = 16
          OnClick = RTextureEditSBEditImageClick
        end
        inherited CBImageClass: TComboBox
          Width = 73
          OnChange = RTextureEditCBImageClassChange
        end
      end
    end
  end
  object GroupBox1: TGroupBox
    Left = 320
    Top = 8
    Width = 233
    Height = 241
    Caption = 'Material Preview'
    TabOrder = 1
    inline MPPreview: TRMaterialPreview
      Left = 16
      Top = 22
      Width = 202
      Height = 21
      AutoScroll = False
      AutoSize = True
      TabOrder = 0
      inherited CBBackground: TComboBox
        OnChange = MPPreviewCBBackgroundChange
      end
    end
  end
  object BBOk: TBitBtn
    Left = 320
    Top = 256
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 2
    NumGlyphs = 2
  end
  object BBCancel: TBitBtn
    Left = 480
    Top = 256
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
    NumGlyphs = 2
  end
  object CBBlending: TComboBox
    Left = 88
    Top = 229
    Width = 129
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 4
    OnChange = OnMaterialChanged
    Items.Strings = (
      'bmOpaque'
      'bmTransparency'
      'bmAdditive'
      'bmAlphaTest50'
      'bmAlphaTest100'
      'bmModulate')
  end
  object CBFaceCulling: TComboBox
    Left = 88
    Top = 256
    Width = 129
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 5
    OnChange = OnMaterialChanged
    Items.Strings = (
      'fcBufferDefault'
      'fcCull'
      'fcNoCull')
  end
  object ChBIgnoreFog: TCheckBox
    Left = 224
    Top = 248
    Width = 89
    Height = 17
    Caption = 'Ignore Fog'
    TabOrder = 6
    OnClick = OnMaterialChanged
  end
  object ChBNoLighting: TCheckBox
    Left = 224
    Top = 264
    Width = 81
    Height = 17
    Caption = 'No Lighting'
    TabOrder = 7
    OnClick = OnMaterialChanged
  end
  object BBApply: TButton
    Left = 400
    Top = 256
    Width = 75
    Height = 25
    Caption = 'Apply'
    TabOrder = 8
    OnClick = BBApplyClick
  end
end
