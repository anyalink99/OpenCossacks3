unit frmMemoEditor;

{$I oc3.inc}

{ The memo editor form of the native unit frmMemoEditor (RTTI unit name), ported to the LCL. Published component
  fields as in port/decl/frmMemoEditor.pas (native FieldTable order); the published methods are those of the
  native method table. The form is not streamed from a DFM here (the LCL needs an .lfm for TForm.Create). }

interface

uses Classes, Controls, StdCtrls, ExtCtrls, Menus, Forms, OSWCrossPlatform;

type
  TMemoEditor = class(TForm)
    PanelControls: TPanel;
    ButtonApply: TButton;
    Memo: TMemo;
    PopupMenu: TPopupMenu;
    PopupOpenItem: TMenuItem;
    PopupSaveItem: TMenuItem;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    procedure ButtonApplyClick(Sender: TObject);
    procedure PopupOpenItemClick(Sender: TObject);
    procedure PopupSaveItemClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure SetOnEnter(const Value: TNotifyEvent);
    procedure SetOnExit(const Value: TNotifyEvent);
  private
    FOnApply: TNotifyEvent;
    FOnEnter: TNotifyEvent;
    FOnExit: TNotifyEvent;
    { calls FOnEnter (0x89EEE8) }
    procedure Sub_0089EEE8(Sender: TObject);
    { calls FOnExit (0x89EF04) }
    procedure Sub_0089EF04(Sender: TObject);
  public
    { the memo text (0x89EDC4) }
    function Sub_0089EDC4: AnsiString;
    { sets the memo text (0x89EDDC) }
    procedure Sub_0089EDDC(const Value: AnsiString);
    property OnApply: TNotifyEvent read FOnApply write FOnApply;
    property OnEnter: TNotifyEvent read FOnEnter write SetOnEnter;
    property OnExit: TNotifyEvent read FOnExit write SetOnExit;
  end;

{ the editor instance, created on first use (0x89ED84) }
function Sub_0089ED84: TMemoEditor;
{ frees the editor instance (0x89EDA8) }
procedure Sub_0089EDA8;

implementation

var
  G00905434: TMemoEditor;

function Sub_0089ED84: TMemoEditor;
begin
  if G00905434 = nil then
    G00905434 := TMemoEditor.Create(nil);
  Result := G00905434;
end;

procedure Sub_0089EDA8;
begin
  if G00905434 <> nil then
  begin
    G00905434.Free;
    G00905434 := nil;
  end;
end;

{ TMemoEditor }

function TMemoEditor.Sub_0089EDC4: AnsiString;
begin
  Result := Memo.Text;
end;

procedure TMemoEditor.Sub_0089EDDC(const Value: AnsiString);
begin
  Memo.Text := Value;
end;

procedure TMemoEditor.ButtonApplyClick(Sender: TObject);
begin
  if not Assigned(FOnApply) then Exit;
  FOnApply(Self);
end;

procedure TMemoEditor.PopupOpenItemClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  FileName := '';
  if Sub_00891440(FileName, 'Open file') then
    Memo.Lines.LoadFromFile(FileName);
end;

procedure TMemoEditor.PopupSaveItemClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  FileName := '';
  { the game passes the title 'Open file' to the save dialog as well }
  if Sub_00891364(FileName, 'Open file') then
    Memo.Lines.SaveToFile(FileName);
end;

procedure TMemoEditor.Sub_0089EEE8(Sender: TObject);
begin
  if not Assigned(FOnEnter) then Exit;
  FOnEnter(Sender);
end;

procedure TMemoEditor.Sub_0089EF04(Sender: TObject);
begin
  if not Assigned(FOnExit) then Exit;
  FOnExit(Sender);
end;

procedure TMemoEditor.FormActivate(Sender: TObject);
begin
  if Memo.Focused then
    Sub_0089EEE8(Self);
end;

procedure TMemoEditor.FormDeactivate(Sender: TObject);
begin
  Sub_0089EF04(Self);
end;

procedure TMemoEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Sub_0089EF04(Self);
end;

procedure TMemoEditor.FormCreate(Sender: TObject);
begin
  Memo.OnEnter := Sub_0089EEE8;
  Memo.OnExit := Sub_0089EF04;
  Sub_0089EEE8(Self);
end;

procedure TMemoEditor.SetOnEnter(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    Sub_0089EF04(Self);
  FOnEnter := Value;
  if Active then
    Sub_0089EEE8(Self);
end;

procedure TMemoEditor.SetOnExit(const Value: TNotifyEvent);
begin
  if not Assigned(Value) then
    Sub_0089EF04(Self);
  FOnExit := Value;
  if not Active then
    Sub_0089EF04(Self);
end;

initialization

finalization
  { 0x89F004 }
  Sub_0089EDA8;

end.
