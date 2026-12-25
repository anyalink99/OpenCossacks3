object PHDRForm: TPHDRForm
  Left = 209
  Top = 155
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Pseudo HDR'
  ClientHeight = 441
  ClientWidth = 545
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
  object LabelBlurNumPasses: TLabel
    Left = 184
    Top = 88
    Width = 80
    Height = 13
    Caption = 'Blur Num Passes'
  end
  object LabelHDRNumPasses: TLabel
    Left = 184
    Top = 146
    Width = 86
    Height = 13
    Caption = 'HDR Num Passes'
  end
  object LabelBlurOpacity: TLabel
    Left = 184
    Top = 32
    Width = 57
    Height = 13
    Caption = 'Blur Opacity'
  end
  object LabelHDRIntencity: TLabel
    Left = 184
    Top = 112
    Width = 67
    Height = 13
    Caption = 'HDR Intencity'
  end
  object LabelFilterColorR: TLabel
    Left = 276
    Top = 176
    Width = 8
    Height = 13
    Caption = 'R'
  end
  object LabelFilterColorG: TLabel
    Left = 340
    Top = 176
    Width = 8
    Height = 13
    Caption = 'G'
  end
  object LabelFilterColorB: TLabel
    Left = 404
    Top = 176
    Width = 7
    Height = 13
    Caption = 'B'
  end
  object LabelFilterColor: TLabel
    Left = 184
    Top = 176
    Width = 49
    Height = 13
    Caption = 'Filter Color'
  end
  object LabelMulColorR: TLabel
    Left = 276
    Top = 216
    Width = 8
    Height = 13
    Caption = 'R'
  end
  object LabelMulColorG: TLabel
    Left = 340
    Top = 216
    Width = 8
    Height = 13
    Caption = 'G'
  end
  object LabelMulColorB: TLabel
    Left = 404
    Top = 216
    Width = 7
    Height = 13
    Caption = 'B'
  end
  object LabelMulColor: TLabel
    Left = 184
    Top = 216
    Width = 44
    Height = 13
    Caption = 'Mul Color'
  end
  object LabelHDRs: TLabel
    Left = 8
    Top = 0
    Width = 68
    Height = 13
    Caption = 'Pseudo HDRs'
  end
  object LabelCurrentHDR: TLabel
    Left = 8
    Top = 296
    Width = 100
    Height = 13
    Caption = 'Current Pseudo HDR'
  end
  object LabelBlurOffset: TLabel
    Left = 184
    Top = 64
    Width = 49
    Height = 13
    Caption = 'Blur Offset'
  end
  object LabelContrastSaturate: TLabel
    Left = 293
    Top = 312
    Width = 40
    Height = 13
    Caption = 'Saturate'
  end
  object LabelContrastBright: TLabel
    Left = 202
    Top = 312
    Width = 27
    Height = 13
    Caption = 'Bright'
  end
  object LabelBrightMax: TLabel
    Left = 384
    Top = 248
    Width = 47
    Height = 13
    Caption = 'BrightMax'
  end
  object LabelFilterStart: TLabel
    Left = 184
    Top = 248
    Width = 44
    Height = 13
    Caption = 'FilterStart'
  end
  object LabelFilterEnd: TLabel
    Left = 184
    Top = 272
    Width = 41
    Height = 13
    Caption = 'FilterEnd'
  end
  object LabelSmoothStart: TLabel
    Left = 277
    Top = 249
    Width = 58
    Height = 13
    Caption = 'SmoothStart'
  end
  object LabelSmoothEnd: TLabel
    Left = 280
    Top = 272
    Width = 55
    Height = 13
    Caption = 'SmoothEnd'
  end
  object LabelSecondHDRIndex: TLabel
    Left = 363
    Top = 6
    Width = 87
    Height = 13
    Caption = 'SecondHDRIndex'
  end
  object LabelContrastContrast: TLabel
    Left = 389
    Top = 312
    Width = 39
    Height = 13
    Caption = 'Contrast'
  end
  object LabelContrastAvgLumR: TLabel
    Left = 184
    Top = 336
    Width = 47
    Height = 13
    Caption = 'AvgLumR'
  end
  object LabelContrastAvgLumG: TLabel
    Left = 288
    Top = 336
    Width = 47
    Height = 13
    Caption = 'AvgLumG'
  end
  object LabelContrastAvgLumB: TLabel
    Left = 384
    Top = 336
    Width = 46
    Height = 13
    Caption = 'AvgLumB'
  end
  object LabelContrastAfterBlur: TLabel
    Left = 184
    Top = 360
    Width = 40
    Height = 13
    Caption = 'AfterBlur'
  end
  object LabelContrastVignetteInner: TLabel
    Left = 288
    Top = 360
    Width = 45
    Height = 13
    Caption = 'VignInner'
  end
  object LabelContrastVignetteOuter: TLabel
    Left = 384
    Top = 360
    Width = 47
    Height = 13
    Caption = 'VignOuter'
  end
  object LabelContrastVignetteAdjust: TLabel
    Left = 176
    Top = 384
    Width = 50
    Height = 13
    Caption = 'VignAdjust'
  end
  object CheckBoxEnabled: TCheckBox
    Left = 189
    Top = 5
    Width = 65
    Height = 17
    Caption = 'Enabled'
    TabOrder = 0
    OnClick = CheckBoxEnabledClick
  end
  object TrackBarBlurNumPasses: TTrackBar
    Left = 273
    Top = 88
    Width = 233
    Height = 25
    ParentShowHint = False
    Position = 1
    ShowHint = False
    TabOrder = 1
    ThumbLength = 15
    TickStyle = tsNone
    OnChange = TrackBarBlurNumPassesChange
  end
  object EditBlurNumPasses: TEdit
    Left = 505
    Top = 88
    Width = 33
    Height = 21
    TabOrder = 2
    OnChange = EditBlurNumPassesChange
  end
  object TrackBarHDRNumPasses: TTrackBar
    Left = 273
    Top = 144
    Width = 233
    Height = 25
    ParentShowHint = False
    Position = 1
    ShowHint = False
    TabOrder = 3
    ThumbLength = 15
    TickStyle = tsNone
    OnChange = TrackBarHDRNumPassesChange
  end
  object EditHDRNumPasses: TEdit
    Left = 505
    Top = 146
    Width = 33
    Height = 21
    TabOrder = 4
    OnChange = EditHDRNumPassesChange
  end
  object TrackBarBlurOpacity: TTrackBar
    Left = 273
    Top = 27
    Width = 233
    Height = 25
    Max = 256
    ParentShowHint = False
    Position = 1
    ShowHint = False
    TabOrder = 5
    ThumbLength = 15
    TickStyle = tsNone
    OnChange = TrackBarBlurOpacityChange
  end
  object EditBlurOpacity: TEdit
    Left = 505
    Top = 32
    Width = 33
    Height = 21
    TabOrder = 6
    OnChange = EditBlurOpacityChange
  end
  object TrackBarHDRIntencity: TTrackBar
    Left = 273
    Top = 113
    Width = 233
    Height = 25
    Max = 100
    ParentShowHint = False
    Position = 1
    ShowHint = False
    TabOrder = 7
    ThumbLength = 15
    TickStyle = tsNone
    OnChange = TrackBarHDRIntencityChange
  end
  object EditHDRIntencity: TEdit
    Left = 505
    Top = 112
    Width = 33
    Height = 21
    TabOrder = 8
    OnChange = EditHDRIntencityChange
  end
  object EditFilterColorR: TEdit
    Left = 292
    Top = 176
    Width = 29
    Height = 21
    TabOrder = 9
    Text = '0'
    OnChange = EditFilterColorRChange
  end
  object EditFilterColorG: TEdit
    Left = 356
    Top = 176
    Width = 29
    Height = 21
    TabOrder = 10
    Text = '0'
    OnChange = EditFilterColorRChange
  end
  object EditFilterColorB: TEdit
    Left = 420
    Top = 176
    Width = 29
    Height = 21
    TabOrder = 11
    Text = '0'
    OnChange = EditFilterColorRChange
  end
  object UpDownFilterColorR: TUpDown
    Left = 321
    Top = 176
    Width = 16
    Height = 21
    Associate = EditFilterColorR
    Max = 1024
    TabOrder = 12
  end
  object UpDownFilterColorG: TUpDown
    Left = 385
    Top = 176
    Width = 16
    Height = 21
    Associate = EditFilterColorG
    Max = 1024
    TabOrder = 13
  end
  object UpDownFilterColorB: TUpDown
    Left = 449
    Top = 176
    Width = 16
    Height = 21
    Associate = EditFilterColorB
    Max = 1024
    TabOrder = 14
  end
  object ButtonFilterColorCustom: TButton
    Left = 512
    Top = 176
    Width = 22
    Height = 25
    Caption = '...'
    TabOrder = 15
    OnClick = ButtonFilterColorCustomClick
  end
  object PanelFilterColorView: TPanel
    Left = 469
    Top = 168
    Width = 33
    Height = 33
    TabOrder = 16
  end
  object EditMulColorR: TEdit
    Left = 292
    Top = 216
    Width = 29
    Height = 21
    TabOrder = 17
    Text = '0'
    OnChange = EditMulColorRChange
  end
  object EditMulColorG: TEdit
    Left = 356
    Top = 216
    Width = 29
    Height = 21
    TabOrder = 18
    Text = '0'
    OnChange = EditMulColorRChange
  end
  object EditMulColorB: TEdit
    Left = 420
    Top = 216
    Width = 29
    Height = 21
    TabOrder = 19
    Text = '0'
    OnChange = EditMulColorRChange
  end
  object UpDownMulColorR: TUpDown
    Left = 321
    Top = 216
    Width = 16
    Height = 21
    Associate = EditMulColorR
    Max = 2048
    TabOrder = 20
  end
  object UpDownMulColorG: TUpDown
    Left = 385
    Top = 216
    Width = 16
    Height = 21
    Associate = EditMulColorG
    Max = 2048
    TabOrder = 21
  end
  object UpDownMulColorB: TUpDown
    Left = 449
    Top = 216
    Width = 16
    Height = 21
    Associate = EditMulColorB
    Max = 2048
    TabOrder = 22
  end
  object ButtonMulColorCustom: TButton
    Left = 509
    Top = 216
    Width = 25
    Height = 25
    Caption = '...'
    TabOrder = 23
    OnClick = ButtonMulColorCustomClick
  end
  object PanelMulColorView: TPanel
    Left = 469
    Top = 208
    Width = 33
    Height = 33
    TabOrder = 24
  end
  object ListBoxHDRs: TListBox
    Left = 8
    Top = 16
    Width = 161
    Height = 249
    ItemHeight = 13
    TabOrder = 25
    OnClick = ListBoxHDRsClick
  end
  object ComboBoxCurrentHDR: TComboBox
    Left = 8
    Top = 312
    Width = 161
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 26
    OnChange = ComboBoxCurrentHDRChange
  end
  object ButtonAddHDR: TButton
    Left = 64
    Top = 272
    Width = 41
    Height = 17
    Caption = 'Add'
    TabOrder = 27
    OnClick = ButtonAddHDRClick
  end
  object ButtonRemoveHDR: TButton
    Left = 120
    Top = 272
    Width = 49
    Height = 17
    Caption = 'Remove'
    TabOrder = 28
    OnClick = ButtonRemoveHDRClick
  end
  object ButtonOpen: TButton
    Left = 8
    Top = 411
    Width = 73
    Height = 25
    Caption = 'Open ...'
    TabOrder = 29
    OnClick = ButtonOpenClick
  end
  object ButtonSave: TButton
    Left = 96
    Top = 411
    Width = 75
    Height = 25
    Caption = 'Save As ...'
    TabOrder = 30
    OnClick = ButtonSaveClick
  end
  object TrackBarBlurOffset: TTrackBar
    Left = 273
    Top = 59
    Width = 233
    Height = 25
    ParentShowHint = False
    Position = 1
    ShowHint = False
    TabOrder = 31
    ThumbLength = 15
    TickStyle = tsNone
    OnChange = TrackBarBlurOffsetChange
  end
  object EditBlurOffset: TEdit
    Left = 505
    Top = 64
    Width = 33
    Height = 21
    TabOrder = 32
    OnChange = EditBlurOffsetChange
  end
  object EditBrightMax: TEdit
    Left = 432
    Top = 248
    Width = 41
    Height = 21
    TabOrder = 33
    OnChange = EditBrightMaxChange
  end
  object EditFilterStart: TEdit
    Left = 232
    Top = 248
    Width = 41
    Height = 21
    TabOrder = 34
    OnChange = EditFilterStartChange
  end
  object EditFilterEnd: TEdit
    Left = 232
    Top = 272
    Width = 41
    Height = 21
    TabOrder = 35
    OnChange = EditFilterEndChange
  end
  object EditSmoothStart: TEdit
    Left = 336
    Top = 248
    Width = 41
    Height = 21
    TabOrder = 36
    OnChange = EditSmoothStartChange
  end
  object EditSmoothEnd: TEdit
    Left = 336
    Top = 272
    Width = 41
    Height = 21
    TabOrder = 37
    OnChange = EditSmoothEndChange
  end
  object CheckBoxContrastEnabled: TCheckBox
    Left = 480
    Top = 312
    Width = 65
    Height = 17
    Caption = 'Contrast'
    TabOrder = 38
    OnClick = CheckBoxContrastEnabledClick
  end
  object CheckBoxTwoSideHDREnabled: TCheckBox
    Left = 267
    Top = 5
    Width = 89
    Height = 17
    Caption = 'TwoSideHDR'
    TabOrder = 39
    OnClick = CheckBoxTwoSideHDREnabledClick
  end
  object EditSecondHDRIndex: TEdit
    Left = 459
    Top = 5
    Width = 41
    Height = 21
    TabOrder = 40
    OnChange = EditSecondHDRIndexChange
  end
  object ButtonDOFSettings: TButton
    Left = 464
    Top = 408
    Width = 75
    Height = 25
    Caption = 'DOF ...'
    TabOrder = 41
    OnClick = ButtonDOFSettingsClick
  end
  object EditContrastBright: TEdit
    Left = 232
    Top = 312
    Width = 41
    Height = 21
    TabOrder = 42
    OnChange = EditContrastBrightChange
  end
  object EditContrastSaturate: TEdit
    Left = 336
    Top = 312
    Width = 41
    Height = 21
    TabOrder = 43
    OnChange = EditContrastSaturateChange
  end
  object EditContrastContrast: TEdit
    Left = 432
    Top = 312
    Width = 41
    Height = 21
    TabOrder = 44
    OnChange = EditContrastContrastChange
  end
  object EditContrastAvgLumR: TEdit
    Left = 232
    Top = 336
    Width = 41
    Height = 21
    TabOrder = 45
    OnChange = EditContrastAvgLumRChange
  end
  object EditContrastAvgLumG: TEdit
    Left = 336
    Top = 336
    Width = 41
    Height = 21
    TabOrder = 46
    OnChange = EditContrastAvgLumGChange
  end
  object EditContrastAvgLumB: TEdit
    Left = 432
    Top = 336
    Width = 41
    Height = 21
    TabOrder = 47
    OnChange = EditContrastAvgLumBChange
  end
  object ButtonGammaCorrection: TButton
    Left = 384
    Top = 408
    Width = 75
    Height = 25
    Caption = 'Gamma ...'
    TabOrder = 48
    OnClick = ButtonGammaCorrectionClick
  end
  object ButtonReloadShaderLib: TButton
    Left = 184
    Top = 411
    Width = 99
    Height = 25
    Caption = 'Reload Shaders'
    TabOrder = 49
    OnClick = ButtonReloadShaderLibClick
  end
  object EditContrastAfterBlur: TEdit
    Left = 232
    Top = 360
    Width = 41
    Height = 21
    TabOrder = 50
    OnChange = EditContrastAfterBlurChange
  end
  object EditContrastVignetteInner: TEdit
    Left = 336
    Top = 360
    Width = 41
    Height = 21
    TabOrder = 51
    OnChange = EditContrastVignetteInnerChange
  end
  object EditContrastVignetteOuter: TEdit
    Left = 432
    Top = 360
    Width = 41
    Height = 21
    TabOrder = 52
    OnChange = EditContrastVignetteOuterChange
  end
  object EditContrastVignetteAdjust: TEdit
    Left = 232
    Top = 384
    Width = 41
    Height = 21
    TabOrder = 53
    OnChange = EditContrastVignetteAdjustChange
  end
  object ColorDialogAll: TColorDialog
    Left = 504
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 408
  end
  object SaveDialog: TSaveDialog
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 96
    Top = 408
  end
end
