unit GB0043EBF0_P7;
{$G+}
interface
uses Windows, Messages, Classes, GC0043EBF0_P7;
type
  TFocusState = type Pointer;

  { Dialogs.TCommonDialog: fields and virtual methods in source order }
  TCommonDialog = class(TComponent)
  private
    FCtl3D: Boolean;
    FDefWndProc: Pointer;
    FHelpContext: THelpContext;
    FHandle: HWnd;
    FObjectInstance: Pointer;
    FTemplate: PChar;
    FOnClose: TNotifyEvent;
    FOnShow: TNotifyEvent;
  protected
    procedure WndProc(var Message: TMessage); virtual; abstract;
    function MessageHook(var Msg: TMessage): Boolean; virtual; abstract;
    function TaskModalDialog(DialogFunc: Pointer; var DialogData): Bool; virtual;
    function Execute: Boolean; virtual; abstract;
  end;

var
  { Dialogs.CreationControl }
  dep_008F3558: TCommonDialog;

function dep_0040898C: HWND; stdcall;                         { GetActiveWindow }
function dep_00408D44(hWnd: HWND): HWND; stdcall;             { SetActiveWindow }
function dep_00473488(ActiveWindow: HWnd): Pointer;           { DisableTaskWindows }
procedure dep_0047353C(WindowList: Pointer);                  { EnableTaskWindows }
function dep_0047339C: TFocusState;                           { SaveFocusState }
procedure dep_004733AC(FocusState: TFocusState);              { RestoreFocusState }

implementation

function dep_0040898C: HWND; stdcall; begin Result := 0; end;
function dep_00408D44(hWnd: HWND): HWND; stdcall; begin Result := 0; end;
function dep_00473488(ActiveWindow: HWnd): Pointer; begin Result := nil; end;
procedure dep_0047353C(WindowList: Pointer); begin end;
function dep_0047339C: TFocusState; begin Result := nil; end;
procedure dep_004733AC(FocusState: TFocusState); begin end;

{ Run a common-dialog API function modally: disable the other task windows,
  hook the main window, keep the FPU control word, restore everything after. }
function TCommonDialog.TaskModalDialog(DialogFunc: Pointer; var DialogData): Bool;
type
  TDialogFunc = function(var DialogData): Bool stdcall;
var
  ActiveWindow: HWnd;
  WindowList: Pointer;
  FPUControlWord: Word;
  FocusState: TFocusState;
begin
  ActiveWindow := dep_0040898C;
  WindowList := dep_00473488(0);
  FocusState := dep_0047339C;
  try
    dep_00900034.HookMainWindow(MessageHook);
    asm
      // Avoid FPU control word change in NETRAP.dll, NETAPI32.dll, etc
      FNSTCW  FPUControlWord
    end;
    try
      dep_008F3558 := Self;
      Result := TDialogFunc(DialogFunc)(DialogData);
    finally
      asm
        FNCLEX
        FLDCW FPUControlWord
      end;
      dep_00900034.UnhookMainWindow(MessageHook);
    end;
  finally
    dep_0047353C(WindowList);
    dep_00408D44(ActiveWindow);
    dep_004733AC(FocusState);
  end;
end;

end.
