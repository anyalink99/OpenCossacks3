library MenuClearProbe;

uses Menus;

procedure RetainClear(Item: TMenuItem); stdcall;
begin
  Item.Clear;
end;

exports RetainClear;

begin
end.
