object FormDWSDebugger: TFormDWSDebugger
  Left = 384
  Top = 127
  Width = 719
  Height = 546
  Caption = 'FormDWSDebugger'
  Color = clBtnFace
  Constraints.MinWidth = 400
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  ShowHint = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter2: TSplitter
    Left = 455
    Top = 26
    Width = 5
    Height = 493
    Align = alRight
    Beveled = True
    ResizeStyle = rsUpdate
  end
  object PanelMenu: TPanel
    Left = 0
    Top = 0
    Width = 711
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object PanelToolbar2: TPanel
      Left = 444
      Top = 0
      Width = 267
      Height = 26
      Align = alRight
      BevelOuter = bvNone
      TabOrder = 0
      object SpeedButtonEvaluate: TSpeedButton
        Left = 201
        Top = 2
        Width = 65
        Height = 22
        Action = ActionEvaluateScript
      end
      object CheckBoxWatches: TCheckBox
        Left = 128
        Top = 5
        Width = 73
        Height = 17
        Caption = 'watches'
        TabOrder = 0
      end
    end
    object PanelToolbar1: TPanel
      Left = 0
      Top = 0
      Width = 444
      Height = 26
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object ToolBar: TToolBar
        Left = 0
        Top = 0
        Width = 444
        Height = 24
        AutoSize = True
        ButtonHeight = 24
        ButtonWidth = 27
        Caption = 'ToolBar'
        EdgeBorders = []
        Flat = True
        Images = ImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object ToolButtonStepOver: TToolButton
          Left = 0
          Top = 0
          Action = ActionDebugStepOver
        end
        object ToolButtonStepInto: TToolButton
          Left = 27
          Top = 0
          Action = ActionDebugStepInto
        end
        object ToolButton2: TToolButton
          Left = 54
          Top = 0
          Width = 8
          Caption = 'ToolButton2'
          ImageIndex = 2
          Style = tbsSeparator
        end
        object ToolButtonDebugRun: TToolButton
          Left = 62
          Top = 0
          Action = ActionDebugRun
        end
        object ToolButtonBreakpoint: TToolButton
          Left = 89
          Top = 0
          Action = ActionDebugSetBreakpoint
        end
        object ToolButton1: TToolButton
          Left = 116
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 1
          Style = tbsSeparator
        end
        object ToolButtonDeleteAllBreakpoints: TToolButton
          Left = 124
          Top = 0
          Hint = 'Delete all breakpoints'
          Caption = 'ToolButtonDeleteAllBreakpoints'
          ImageIndex = 4
          OnClick = ToolButtonDeleteAllBreakpointsClick
        end
        object ToolButtonDebugger: TToolButton
          Left = 151
          Top = 0
          Hint = 'Disable / Enable debugger'
          Caption = 'ToolButtonDebugger'
          ImageIndex = 5
          OnClick = ToolButtonDebuggerClick
        end
      end
    end
  end
  object PanelWatches: TPanel
    Left = 460
    Top = 26
    Width = 251
    Height = 493
    Align = alRight
    BevelOuter = bvNone
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 0
      Top = 209
      Width = 251
      Height = 8
      Cursor = crVSplit
      Align = alBottom
      Beveled = True
      MinSize = 100
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 251
      Height = 17
      Align = alTop
      Alignment = taLeftJustify
      BevelInner = bvLowered
      Caption = '  Local variables'
      TabOrder = 0
      DesignSize = (
        251
        17)
      object SpeedButtonDeleteWatch: TSpeedButton
        Left = 225
        Top = 2
        Width = 23
        Height = 13
        Action = ActionDeleteWatch
        Anchors = [akTop, akRight]
      end
      object SpeedButtonAddWatch: TSpeedButton
        Left = 201
        Top = 2
        Width = 23
        Height = 13
        Action = ActionAddWatch
        Anchors = [akTop, akRight]
      end
    end
    object ListBoxWatches: TListBox
      Left = 0
      Top = 17
      Width = 251
      Height = 192
      Style = lbOwnerDrawFixed
      Align = alClient
      Constraints.MinHeight = 100
      Constraints.MinWidth = 200
      Font.Charset = RUSSIAN_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Courier New'
      Font.Style = []
      ItemHeight = 14
      ParentFont = False
      TabOrder = 1
      OnDblClick = ActionEditWatchExecute
      OnDrawItem = ListBoxWatchesDrawItem
      OnMouseDown = ListBoxWatchesMouseDown
    end
    object PanelWatchStack: TPanel
      Left = 0
      Top = 217
      Width = 251
      Height = 276
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 2
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 251
        Height = 17
        Align = alTop
        Alignment = taLeftJustify
        BevelInner = bvLowered
        Caption = '  Stack variables'
        TabOrder = 0
        DesignSize = (
          251
          17)
        object SpeedButtonAddStackVariable: TSpeedButton
          Left = 201
          Top = 2
          Width = 23
          Height = 13
          Action = ActionAddStackVariable
          Anchors = [akTop, akRight]
        end
        object SpeedButtonDeleteStackVariable: TSpeedButton
          Left = 225
          Top = 2
          Width = 23
          Height = 13
          Action = ActionDeleteStackVariable
          Anchors = [akTop, akRight]
        end
      end
      object ListBoxStack: TListBox
        Left = 0
        Top = 17
        Width = 251
        Height = 259
        Style = lbOwnerDrawFixed
        Align = alClient
        Constraints.MinHeight = 100
        Constraints.MinWidth = 200
        Font.Charset = RUSSIAN_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Courier New'
        Font.Style = []
        ItemHeight = 14
        ParentFont = False
        TabOrder = 1
        OnDblClick = ListBoxStackDblClick
        OnDrawItem = ListBoxStackDrawItem
      end
    end
  end
  object PanelEditor: TPanel
    Left = 0
    Top = 26
    Width = 455
    Height = 493
    Align = alClient
    BevelOuter = bvNone
    Constraints.MinHeight = 30
    Constraints.MinWidth = 30
    TabOrder = 2
  end
  object ActionList: TActionList
    Images = ImageList
    Left = 40
    Top = 40
    object ActionDebugStepOver: TAction
      Caption = 'Step Over'
      Hint = 'Step Over'
      ImageIndex = 3
      ShortCut = 121
      OnExecute = ActionDebugStepOverExecute
    end
    object ActionDebugStepInto: TAction
      Caption = 'Step Into'
      Hint = 'Step Into'
      ImageIndex = 2
      ShortCut = 122
      OnExecute = ActionDebugStepIntoExecute
    end
    object ActionDebugSetBreakpoint: TAction
      Caption = 'Set breakpoint'
      Hint = 'Set breakpoint'
      ImageIndex = 0
      ShortCut = 120
    end
    object ActionDebugRun: TAction
      Caption = 'Run '
      Hint = 'Run '
      ImageIndex = 1
      ShortCut = 116
      OnExecute = ActionDebugRunExecute
    end
    object ActionEditWatch: TAction
      Caption = 'ActionEditWatch'
      ShortCut = 13
      OnExecute = ActionEditWatchExecute
    end
    object ActionAddStackVariable: TAction
      Caption = '+'
      Hint = 'Add stack variable'
      ShortCut = 16429
      OnExecute = ActionAddStackVariableExecute
    end
    object ActionDeleteStackVariable: TAction
      Caption = '-'
      Hint = 'Remove selected variable from stack'
      OnExecute = ActionDeleteStackVariableExecute
    end
    object ActionEvaluateScript: TAction
      Caption = 'Evaluate'
      ShortCut = 16504
      OnExecute = ActionEvaluateScriptExecute
    end
    object ActionDeleteWatch: TAction
      Caption = '-'
      OnExecute = ActionDeleteWatchExecute
    end
    object ActionAddWatch: TAction
      Caption = '+'
      ShortCut = 45
      OnExecute = ActionAddWatchExecute
    end
  end
  object ImageList: TImageList
    Left = 8
    Top = 40
    Bitmap = {}
  end
end
