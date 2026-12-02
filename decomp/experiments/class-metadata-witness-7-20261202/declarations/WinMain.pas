unit WinMain;

{ Sixth route (class-metadata-witness-6): the game's main form of the native unit WinMain (RTTI unit name). The
  published component field is the native FieldTable's; the private fields are evidenced by the installed methods
  of the form (FormCreate, FormDestroy, FormPaint, ApplicationEventsActivate/Deactivate) and the WinMain unit
  routine that creates the project, FVideoInfoFileName also by the native InitTable. FProject (TXProject) and
  FVideoPlayList (TXVideoPlayList) are declared with their nearest declarable ancestors (owner decision B2).
  Private names are descriptive, taken from the game's own strings where it has them (the INI keys
  'HideHelloScreen' and 'videorunned', the file name 'video.info'). Methods, the DFM and published event handlers
  are outside this description. }

interface

uses Classes, Forms, ExtCtrls, AppEvnts, OSWMisc;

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
    FVideoPlayList: TOSWCadenceAbleComponent;
    FVideoRunned: Integer;
    FVideoInfoFileName: String;
  end;

implementation

end.
