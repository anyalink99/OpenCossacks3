unit frmAIXVarsEditor;

{$I oc3.inc}

{ The AIX variables editor form of the native unit frmAIXVarsEditor (RTTI unit name), ported to the LCL.
  Published fields and methods follow the native FieldTable and method table of TAIXVarsEditor (InstanceSize $318);
  FStack (+$314, the edited state machine stack) is a descriptive name. The form is not streamed from a DFM here. }

interface

uses Classes, SysUtils, Controls, StdCtrls, ExtCtrls, Menus, Forms, Grids,
  XStateMachine, OSWSerializer, frmMemoEditor;

type
  TAIXVarsEditor = class(TForm)
    StringGrid: TStringGrid;
    PanelControls: TPanel;
    ButtonRefresh: TButton;
    ButtonApply: TButton;
    PopupMenu: TPopupMenu;
    RemoveAll: TMenuItem;
    ButtonData: TButton;
    procedure ButtonRefreshClick(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure RemoveAllClick(Sender: TObject);
    procedure ButtonDataClick(Sender: TObject);
  private
    FStack: TXStateMachineStack;                 { 314 }
    { memo editor apply handler: reads the edited data back into the stack (0x89F340) }
    procedure Sub_0089F340(Sender: TObject);
  public
    { shows the variables of AStack (0x89F2FC) }
    procedure Sub_0089F2FC(AStack: TXStateMachineStack);
    { fills the grid from the stack (0x89F468) }
    procedure Sub_0089F468;
  end;

{ the editor instance, created on first use (0x89F2BC) }
function Sub_0089F2BC: TAIXVarsEditor;
{ frees the editor instance (0x89F2E0) }
procedure Sub_0089F2E0;

implementation

var
  G0090543C: TAIXVarsEditor;

function Sub_0089F2BC: TAIXVarsEditor;
begin
  if G0090543C = nil then
    G0090543C := TAIXVarsEditor.Create(nil);
  Result := G0090543C;
end;

procedure Sub_0089F2E0;
begin
  if G0090543C <> nil then
  begin
    G0090543C.Free;
    G0090543C := nil;
  end;
end;

{ TAIXVarsEditor }

procedure TAIXVarsEditor.Sub_0089F2FC(AStack: TXStateMachineStack);
begin
  Caption := 'AIX Variables Editor';
  FStack := AStack;
  Sub_0089F468;
end;

procedure TAIXVarsEditor.Sub_0089F340(Sender: TObject);
var
  Parser: TOSWParserEx;
  S: TStringStream;
  P: TOSWParserStruct;
begin
  if (FStack <> nil) and (FStack.FParserStruct <> nil) then
  begin
    S := TStringStream.Create('');
    S.WriteString(frmMemoEditor.Sub_0089ED84.Sub_0089EDC4);
    Parser := TOSWParserEx.Create;
    S.Seek(Int64(0), soBeginning);
    Parser.Sub_0089917C(S);
    P := Parser.Sub_008990A4(0);
    TOSWParserStruct(FStack.FParserStruct).Sub_00895878;
    TOSWParserStruct(FStack.FParserStruct).Sub_00898270(P, False);
    Parser.Free;
    S.Free;
  end;
  frmMemoEditor.Sub_0089ED84.Sub_0089EDDC('');
  frmMemoEditor.Sub_0089ED84.OnApply := nil;
  frmMemoEditor.Sub_0089ED84.SetOnEnter(nil);
  frmMemoEditor.Sub_0089ED84.SetOnExit(nil);
  frmMemoEditor.Sub_0089ED84.Hide;
end;

procedure TAIXVarsEditor.Sub_0089F468;
var
  T: TXStateMachineStack;
  I: Integer;
begin
  T := FStack;
  if T <> nil then
  begin
    StringGrid.RowCount := T.Sub_00865328 + 2;
    StringGrid.Cells[1, 0] := 'Keys';
    StringGrid.Cells[2, 0] := 'Values';
    StringGrid.Cells[0, StringGrid.RowCount - 1] := '';
    StringGrid.Cells[1, StringGrid.RowCount - 1] := '';
    StringGrid.Cells[2, StringGrid.RowCount - 1] := '';
    for I := 0 to FStack.Sub_00865328 - 1 do
    begin
      StringGrid.Cells[0, I + 1] := IntToStr(I);
      StringGrid.Cells[1, I + 1] := FStack.Sub_00865374(I);
      StringGrid.Cells[2, I + 1] := FStack.Sub_008653AC(I);
    end;
  end;
end;

procedure TAIXVarsEditor.ButtonRefreshClick(Sender: TObject);
begin
  Sub_0089F468;
end;

procedure TAIXVarsEditor.ButtonApplyClick(Sender: TObject);
var
  I: Integer;
begin
  if FStack <> nil then
  begin
    FStack.Sub_00865314;
    for I := 1 to StringGrid.RowCount - 1 do
      if StringGrid.Cells[1, I] <> '' then
        FStack.Sub_00865534(StringGrid.Cells[1, I], StringGrid.Cells[2, I]);
    Sub_0089F468;
  end;
end;

procedure TAIXVarsEditor.RemoveAllClick(Sender: TObject);
begin
  if FStack = nil then Exit;
  FStack.Sub_00865314;
  Sub_0089F468;
end;

procedure TAIXVarsEditor.ButtonDataClick(Sender: TObject);
var
  S: TStringStream;
  Parser: TOSWParserEx;
  N: TOSWParserStruct;
begin
  if FStack <> nil then
  begin
    S := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    N := Parser.Sub_00899DBC(nil, '', '', '');
    N.Sub_00898270(FStack.Sub_00866120, False);
    Parser.Sub_00899ADC(S);
    frmMemoEditor.Sub_0089ED84.Sub_0089EDDC(S.DataString);
    frmMemoEditor.Sub_0089ED84.OnApply := Sub_0089F340;
    frmMemoEditor.Sub_0089ED84.Show;
    Parser.Free;
    S.Free;
  end;
end;

initialization

finalization
  { 0x89F788 }
  Sub_0089F2E0;

end.
