object FormConfig: TFormConfig
  Left = 315
  Top = 147
  BorderStyle = bsToolWindow
  Caption = '#FormConfigRel'
  ClientHeight = 529
  ClientWidth = 512
  Color = clBtnFace
  Constraints.MaxWidth = 528
  Constraints.MinWidth = 520
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCloseQuery = FormCloseQuery
  PixelsPerInch = 96
  TextHeight = 13
  object ImageBanner: TImage
    Left = 0
    Top = 0
    Width = 512
    Height = 128
    Align = alTop
    AutoSize = True
  end
  object BevelBanner: TBevel
    Left = 0
    Top = 128
    Width = 512
    Height = 3
    Align = alTop
    Shape = bsTopLine
  end
  object PageControlSetupStep: TTntPageControl
    Left = 0
    Top = 131
    Width = 512
    Height = 398
    ActivePage = TabSheetSetupConfig
    Align = alClient
    Style = tsFlatButtons
    TabOrder = 0
    object TabSheetSelectProfile: TTntTabSheet
      Caption = 'TabSheetSelectProfile'
      TabVisible = False
      object LabelProfilesList: TTntLabel
        Left = 141
        Top = 32
        Width = 59
        Height = 13
        Caption = '#Profiles list'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object LabelActiveProfile: TTntLabel
        Left = 141
        Top = 248
        Width = 71
        Height = 13
        Caption = '#Active Profile'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object PanelSelectProfile: TPanel
        Left = 0
        Top = 347
        Width = 504
        Height = 41
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 0
        DesignSize = (
          504
          41)
        object BevelSelectProfile: TBevel
          Left = 368
          Top = 0
          Width = 3
          Height = 41
          Shape = bsRightLine
          Visible = False
        end
        object ButtonSelectProfile: TTntButton
          Left = 383
          Top = 9
          Width = 110
          Height = 25
          Anchors = [akRight, akBottom]
          Caption = '#Continue'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = ButtonSelectProfileClick
        end
      end
      object EditActiveProfile: TTntEdit
        Left = 141
        Top = 264
        Width = 237
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        Text = 'EditActiveProfile'
        OnKeyPress = EditActiveProfileKeyPress
      end
      object ListBoxProfiles: TTntListBox
        Left = 141
        Top = 50
        Width = 237
        Height = 183
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        ItemHeight = 13
        ParentFont = False
        TabOrder = 2
        OnClick = ListBoxProfilesClick
        OnDblClick = ListBoxProfilesDblClick
      end
    end
    object TabSheetSetupConfig: TTntTabSheet
      Caption = 'TabSheetSetupConfig'
      ImageIndex = 1
      TabVisible = False
      object PanelControl: TPanel
        Left = 0
        Top = 347
        Width = 504
        Height = 41
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 0
        DesignSize = (
          504
          41)
        object BevelApplyRun: TBevel
          Left = 376
          Top = 0
          Width = 3
          Height = 41
          Shape = bsRightLine
        end
        object SpeedButtonHigh: TTntSpeedButton
          Left = 77
          Top = 10
          Width = 70
          Height = 22
          Caption = '#High'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButtonHighClick
        end
        object SpeedButtonMedium: TTntSpeedButton
          Left = 148
          Top = 10
          Width = 70
          Height = 22
          Caption = '#Medium'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButtonMediumClick
        end
        object SpeedButtonLow: TTntSpeedButton
          Left = 218
          Top = 10
          Width = 70
          Height = 22
          Caption = '#Low'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButtonLowClick
        end
        object SpeedButtonAutoDetect: TTntSpeedButton
          Left = 288
          Top = 10
          Width = 88
          Height = 22
          Caption = '#Auto detect'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButtonAutoDetectClick
        end
        object SpeedButtonUltra: TTntSpeedButton
          Left = 6
          Top = 10
          Width = 70
          Height = 22
          Caption = '#Ultra'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          OnClick = SpeedButtonUltraClick
        end
        object ButtonApplyAndRun: TTntButton
          Left = 383
          Top = 9
          Width = 114
          Height = 25
          Anchors = [akRight, akBottom]
          Caption = '#Apply/run'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = ButtonApplyAndRunClick
        end
      end
      object PageControl: TTntPageControl
        Left = 0
        Top = 0
        Width = 504
        Height = 347
        ActivePage = TabSheetVideo
        Align = alClient
        TabOrder = 1
        object TabSheetVideo: TTntTabSheet
          Caption = 'Video'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          ImageIndex = 1
          ParentFont = False
        end
        object TabSheetEffects: TTntTabSheet
          Caption = 'Effects'
          ImageIndex = 2
        end
        object TabSheetInterface: TTntTabSheet
          Caption = 'Interface'
          ImageIndex = 4
        end
        object TabSheetControl: TTntTabSheet
          Caption = 'Control'
          ImageIndex = 3
        end
        object TabSheetSound: TTntTabSheet
          Caption = 'Sound'
          ImageIndex = 4
        end
      end
    end
  end
end
