object FormPFXTracer: TFormPFXTracer
  Left = 400
  Top = 1
  BorderStyle = bsToolWindow
  Caption = 'FormPFXTracer'
  ClientHeight = 714
  ClientWidth = 605
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  DesignSize = (
    605
    714)
  PixelsPerInch = 96
  TextHeight = 13
  object LabelMaxPoints: TLabel
    Left = 8
    Top = 8
    Width = 52
    Height = 13
    Caption = 'Max Points'
  end
  object LabelMinStep: TLabel
    Left = 328
    Top = 32
    Width = 42
    Height = 13
    Caption = 'Min Step'
  end
  object LabelOffset: TLabel
    Left = 8
    Top = 32
    Width = 28
    Height = 13
    Caption = 'Offset'
  end
  object SpeedButtonOffset: TSpeedButton
    Left = 238
    Top = 28
    Width = 23
    Height = 21
    Caption = '...'
    OnClick = SpeedButtonOffsetClick
  end
  object LabelFXRenderMode: TLabel
    Left = 328
    Top = 8
    Width = 75
    Height = 13
    Caption = 'FXRenderMode'
  end
  object LabelUpVector: TLabel
    Left = 328
    Top = 56
    Width = 48
    Height = 13
    Caption = 'Up normal'
  end
  object SpeedButtonUpVector: TSpeedButton
    Left = 576
    Top = 52
    Width = 23
    Height = 21
    Caption = '...'
    OnClick = SpeedButtonUpVectorClick
  end
  object LabelUpVectorCameraFactor: TLabel
    Left = 328
    Top = 80
    Width = 111
    Height = 13
    Caption = 'UpVectorCameraFactor'
  end
  object LabelMaterialName: TLabel
    Left = 8
    Top = 56
    Width = 68
    Height = 13
    Caption = 'Material Name'
  end
  object SpeedButtonAddPreset: TSpeedButton
    Left = 494
    Top = 490
    Width = 105
    Height = 22
    Anchors = [akRight, akBottom]
    Caption = 'Add life preset'
    OnClick = SpeedButtonAddPresetClick
  end
  object SpeedButtonDeletePreset: TSpeedButton
    Left = 8
    Top = 490
    Width = 105
    Height = 22
    Anchors = [akLeft, akBottom]
    Caption = 'Delete preset'
    OnClick = SpeedButtonDeletePresetClick
  end
  object LabelMatScrollSpeed: TLabel
    Left = 8
    Top = 79
    Width = 75
    Height = 13
    Caption = 'MatScrollSpeed'
  end
  object LabelFrequency: TLabel
    Left = 328
    Top = 103
    Width = 50
    Height = 13
    Caption = 'Frequency'
  end
  object LabelLineWidth: TLabel
    Left = 8
    Top = 103
    Width = 48
    Height = 13
    Caption = 'Line width'
  end
  object LabelSmoothAlphaStartLength: TLabel
    Left = 8
    Top = 132
    Width = 127
    Height = 13
    Caption = 'Smooth Alpha Start Length'
  end
  object LabelSmoothAlphaEndLength: TLabel
    Left = 328
    Top = 132
    Width = 124
    Height = 13
    Caption = 'Smooth Alpha End Length'
  end
  object ButtonApply: TButton
    Left = 496
    Top = 686
    Width = 103
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = 'Apply'
    TabOrder = 0
    OnClick = ButtonApplyClick
  end
  object EditMaxPoints: TEdit
    Left = 112
    Top = 4
    Width = 150
    Height = 21
    TabOrder = 1
    Text = 'EditMaxPoints'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMinStep: TEdit
    Left = 448
    Top = 28
    Width = 150
    Height = 21
    TabOrder = 2
    Text = 'EditMinStep'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditOffset: TEdit
    Left = 112
    Top = 28
    Width = 125
    Height = 21
    ReadOnly = True
    TabOrder = 3
    Text = 'EditOffset'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object ComboBoxFXMode: TComboBox
    Left = 448
    Top = 4
    Width = 150
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 4
    OnChange = EditDispersionFrequencyChange
  end
  object CheckBoxAutoDivideParticle: TCheckBox
    Left = 398
    Top = 689
    Width = 89
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'AutoDivide'
    TabOrder = 5
  end
  object CheckBoxRayCast: TCheckBox
    Left = 8
    Top = 689
    Width = 65
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Raycast'
    TabOrder = 6
  end
  object EditUpVector: TEdit
    Left = 448
    Top = 52
    Width = 125
    Height = 21
    ReadOnly = True
    TabOrder = 7
    Text = 'EditUpVector'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditUpVectorCameraFactor: TEdit
    Left = 448
    Top = 76
    Width = 150
    Height = 21
    TabOrder = 8
    Text = 'EditUpVectorCameraFactor'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditMaterialName: TEdit
    Left = 112
    Top = 52
    Width = 150
    Height = 21
    TabOrder = 9
    Text = 'EditMaterialName'
    OnChange = EditDispersionFrequencyChange
  end
  object CheckBoxRepeatable: TCheckBox
    Left = 142
    Top = 689
    Width = 81
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Repeatable'
    TabOrder = 10
  end
  object CheckBoxUseSorting: TCheckBox
    Left = 226
    Top = 689
    Width = 81
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Use sorting'
    TabOrder = 11
  end
  object CheckBoxWriteZ: TCheckBox
    Left = 77
    Top = 689
    Width = 65
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'WriteZ'
    TabOrder = 12
  end
  object PageControlPresets: TPageControl
    Left = 8
    Top = 511
    Width = 591
    Height = 173
    Anchors = [akLeft, akRight, akBottom]
    TabOrder = 13
  end
  object EditMatScrollSpeed: TEdit
    Left = 112
    Top = 75
    Width = 150
    Height = 21
    TabOrder = 14
    Text = 'EditMatScrollSpeed'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditFrequency: TEdit
    Left = 448
    Top = 99
    Width = 150
    Height = 21
    TabOrder = 15
    Text = 'EditFrequency'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditLineWidth: TEdit
    Left = 111
    Top = 99
    Width = 150
    Height = 21
    TabOrder = 16
    Text = 'EditLineWidth'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object GroupBoxDispersion: TGroupBox
    Left = 8
    Top = 254
    Width = 593
    Height = 233
    Caption = 'Dispersion'
    TabOrder = 17
    DesignSize = (
      593
      233)
    object LabelDispersionFreq: TLabel
      Left = 317
      Top = 47
      Width = 50
      Height = 13
      Caption = 'Frequency'
    end
    object LabelDispersionOffset: TLabel
      Left = 317
      Top = 17
      Width = 28
      Height = 13
      Caption = 'Offset'
    end
    object SpeedButtonDispersionOffset: TSpeedButton
      Left = 561
      Top = 13
      Width = 23
      Height = 21
      Caption = '...'
      OnClick = SpeedButtonDispersionOffsetClick
    end
    object LabelDispersionMatScrollSpeed: TLabel
      Left = 16
      Top = 17
      Width = 75
      Height = 13
      Caption = 'MatScrollSpeed'
    end
    object LabelDispersionLineWidth: TLabel
      Left = 16
      Top = 47
      Width = 48
      Height = 13
      Caption = 'Line width'
    end
    object LabelDispersionPhaseOffset: TLabel
      Left = 16
      Top = 71
      Width = 58
      Height = 13
      Caption = 'PhaseOffset'
    end
    object LabelDispersionMatOffset: TLabel
      Left = 318
      Top = 71
      Width = 78
      Height = 13
      Caption = 'Mat Scroll Offset'
    end
    inline FramePFXTraceParticlePresetDispersion: TFramePFXTraceParticlePreset
      Left = 11
      Top = 95
      Width = 574
      Height = 132
      Anchors = [akLeft, akBottom]
      TabOrder = 0
    end
    object EditDispersionFrequency: TEdit
      Left = 423
      Top = 43
      Width = 159
      Height = 21
      TabOrder = 1
      Text = 'EditDispersionFrequency'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
    object EditDispersionOffset: TEdit
      Left = 423
      Top = 13
      Width = 134
      Height = 21
      ReadOnly = True
      TabOrder = 2
      Text = 'EditDispersionOffset'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
    object EditDispersionMatScrollSpeed: TEdit
      Left = 120
      Top = 13
      Width = 150
      Height = 21
      TabOrder = 3
      Text = 'EditDispersionMatScrollSpeed'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
    object EditDispersionLineWidth: TEdit
      Left = 119
      Top = 43
      Width = 150
      Height = 21
      TabOrder = 4
      Text = 'EditDispersionLineWidth'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
    object EditDispersionPhaseOffset: TEdit
      Left = 119
      Top = 67
      Width = 150
      Height = 21
      TabOrder = 5
      Text = 'EditDispersionPhaseOffset'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
    object EditDispersionMatOffset: TEdit
      Left = 423
      Top = 67
      Width = 159
      Height = 21
      TabOrder = 6
      Text = 'EditDispersionMatOffset'
      OnChange = EditDispersionFrequencyChange
      OnKeyPress = EditFloatKeyPress
    end
  end
  object EditSmoothAlphaStartLength: TEdit
    Left = 147
    Top = 128
    Width = 114
    Height = 21
    TabOrder = 18
    Text = 'EditSmoothAlphaStartLength'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  object EditSmoothAlphaEndLength: TEdit
    Left = 466
    Top = 128
    Width = 133
    Height = 21
    TabOrder = 19
    Text = 'EditSmoothAlphaEndLength'
    OnChange = EditDispersionFrequencyChange
    OnKeyPress = EditFloatKeyPress
  end
  inline RColorEditorSmoothAlphaStartColor: TRColorEditor
    Left = 8
    Top = 155
    Width = 289
    Height = 95
    AutoSize = True
    TabOrder = 20
  end
  inline RColorEditorSmoothAlphaEndColor: TRColorEditor
    Left = 313
    Top = 155
    Width = 289
    Height = 95
    AutoSize = True
    TabOrder = 21
  end
  object CheckBoxUseInternSorting: TCheckBox
    Left = 306
    Top = 689
    Width = 81
    Height = 17
    Anchors = [akLeft, akBottom]
    Caption = 'Intern sorting'
    TabOrder = 22
  end
end
