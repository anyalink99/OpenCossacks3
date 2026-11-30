unit GB00477748_OUT2;

{ Forms.TCustomForm.SetFocusedControl, stock Delphi 7.1 text.  TCustomForm and
  TScreen are declared with their real Delphi 7.1 fields (Forms.pas) on the real
  VCL ancestors, so the private fields the routine touches sit at their native
  offsets; TScrollingWinControl and TForm are named after their native class
  reference slots (TC00470E24, TC00472090) so the prover binds the class
  references of the two "is" tests. }

interface

uses Windows, Messages, Classes, Graphics, Menus, Controls, Forms;

type
  TCustomForm = class;
  TC00472090 = class;

  { Forms.TScrollingWinControl (VMT 00470E70): real fields and the virtual
    methods it introduces, in source order }
  TC00470E24 = class(TWinControl)
  private
    FHorzScrollBar: TControlScrollBar;
    FVertScrollBar: TControlScrollBar;
    FAutoScroll: Boolean;
    FAutoRangeCount: Integer;
    FUpdatingScrollBars: Boolean;
  protected
    function AutoScrollEnabled: Boolean; virtual; abstract;
    procedure AutoScrollInView(AControl: TControl); virtual; abstract;
    procedure Resizing(State: TWindowState); virtual; abstract;
  end;

  TCustomForm = class(TC00470E24)
  private
    FActiveControl: TWinControl;
    FFocusedControl: TWinControl;
    FBorderIcons: TBorderIcons;
    FBorderStyle: TFormBorderStyle;
    FSizeChanging: Boolean;
    FWindowState: TWindowState;
    FShowAction: TShowAction;
    FKeyPreview: Boolean;
    FActive: Boolean;
    FFormStyle: TFormStyle;
    FPosition: TPosition;
    FDefaultMonitor: TDefaultMonitor;
    FTileMode: TTileMode;
    FDropTarget: Boolean;
    FOldCreateOrder: Boolean;
    FPrintScale: TPrintScale;
    FCanvas: TControlCanvas;
    FHelpFile: string;
    FIcon: TIcon;
    FInCMParentBiDiModeChanged: Boolean;
    FMenu: TMainMenu;
    FModalResult: TModalResult;
    FDesigner: IDesignerHook;
    FClientHandle: HWND;
    FWindowMenu: TMenuItem;
    FPixelsPerInch: Integer;
    FObjectMenuItem: TMenuItem;
    FOleForm: IOleForm;
    FClientWidth: Integer;
    FClientHeight: Integer;
    FTextHeight: Integer;
    FDefClientProc: TFarProc;
    FClientInstance: TFarProc;
    FActiveOleControl: TWinControl;
    FSavedBorderStyle: TFormBorderStyle;
    FOnActivate: TNotifyEvent;
    FOnClose: TCloseEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FOnDeactivate: TNotifyEvent;
    FOnHelp: THelpEvent;
    FOnHide: TNotifyEvent;
    FOnPaint: TNotifyEvent;
    FOnShortCut: TShortCutEvent;
    FOnShow: TNotifyEvent;
    FOnCreate: TNotifyEvent;
    FOnDestroy: TNotifyEvent;
    FAlphaBlend: Boolean;
    FAlphaBlendValue: Byte;
    FScreenSnap: Boolean;
    FSnapBuffer: Integer;
    FTransparentColor: Boolean;
    FTransparentColorValue: TColor;
  public
    function SetFocusedControl(Control: TWinControl): Boolean; virtual;
  end;

  { Forms.TForm }
  TC00472090 = class(TCustomForm)
  end;

  TScreen = class(TComponent)
  private
    FFonts: TStrings;
    FImes: TStrings;
    FDefaultIme: string;
    FDefaultKbLayout: HKL;
    FPixelsPerInch: Integer;
    FCursor: TCursor;
    FCursorCount: Integer;
    FForms: TList;
    FCustomForms: TList;
    FDataModules: TList;
    FMonitors: TList;
    FCursorList: Pointer;
    FDefaultCursor: HCURSOR;
    FActiveControl: TWinControl;
    FActiveCustomForm: TCustomForm;
    FActiveForm: TC00472090;
    FLastActiveControl: TWinControl;
    FLastActiveCustomForm: TCustomForm;
    FFocusedForm: TCustomForm;
    FSaveFocusedList: TList;
    FHintFont: TFont;
    FIconFont: TFont;
    FMenuFont: TFont;
    FAlignLevel: Word;
    FControlState: TControlState;
    FOnActiveControlChange: TNotifyEvent;
    FOnActiveFormChange: TNotifyEvent;
  public
    procedure UpdateLastActive;
  end;

