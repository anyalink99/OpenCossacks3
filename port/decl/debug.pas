unit debug;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the debug log form of the native unit debug (RTTI unit name). The
  published component fields are the native FieldTable's; FStateMachine is created by the installed constructor
  (TXStateMachine, no unit evidence: declared with its nearest declarable ancestor, owner decision B2; descriptive
  name). Methods, the DFM and published event handlers are outside this description. }

interface

uses Classes, StdCtrls, Menus, Dialogs, Forms, XStateMachine;

type
  TfrmDebug = class(TForm)
    log: TListBox;
    PopupMenu: TPopupMenu;
    MenuItemClearLog: TMenuItem;
    MenuItemN1: TMenuItem;
    MenuItemSaveAs: TMenuItem;
    SaveDialog: TSaveDialog;
    MenuItemAddDelimiter: TMenuItem;
    MenuItemN2: TMenuItem;
    MenuItemDebugTurnOn: TMenuItem;
    MenuItemDebugTurnOff: TMenuItem;
    MenuItemN3: TMenuItem;
    MenuItemStateMachinePopUpMenu: TMenuItem;
    MenuItemHighLight: TMenuItem;
    MenuItemHighLightWord: TMenuItem;
    MenuItemDebugKeys: TMenuItem;
    MenuItemFindnext: TMenuItem;
    MenuItemN4: TMenuItem;
    MenuItemFindprev: TMenuItem;
    MenuItemDebugCtrlWindow: TMenuItem;
    MenuItemShowProfiler: TMenuItem;
    MenuItemCopyLogToClipboard: TMenuItem;
    MenuItemScriptExecution: TMenuItem;
  private
    FStateMachine: TXStateMachine;
  end;

implementation

end.
