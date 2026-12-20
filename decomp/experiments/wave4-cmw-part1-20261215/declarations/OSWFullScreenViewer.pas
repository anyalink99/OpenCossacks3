unit OSWFullScreenViewer;

interface

uses
  Classes, Controls, Forms, Menus, OSWScene;

type
  TOSWScreenDepth = (sd8bits, sd16bits, sd24bits, sd32bits);

  TOSWFullScreenViewer = class(TOSWNonVisualViewer)
  public
    FField0574: Boolean;
    FWindow: TForm;
    FDeviceContext: Cardinal;
    FColorDepth: TOSWScreenDepth;
    FActive: Boolean;
    FField0234: Boolean;
    FManualRendering: Boolean;
    FField0478: Integer;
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
    FField0399: Boolean;
    FVSyncMode: TVSyncMode;
    FFrequency: Integer;
    FCursor: TCursor;
    FPopupMenu: TPopupMenu;
    FOnPaint: TNotifyEvent;
    FField1000: Integer;
    FField0841: Boolean;
  end;

implementation

end.
