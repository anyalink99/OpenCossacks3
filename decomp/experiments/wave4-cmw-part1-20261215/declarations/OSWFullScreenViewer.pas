unit OSWFullScreenViewer;

interface

uses
  Classes, Controls, Forms, Menus, OSWScene;

type
  TOSWScreenDepth = (sd8bits, sd16bits, sd24bits, sd32bits);

  TOSWFullScreenViewer = class(TOSWNonVisualViewer)
  public
    FOwnsWindow: Boolean;
    FWindow: TForm;
    FDeviceContext: Cardinal;
    FColorDepth: TOSWScreenDepth;
    FActive: Boolean;
    FDisplayModeChanged: Boolean;
    FManualRendering: Boolean;
    FModeUpdateCount: Integer;
    FOnMouseDown: TMouseEvent;
    FOnMouseUp: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseWheel: TMouseWheelEvent;
    FOnMouseWheelDown: TMouseWheelUpDownEvent;
    FOnMouseWheelUp: TMouseWheelUpDownEvent;
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnKeyDown: TKeyEvent;
    FOnKeyUp: TKeyEvent;
    FOnKeyPress: TKeyPressEvent;
    FOnClose: TCloseEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FWindowProc: TWndMethod;
    FKeepOnTop: Boolean;
    FVSyncMode: TVSyncMode;
    FFrequency: Integer;
    FCursor: TCursor;
    FPopupMenu: TPopupMenu;
    FOnPaint: TNotifyEvent;
    FVideoModeIndex: Integer;
    FSuppressRendering: Boolean;
  end;

implementation

end.
