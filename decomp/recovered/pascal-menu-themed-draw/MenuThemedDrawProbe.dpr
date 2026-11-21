library MenuThemedDrawProbe;

uses Windows, Graphics, Menus in 'Menus.pas';

type
  TMenuItemAccess = class(TMenuItem);

procedure DrawMenuItem(Item: TMenuItem; Canvas: TCanvas; Bounds: TRect;
  State: TOwnerDrawState; TopLevel: Boolean); stdcall;
begin
  TMenuItemAccess(Item).AdvancedDrawItem(Canvas, Bounds, State, TopLevel);
end;

exports DrawMenuItem;

begin
end.
