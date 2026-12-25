object FormCapture: TFormCapture
  Left = 679
  Top = 46
  BorderIcons = [biSystemMenu]
  BorderStyle = bsToolWindow
  Caption = 'FormCapture'
  ClientHeight = 194
  ClientWidth = 554
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButtonCaptureStart: TSpeedButton
    Left = 247
    Top = 8
    Width = 130
    Height = 22
    AllowAllUp = True
    GroupIndex = 1
    Caption = 'Start Capturing'
    OnClick = SpeedButtonCaptureStartClick
  end
  object LabelCaptureDestRoot: TLabel
    Left = 247
    Top = 35
    Width = 112
    Height = 13
    Caption = 'Capture destination root'
  end
  object SpeedButtonCaptureSelectDestRoot: TSpeedButton
    Left = 524
    Top = 51
    Width = 20
    Height = 17
    Caption = '...'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Spacing = 0
    OnClick = SpeedButtonCaptureSelectDestRootClick
  end
  object SpeedButtonCapturePause: TSpeedButton
    Left = 496
    Top = 8
    Width = 49
    Height = 22
    AllowAllUp = True
    GroupIndex = 2
    Caption = 'Pause'
    OnClick = SpeedButtonCapturePauseClick
  end
  object CapturingGauge: TGauge
    Left = 384
    Top = 10
    Width = 105
    Height = 19
    Progress = 0
  end
  object LabelObjectsInfoCount: TLabel
    Left = 328
    Top = 160
    Width = 6
    Height = 13
    Caption = '0'
  end
  object LabelObjectsMaskCount: TLabel
    Left = 464
    Top = 160
    Width = 6
    Height = 13
    Caption = '0'
  end
  object GroupBoxCaptureFormat: TGroupBox
    Left = 7
    Top = 3
    Width = 230
    Height = 166
    Caption = 'Capture Format'
    TabOrder = 0
    object LabelCaptureFrameRate: TLabel
      Left = 8
      Top = 74
      Width = 55
      Height = 13
      Caption = 'Frame Rate'
    end
    object LabelCaptureScale: TLabel
      Left = 8
      Top = 98
      Width = 50
      Height = 13
      Caption = 'Scale Size'
    end
    object SpinEditCaptureFrameRate: TSpinEdit
      Left = 96
      Top = 69
      Width = 121
      Height = 22
      MaxValue = 100
      MinValue = -1
      TabOrder = 0
      Value = 25
    end
    object CheckBoxCaptureGUI: TCheckBox
      Left = 8
      Top = 124
      Width = 150
      Height = 17
      Caption = 'Capture GUI'
      Checked = True
      State = cbChecked
      TabOrder = 1
    end
    object CheckBoxUseBatchFile: TCheckBox
      Left = 8
      Top = 144
      Width = 150
      Height = 17
      Caption = 'Use batch file'
      TabOrder = 2
    end
    object SpinEditCaptureJpegQuality: TSpinEdit
      Left = 96
      Top = 43
      Width = 121
      Height = 22
      MaxValue = 100
      MinValue = 1
      TabOrder = 3
      Value = 100
    end
    object RadioButtonCaptureAsJpeg: TRadioButton
      Left = 8
      Top = 46
      Width = 80
      Height = 17
      Caption = 'As Jpeg'
      TabOrder = 4
      OnClick = RadioButtonCaptureAsJpegClick
    end
    object RadioButtonCaptureAsBitmap: TRadioButton
      Left = 8
      Top = 19
      Width = 80
      Height = 17
      Caption = 'As bitmaps'
      Checked = True
      TabOrder = 5
      TabStop = True
      OnClick = RadioButtonCaptureAsBitmapClick
    end
    object SpinEditCaptureScale: TSpinEdit
      Left = 96
      Top = 93
      Width = 121
      Height = 22
      MaxValue = 100
      MinValue = 10
      TabOrder = 6
      Value = 100
    end
    object ButtonSnapshot: TButton
      Left = 141
      Top = 128
      Width = 75
      Height = 25
      Caption = 'Snapshot'
      TabOrder = 7
      OnClick = ButtonSnapshotClick
    end
  end
  object StaticTextCaptureDestRoot: TStaticText
    Left = 247
    Top = 51
    Width = 275
    Height = 17
    AutoSize = False
    BorderStyle = sbsSingle
    TabOrder = 1
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 176
    Width = 554
    Height = 18
    Panels = <
      item
        Text = '1'
        Width = 120
      end
      item
        Text = '2'
        Width = 120
      end
      item
        Text = ' press start'
        Width = 150
      end
      item
        Width = 50
      end>
  end
  object CheckBoxCapturingAutoPause: TCheckBox
    Left = 248
    Top = 74
    Width = 177
    Height = 17
    Caption = 'AutoPause Disk free space (MB)'
    TabOrder = 3
  end
  object SpinEditCaptureFreeDiskSpace: TSpinEdit
    Left = 440
    Top = 71
    Width = 105
    Height = 22
    MaxValue = 0
    MinValue = 0
    TabOrder = 4
    Value = 100
  end
  object CheckBoxLinearDepth: TCheckBox
    Left = 248
    Top = 96
    Width = 49
    Height = 17
    Caption = 'Depth'
    TabOrder = 5
  end
  object CheckBoxDiffuse: TCheckBox
    Left = 304
    Top = 96
    Width = 57
    Height = 17
    Caption = 'Diffuse'
    TabOrder = 6
  end
  object CheckBoxCameraInfo: TCheckBox
    Left = 248
    Top = 120
    Width = 81
    Height = 17
    Caption = 'Camera info'
    TabOrder = 7
  end
  object CheckBoxObjectsInfo: TCheckBox
    Left = 248
    Top = 136
    Width = 81
    Height = 17
    Caption = 'Objects info'
    TabOrder = 8
  end
  object ButtonObjectsInfoGetSelected: TButton
    Left = 248
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Get selected'
    TabOrder = 9
    OnClick = ButtonObjectsInfoGetSelectedClick
  end
  object CheckBoxObjectsMask: TCheckBox
    Left = 384
    Top = 136
    Width = 89
    Height = 17
    Caption = 'Objects mask'
    TabOrder = 10
  end
  object ButtonObjectsMaskGetSelected: TButton
    Left = 384
    Top = 152
    Width = 75
    Height = 25
    Caption = 'Get selected'
    TabOrder = 11
    OnClick = ButtonObjectsMaskGetSelectedClick
  end
  object CheckBoxLight: TCheckBox
    Left = 360
    Top = 96
    Width = 49
    Height = 17
    Caption = 'Light'
    TabOrder = 12
  end
  object CheckBoxLightNoShadow: TCheckBox
    Left = 408
    Top = 96
    Width = 105
    Height = 17
    Caption = 'Light(NoShadow)'
    TabOrder = 13
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'map'
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 144
    Top = 15
  end
end
