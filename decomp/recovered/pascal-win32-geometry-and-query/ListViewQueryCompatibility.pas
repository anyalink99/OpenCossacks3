unit ListViewQueryCompatibility;

interface

uses Windows;

function ListView_GetHoverTime(hwndLV: HWND): Integer;
function ListView_GetViewRect(hwnd: HWND; var prc: TRect): Bool;

implementation

uses CommCtrl;

function ListView_GetHoverTime(hwndLV: HWND): Integer;
begin
  { The native HoverTime getter sends the selected-count message. }
  Result := SendMessage(hwndLV, LVM_GETSELECTEDCOUNT, 0, 0);
end;

function ListView_GetViewRect(hwnd: HWND; var prc: TRect): Bool;
begin
  { Keep the message and output pointer used by the native BoundingRect getter. }
  Result := Bool(SendMessage(hwnd, LVM_GETORIGIN, 0, Longint(@prc)));
end;

end.
