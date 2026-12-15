unit frmAIXVarsEditor;

interface

uses Classes, ExtCtrls, Forms, Grids, Menus, StdCtrls, XStateMachine;

type
  TAIXVarsEditor = class(TForm) // @size $318
  published
    StringGrid: TStringGrid; // @offset $2F8
    PanelControls: TPanel; // @offset $2FC
    ButtonRefresh: TButton; // @offset $300
    ButtonApply: TButton; // @offset $304
    PopupMenu: TPopupMenu; // @offset $308
    RemoveAll: TMenuItem; // @offset $30C
    ButtonData: TButton; // @offset $310
    procedure ButtonRefreshClick(Sender: TObject); // @addr $89F5F0
    procedure ButtonApplyClick(Sender: TObject); // @addr $89F5F8
    procedure RemoveAllClick(Sender: TObject); // @addr $89F6CC
    procedure ButtonDataClick(Sender: TObject); // @addr $89F6E8
  public
    FSource: TXStateMachineStack; // @offset $314
    procedure DoEditApply(Sender: TObject); // @addr $89F340
    procedure RefreshValues; // @addr $89F468
    procedure SetVariables(Source: TXStateMachineStack); // @addr $89F2FC
  end;

var
  FAIXVarsEditor: TAIXVarsEditor; // @addr $90543C

function AIXVarsEditor: TAIXVarsEditor; // @addr $89F2BC
procedure ReleaseAIXVarsEditor; // @addr $89F2E0

implementation

uses SysUtils, frmMemoEditor, OSWSerializer;

{$R *.dfm}

{ @routine $89F2BC AIXVarsEditor }
function AIXVarsEditor: TAIXVarsEditor;
begin
  if not Assigned(FAIXVarsEditor) then
    FAIXVarsEditor := TAIXVarsEditor.Create(nil);
  Result := FAIXVarsEditor;
end;
{ @end $89F2BC }

{ @routine $89F2E0 ReleaseAIXVarsEditor }
procedure ReleaseAIXVarsEditor;
begin
  if Assigned(FAIXVarsEditor) then
  begin
    FAIXVarsEditor.Free;
    FAIXVarsEditor := nil;
  end;
end;
{ @end $89F2E0 }

{ @routine $89F2FC TAIXVarsEditor_SetVariables }
procedure TAIXVarsEditor.SetVariables(Source: TXStateMachineStack);
begin
  Caption := 'AIX Variables Editor';
  FSource := Source;
  RefreshValues;
end;
{ @end $89F2FC }

{ @routine $89F340 TAIXVarsEditor_DoEditApply }
procedure TAIXVarsEditor.DoEditApply(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if (FSource <> nil) and (FSource.FData <> nil) then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(Int64(0), soBeginning);
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    FSource.FData.Clear;
    FSource.FData.Assign(Node, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;
{ @end $89F340 }

{ @routine $89F468 TAIXVarsEditor_RefreshValues }
procedure TAIXVarsEditor.RefreshValues;
var
  I: Integer;
begin
  if Assigned(FSource) then
  begin
    StringGrid.RowCount := FSource.GetCount + 2;
    StringGrid.Cells[1, 0] := 'Keys';
    StringGrid.Cells[2, 0] := 'Values';
    StringGrid.Cells[0, StringGrid.RowCount - 1] := '';
    StringGrid.Cells[1, StringGrid.RowCount - 1] := '';
    StringGrid.Cells[2, StringGrid.RowCount - 1] := '';
    for I := 0 to FSource.GetCount - 1 do
    begin
      StringGrid.Cells[0, I + 1] := IntToStr(I);
      StringGrid.Cells[1, I + 1] := FSource.GetNameByIndex(I);
      StringGrid.Cells[2, I + 1] := FSource.GetValueByIndex(I);
    end;
  end;
end;
{ @end $89F468 }

{ @routine $89F5F0 TAIXVarsEditor_ButtonRefreshClick }
procedure TAIXVarsEditor.ButtonRefreshClick(Sender: TObject);
begin
  RefreshValues;
end;
{ @end $89F5F0 }

{ @routine $89F5F8 TAIXVarsEditor_ButtonApplyClick }
procedure TAIXVarsEditor.ButtonApplyClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(FSource) then
  begin
    FSource.Clear;
    for I := 1 to StringGrid.RowCount - 1 do
      if StringGrid.Cells[1, I] <> '' then FSource.Add(StringGrid.Cells[1, I], StringGrid.Cells[2, I]);
    RefreshValues;
  end;
end;
{ @end $89F5F8 }

{ @routine $89F6CC TAIXVarsEditor_RemoveAllClick }
procedure TAIXVarsEditor.RemoveAllClick(Sender: TObject);
begin
  if Assigned(FSource) then
  begin
    FSource.Clear;
    RefreshValues;
  end;
end;
{ @end $89F6CC }

{ @routine $89F6E8 TAIXVarsEditor_ButtonDataClick }
procedure TAIXVarsEditor.ButtonDataClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if FSource <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    Node.Assign(FSource.GetOrCreateStack, False);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := DoEditApply;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;
{ @end $89F6E8 }

// @unit-initialization $89F7C0
// @unit-finalization $89F788
initialization
finalization
  ReleaseAIXVarsEditor;
end.
