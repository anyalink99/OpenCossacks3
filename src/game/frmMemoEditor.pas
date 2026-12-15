unit frmMemoEditor;

interface

uses Classes, ExtCtrls, Forms, Menus, StdCtrls;

type
  TMemoEditor = class(TForm) // @size $330
  published
    PanelControls: TPanel; // @offset $2F8
    ButtonApply: TButton; // @offset $2FC
    Memo: TMemo; // @offset $300
    PopupMenu: TPopupMenu; // @offset $304
    PopupOpenItem: TMenuItem; // @offset $308
    PopupSaveItem: TMenuItem; // @offset $30C
    ButtonOpen: TButton; // @offset $310
    ButtonSave: TButton; // @offset $314
    procedure ButtonApplyClick(Sender: TObject); // @addr $89EDE8
    procedure PopupOpenItemClick(Sender: TObject); // @addr $89EE08
    procedure PopupSaveItemClick(Sender: TObject); // @addr $89EE78
    procedure FormActivate(Sender: TObject); // @addr $89EF20
    procedure FormDeactivate(Sender: TObject); // @addr $89EF44
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $89EF4C
    procedure FormCreate(Sender: TObject); // @addr $89EF54
    procedure SetOnEnter(Value: TNotifyEvent); // @addr $89EF84
    procedure SetOnExit(Value: TNotifyEvent); // @addr $89EFC4
  public
    FOnApply: TNotifyEvent; // @offset $318
    FOnEnter: TNotifyEvent; // @offset $320
    FOnExit: TNotifyEvent; // @offset $328
    function GetText: AnsiString; // @addr $89EDC4
    procedure SetText(const Value: AnsiString); // @addr $89EDDC
    procedure DoEnter(Sender: TObject); // @addr $89EEE8
    procedure DoExit(Sender: TObject); // @addr $89EF04
  end;

var
  FMemoEditor: TMemoEditor; // @addr $905434

function MemoEditor: TMemoEditor; // @addr $89ED84
procedure ReleaseMemoEditor; // @addr $89EDA8

implementation

uses OSWCrossPlatform, OSWMisc;

{$R *.dfm}

{ @routine $89ED84 MemoEditor }
function MemoEditor: TMemoEditor;
begin
  if not Assigned(FMemoEditor) then
    FMemoEditor := TMemoEditor.Create(nil);
  Result := FMemoEditor;
end;
{ @end $89ED84 }

{ @routine $89EDA8 ReleaseMemoEditor }
procedure ReleaseMemoEditor;
begin
  if Assigned(FMemoEditor) then
  begin
    FMemoEditor.Free;
    FMemoEditor := nil;
  end;
end;
{ @end $89EDA8 }

{ @routine $89EDC4 TMemoEditor_GetText }
function TMemoEditor.GetText: AnsiString;
begin
  Result := Memo.Text;
end;
{ @end $89EDC4 }

{ @routine $89EDDC TMemoEditor_SetText }
procedure TMemoEditor.SetText(const Value: AnsiString);
begin
  Memo.Text := Value;
end;
{ @end $89EDDC }

{ @routine $89EDE8 TMemoEditor_ButtonApplyClick }
procedure TMemoEditor.ButtonApplyClick(Sender: TObject);
begin
  if Assigned(FOnApply) then FOnApply(Self);
end;
{ @end $89EDE8 }

{ @routine $89EE08 TMemoEditor_PopupOpenItemClick }
procedure TMemoEditor.PopupOpenItemClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OSWCrossPlatform.OpenDialog(FileName, 'Open file') then Memo.Lines.LoadFromFile(FileName);
end;
{ @end $89EE08 }

{ @routine $89EE78 TMemoEditor_PopupSaveItemClick }
procedure TMemoEditor.PopupSaveItemClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OSWCrossPlatform.SaveDialog(FileName, 'Open file') then Memo.Lines.SaveToFile(FileName);
end;
{ @end $89EE78 }

{ @routine $89EEE8 TMemoEditor_DoEnter }
procedure TMemoEditor.DoEnter(Sender: TObject);
begin
  if Assigned(FOnEnter) then FOnEnter(Sender);
end;
{ @end $89EEE8 }

{ @routine $89EF04 TMemoEditor_DoExit }
procedure TMemoEditor.DoExit(Sender: TObject);
begin
  if Assigned(FOnExit) then FOnExit(Sender);
end;
{ @end $89EF04 }

{ @routine $89EF20 TMemoEditor_FormActivate }
procedure TMemoEditor.FormActivate(Sender: TObject);
begin
  if Memo.Focused then DoEnter(Self);
end;
{ @end $89EF20 }

{ @routine $89EF44 TMemoEditor_FormDeactivate }
procedure TMemoEditor.FormDeactivate(Sender: TObject);
begin
  DoExit(Self);
end;
{ @end $89EF44 }

{ @routine $89EF4C TMemoEditor_FormClose }
procedure TMemoEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  DoExit(Self);
end;
{ @end $89EF4C }

{ @routine $89EF54 TMemoEditor_FormCreate }
procedure TMemoEditor.FormCreate(Sender: TObject);
begin
  Memo.OnEnter := DoEnter;
  Memo.OnExit := DoExit;
  DoEnter(Self);
end;
{ @end $89EF54 }

{ @routine $89EF84 TMemoEditor_SetOnEnter }
procedure TMemoEditor.SetOnEnter(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FOnEnter := Value;
  if Active then DoEnter(Self);
end;
{ @end $89EF84 }

{ @routine $89EFC4 TMemoEditor_SetOnExit }
procedure TMemoEditor.SetOnExit(Value: TNotifyEvent);
begin
  if not Assigned(Value) then DoExit(Self);
  FOnExit := Value;
  if not Active then DoExit(Self);
end;
{ @end $89EFC4 }

// @unit-initialization $89F03C
// @unit-finalization $89F004
initialization
finalization
  ReleaseMemoEditor;
end.
