library Win32GeometryAndQueryProbe;

uses
  Windows in '..\pascal-win32-value-helpers\Windows.pas',
  Types in '..\pascal-win32-value-helpers\Types.pas',
  CommCtrl in '..\pascal-commctrl-listview\CommCtrl.pas',
  ListViewQueryCompatibility in 'ListViewQueryCompatibility.pas';

exports
  IntersectRect,
  UnionRect,
  CenterPoint,
  Failed,
  CreateWindowEx,
  HwndMSWheel,
  ListView_GetItemRect,
  ListView_GetViewRect,
  ListView_GetHoverTime;

begin
end.
