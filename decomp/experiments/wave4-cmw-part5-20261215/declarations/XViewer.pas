unit XViewer;

interface

uses
  Windows, Classes, Controls, Forms, Wave4Base;

type
  TXViewer = class(TComponent)
  public
    FFullScreenViewer: TOSWFullScreenViewer;
    FWindow: TOSWSceneViewer;
    FMemoryViewer: TOSWMemoryViewer;
    FMode: TXViewerMode;
    FCamera: TOSWCamera;
    FParentWindow: HWND;
    FField0751: TForm;
    FOnMouseLeave: TNotifyEvent;
    FOnMouseEnter: TNotifyEvent;
    FOnMouseDown: TMouseEvent;
    FOnMouseUp: TMouseEvent;
    FOnMouseMove: TMouseMoveEvent;
    FOnMouseWheel: TMouseWheelEvent;
    FOnClick: TNotifyEvent;
    FOnDblClick: TNotifyEvent;
    FOnKeyDown: TKeyEvent;
    FOnKeyUp: TKeyEvent;
    FOnKeyPress: TKeyPressEvent;
    FOnClose: TCloseEvent;
    FOnCloseQuery: TCloseQueryEvent;
    FAntiAliasing: TOSWAntiAliasing;
    FVSyncMode: TVSyncMode;
  end;

implementation

end.
