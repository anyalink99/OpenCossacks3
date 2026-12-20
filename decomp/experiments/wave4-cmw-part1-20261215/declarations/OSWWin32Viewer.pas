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
    FField0482: Boolean;
    FField0333: Boolean;
    FField0407: TPoint;
    FField0479: Boolean;
    FOnTouchMove: TTouchEvent;
    FOnTouchUp: TTouchEvent;
    FOnTouchDown: TTouchEvent;
  end;

implementation

end.
