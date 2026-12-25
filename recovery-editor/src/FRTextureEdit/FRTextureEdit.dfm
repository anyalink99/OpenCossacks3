object RTextureEdit: TRTextureEdit
  Left = 0
  Top = 0
  Width = 313
  Height = 162
  ParentShowHint = False
  ShowHint = True
  TabOrder = 0
  DesignSize = (
    313
    162)
  object Label2: TLabel
    Left = 0
    Top = 1
    Width = 29
    Height = 13
    Caption = 'Image'
  end
  object SBEditImage: TSpeedButton
    Left = 119
    Top = 0
    Width = 17
    Height = 21
    Hint = 'Edit image'
    Anchors = [akTop, akRight]
    Caption = '...'
    OnClick = SBEditImageClick
  end
  object Label3: TLabel
    Left = 0
    Top = 52
    Width = 43
    Height = 13
    Caption = 'MagFilter'
  end
  object Label4: TLabel
    Left = 0
    Top = 76
    Width = 39
    Height = 13
    Caption = 'MinFilter'
  end
  object Label1: TLabel
    Left = 0
    Top = 100
    Width = 48
    Height = 13
    Caption = 'Tex.Mode'
  end
  object Label5: TLabel
    Left = 0
    Top = 124
    Width = 47
    Height = 13
    Caption = 'Tex.Wrap'
  end
  object Label6: TLabel
    Left = 0
    Top = 28
    Width = 47
    Height = 13
    Caption = 'Img.Alpha'
  end
  object Label7: TLabel
    Left = 144
    Top = 0
    Width = 60
    Height = 13
    Caption = 'Compression'
  end
  object Label8: TLabel
    Left = 144
    Top = 24
    Width = 68
    Height = 13
    Caption = 'FilteringQuality'
  end
  object Label9: TLabel
    Left = 144
    Top = 48
    Width = 68
    Height = 13
    Caption = 'MappingMode'
  end
  object Label10: TLabel
    Left = 144
    Top = 80
    Width = 61
    Height = 13
    Caption = 'MapSCoords'
  end
  object Label11: TLabel
    Left = 144
    Top = 104
    Width = 61
    Height = 13
    Caption = 'MapTCoords'
  end
  object Label12: TLabel
    Left = 144
    Top = 128
    Width = 68
    Height = 13
    Caption = 'TextureFormat'
  end
  object SBMapSEdit: TSpeedButton
    Left = 288
    Top = 72
    Width = 17
    Height = 21
    Caption = '...'
    OnClick = SBMapSEditClick
  end
  object SBMapTEdit: TSpeedButton
    Left = 288
    Top = 96
    Width = 17
    Height = 21
    Caption = '...'
    OnClick = SBMapTEditClick
  end
  object CBMagFilter: TComboBox
    Left = 48
    Top = 48
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 0
    OnChange = CBMagFilterChange
    Items.Strings = (
      'maNearest'
      'maLinear')
  end
  object CBMinFilter: TComboBox
    Left = 48
    Top = 72
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 1
    OnChange = CBMinFilterChange
    Items.Strings = (
      'miNearest'
      'miLinear'
      'miNearestMipmapNearest'
      'miLinearMipmapNearest'
      'miNearestMipmapLinear'
      'miLinearMipmapLinear')
  end
  object CBTextureMode: TComboBox
    Left = 48
    Top = 96
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 2
    OnChange = CBTextureModeChange
    Items.Strings = (
      'tmDecal'
      'tmModulate'
      'tmBlend'
      'tmReplace')
  end
  object CBTextureWrap: TComboBox
    Left = 48
    Top = 120
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 3
    OnChange = CBTextureWrapChange
    Items.Strings = (
      'twBoth'
      'twNone'
      'twVertical'
      'twHorizontal')
  end
  object CBDisabled: TCheckBox
    Left = 0
    Top = 144
    Width = 73
    Height = 17
    Caption = 'Disabled'
    TabOrder = 4
    OnClick = CBDisabledClick
  end
  object CBImageClass: TComboBox
    Left = 48
    Top = 0
    Width = 70
    Height = 21
    Style = csDropDownList
    Anchors = [akLeft, akTop, akRight]
    ItemHeight = 13
    TabOrder = 5
    OnChange = CBImageClassChange
  end
  object CBImageAlpha: TComboBox
    Left = 48
    Top = 24
    Width = 89
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 6
    OnChange = CBImageAlphaChange
    Items.Strings = (
      'tiaDefault'
      'tiaAlphaFromIntensity'
      'tiaSuperBlackTransparent'
      'tiaLuminance')
  end
  object CBCompression: TComboBox
    Left = 216
    Top = 0
    Width = 89
    Height = 21
    ItemHeight = 13
    TabOrder = 7
    OnChange = CBCompressionChange
    Items.Strings = (
      'tcDefault'
      'tcNone'
      'tcStandard'
      'tcHighQuality'
      'tcHighSpeed')
  end
  object CBFilteringQuality: TComboBox
    Left = 216
    Top = 24
    Width = 89
    Height = 21
    ItemHeight = 13
    TabOrder = 8
    OnChange = CBFilteringQualityChange
    Items.Strings = (
      'tfNone'
      'tfIsotropic'
      'tfAnisotropic'
      'tfAnisotropic4x'
      'tfAnisotropic8x'
      'tfAnisotropic16x')
  end
  object CBMappingMode: TComboBox
    Left = 216
    Top = 48
    Width = 89
    Height = 21
    ItemHeight = 13
    TabOrder = 9
    OnChange = CBMappingModeChange
    Items.Strings = (
      'tmmUser'
      'tmmObjectLinear'
      'tmmEyeLinear'
      'tmmSphere'
      'tmmCubeMapReflection'
      'tmmCubeMapNormal'
      'tmmCubeMapLight0')
  end
  object EDMapS: TEdit
    Left = 216
    Top = 72
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 10
  end
  object EDMapT: TEdit
    Left = 216
    Top = 96
    Width = 73
    Height = 21
    ReadOnly = True
    TabOrder = 11
  end
  object CBTextureFormat: TComboBox
    Left = 216
    Top = 120
    Width = 89
    Height = 21
    ItemHeight = 13
    TabOrder = 12
    OnChange = CBTextureFormatChange
    Items.Strings = (
      'tfDefault'
      'tfRGB'
      'tfRGBA'
      'tfRGB16'
      'tfRGBA16'
      'tfAlpha'
      'tfLuminance'
      'tfLuminanceAlpha'
      'tfIntensity')
  end
end
