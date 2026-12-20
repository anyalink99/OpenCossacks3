unit OSWFullScreenViewer;
{$I oc3.inc}

{ PORT: TODO minimal stub (r22). Only the declarations XViewer/XProject/WinMain/XDScriptProject use.
  Native class TOSWFullScreenViewer = class(TOSWNonVisualViewer), size $100. Bodies are not ported yet;
  field offsets in comments come from XViewer's native accesses. }

interface

uses
  Windows, Classes, Controls, Forms, OSWScene;

type
  TScreenDepth = (sd8bits, sd16bits, sd24bits, sd32bits);  { PORT: TODO verify }

  TOSWFullScreenViewer = class(TOSWNonVisualViewer)
  public   { PORT: fields read by other units }
    FField58: Integer;                           { 58 PORT: TODO }
    FScreenMode: Integer;                        { PORT: TODO offset }
    FScreenDepth: TScreenDepth;                  { PORT: TODO offset }
    FField66: Boolean;                           { 66 switched resolution }
    FStayOnTop: Boolean;                         { E0 }
    FVSync: Byte;                                { E1 }
    FRefreshRate: Integer;                       { E4 }
    FCursor: TCursor;                            { E8 }
    FNoRender: Boolean;                          { PORT: TODO offset }
    FForm: TForm;
    FOnPaint: TNotifyEvent;
    FOnMouseDown: TMouseEvent;
    FOnMouseUp: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseWheel: TMouseWheelEvent;
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FOnClose: TCloseEvent;
    FOnKeyUp: TKeyEvent;
    FOnKeyDown: TKeyEvent;
    FOnKeyPress: TKeyPressEvent;
    function GetFField34: Integer;
    function GetFField38: Integer;
  public
    constructor Create(AOwner: TComponent); override;
    procedure Sub_00403490(BaseObject: TOSWBaseSceneObject = nil); override; { Render }
    procedure Sub_0057AFFC;                                                    { PORT: TODO }
    procedure Sub_0057B150;                                                    { PORT: TODO BeginUpdate-like }
    procedure Sub_0057B154;                                                    { PORT: TODO EndUpdate-like }
    procedure Sub_0057B1C4(AMode: Integer);                                    { PORT: TODO set screen mode }
    procedure Sub_0057B2CC;                                                    { PORT: TODO restore resolution }
    procedure Sub_0057B2DC;                                                    { PORT: TODO }
    procedure Sub_0057B3A4(AActive: Boolean);                                  { PORT: TODO active }
    procedure SetForm(AForm: TForm);                                           { 0x57B814 }
    procedure SetStayOnTop(Value: Boolean);                                    { 0x57B8D8 }
    procedure SetOnCloseQuery(const Value: TCloseQueryEvent);                  { 0x57B8F4 }
    procedure SetOnClose(const Value: TCloseEvent);                            { 0x57B928 }
    procedure SetOnKeyPress(const Value: TKeyPressEvent);                      { 0x57B95C }
    procedure SetOnKeyUp(const Value: TKeyEvent);                              { 0x57B990 }
    procedure SetOnKeyDown(const Value: TKeyEvent);                            { 0x57B9C4 }
    procedure SetOnMouseWheel(const Value: TMouseWheelEvent);                  { 0x57B9F8 }
    procedure SetOnClick(const Value: TNotifyEvent);                           { 0x57BA94 }
    procedure SetOnDblClick(const Value: TNotifyEvent);                        { 0x57BAC8 }
    procedure SetOnMouseMove(const Value: TMouseMoveEvent);                    { 0x57BAFC }
    procedure SetOnMouseDown(const Value: TMouseEvent);                        { 0x57BB30 }
    procedure SetOnMouseUp(const Value: TMouseEvent);                          { 0x57BB5C }
    procedure SetCursor(Value: TCursor);                                       { 0x57BB88 }
    function Sub_0057BBD4: HWND;                                               { PORT: TODO window handle }
    property FField34: Integer read GetFField34;
    property FField38: Integer read GetFField38;
    property FField0E4: Integer read FRefreshRate;
    property ScreenMode: Integer read FScreenMode;
    property ScreenDepth: TScreenDepth read FScreenDepth write FScreenDepth;
    property SwitchedResolution: Boolean read FField66;
    property NoRender: Boolean read FNoRender write FNoRender;
    property OnPaint: TNotifyEvent read FOnPaint write FOnPaint;
  end;

procedure Sub_0057B1C4(V: TOSWFullScreenViewer; AMode: Integer);

implementation

constructor TOSWFullScreenViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);  { PORT: TODO body 0x57AF04 }
end;

function TOSWFullScreenViewer.GetFField34: Integer; begin Result := Width; end;
function TOSWFullScreenViewer.GetFField38: Integer; begin Result := Height; end;
procedure TOSWFullScreenViewer.Sub_00403490(BaseObject: TOSWBaseSceneObject); begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057AFFC; begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B150; begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B154; begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B1C4(AMode: Integer); begin FScreenMode := AMode; { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B2CC; begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B2DC; begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.Sub_0057B3A4(AActive: Boolean); begin { PORT: TODO } end;
procedure TOSWFullScreenViewer.SetForm(AForm: TForm); begin FForm := AForm; { PORT: TODO } end;
procedure TOSWFullScreenViewer.SetStayOnTop(Value: Boolean); begin FStayOnTop := Value; { PORT: TODO } end;
procedure TOSWFullScreenViewer.SetOnCloseQuery(const Value: TCloseQueryEvent); begin FOnCloseQuery := Value; end;
procedure TOSWFullScreenViewer.SetOnClose(const Value: TCloseEvent); begin FOnClose := Value; end;
procedure TOSWFullScreenViewer.SetOnKeyPress(const Value: TKeyPressEvent); begin FOnKeyPress := Value; end;
procedure TOSWFullScreenViewer.SetOnKeyUp(const Value: TKeyEvent); begin FOnKeyUp := Value; end;
procedure TOSWFullScreenViewer.SetOnKeyDown(const Value: TKeyEvent); begin FOnKeyDown := Value; end;
procedure TOSWFullScreenViewer.SetOnMouseWheel(const Value: TMouseWheelEvent); begin FOnMouseWheel := Value; end;
procedure TOSWFullScreenViewer.SetOnClick(const Value: TNotifyEvent); begin FOnClick := Value; end;
procedure TOSWFullScreenViewer.SetOnDblClick(const Value: TNotifyEvent); begin FOnDblClick := Value; end;
procedure TOSWFullScreenViewer.SetOnMouseMove(const Value: TMouseMoveEvent); begin FOnMouseMove := Value; end;
procedure TOSWFullScreenViewer.SetOnMouseDown(const Value: TMouseEvent); begin FOnMouseDown := Value; end;
procedure TOSWFullScreenViewer.SetOnMouseUp(const Value: TMouseEvent); begin FOnMouseUp := Value; end;
procedure TOSWFullScreenViewer.SetCursor(Value: TCursor); begin FCursor := Value; { PORT: TODO } end;
function TOSWFullScreenViewer.Sub_0057BBD4: HWND; begin Result := 0; { PORT: TODO } end;

procedure Sub_0057B1C4(V: TOSWFullScreenViewer; AMode: Integer);
begin
  V.Sub_0057B1C4(AMode);
end;

end.
