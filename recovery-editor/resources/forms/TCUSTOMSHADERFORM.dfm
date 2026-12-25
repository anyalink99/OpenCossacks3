object CustomShaderForm: TCustomShaderForm
  Left = 276
  Top = 245
  Width = 734
  Height = 512
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'CustomShaderForm'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  Menu = MainMenu
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object PageControlShader: TPageControl
    Left = 0
    Top = 0
    Width = 592
    Height = 466
    ActivePage = TabSheetVertex
    Align = alClient
    TabOrder = 0
    object TabSheetVertex: TTabSheet
      Caption = 'Vertex'
    end
    object TabSheetFragment: TTabSheet
      Caption = 'Fragment'
      ImageIndex = 1
    end
  end
  object PanelSettings: TPanel
    Left = 592
    Top = 0
    Width = 134
    Height = 466
    Align = alRight
    TabOrder = 1
    object LabelUsedTexLevels: TLabel
      Left = 8
      Top = 8
      Width = 74
      Height = 13
      Caption = 'UsedTexLevels'
    end
    object LabelShaderRegisters: TLabel
      Left = 8
      Top = 144
      Width = 78
      Height = 13
      Caption = 'ShaderRegisters'
    end
    object LabelBoneMatricesCount: TLabel
      Left = 8
      Top = 352
      Width = 96
      Height = 13
      Caption = 'BoneMatricesCount:'
    end
    object CheckListBoxTexLevels: TCheckListBox
      Left = 6
      Top = 26
      Width = 123
      Height = 111
      ItemHeight = 13
      Items.Strings = (
        'TexLevel 0'
        'TexLevel 1'
        'TexLevel 2'
        'TexLevel 3'
        'TexLevel 4'
        'TexLevel 5'
        'TexLevel 6'
        'TexLevel 7')
      TabOrder = 0
      OnClick = CheckListBoxTexLevelsClick
    end
    object CheckListBoxShaderRegisters: TCheckListBox
      Left = 6
      Top = 161
      Width = 123
      Height = 152
      ItemHeight = 13
      Items.Strings = (
        'srShadowColor'
        'srEyePos'
        'srCameraMVM'
        'srFogMode'
        'srShadowed'
        'srTexShadow'
        'srVertexColor'
        'srNewTime'
        'srTexGen'
        'srShadowSize'
        'srPostProc')
      TabOrder = 1
      OnClick = CheckListBoxShaderRegistersClick
    end
    object CheckBoxTangentSpace: TCheckBox
      Left = 8
      Top = 320
      Width = 97
      Height = 17
      Caption = 'TangentSpace'
      TabOrder = 2
      OnClick = CheckBoxTangentSpaceClick
    end
    object CheckBoxBoneMatrices: TCheckBox
      Left = 8
      Top = 336
      Width = 97
      Height = 17
      Caption = 'BoneMatrices'
      TabOrder = 3
      OnClick = CheckBoxBoneMatricesClick
    end
    object EditBoneMatricesCount: TEdit
      Left = 8
      Top = 368
      Width = 113
      Height = 21
      TabOrder = 4
      OnChange = EditBoneMatricesCountChange
    end
  end
  object MainMenu: TMainMenu
    Left = 256
    Top = 16
    object Apply: TMenuItem
      Caption = 'Apply'
      ShortCut = 120
      OnClick = ApplyClick
    end
    object Save: TMenuItem
      Caption = 'Save'
      ShortCut = 16467
      OnClick = SaveClick
    end
  end
end
