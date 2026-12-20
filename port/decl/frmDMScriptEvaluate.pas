unit frmDMScriptEvaluate;
{$I oc3.inc}

{ Sixth route (class-metadata-witness-6): the script evaluation form of the native unit frmDMScriptEvaluate (RTTI unit
  name). The published component fields are the native FieldTable's; FormCreate creates the SynEdit code editor
  (named after its installed event handlers MemoCodeKeyDown/KeyPress/KeyUp/MouseDown) and its Pascal highlighter
  into the two private object fields, declared with their nearest declarable ancestors (owner decision B2: the
  SynEdit units are not part of this witness group); SetOnEnter / SetOnExit (IDR method names) store FOnEnter /
  FOnExit, which DoEnter / DoExit call with the form as Sender. Methods, the DFM and published event handlers are
  outside this description. }

interface

uses Classes, Controls, StdCtrls, ExtCtrls, Buttons, Menus, Dialogs, ActnList, Forms;

type
  TFormScriptEvaluate = class(TForm)
    ButtonExecute: TButton;
    CheckBoxAutoClose: TCheckBox;
    LabelHint: TLabel;
    OpenDialog: TOpenDialog;
    ButtonLoadFile: TButton;
    ActionList: TActionList;
    ActionLoadFile: TAction;
    ActionExecute: TAction;
    ButtonSave: TButton;
    SaveDialog: TSaveDialog;
    ActionSaveFile: TAction;
    PanelEdit: TPanel;
    SpeedButtonStayOnTop: TSpeedButton;
    PopupMenu: TPopupMenu;
    PopupStayOnTop: TMenuItem;
    PopupSave: TMenuItem;
    PopupLoad: TMenuItem;
    PopupExecute: TMenuItem;
    PopupExecuteThread: TMenuItem;
    ActionThread: TAction;
  private
    FMemoCode: TCustomControl;
    FHighlighter: TComponent;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
  end;

implementation

end.