var
  dep_008F3C20: Integer;    { Forms.FocusCount }
  dep_00900038: TScreen;    { Forms.Screen }

function dep_0047362C(Handle: HWnd; Msg: Word): Boolean;   { Forms.SendFocusMessage }

implementation

procedure TScreen.UpdateLastActive;
begin
end;

function dep_0047362C(Handle: HWnd; Msg: Word): Boolean;
begin
  Result := False;
end;

function TCustomForm.SetFocusedControl(Control: TWinControl): Boolean;
var
  FocusHandle: HWnd;
  TempControl: TWinControl;
begin
  Result := False;
  Inc(dep_008F3C20);
  if FDesigner = nil then
    if Control <> Self then
      FActiveControl := Control else
      FActiveControl := nil;
  dep_00900038.FActiveControl := Control;
  dep_00900038.FActiveCustomForm := Self;
  dep_00900038.FCustomForms.Remove(Self);
  dep_00900038.FCustomForms.Insert(0, Self);
  if Self is TC00472090 then
  begin
    dep_00900038.FActiveForm := TC00472090(Self);
    dep_00900038.FForms.Remove(Self);
    dep_00900038.FForms.Insert(0, Self);
  end
  else dep_00900038.FActiveForm := nil;
  if not (csFocusing in Control.ControlState) then
  begin
    Control.ControlState := Control.ControlState + [csFocusing];
    try
      if dep_00900038.FFocusedForm <> Self then
      begin
        if dep_00900038.FFocusedForm <> nil then
        begin
          FocusHandle := dep_00900038.FFocusedForm.Handle;
          dep_00900038.FFocusedForm := nil;
          if not dep_0047362C(FocusHandle, CM_DEACTIVATE) then Exit;
        end;
        dep_00900038.FFocusedForm := Self;
        if not dep_0047362C(Handle, CM_ACTIVATE) then Exit;
      end;
      if FFocusedControl = nil then FFocusedControl := Self;
      if FFocusedControl <> Control then
      begin
        while (FFocusedControl <> nil) and not
          FFocusedControl.ContainsControl(Control) do
        begin
          FocusHandle := FFocusedControl.Handle;
          FFocusedControl := FFocusedControl.Parent;
          if not dep_0047362C(FocusHandle, CM_EXIT) then Exit;
        end;
        while FFocusedControl <> Control do
        begin
          TempControl := Control;
          while TempControl.Parent <> FFocusedControl do
            TempControl := TempControl.Parent;
          FFocusedControl := TempControl;
          if not dep_0047362C(TempControl.Handle, CM_ENTER) then Exit;
        end;
        TempControl := Control.Parent;
        while TempControl <> nil do
        begin
          if TempControl is TC00470E24 then
            TC00470E24(TempControl).AutoScrollInView(Control);
          TempControl := TempControl.Parent;
        end;
        Perform(CM_FOCUSCHANGED, 0, Longint(Control));
        if (FActiveOleControl <> nil) and (FActiveOleControl <> Control) then
          FActiveOleControl.Perform(CM_UIDEACTIVATE, 0, 0);
      end;
    finally
      Control.ControlState := Control.ControlState - [csFocusing];
    end;
    dep_00900038.UpdateLastActive;
    Result := True;
  end;
end;

end.
