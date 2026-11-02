unit C3ProjectMode;
interface
uses SysUtils,C3MapRestore;
type
 TNavigation=class procedure Clear;end;
 TRoot=class Gap004:array[0..227]of Byte;Navigation:TNavigation;end;
 TOptions=class Gap004:array[0..23]of Byte;Flag:Boolean;procedure SetState(Value:Byte);end;
 TVisible=class
 procedure V00;virtual;abstract;procedure V04;virtual;abstract;procedure V08;virtual;abstract;procedure V0C;virtual;abstract;procedure V10;virtual;abstract;procedure V14;virtual;abstract;procedure V18;virtual;abstract;procedure V1C;virtual;abstract;procedure V20;virtual;abstract;procedure V24;virtual;abstract;procedure V28;virtual;abstract;procedure V2C;virtual;abstract;procedure V30;virtual;abstract;procedure V34;virtual;abstract;procedure SetVisible(Value:Boolean);virtual;abstract;end;
 TRenderer=class procedure Show(Value:TObject);procedure Hide(Value:TObject);end;
 TControls=class procedure SetEnabled(Value:Boolean);end;
 TOverlay=class procedure SetEnabled(Value:Boolean);end;
 TFlag=class Gap004:array[0..43]of Byte;Enabled:Boolean;end;
 THUD=class procedure Reset;end;
 TSelection=class(C3MapRestore.TSelection)procedure EnterMode;procedure LeaveMode;end;
 TWorkers=class(C3MapRestore.TWorkerState)procedure EnterMode;procedure LeaveMode;end;
 TProject=class
 Gap004:array[0..87]of Byte;HUD:THUD;Control:TObject;Workers:TWorkers;Selection:TSelection;Options:TOptions;Renderer:TRenderer;Mode:Byte;Gap075:array[0..290]of Byte;AlternateMode:Byte;
 procedure RestoreMode(Value:Byte;Refresh:Boolean);
 procedure BeginEdit(Value:Boolean);function Root:TRoot;function Visibility:TVisible;function Controls:TControls;function Overlay:TOverlay;function FlagObject:TFlag;procedure Refresh;
 end;
procedure BeforeMode;procedure AfterMode;
implementation
procedure Boundary;begin raise Exception.Create('Retained native project mode service');end;
procedure TNavigation.Clear;begin Boundary;end;
procedure TOptions.SetState(Value:Byte);begin Boundary;end;
procedure TRenderer.Show(Value:TObject);begin Boundary;end;
procedure TRenderer.Hide(Value:TObject);begin Boundary;end;
procedure TControls.SetEnabled(Value:Boolean);begin Boundary;end;
procedure TOverlay.SetEnabled(Value:Boolean);begin Boundary;end;
procedure THUD.Reset;begin Boundary;end;
procedure TSelection.EnterMode;begin Boundary;end;
procedure TSelection.LeaveMode;begin Boundary;end;
procedure TWorkers.EnterMode;begin Boundary;end;
procedure TWorkers.LeaveMode;begin Boundary;end;
procedure TProject.BeginEdit(Value:Boolean);begin Boundary;end;
function TProject.Root:TRoot;begin Boundary;Result:=nil;end;
function TProject.Visibility:TVisible;begin Boundary;Result:=nil;end;
function TProject.Controls:TControls;begin Boundary;Result:=nil;end;
function TProject.Overlay:TOverlay;begin Boundary;Result:=nil;end;
function TProject.FlagObject:TFlag;begin Boundary;Result:=nil;end;
procedure TProject.Refresh;begin Boundary;end;
procedure BeforeMode;begin Boundary;end;
procedure AfterMode;begin Boundary;end;
procedure TProject.RestoreMode(Value:Byte;Refresh:Boolean);
begin BeginEdit(False);Root.Navigation.Clear;Workers.Reset;Selection.Reset;
if Mode=2then begin Selection.ClearMode;BeforeMode;end;Mode:=Value;
if Mode=2then begin if Options.Flag then Options.SetState(3)else if AlternateMode=2then Options.SetState(1)else Options.SetState(2);end else Options.SetState(0);
if Mode=2then begin Visibility.SetVisible(False);Workers.EnterMode;Selection.EnterMode;end else begin Visibility.SetVisible(True);Selection.LeaveMode;Workers.LeaveMode;end;
if Mode<>0then begin Renderer.Show(Control);Controls.SetEnabled(True);Overlay.SetEnabled(True);FlagObject.Enabled:=True;end else begin Renderer.Hide(Control);Controls.SetEnabled(False);Overlay.SetEnabled(False);FlagObject.Enabled:=False;end;
if Mode=2then begin HUD.Reset;Selection.ClearMode;AfterMode;end;if Refresh then Self.Refresh;
end;
end.
