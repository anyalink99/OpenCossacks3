library StockVclDialogsProbe;

uses
  Windows, Classes, Controls in '..\pascal-vcl-142\Controls.pas',
  Graphics in '..\pascal-vcl-142\Graphics.pas',
  Menus in '..\pascal-fast-vcl-129\Menus.pas',
  Forms in '..\pascal-vcl-142\Forms.pas',
  StdCtrls in '..\pascal-vcl-142\StdCtrls.pas',
  ListActns in '..\pascal-fast-vcl-129\ListActns.pas',
  FlatSB;

function ProbeCombo(Box: TComboBox; Index: Integer): string;
begin
  Box.SelStart := Index;
  Box.SelLength := Index;
  Result := Box.SelText;
  if Box.SelStart = Box.SelLength then
    Result := '';
end;

function ProbeMenus(Menu: TMainMenu; Item: TMenuItem; Command: Integer): TMenuItem;
begin
  Menu.Items.Add(Item);
  Result := Menu.FindItem(Command, fkCommand);
end;

function ProbeListAction(Action: TCustomListAction; Index: Integer): string;
begin
  Result := Action.Strings[Index];
end;

procedure ProbeApplication(Owner: TApplication; const Title: string);
begin
  Owner.Title := Title;
  TPicture.RegisterFileFormat('', '', TBitmap);
  TPicture.UnregisterGraphicClass(TBitmap);
end;

function ProbeWindow(Handle: HWND; const Point: TPoint): Boolean;
begin
  Result := InitializeFlatSB(Handle) and (WindowFromPoint(Point) <> 0);
end;

procedure ProbeDrag(Control: TControl);
begin
  Control.BeginDrag(False);
end;

exports ProbeCombo, ProbeMenus, ProbeListAction, ProbeApplication, ProbeWindow, ProbeDrag;

begin
end.
