object GUIEditor: TGUIEditor
  Left = 828
  Top = 69
  BorderStyle = bsToolWindow
  Caption = 'FormGuiEditor'
  ClientHeight = 631
  ClientWidth = 346
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object PageControlSetup: TPageControl
    Left = 0
    Top = 89
    Width = 346
    Height = 501
    ActivePage = TabSheet1
    Align = alClient
    HotTrack = True
    Style = tsButtons
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'GUI States'
      object LabelStateCreateGUI: TLabel
        Left = 8
        Top = 1
        Width = 50
        Height = 13
        Caption = 'CreateGUI'
      end
      object LabelStateDestroyGUI: TLabel
        Left = 8
        Top = 41
        Width = 55
        Height = 13
        Caption = 'DestroyGUI'
      end
      object LabelStateUpdateGUI: TLabel
        Left = 8
        Top = 81
        Width = 54
        Height = 13
        Caption = 'UpdateGUI'
      end
      object LabelStateOnPressGUI: TLabel
        Left = 8
        Top = 121
        Width = 59
        Height = 13
        Caption = 'OnPressGUI'
      end
      object LabelStateOnUnPressGUI: TLabel
        Left = 176
        Top = 121
        Width = 73
        Height = 13
        Caption = 'OnUnPressGUI'
      end
      object LabelStateProgressGUI: TLabel
        Left = 176
        Top = 1
        Width = 60
        Height = 13
        Caption = 'ProgressGUI'
      end
      object LabelStateResizeGUI: TLabel
        Left = 176
        Top = 41
        Width = 51
        Height = 13
        Caption = 'ResizeGUI'
      end
      object LabelProgressInterval: TLabel
        Left = 176
        Top = 81
        Width = 76
        Height = 13
        Caption = 'ProgressInterval'
      end
      object LabelStateOnMouseEnterGUI: TLabel
        Left = 8
        Top = 206
        Width = 90
        Height = 13
        Caption = 'OnMouseEnterGUI'
      end
      object LabelStateOnMouseLeaveGUI: TLabel
        Left = 176
        Top = 206
        Width = 95
        Height = 13
        Caption = 'OnMouseLeaveGUI'
      end
      object LabelStateOnEndSelection: TLabel
        Left = 176
        Top = 330
        Width = 77
        Height = 13
        Caption = 'OnEndSelection'
      end
      object LabelStateOnBeginSelection: TLabel
        Left = 8
        Top = 289
        Width = 85
        Height = 13
        Caption = 'OnBeginSelection'
      end
      object LabelStateOnProcessSelection: TLabel
        Left = 8
        Top = 330
        Width = 96
        Height = 13
        Caption = 'OnProcessSelection'
      end
      object LabelStateOnKeyDown: TLabel
        Left = 176
        Top = 288
        Width = 60
        Height = 13
        Caption = 'OnKeyDown'
      end
      object LabelStateOnHintGUI: TLabel
        Left = 8
        Top = 247
        Width = 52
        Height = 13
        Caption = 'OnHintGUI'
      end
      object LabelStateOnMouseMove: TLabel
        Left = 176
        Top = 247
        Width = 73
        Height = 13
        Caption = 'OnMouseMove'
      end
      object LabelStateOnCmdExecute: TLabel
        Left = 8
        Top = 376
        Width = 74
        Height = 13
        Caption = 'OnCmdExecute'
      end
      object LabelStateOnChange: TLabel
        Left = 176
        Top = 424
        Width = 51
        Height = 13
        Caption = 'OnChange'
      end
      object LabelStateOnClick: TLabel
        Left = 8
        Top = 162
        Width = 37
        Height = 13
        Caption = 'OnClick'
      end
      object LabelStateOnGUIHookEvent: TLabel
        Left = 176
        Top = 162
        Width = 87
        Height = 13
        Caption = 'OnGUIHookEvent'
      end
      object LabelStateOnLanChange: TLabel
        Left = 8
        Top = 426
        Width = 94
        Height = 13
        Caption = 'StateOnLanChange'
      end
      object LabelStateOnBeforeCmdExecute: TLabel
        Left = 176
        Top = 376
        Width = 105
        Height = 13
        Caption = 'OnCmdBeforeExecute'
      end
      object EditStateCreateGUI: TEdit
        Left = 8
        Top = 17
        Width = 153
        Height = 21
        TabOrder = 0
        OnChange = EditStateCreateGUIChange
      end
      object EditStateDestroyGUI: TEdit
        Left = 8
        Top = 57
        Width = 153
        Height = 21
        TabOrder = 1
        OnChange = EditStateDestroyGUIChange
      end
      object EditStateUpdateGUI: TEdit
        Left = 8
        Top = 97
        Width = 153
        Height = 21
        TabOrder = 2
        OnChange = EditStateUpdateGUIChange
      end
      object EditStateOnPressGUI: TEdit
        Left = 8
        Top = 137
        Width = 153
        Height = 21
        TabOrder = 3
        OnChange = EditStateOnPressGUIChange
      end
      object EditStateOnUnPressGUI: TEdit
        Left = 176
        Top = 137
        Width = 153
        Height = 21
        TabOrder = 4
        OnChange = EditStateOnUnPressGUIChange
      end
      object EditStateProgressGUI: TEdit
        Left = 176
        Top = 17
        Width = 153
        Height = 21
        TabOrder = 5
        OnChange = EditStateProgressGUIChange
      end
      object EditStateResizeGUI: TEdit
        Left = 176
        Top = 57
        Width = 153
        Height = 21
        TabOrder = 6
        OnChange = EditStateResizeGUIChange
      end
      object EditProgressInterval: TEdit
        Left = 176
        Top = 97
        Width = 153
        Height = 21
        TabOrder = 7
        OnChange = EditProgressIntervalChange
      end
      object EditStateOnMouseEnterGUI: TEdit
        Left = 8
        Top = 222
        Width = 153
        Height = 21
        TabOrder = 8
        OnChange = EditStateOnMouseEnterGUIChange
      end
      object EditStateOnMouseLeaveGUI: TEdit
        Left = 176
        Top = 222
        Width = 153
        Height = 21
        TabOrder = 9
        OnChange = EditStateOnMouseLeaveGUIChange
      end
      object EditStateOnEndSelection: TEdit
        Left = 176
        Top = 346
        Width = 153
        Height = 21
        TabOrder = 10
        OnChange = EditStateOnEndSelectionChange
      end
      object EditStateOnBeginSelection: TEdit
        Left = 8
        Top = 305
        Width = 153
        Height = 21
        TabOrder = 11
        OnChange = EditStateOnBeginSelectionChange
      end
      object EditStateOnProcessSelection: TEdit
        Left = 8
        Top = 346
        Width = 153
        Height = 21
        TabOrder = 12
        OnChange = EditStateOnProcessSelectionChange
      end
      object EditStateOnKeyDown: TEdit
        Left = 176
        Top = 304
        Width = 153
        Height = 21
        TabOrder = 13
        OnChange = EditStateOnKeyDownChange
      end
      object EditStateOnHintGUI: TEdit
        Left = 8
        Top = 263
        Width = 153
        Height = 21
        TabOrder = 14
        OnChange = EditStateOnHintGUIChange
      end
      object EditStateOnMouseMove: TEdit
        Left = 176
        Top = 263
        Width = 153
        Height = 21
        TabOrder = 15
        OnChange = EditStateOnMouseMoveChange
      end
      object EditStateOnCmdExecute: TEdit
        Left = 8
        Top = 392
        Width = 153
        Height = 21
        TabOrder = 16
        OnChange = EditStateOnCmdExecuteChange
      end
      object EditStateOnChange: TEdit
        Left = 176
        Top = 440
        Width = 153
        Height = 21
        TabOrder = 17
        OnChange = EditStateOnChangeChange
      end
      object EditStateOnClick: TEdit
        Left = 8
        Top = 178
        Width = 153
        Height = 21
        TabOrder = 18
        OnChange = EditStateOnClickChange
      end
      object EditStateOnGUIHookEvent: TEdit
        Left = 176
        Top = 178
        Width = 153
        Height = 21
        TabOrder = 19
        OnChange = EditStateOnGUIHookEventChange
      end
      object EditStateOnLanChange: TEdit
        Left = 8
        Top = 442
        Width = 153
        Height = 21
        TabOrder = 20
        OnChange = EditStateOnLanChangeChange
      end
      object EditStateOnBeforeCmdExecute: TEdit
        Left = 176
        Top = 392
        Width = 153
        Height = 21
        TabOrder = 21
        OnChange = EditStateOnBeforeCmdExecuteChange
      end
    end
    object TabSheet2: TTabSheet
      Caption = 'Cursor indexes && times'
      ImageIndex = 1
      object LabelDefaultIndex: TLabel
        Left = 6
        Top = 24
        Width = 67
        Height = 13
        Caption = 'Default Cursor'
      end
      object LabelKeyRepeatDelay: TLabel
        Left = 8
        Top = 64
        Width = 86
        Height = 13
        Caption = 'Key Repeat Delay'
      end
      object LabelKeyDoubleDelay: TLabel
        Left = 8
        Top = 112
        Width = 85
        Height = 13
        Caption = 'Key Double Delay'
      end
      object LabelHintWaitDelay: TLabel
        Left = 8
        Top = 160
        Width = 74
        Height = 13
        Caption = 'Hint Wait Delay'
      end
      object SpinEditDefaultCursorIndex: TSpinEdit
        Left = 94
        Top = 19
        Width = 65
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 0
        Value = 0
        OnChange = SpinEditDefaultCursorIndexChange
      end
      object EditKeyRepeatDelay: TEdit
        Left = 8
        Top = 80
        Width = 121
        Height = 21
        TabOrder = 1
        Text = '1'
        OnChange = EditKeyRepeatDelayChange
      end
      object EditKeyDoubleDelay: TEdit
        Left = 8
        Top = 128
        Width = 121
        Height = 21
        TabOrder = 2
        Text = '1'
        OnChange = EditKeyDoubleDelayChange
      end
      object EditHintWaitDelay: TEdit
        Left = 8
        Top = 176
        Width = 121
        Height = 21
        TabOrder = 3
        Text = '1'
        OnChange = EditHintWaitDelayChange
      end
    end
  end
  object PanelCommon: TPanel
    Left = 0
    Top = 590
    Width = 346
    Height = 41
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 1
    object ButtonOpen: TButton
      Left = 184
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Open ...'
      TabOrder = 0
      OnClick = ButtonOpenClick
    end
    object ButtonSave: TButton
      Left = 264
      Top = 10
      Width = 75
      Height = 25
      Caption = 'Save ...'
      TabOrder = 1
      OnClick = ButtonSaveClick
    end
    object CheckBoxProgressEnabled: TCheckBox
      Left = 8
      Top = 14
      Width = 153
      Height = 17
      Caption = 'ProgressEnabled'
      TabOrder = 2
      OnClick = CheckBoxProgressEnabledClick
    end
  end
  object PanelFileSetup: TPanel
    Left = 0
    Top = 0
    Width = 346
    Height = 81
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 2
    object LabelStateMachineFileName: TLabel
      Left = 8
      Top = 8
      Width = 113
      Height = 13
      Caption = 'StateMachine FileName'
    end
    object LabelStateOnPressMiniMap: TLabel
      Left = 184
      Top = 8
      Width = 80
      Height = 13
      Caption = 'OnPressMiniMap'
    end
    object SpeedButtonStayOnTop: TSpeedButton
      Left = 326
      Top = 3
      Width = 17
      Height = 17
      Hint = 'Stay on top'
      AllowAllUp = True
      GroupIndex = 1
      Caption = '#'
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButtonStayOnTopClick
    end
    object ButtonStateMachine: TButton
      Left = 8
      Top = 46
      Width = 153
      Height = 17
      Caption = 'StateMachine (Modal) ...'
      TabOrder = 0
      OnClick = ButtonStateMachineClick
    end
    object EditStateMachineFileName: TEdit
      Left = 8
      Top = 24
      Width = 153
      Height = 21
      ReadOnly = True
      TabOrder = 1
      OnChange = EditStateMachineFileNameChange
    end
    object EditStateOnPressMiniMap: TEdit
      Left = 184
      Top = 24
      Width = 153
      Height = 21
      TabOrder = 2
      OnChange = EditStateOnPressMiniMapChange
    end
    object ButtonMiniMap: TButton
      Left = 184
      Top = 48
      Width = 153
      Height = 25
      Caption = 'MiniMap ...'
      TabOrder = 3
      OnClick = ButtonMiniMapClick
    end
    object ButtonStateMachineNoModal: TButton
      Left = 8
      Top = 63
      Width = 153
      Height = 17
      Caption = 'StateMachine ...'
      TabOrder = 4
      OnClick = ButtonStateMachineNoModalClick
    end
  end
  object PanelDecorDivide: TPanel
    Left = 0
    Top = 81
    Width = 346
    Height = 8
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 3
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'cfg'
    Filter = 'cfg files|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 136
    Top = 8
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'cfg'
    Filter = 'cfg files|*.cfg'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 165
    Top = 8
  end
end
