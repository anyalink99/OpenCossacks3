object FormAmbientSound: TFormAmbientSound
  Left = 317
  Top = 104
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsToolWindow
  Caption = 'FormAmbientSound'
  ClientHeight = 596
  ClientWidth = 489
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 489
    Height = 289
    Align = alTop
  end
  object LabelAmbientSound: TLabel
    Left = 168
    Top = 8
    Width = 80
    Height = 13
    Caption = 'Sounds in thread'
  end
  object LabelSoundLibrarySounds: TLabel
    Left = 328
    Top = 7
    Width = 61
    Height = 13
    Caption = 'Sound library'
  end
  object LabelAmbientThreads: TLabel
    Left = 8
    Top = 8
    Width = 76
    Height = 13
    Caption = 'Ambient threads'
  end
  object ButtonSoundAdd: TSpeedButton
    Left = 253
    Top = 6
    Width = 32
    Height = 17
    Caption = '<<--'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Layout = blGlyphTop
    ParentFont = False
    OnClick = ButtonSoundAddClick
  end
  object ButtonSoundRemove: TSpeedButton
    Left = 285
    Top = 6
    Width = 32
    Height = 17
    Caption = '-->>'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Layout = blGlyphTop
    ParentFont = False
    OnClick = ButtonSoundRemoveClick
  end
  object ButtonSoundLibraryEdit: TSpeedButton
    Left = 405
    Top = 6
    Width = 76
    Height = 17
    Caption = 'Edit Library'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    ParentFont = False
    OnClick = ButtonSoundLibraryEditClick
  end
  object ListBoxThreadSounds: TListBox
    Left = 168
    Top = 24
    Width = 153
    Height = 257
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 0
    OnClick = ListBoxThreadSoundsClick
    OnDblClick = ButtonSoundRemoveClick
  end
  object ListBoxSoundLibrarySamples: TListBox
    Left = 328
    Top = 24
    Width = 153
    Height = 257
    ItemHeight = 13
    TabOrder = 1
    OnDblClick = ButtonSoundAddClick
  end
  object ListBoxAmbientThreads: TListBox
    Left = 8
    Top = 24
    Width = 153
    Height = 217
    ItemHeight = 13
    TabOrder = 2
    OnClick = ListBoxAmbientThreadsClick
  end
  object ButtonAddThread: TButton
    Left = 7
    Top = 243
    Width = 154
    Height = 19
    Caption = 'Add Thread'
    TabOrder = 3
    OnClick = ButtonAddThreadClick
  end
  object ButtonRemoveThread: TButton
    Left = 7
    Top = 262
    Width = 154
    Height = 19
    Caption = 'Remove Thread'
    TabOrder = 4
    OnClick = ButtonRemoveThreadClick
  end
  object PanelThreadOptions: TPanel
    Left = 0
    Top = 289
    Width = 489
    Height = 307
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 5
    object PanelThread: TPanel
      Left = 0
      Top = 0
      Width = 241
      Height = 307
      Align = alLeft
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 0
      object LabelThreadPriority: TLabel
        Left = 12
        Top = 70
        Width = 106
        Height = 13
        Caption = 'Thread Volume Priority'
      end
      object LabelThreadName: TLabel
        Left = 12
        Top = 24
        Width = 63
        Height = 13
        Caption = 'Thread name'
      end
      object LabelThreadActiveSound: TLabel
        Left = 12
        Top = 114
        Width = 98
        Height = 13
        Caption = 'Thread ActiveSound'
      end
      object SpeedButtonThreadSelActiveSound: TSpeedButton
        Left = 120
        Top = 112
        Width = 89
        Height = 16
        Caption = 'Select'
        OnClick = SpeedButtonThreadSelActiveSoundClick
      end
      object LabelLowRange: TLabel
        Left = 16
        Top = 261
        Width = 55
        Height = 13
        Caption = 'Low Range'
      end
      object LabelHighRange: TLabel
        Left = 16
        Top = 283
        Width = 57
        Height = 13
        Caption = 'High Range'
      end
      object StaticText1: TStaticText
        Left = 1
        Top = 1
        Width = 239
        Height = 17
        Align = alTop
        BorderStyle = sbsSunken
        Caption = '    Current thread options'
        Color = clSilver
        ParentColor = False
        TabOrder = 0
      end
      object EditThreadPriority: TSpinEdit
        Left = 37
        Top = 86
        Width = 170
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 0
        OnChange = EditThreadPriorityChange
      end
      object CheckBoxThreadPlaying: TCheckBox
        Left = 10
        Top = 167
        Width = 95
        Height = 17
        Caption = 'Thread Playing'
        TabOrder = 2
        OnClick = CheckBoxThreadPlayingClick
      end
      object CheckBoxThreadPause: TCheckBox
        Left = 10
        Top = 191
        Width = 100
        Height = 17
        Caption = 'Thread Pause'
        TabOrder = 3
        OnClick = CheckBoxThreadPauseClick
      end
      object CheckBoxThreadMute: TCheckBox
        Left = 10
        Top = 215
        Width = 100
        Height = 17
        Caption = 'Thread Mute'
        TabOrder = 4
        OnClick = CheckBoxThreadMuteClick
      end
      object CheckBoxThreadLoopMode: TCheckBox
        Left = 121
        Top = 215
        Width = 100
        Height = 17
        Caption = 'Thread Loop'
        TabOrder = 5
        OnClick = CheckBoxThreadLoopModeClick
      end
      object EditThreadName: TEdit
        Left = 37
        Top = 43
        Width = 170
        Height = 21
        TabOrder = 6
        Text = 'EditThreadName'
        OnExit = EditThreadNameExit
        OnKeyPress = EditThreadNameKeyPress
      end
      object CheckBoxThreadDeferredDestroy: TCheckBox
        Left = 121
        Top = 167
        Width = 116
        Height = 17
        Caption = 'Deferred Destroying'
        TabOrder = 7
        OnClick = CheckBoxThreadDeferredDestroyClick
      end
      object StaticTextThreadActiveSound: TStaticText
        Left = 37
        Top = 131
        Width = 170
        Height = 17
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'StaticTextThreadActiveSound'
        TabOrder = 8
      end
      object CheckBoxUseRange: TCheckBox
        Left = 10
        Top = 239
        Width = 100
        Height = 17
        Caption = 'Use Range '
        TabOrder = 9
        OnClick = CheckBoxUseRangeClick
      end
      object EditLowRange: TEdit
        Left = 104
        Top = 257
        Width = 121
        Height = 21
        Hint = 'Press Ctrl+LButton to get current height'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 10
        Text = '0'
        OnChange = EditLowRangeChange
        OnKeyPress = EditFloatPress
        OnMouseUp = EditLowRangeMouseUp
      end
      object EditHighRange: TEdit
        Left = 104
        Top = 279
        Width = 121
        Height = 21
        Hint = 'Press Ctrl+LButton to get current height'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 11
        Text = '0'
        OnChange = EditHighRangeChange
        OnKeyPress = EditFloatPress
        OnMouseUp = EditLowRangeMouseUp
      end
    end
    object PanelThreadSound: TPanel
      Left = 241
      Top = 0
      Width = 248
      Height = 307
      Align = alClient
      BevelInner = bvLowered
      BevelOuter = bvNone
      TabOrder = 1
      object LabelThreadSoundDelay: TLabel
        Left = 12
        Top = 32
        Width = 90
        Height = 13
        Caption = 'Sound Delay (sec.)'
      end
      object LabelThreadSoundVolume: TLabel
        Left = 12
        Top = 149
        Width = 69
        Height = 13
        Caption = 'Sound Volume'
      end
      object LabelThreadSoundVolumeValue: TLabel
        Left = 92
        Top = 149
        Width = 26
        Height = 13
        Caption = '100%'
      end
      object LabelThreadSoundFrequency: TLabel
        Left = 12
        Top = 89
        Width = 50
        Height = 13
        Caption = 'Frequency'
      end
      object Bevel2: TBevel
        Left = 1
        Top = 272
        Width = 246
        Height = 34
        Align = alBottom
        Shape = bsTopLine
        Style = bsRaised
      end
      object StaticText2: TStaticText
        Left = 1
        Top = 1
        Width = 246
        Height = 17
        Align = alTop
        BorderStyle = sbsSunken
        Caption = '    Current thread-sound options'
        Color = clSilver
        ParentColor = False
        TabOrder = 0
      end
      object EditThreadSoundDelay: TEdit
        Left = 37
        Top = 56
        Width = 170
        Height = 21
        TabOrder = 1
        Text = '0.0'
        OnChange = EditThreadSoundDelayChange
        OnKeyPress = EditFloatPress
      end
      object EditThreadSoundVolume: TTrackBar
        Left = 31
        Top = 169
        Width = 182
        Height = 25
        Max = 100
        Position = 50
        TabOrder = 2
        ThumbLength = 15
        TickStyle = tsManual
        OnChange = EditThreadSoundVolumeChange
      end
      object EditThreadSoundFrequency: TSpinEdit
        Left = 37
        Top = 112
        Width = 170
        Height = 22
        MaxLength = 5
        MaxValue = 99999
        MinValue = -1
        TabOrder = 3
        Value = 1
        OnChange = EditThreadSoundFrequencyChange
      end
      object ButtonExprort: TButton
        Left = 95
        Top = 278
        Width = 75
        Height = 25
        Caption = 'Exprort'
        TabOrder = 4
        OnClick = ButtonExprortClick
      end
      object ButtonImport: TButton
        Left = 169
        Top = 278
        Width = 75
        Height = 25
        Caption = 'Import'
        TabOrder = 5
        OnClick = ButtonImportClick
      end
    end
  end
  object OpenDialog: TOpenDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 16
    Top = 32
  end
  object SaveDialog: TSaveDialog
    Filter = 'All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 32
  end
end
