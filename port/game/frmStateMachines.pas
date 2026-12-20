unit frmStateMachines;
{$I oc3.inc}

{ The state machine list window of the script tools (native unit frmStateMachines, code 0x8C1740..0x8C1ECF;
  class TFormStateMachines, VMT 0x8C1394, InstanceSize $334). Published components in native field-table order
  (+2F8..+328), then the private state (+32C, +330). Form layout: frmStateMachines.lfm (from the game's form
  resource). Bodies from the game disassembly. }

interface

uses
  Classes, SysUtils, Math, Controls, Forms, StdCtrls, ExtCtrls, Buttons, Dialogs,
  OSWSerializer, XStateMachine, XStateMachineLibrary;

type
  TFormStateMachines = class(TForm)
    ListBoxStateMachines: TListBox;              { 2F8 }
    StaticTextStateMachines: TStaticText;        { 2FC }
    PanelEdit: TPanel;                           { 300 }
    ButtonEdit: TButton;                         { 304 }
    ButtonReloadGlobal: TButton;                 { 308 }
    ButtonWatchVars: TButton;                    { 30C }
    ButtonWatchConsts: TButton;                  { 310 }
    CheckBoxArray: TCheckBox;                    { 314 }
    CheckBoxExcludePrivate: TCheckBox;           { 318 }
    SpeedButtonStayOnTop: TSpeedButton;          { 31C }
    CheckBoxModal: TCheckBox;                    { 320 }
    CheckBoxSeparateWindow: TCheckBox;           { 324 }
    ButtonLibsrc: TButton;                       { 328 }
    procedure ListBoxStateMachinesDblClick(Sender: TObject);
    procedure ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonReloadGlobalClick(Sender: TObject);
    procedure ButtonWatchVarsClick(Sender: TObject);
    procedure ButtonWatchConstsClick(Sender: TObject);
    procedure ButtonLibsrcClick(Sender: TObject);
  public
    FField32C: TObject;                          { 32C never stored in the game (always nil) }
    FLibrary: TXStateMachineLibrary;             { 330 }
    destructor Destroy; override;                                    { 0x8C1A00 }
    procedure Sub_008C17C4(Machine: TXStateMachine);                 { open a machine in the AIX editor }
    procedure Sub_008C1940(ALibrary: TXStateMachineLibrary);         { fill the list }
    procedure DoApplyVariables(Sender: TObject);                     { 0x8C1A60 }
    procedure DoApplyConstants(Sender: TObject);                     { 0x8C1B78 }
  end;

{ the window, created on first use (0x8C1740) }
function Sub_008C1740: TFormStateMachines;
{ frees the window (0x8C1794) }
procedure Sub_008C1794;

implementation

{$R *.lfm}

uses frmAIXEditor, frmMemoEditor, XDMScript;

var
  G009059A8: Integer;                  { unit init counter }
  G009059AC: TFormStateMachines;       { the window }
  { 0x8FB7F8 / 0x8FB7FC: initial states of the two check boxes }
  G008FB7F8: Boolean = False;
  G008FB7FC: Boolean = True;

function Sub_008C1740: TFormStateMachines;
begin
  if G009059AC = nil then
  begin
    G009059AC := TFormStateMachines.Create(nil);
    G009059AC.CheckBoxModal.Checked := G008FB7F8;
    G009059AC.CheckBoxSeparateWindow.Checked := G008FB7FC;
  end;
  Result := G009059AC;
end;

procedure Sub_008C1794;
begin
  if G009059AC <> nil then
  begin
    G009059AC.Free;
    G009059AC := nil;
  end;
end;

{ TFormStateMachines }

procedure TFormStateMachines.ListBoxStateMachinesDblClick(Sender: TObject);
begin
  ButtonEdit.Click;   { dynamic Click (DMT index -21) }
end;

procedure TFormStateMachines.Sub_008C17C4(Machine: TXStateMachine);
var
  Editor: TAIXEditor;
begin
  if Machine = nil then
    Exit;
  if CheckBoxSeparateWindow.Checked then
  begin
    Editor := Sub_008C3B18(Machine, FLibrary);
    if CheckBoxModal.Checked then
      Sub_008C3C0C(Editor)
    else
      Sub_008C3CD4(Editor);
  end
  else
    Editor := Sub_008C3AB8(Machine, FLibrary);
  Sub_008C3A10(Editor);
  Sub_008C39D0.Sub_008C8A78(nil);
  Sub_008C39D0.Sub_008C8AB8(nil);
  if CheckBoxModal.Checked then
  begin
    Close;
    if (fsModal in Sub_008C39D0.FormState) or (Sub_008C39D0 = Application.MainForm) then
    begin
      Sub_008C39D0.BringToFront;
      Sub_008C39D0.SetFocus;
      Sub_008C39D0.Show;
    end
    else
    begin
      if Sub_008C39D0.Visible then
        Sub_008C39D0.Visible := False;
      if not Sub_008C39D0.Enabled then
        Sub_008C39D0.Enabled := True;
      Sub_008C39D0.ShowModal;
    end;
    Show;
  end
  else
    Sub_008C39D0.Show;
end;

