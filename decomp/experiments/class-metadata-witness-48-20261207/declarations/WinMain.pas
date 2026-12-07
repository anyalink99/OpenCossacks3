unit WinMain;

{ Sixth route (class-metadata-witness-6): the game's main form of the native unit WinMain (RTTI unit name). The
  published component field is the native FieldTable's; the private fields are evidenced by the installed methods
  of the form (FormCreate, FormDestroy, FormPaint, ApplicationEventsActivate/Deactivate) and the WinMain unit
  routine that creates the project, FVideoInfoFileName also by the native InitTable. FProject (TXProject) is
  declared with its nearest declarable ancestor (owner decision B2); FVideoPlayList has its real class
  TXVideoPlayList, which the ninth route declares (XVideoPlayer).
  Private names are descriptive, taken from the game's own strings where it has them (the INI keys
  'HideHelloScreen' and 'videorunned', the file name 'video.info'). Methods, the DFM and published event handlers
  are outside this description. }

interface

uses Messages, Classes, Controls, Forms, ExtCtrls, AppEvnts, OSWMisc, XVideoPlayer;

type
  TMainForm = class(TForm)
    ApplicationEvents: TApplicationEvents;
  private
    FProject: TComponent;
    FResolution: Integer;
    FActivating: Boolean;
    FHideHelloScreen: Boolean;
    FPaintTimer: TTimer;
    FVideoForm: TForm;
    FVideoTimer: TTimer;
    FVideoPlayList: TXVideoPlayList;
    FVideoRunned: Integer;
    FVideoInfoFileName: String;
    { forty-seventh route (LIT15): the message handler at native DMT entry 7 (CN_BASE + WM_SYSKEYUP; D7 Controls has no CN_SYSKEYUP), a dep_<VA> boundary of
      the installed body 0x8F0758 }
    procedure dep_008F0758(var Message: TWMKey); message CN_BASE + WM_SYSKEYUP;
  end;

implementation

procedure TMainForm.dep_008F0758(var Message: TWMKey); begin end;

end.
