unit OSWWin32Viewer;

{ Declarations only. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWContext, OSWScene, OSWVectorTypes;

type
  TTouchEvent = procedure(x, y, touchwidth, touchheight: Integer; touchid: Cardinal; multitouch: Boolean) of object;

  TOSWSceneViewer = class;

  { InstanceSize 592 }
  TOSWSceneViewer = class(TWinControl)
  public
    FBuffer: TOSWSceneBuffer; // +208
    FVSync: TVSyncMode; // +20C
    FOwnDC: HDC; // +210
    FOnMouseEnter: TNotifyEvent; // +218
    FOnMouseLeave: TNotifyEvent; // +220
    FMouseInControl: Boolean; // +228
    FIsOpenGLAvailable: Boolean; // +229
    FPad22A: array[0..7] of Byte; // +22A
    FUpdating: Boolean; // +232
    FPad233: array[0..4] of Byte; // +233
    FOnTouchMove: TTouchEvent; // +238
    FOnTouchUp: TTouchEvent; // +240
    FOnTouchDown: TTouchEvent; // +248
    procedure DoBeforeRender(Sender: TObject); virtual; // @0058EE70
    procedure VirtualSlot51; virtual; // @0058EE7C ?
    procedure VirtualSlot52; virtual; // @0058EE90 ?
    constructor Create(AOwner: TComponent); override; // @0058E97C
    procedure Loaded; override; // @0058EE5C
    procedure CreateWnd; override; // @0058EBCC
    procedure DestroyWnd; override; // @0058EC24
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @0058EA94
    procedure CreateParams(var Params: TCreateParams); override; // @0058EBAC
    destructor Destroy; override; // @0058EA5C
    procedure RecreateWnd; // @0058EAD4
    procedure SetBeforeRender(Value: TNotifyEvent); // @0058EADC
    function GetBeforeRender: TNotifyEvent; // @0058EAFC
    procedure SetPostRender(Value: TNotifyEvent); // @0058EB14
    function GetPostRender: TNotifyEvent; // @0058EB34
    procedure SetAfterRender(Value: TNotifyEvent); // @0058EB4C
    function GetAfterRender: TNotifyEvent; // @0058EB6C
    procedure SetCamera(Value: TOSWCamera); // @0058EB84
    function GetCamera: TOSWCamera; // @0058EB90
    procedure SetBuffer(Value: TOSWSceneBuffer); // @0058EBA0
    function FrameCount: Integer; // @0058EE98
    function LastFrameTime: Single; // @0058EEA8
    function FramesPerSecond: Single; // @0058EEC0
    procedure ResetPerformanceMonitor; // @0058EED8
    procedure CalcPerformanceMonitor(Frames: Integer); // @0058EEE4
    function GetFieldOfView: Single; // @0058EEF0
    function GetIsRenderingContextAvailable: Boolean; // @0058EF4C
    procedure SetFieldOfView(Value: Single); // @0058EF78
    procedure BeginUpdate; // @0058EFCC
    procedure EndUpdate; // @0058EFD4
    property IsRenderingContextAvailable: Boolean read GetIsRenderingContextAvailable; // ?
    property IsOpenGLAvailable: Boolean read FIsOpenGLAvailable write FIsOpenGLAvailable; // ?
    property MouseInControl: Boolean read FMouseInControl write FMouseInControl; // ?
    property OwnDC: HDC read FOwnDC write FOwnDC; // ?
    property Updating: Boolean read FUpdating write FUpdating; // ?
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT; // @0058ECA4
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSync: TVSyncMode read FVSync write FVSync;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
    property FieldOfView: Single read GetFieldOfView write SetFieldOfView;
    property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
    property OnMouseEnter: TNotifyEvent read FOnMouseEnter write FOnMouseEnter;
    property OnTouchMove: TTouchEvent read FOnTouchMove write FOnTouchMove;
    property OnTouchUp: TTouchEvent read FOnTouchUp write FOnTouchUp;
    property OnTouchDown: TTouchEvent read FOnTouchDown write FOnTouchDown;
    property Align;
    property Anchors;
    property DragCursor;
    property DragMode;
    property Enabled;
    property HelpContext;
    property Hint;
    property PopupMenu;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnKeyDown;
    property OnKeyUp;
    property OnContextPopup;
    property TabStop;
    property TabOrder;
    property OnEnter;
    property OnExit;
  end;


implementation

procedure TOSWSceneViewer.DoBeforeRender(Sender: TObject); {@0058EE70}
begin
end;

procedure TOSWSceneViewer.VirtualSlot51; {@0058EE7C}
begin
end;

procedure TOSWSceneViewer.VirtualSlot52; {@0058EE90}
begin
end;

constructor TOSWSceneViewer.Create(AOwner: TComponent); {@0058E97C}
begin
end;

procedure TOSWSceneViewer.CreateParams(var Params: TCreateParams); {@0058EBAC}
begin
end;

procedure TOSWSceneViewer.Notification(AComponent: TComponent; Operation: TOperation); {@0058EA94}
begin
end;

procedure TOSWSceneViewer.Loaded; {@0058EE5C}
begin
end;

procedure TOSWSceneViewer.CreateWnd; {@0058EBCC}
begin
end;

procedure TOSWSceneViewer.DestroyWnd; {@0058EC24}
begin
end;

destructor TOSWSceneViewer.Destroy; {@0058EA5C}
begin
end;








procedure TOSWSceneViewer.RecreateWnd; {@0058EAD4}
begin
end;

procedure TOSWSceneViewer.SetBeforeRender(Value: TNotifyEvent); {@0058EADC}
begin
end;

function TOSWSceneViewer.GetBeforeRender: TNotifyEvent; {@0058EAFC}
begin
end;

procedure TOSWSceneViewer.SetPostRender(Value: TNotifyEvent); {@0058EB14}
begin
end;

function TOSWSceneViewer.GetPostRender: TNotifyEvent; {@0058EB34}
begin
end;

procedure TOSWSceneViewer.SetAfterRender(Value: TNotifyEvent); {@0058EB4C}
begin
end;

function TOSWSceneViewer.GetAfterRender: TNotifyEvent; {@0058EB6C}
begin
end;

procedure TOSWSceneViewer.SetCamera(Value: TOSWCamera); {@0058EB84}
begin
end;

function TOSWSceneViewer.GetCamera: TOSWCamera; {@0058EB90}
begin
end;

procedure TOSWSceneViewer.SetBuffer(Value: TOSWSceneBuffer); {@0058EBA0}
begin
end;

function TOSWSceneViewer.FrameCount: Integer; {@0058EE98}
begin
end;

function TOSWSceneViewer.LastFrameTime: Single; {@0058EEA8}
begin
end;

function TOSWSceneViewer.FramesPerSecond: Single; {@0058EEC0}
begin
end;

procedure TOSWSceneViewer.ResetPerformanceMonitor; {@0058EED8}
begin
end;

procedure TOSWSceneViewer.CalcPerformanceMonitor(Frames: Integer); {@0058EEE4}
begin
end;

function TOSWSceneViewer.GetFieldOfView: Single; {@0058EEF0}
begin
end;

function TOSWSceneViewer.GetIsRenderingContextAvailable: Boolean; {@0058EF4C}
begin
end;

procedure TOSWSceneViewer.SetFieldOfView(Value: Single); {@0058EF78}
begin
end;

procedure TOSWSceneViewer.BeginUpdate; {@0058EFCC}
begin
end;

procedure TOSWSceneViewer.EndUpdate; {@0058EFD4}
begin
end;

procedure TOSWSceneViewer.WMPaint(var Message: TWMPaint); {@0058ECA4}
begin
end;

end.
