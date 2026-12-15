unit OSWWin32Viewer;

interface

uses
  Windows, Classes, Controls, OSWScene;

type
  TTouchEvent = procedure(X, Y, TouchWidth, TouchHeight: Integer; ID: Cardinal) of object;

  TOSWSceneViewer = class(TWinControl)
  public
    FBuffer: TOSWSceneBuffer;
    FVSyncMode: TVSyncMode;
    FDeviceContext: Cardinal;
    FOnMouseEnter: TNotifyEvent;
    FOnMouseLeave: TNotifyEvent;
    FMouseInWindow: Boolean;
    FGLAvailable: Boolean;
    FLastClientOrigin: TPoint;
    FModeUpdating: Boolean;
    FOnTouchMove: TTouchEvent;
    FOnTouchUp: TTouchEvent;
    FOnTouchDown: TTouchEvent;
  end;

implementation

end.