procedure TFormStateMachines.ButtonEditClick(Sender: TObject);
begin
  if ListBoxStateMachines.ItemIndex < 0 then
    Exit;
  Sub_008C17C4(TXStateMachine(ListBoxStateMachines.Items.Objects[ListBoxStateMachines.ItemIndex]));
end;

procedure TFormStateMachines.Sub_008C1940(ALibrary: TXStateMachineLibrary);
var
  OldIndex, OldTop, I: Integer;
begin
  FLibrary := ALibrary;
  OldIndex := ListBoxStateMachines.ItemIndex;
  OldTop := ListBoxStateMachines.TopIndex;
  ListBoxStateMachines.Clear;
  for I := 0 to FLibrary.Sub_0056A934 - 1 do
    ListBoxStateMachines.AddItem(FLibrary.Sub_0056A8A0(I).FFileScript, FLibrary.Sub_0056A8A0(I));
  ListBoxStateMachines.ItemIndex := Min(ListBoxStateMachines.Count - 1, OldIndex);
  ListBoxStateMachines.TopIndex := OldTop;
end;

destructor TFormStateMachines.Destroy;
begin
  if Self = G009059AC then
    G009059AC := nil;
  inherited Destroy;
end;

procedure TFormStateMachines.ButtonReloadGlobalClick(Sender: TObject);
begin
  { native: reload the scripts from <FField32C +$50>.<+$148 path> (raw offsets: the object stored at +32C is never
    written by the game, so its class is unknown) }
  if FField32C <> nil then
    Sub_00705944.Sub_00707DDC(PAnsiString(PByte(PPointer(PByte(FField32C) + $50)^) + $148)^, False);
end;

procedure TFormStateMachines.DoApplyVariables(Sender: TObject);
var
  S: AnsiString;
  Stream: TStringStream;
  Parser: TOSWParserEx;
begin
  Stream := TStringStream.Create('');
  S := Sub_0089ED84.Sub_0089EDC4;
  Stream.WriteString(S);
  Parser := TOSWParserEx.Create;
  Stream.Seek(0, soBeginning);
  Parser.Sub_0089917C(Stream);
  if Parser.Sub_0089909C > 0 then
    Sub_00705944.Sub_0070A708(Parser.Sub_008990A4(0), '', CheckBoxExcludePrivate.Checked, True);
  Parser.Free;
  Stream.Free;
  Sub_0089ED84.Sub_0089EDDC('');
  Sub_0089ED84.OnApply := nil;
  Sub_0089ED84.SetOnEnter(nil);
  Sub_0089ED84.SetOnExit(nil);
  Sub_0089ED84.Hide;
end;

procedure TFormStateMachines.DoApplyConstants(Sender: TObject);
begin
  Sub_0089ED84.Sub_0089EDDC('');
  Sub_0089ED84.OnApply := nil;
  Sub_0089ED84.SetOnEnter(nil);
  Sub_0089ED84.SetOnExit(nil);
  Sub_0089ED84.Hide;
end;

procedure TFormStateMachines.ButtonWatchVarsClick(Sender: TObject);
var
  S: AnsiString;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  S := InputBox('Watch variables', 'Enter name of variable', '');
  Stream := TStringStream.Create('');
  Parser := TOSWParserEx.Create;
  Node := Parser.Sub_00899DBC(nil, '', '', '');
  Sub_00705944.Sub_0070A50C(Node, S, CheckBoxArray.Checked, CheckBoxExcludePrivate.Checked, True);
  Parser.Sub_00899ADC(Stream);
  Sub_0089ED84.Sub_0089EDDC(Stream.DataString);
  Sub_0089ED84.OnApply := DoApplyVariables;
  Sub_0089ED84.Show;
  Parser.Free;
  Stream.Free;
end;

procedure TFormStateMachines.ButtonWatchConstsClick(Sender: TObject);
var
  S: AnsiString;
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  S := InputBox('Watch constants', 'Enter name of constant', '');
  Stream := TStringStream.Create('');
  Parser := TOSWParserEx.Create;
  Node := Parser.Sub_00899DBC(nil, '', '', '');
  Sub_00705944.Sub_0070ABEC(Node, S);
  Parser.Sub_00899ADC(Stream);
  Sub_0089ED84.Sub_0089EDDC(Stream.DataString);
  Sub_0089ED84.OnApply := DoApplyConstants;
  Sub_0089ED84.Show;
  Parser.Free;
  Stream.Free;
end;

procedure TFormStateMachines.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormStateMachines.ButtonLibsrcClick(Sender: TObject);
var
  Changed: Boolean;
begin
  Changed := Sub_00705944.Sub_00705CA0.FChanged;
  TXDWSState(Sub_00705944.Sub_00705CA0).FCode.Text := Sub_00705944.F90;
  Sub_00705944.Sub_00705CA0.FChanged := Changed;
  Sub_008C17C4(Sub_00705944.Sub_00705C50);
end;

procedure TFormStateMachines.ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key <> 13 then
    Exit;
  ListBoxStateMachinesDblClick(Sender);
end;

initialization
  Dec(G009059A8);   { 0x8C1EC8 }
finalization
  Inc(G009059A8);   { 0x8C1E90 }
  if G009059A8 = 0 then
    Sub_008C1794;
end.
