unit AppEvnts;

{$IFDEF FPC}
{$MODE DELPHI}
{$ENDIF}

interface

uses
  Windows, Messages, SysUtils, Classes, Forms, ActnList;

type
  TMessageEvent = procedure(var Msg: TMsg; var Handled: Boolean) of object;
  TSettingChangeEvent = procedure(Sender: TObject; Flag: Integer;
    const Section: string; var Result: Longint) of object;

  TCustomApplicationEvents = class(TApplicationProperties)
  private
    FOnMessage: TMessageEvent;
    FOnShortCut: TShortCutEvent;
    FOnSettingChange: TSettingChangeEvent;
    procedure SetOnShortCut(const AValue: TShortCutEvent);
  protected
    property OnMessage: TMessageEvent read FOnMessage write FOnMessage;
    property OnShortCut: TShortCutEvent read FOnShortCut write SetOnShortCut;
    property OnSettingChange: TSettingChangeEvent read FOnSettingChange write FOnSettingChange;
  public
    destructor Destroy; override;
    procedure Activate;
    procedure CancelDispatch;
  end;

  TApplicationEvents = class(TCustomApplicationEvents)
  published
    property OnActionExecute;
    property OnActionUpdate;
    property OnActivate;
    property OnDeactivate;
    property OnException;
    property OnIdle;
    property OnHelp;
    property OnHint;
    property OnMessage;
    property OnMinimize;
    property OnRestore;
    property OnShowHint;
    property OnShortCut;
    property OnSettingChange;
    property OnModalBegin;
    property OnModalEnd;
  end;

implementation

destructor TCustomApplicationEvents.Destroy;
begin
  if not (csDesigning in ComponentState) and Assigned(Application) and
     Assigned(FOnShortCut) and
     (TMethod(Application.OnShortcut).Data = TMethod(FOnShortCut).Data) and
     (TMethod(Application.OnShortcut).Code = TMethod(FOnShortCut).Code) then
  begin
    Application.OnShortcut := nil;
  end;
  inherited Destroy;
end;

procedure TCustomApplicationEvents.SetOnShortCut(const AValue: TShortCutEvent);
begin
  if (TMethod(FOnShortCut).Data = TMethod(AValue).Data) and
     (TMethod(FOnShortCut).Code = TMethod(AValue).Code) then
    Exit;
  if not (csDesigning in ComponentState) and Assigned(Application) and
     Assigned(FOnShortCut) and
     (TMethod(Application.OnShortcut).Data = TMethod(FOnShortCut).Data) and
     (TMethod(Application.OnShortcut).Code = TMethod(FOnShortCut).Code) then
  begin
    Application.OnShortcut := nil;
  end;
  FOnShortCut := AValue;
  if not (csDesigning in ComponentState) and Assigned(Application) and
     Assigned(FOnShortCut) then
  begin
    Application.OnShortcut := FOnShortCut;
  end;
end;

procedure TCustomApplicationEvents.Activate;
begin
  if not (csDesigning in ComponentState) and Assigned(Application) and
     Assigned(FOnShortCut) then
  begin
    Application.OnShortcut := FOnShortCut;
  end;
end;

procedure TCustomApplicationEvents.CancelDispatch;
begin
  // Multi-caster dispatch cancellation is not used under LCL ApplicationProperties.
end;

initialization
  RegisterClass(TApplicationEvents);

end.
