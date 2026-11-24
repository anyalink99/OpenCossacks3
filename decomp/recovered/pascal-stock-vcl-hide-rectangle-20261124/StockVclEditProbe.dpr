library StockVclEditProbe;

uses
  Windows, Controls, Graphics;

procedure HideControl(Control: TControl); stdcall;
begin
  Control.Hide;
end;

procedure DrawBounds(Canvas: TCanvas; const Bounds: TRect); stdcall;
begin
  Canvas.Rectangle(Bounds);
end;

exports
  HideControl, DrawBounds;

begin
end.
