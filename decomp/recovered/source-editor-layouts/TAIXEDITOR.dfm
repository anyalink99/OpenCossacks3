object AIXEditor: TAIXEditor
  Left = 200
  Top = 130
  Width = 903
  Height = 665
  Caption = 'AIX Editor'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDeactivate = FormDeactivate
  PixelsPerInch = 96
  TextHeight = 13
  object LabelSpace: TLabel
    Left = 0
    Top = 30
    Width = 895
    Height = 3
    Align = alTop
    AutoSize = False
  end
  object Splitter: TSplitter
    Left = 153
    Top = 33
    Width = 4
    Height = 586
  end
  object ToolBar: TToolBar
    Left = 0
    Top = 0
    Width = 895
    Height = 30
    BorderWidth = 1
    Caption = 'ToolBar'
    EdgeBorders = [ebLeft, ebTop, ebRight, ebBottom]
    Flat = True
    Images = ImageList
    TabOrder = 0
    object ToolButtonNew: TToolButton
      Left = 0
      Top = 0
      Action = ACNew
    end
    object ToolButtonSplit1: TToolButton
      Left = 23
      Top = 0
      Width = 8
      Caption = 'ToolButtonSplit1'
      ImageIndex = 2
      Style = tbsSeparator
    end
    object ToolButtonOpen: TToolButton
      Left = 31
      Top = 0
      Action = ACOpen
    end
    object ToolButtonSave: TToolButton
      Left = 54
      Top = 0
      Action = ACSave
    end
    object ToolButtonSplit2: TToolButton
      Left = 77
      Top = 0
      Width = 8
      Caption = 'ToolButtonSplit2'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object ToolButtonAddState: TToolButton
      Left = 85
      Top = 0
      Action = ACAddState
    end
    object ToolButtonDelState: TToolButton
      Left = 108
      Top = 0
      Action = ACDelState
    end
    object ToolButtonCompile: TToolButton
      Left = 131
      Top = 0
      Action = ACCompileScript
    end
    object ToolButtonSplit3: TToolButton
      Left = 154
      Top = 0
      Width = 8
      Caption = 'ToolButtonSplit3'
      ImageIndex = 8
      Style = tbsSeparator
    end
    object ToolButtonUp: TToolButton
      Left = 162
      Top = 0
      Action = ACUp
    end
    object ToolButtonDown: TToolButton
      Left = 185
      Top = 0
      Action = ACDown
    end
    object ToolButtonSplit4: TToolButton
      Left = 208
      Top = 0
      Width = 8
      Caption = 'ToolButtonSplit4'
      ImageIndex = 9
      Style = tbsSeparator
    end
    object ToolButtonVariables: TToolButton
      Left = 216
      Top = 0
      Hint = 'Variables'
      Caption = 'ToolButtonVariables'
      ImageIndex = 10
      ParentShowHint = False
      ShowHint = True
      OnClick = ToolButtonVariablesClick
    end
    object ToolButtonArguments: TToolButton
      Left = 239
      Top = 0
      Hint = 'Arguments'
      Caption = 'ToolButtonArguments'
      ImageIndex = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = ToolButtonArgumentsClick
    end
    object ToolButtonSplit5: TToolButton
      Left = 262
      Top = 0
      Width = 7
      ImageIndex = 3
      Style = tbsSeparator
    end
    object SpeedButtonRun: TSpeedButton
      Left = 269
      Top = 0
      Width = 23
      Height = 22
      Hint = 'Run'
      Caption = '>>'
      ParentShowHint = False
      ShowHint = True
      OnClick = SpeedButtonRunClick
    end
    object ToolButtonSplit6: TToolButton
      Left = 292
      Top = 0
      Width = 8
      ImageIndex = 3
      Style = tbsSeparator
    end
    object EditFindState: TEdit
      Left = 300
      Top = 0
      Width = 121
      Height = 22
      TabOrder = 0
      OnChange = EditFindStateChange
      OnKeyPress = EditFindStateKeyPress
    end
    object ButtonFindNext: TButton
      Left = 421
      Top = 0
      Width = 50
      Height = 22
      Caption = 'Find next'
      TabOrder = 1
      OnClick = ButtonFindNextClick
    end
    object ButtonFindPrev: TButton
      Left = 471
      Top = 0
      Width = 50
      Height = 22
      Caption = 'Find prev'
      TabOrder = 2
      OnClick = ButtonFindPrevClick
    end
    object LabelChanged: TLabel
      Left = 521
      Top = 0
      Width = 58
      Height = 22
      Caption = '   Modified   '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
  end
  object PARight: TPanel
    Left = 157
    Top = 33
    Width = 738
    Height = 586
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Select a state to edit...'
    Constraints.MinWidth = 300
    TabOrder = 1
    object PAState: TPanel
      Left = 0
      Top = 0
      Width = 738
      Height = 586
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 0
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 738
        Height = 586
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object Panel2: TPanel
          Left = 0
          Top = 0
          Width = 738
          Height = 113
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          DesignSize = (
            738
            113)
          object LabelDescription: TLabel
            Left = 8
            Top = 25
            Width = 53
            Height = 13
            Caption = 'Description'
          end
          object LabelCode: TLabel
            Left = 8
            Top = 99
            Width = 25
            Height = 13
            Caption = 'Code'
          end
          object LabelHint: TLabel
            Left = 39
            Top = 99
            Width = 690
            Height = 13
            Anchors = [akLeft, akTop, akRight]
            AutoSize = False
            Caption = 'hint message text'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object LabelName: TLabel
            Left = 8
            Top = 4
            Width = 28
            Height = 13
            Caption = 'Name'
          end
          object SpeedButtonStayOnTop: TSpeedButton
            Left = 717
            Top = 2
            Width = 17
            Height = 17
            Hint = 'Stay on top'
            AllowAllUp = True
            Anchors = [akTop, akRight]
            GroupIndex = 1
            Caption = '#'
            ParentShowHint = False
            ShowHint = True
            OnClick = SpeedButtonStayOnTopClick
          end
          object LabelUsedFileName: TLabel
            Left = 8
            Top = 76
            Width = 41
            Height = 13
            Caption = 'UsedFile'
          end
          object LabelCodeChanged: TLabel
            Left = 616
            Top = 92
            Width = 41
            Height = 13
            Anchors = [akTop, akRight]
            AutoSize = False
            Caption = 'Modified'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clGray
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object MEDescription: TMemo
            Left = 64
            Top = 24
            Width = 526
            Height = 50
            Anchors = [akLeft, akTop, akRight]
            Font.Charset = RUSSIAN_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
            OnChange = MEDescriptionChange
          end
          object EDName: TEdit
            Left = 64
            Top = 1
            Width = 525
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 1
            OnChange = EDNameChange
          end
          object CheckBoxScenarioRecord: TCheckBox
            Left = 598
            Top = 3
            Width = 107
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Scenario Record'
            TabOrder = 2
            OnClick = CheckBoxScenarioRecordClick
          end
          object CheckBoxDebugger: TCheckBox
            Left = 598
            Top = 77
            Width = 135
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Enable debugger'
            TabOrder = 3
            OnClick = CheckBoxDebuggerClick
          end
          object CheckBoxLanServerRecord: TCheckBox
            Left = 598
            Top = 18
            Width = 115
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Lan Server Record'
            TabOrder = 4
            OnClick = CheckBoxLanServerRecordClick
          end
          object CheckBoxLanClientRecord: TCheckBox
            Left = 598
            Top = 33
            Width = 135
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Lan Client Record'
            TabOrder = 5
            OnClick = CheckBoxLanClientRecordClick
          end
          object CheckBoxLanClientExecute: TCheckBox
            Left = 598
            Top = 48
            Width = 135
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Lan Client Execute'
            TabOrder = 6
            OnClick = CheckBoxLanClientExecuteClick
          end
          object EditUsedFileName: TEdit
            Left = 64
            Top = 76
            Width = 465
            Height = 21
            Anchors = [akLeft, akTop, akRight]
            TabOrder = 7
            OnChange = EditUsedFileNameChange
          end
          object CheckBoxUsedFile: TCheckBox
            Left = 534
            Top = 75
            Width = 59
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'Used file'
            TabOrder = 8
            OnClick = CheckBoxUsedFileClick
          end
          object CheckBoxRangeChecking: TCheckBox
            Left = 598
            Top = 62
            Width = 97
            Height = 17
            Anchors = [akTop, akRight]
            Caption = 'RangeChecking'
            TabOrder = 9
            OnClick = CheckBoxRangeCheckingClick
          end
        end
        object PanelEditor: TPanel
          Left = 0
          Top = 113
          Width = 738
          Height = 473
          Align = alClient
          BevelOuter = bvNone
          BorderWidth = 7
          TabOrder = 1
          object Splitter1: TSplitter
            Left = 7
            Top = 413
            Width = 724
            Height = 3
            Cursor = crVSplit
            Align = alBottom
            MinSize = 50
          end
          object lbErrors: TListBox
            Left = 7
            Top = 416
            Width = 724
            Height = 50
            Style = lbOwnerDrawFixed
            Align = alBottom
            BevelKind = bkFlat
            BorderStyle = bsNone
            Constraints.MinHeight = 50
            ItemHeight = 13
            TabOrder = 0
            OnDblClick = lbErrorsDblClick
            OnDrawItem = lbErrorsDrawItem
          end
        end
      end
    end
  end
  object ListBoxStates: TListBox
    Left = 0
    Top = 33
    Width = 153
    Height = 586
    Align = alLeft
    Constraints.MinWidth = 50
    ItemHeight = 13
    MultiSelect = True
    TabOrder = 2
    OnClick = ListBoxStatesClick
  end
  object MainMenu: TMainMenu
    Images = ImageList
    Left = 8
    Top = 72
    object FileMenuItem: TMenuItem
      Caption = 'File'
      object NewMenuItem: TMenuItem
        Action = ACNew
      end
      object N1MenuItem: TMenuItem
        Caption = '-'
      end
      object OpenMenuItem: TMenuItem
        Action = ACOpen
      end
      object SaveMenuItem: TMenuItem
        Action = ACSave
      end
      object SaveAsMenuItem: TMenuItem
        Action = ACSaveAs
      end
      object N4MenuIterm: TMenuItem
        Caption = '-'
      end
      object LibMenuItem: TMenuItem
        Caption = 'Library...'
        OnClick = LibMenuItemClick
      end
      object N2MenuItem: TMenuItem
        Caption = '-'
      end
      object ExitMenuItem: TMenuItem
        Action = ACExit
      end
    end
    object EditMainMenuItem: TMenuItem
      Caption = 'Edit'
      OnClick = EditMainMenuItemClick
      object SearchMenuItem: TMenuItem
        Caption = 'Search'
        ShortCut = 16454
        OnClick = SearchMenuItemClick
      end
      object SearchAllStatesMenuItem: TMenuItem
        Caption = 'Search In All States'
        ShortCut = 24646
        OnClick = SearchAllStatesMenuItemClick
      end
      object FindNextMenuItem: TMenuItem
        Caption = 'Find Next'
        ShortCut = 114
        OnClick = FindNextMenuItemClick
      end
      object N8MenuItem: TMenuItem
        Caption = '-'
      end
      object UndoMenuItem: TMenuItem
        Caption = 'Undo'
        ShortCut = 16474
        OnClick = UndoMenuItemClick
      end
      object RedoMenuItem: TMenuItem
        Caption = 'Redo'
        ShortCut = 24666
        OnClick = RedoMenuItemClick
      end
      object N9MenuItem: TMenuItem
        Caption = '-'
      end
      object CutMenuItem: TMenuItem
        Caption = 'Cut'
        ShortCut = 16472
        OnClick = CutMenuItemClick
      end
      object CopyMenuItem: TMenuItem
        Caption = 'Copy'
        ShortCut = 16451
        OnClick = CopyMenuItemClick
      end
      object PasteMenuItem: TMenuItem
        Caption = 'Paste'
        ShortCut = 16470
        OnClick = PasteMenuItemClick
      end
      object DeleteMenuItem: TMenuItem
        Caption = 'Delete'
        ShortCut = 16430
        OnClick = DeleteMenuItemClick
      end
      object SelectAllMenuItem: TMenuItem
        Caption = 'Select All'
        ShortCut = 16449
        OnClick = SelectAllMenuItemClick
      end
      object N6MenuItem: TMenuItem
        Caption = '-'
      end
      object ReplaceMenuItem: TMenuItem
        Caption = 'Replace'
        ShortCut = 16466
        OnClick = ReplaceMenuItemClick
      end
      object ReplaceAllStatesMenuItem: TMenuItem
        Caption = 'Replace In All States'
        ShortCut = 24658
        OnClick = ReplaceAllStatesMenuItemClick
      end
      object N10MenuItem: TMenuItem
        Caption = '-'
      end
      object PrevStateMenuItem: TMenuItem
        Caption = 'Prev State'
        ShortCut = 8309
        OnClick = PrevStateMenuItemClick
      end
      object NextStateMenuItem: TMenuItem
        Caption = 'Next State'
        ShortCut = 117
        OnClick = NextStateMenuItemClick
      end
      object N7MenuItem: TMenuItem
        Caption = '-'
      end
      object AutoFormatMenuItem: TMenuItem
        Caption = 'Auto Format'
        ShortCut = 16507
        OnClick = ToolButtonAutoFormatClick
      end
      object N11MenuItem: TMenuItem
        Caption = '-'
      end
      object NextMessageMenuItem: TMenuItem
        Caption = 'Next Message'
        ShortCut = 115
        OnClick = NextMessageMenuItemClick
      end
      object PrevMessageMenuItem: TMenuItem
        Caption = 'Prev Message'
        ShortCut = 8307
        OnClick = PrevMessageMenuItemClick
      end
    end
    object StatesMenuItem: TMenuItem
      Caption = 'States'
      object AddStateMenuItem: TMenuItem
        Action = ACAddState
      end
      object DelStateMenuItem: TMenuItem
        Action = ACDelState
        Caption = 'Delete State'
      end
      object N3MenuItem: TMenuItem
        Caption = '-'
      end
      object CompileScriptMenuItem: TMenuItem
        Action = ACCompileScript
      end
      object CompileScriptAllMenuItem: TMenuItem
        Caption = 'Compile all scripts'
        ShortCut = 49219
        OnClick = CompileScriptAllMenuItemClick
      end
      object N4MenuItem: TMenuItem
        Caption = '-'
      end
      object RemoveBPSelectedStateMenuItem: TMenuItem
        Caption = 'Remove script breakpoints'
        OnClick = RemoveBPSelectedStateMenuItemClick
      end
      object RemoveBPAllStatesMenuItem: TMenuItem
        Caption = 'Remove all scripts breakpoints'
        OnClick = RemoveBPAllStatesMenuItemClick
      end
      object DisableDebuggingAllStatesMenuItem: TMenuItem
        Caption = 'Disable debugger for all states'
        OnClick = DisableDebuggingAllStatesMenuItemClick
      end
      object N14MenuItem: TMenuItem
        Caption = '-'
      end
      object VariablesMenuItem: TMenuItem
        Caption = 'Variables...'
        OnClick = VariablesMenuItemClick
      end
      object ArgumentsMenuItem: TMenuItem
        Caption = 'Arguments...'
        OnClick = ArgumentsMenuItemClick
      end
      object N13MenuItem: TMenuItem
        Caption = '-'
      end
      object RunMenuItem: TMenuItem
        Caption = 'Run'
        ShortCut = 16505
        OnClick = RunMenuItemClick
      end
      object CompileAndRunMenuItem: TMenuItem
        Caption = 'Compile && Run'
        ShortCut = 120
        OnClick = CompileAndRunMenuItemClick
      end
    end
    object HelpMenuItem: TMenuItem
      Caption = 'Help'
      object AboutMenuItem: TMenuItem
        Caption = 'About...'
        OnClick = AboutMenuItemClick
      end
    end
  end
  object ActionList: TActionList
    Images = ImageList
    Left = 48
    Top = 72
    object ACNew: TAction
      Category = 'File'
      Caption = 'New'
      ImageIndex = 0
      OnExecute = ACNewExecute
    end
    object ACOpen: TAction
      Category = 'File'
      Caption = 'Open...'
      ImageIndex = 3
      ShortCut = 113
      OnExecute = ACOpenExecute
    end
    object ACSave: TAction
      Category = 'File'
      Caption = 'Save...'
      ImageIndex = 4
      ShortCut = 16467
      OnExecute = ACSaveExecute
    end
    object ACExit: TAction
      Category = 'File'
      Caption = 'Exit'
      OnExecute = ACExitExecute
    end
    object ACSaveAs: TAction
      Category = 'File'
      Caption = 'Save as...'
      OnExecute = ACSaveAsExecute
    end
    object ACAddState: TAction
      Caption = 'Add State'
      ImageIndex = 6
      OnExecute = ACAddStateExecute
    end
    object ACDelState: TAction
      Caption = 'Del State'
      ImageIndex = 5
      OnExecute = ACDelStateExecute
    end
    object ACCompileScript: TAction
      Caption = 'Compile script'
      ImageIndex = 7
      ShortCut = 32835
      OnExecute = ACCompileScriptExecute
    end
    object ACUp: TAction
      Caption = 'Move up'
      ImageIndex = 9
      OnExecute = ACUpExecute
    end
    object ACDown: TAction
      Caption = 'Move down'
      ImageIndex = 8
      OnExecute = ACDownExecute
    end
  end
  object ImageList: TImageList
    Left = 8
    Top = 112
    Bitmap = {}
  end
  object SaveDialog: TSaveDialog
    DefaultExt = 'aix'
    Filter = 'AIX (*.aix)|*.aix|All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 48
    Top = 160
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'aix'
    Filter = 'AIX (*.aix)|*.aix|All Files (*.*)|*.*'
    Options = [ofHideReadOnly, ofNoChangeDir, ofEnableSizing]
    Left = 8
    Top = 160
  end
  object PopupMenu: TPopupMenu
    Images = ImageList
    Left = 8
    Top = 200
    object MoveUpPopupMenu: TMenuItem
      Action = ACUp
    end
    object MoveDownPopupMenu: TMenuItem
      Action = ACDown
    end
    object N4PopupMenu: TMenuItem
      Caption = '-'
    end
    object AddStatePopupMenu: TMenuItem
      Action = ACAddState
    end
    object DelStatePopupMenu: TMenuItem
      Action = ACDelState
      Caption = 'Delete State'
    end
    object CompileScriptPopupMenu: TMenuItem
      Action = ACCompileScript
    end
  end
  object FindDialog: TFindDialog
    Options = [frDown, frFindNext, frHideUpDown]
    OnFind = FindDialogFindInAllScripts
    Left = 800
    Top = 8
  end
  object ReplaceDialog: TReplaceDialog
    OnReplace = ReplaceDialogReplace
    Left = 840
    Top = 8
  end
end
