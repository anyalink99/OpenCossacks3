unit frmRaceList;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XRace;

type
  TFormRaceList = class(TForm)
    ListBoxRaceList: TListBox;
    LabelRaceName: TLabel;
    ButtonRaceAdd: TButton;
    ButtonRaceNameEdit: TButton;
    ButtonRaceRemove: TButton;
    MemoRaceListDescription: TMemo;
    MainMenuRaceList: TMainMenu;
    OpenDialogRaceList: TOpenDialog;
    SaveDialogRaceList: TSaveDialog;
    RaceListFile: TMenuItem;
    RaceListOpen: TMenuItem;
    RaceListSaveAs: TMenuItem;
    LabelRaceListDescription: TLabel;
    EditRaceListPriority: TEdit;
    LabelRaceListPriority: TLabel;
    CheckBoxRaceEnabled: TCheckBox;
    CheckBoxRaceListGlobalStateMachineEnabled: TCheckBox;
    CheckBoxRaceListGroupsStateMachineEnabled: TCheckBox;
    LabelRaceListGlobalStateMachine: TLabel;
    EditRaceListGlobalStateMachine: TEdit;
    LabelRaceListGroupsStateMachine: TLabel;
    EditRaceListGroupsStateMachine: TEdit;
    LabelRaceListGlobalStateMachineInterval: TLabel;
    EditRaceListGlobalStateMachineInterval: TEdit;
    EditRaceListGroupsStateMachineInterval: TEdit;
    LabelRaceListGroupsStateMachineInterval: TLabel;
    ButtonRaceListGlobalStateMachineEdit: TButton;
    ButtonRaceListGroupsStateMachineEdit: TButton;
    LabelRaceListObjectCollection: TLabel;
    EditRaceListObjectCollection: TEdit;
    ButtonRaceListObjectCollectionEdit: TButton;
    LabelTag: TLabel;
    EditTag: TEdit;
    procedure RaceListOpenClick(Sender: TObject);
    procedure ListBoxRaceListClick(Sender: TObject);
    procedure RaceListSaveAsClick(Sender: TObject);
    procedure EditRaceListPriorityChange(Sender: TObject);
    procedure CheckBoxRaceEnabledClick(Sender: TObject);
    procedure MemoRaceListDescriptionChange(Sender: TObject);
    procedure CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject);
    procedure EditRaceListGlobalStateMachineIntervalChange(Sender: TObject);
    procedure CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject);
    procedure EditRaceListGroupsStateMachineIntervalChange(Sender: TObject);
    procedure ButtonRaceAddClick(Sender: TObject);
    procedure ButtonRaceNameEditClick(Sender: TObject);
    procedure ButtonRaceRemoveClick(Sender: TObject);
    procedure ButtonRaceListObjectCollectionEditClick(Sender: TObject);
    procedure ButtonRaceListGlobalStateMachineEditClick(Sender: TObject);
    procedure ButtonRaceListGroupsStateMachineEditClick(Sender: TObject);
    procedure EditRaceListObjectCollectionChange(Sender: TObject);
    procedure EditRaceListGlobalStateMachineChange(Sender: TObject);
    procedure EditRaceListGroupsStateMachineChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditTagChange(Sender: TObject);
  private
    FFilename: string;
    FModified: Boolean;
    FSelectedRace: TXRace;
    FClassRaces: TXRaces;
    FSelectedIndex: Integer;
    procedure SetClassRaces(Value: TXRaces);
    procedure SaveAs;
    procedure Save;
    procedure RefreshRacesList;
    procedure RaceDisable;
    procedure DATanILL;
    procedure DataNonILL;
    procedure RaceEnable;
  published
    property ClassRaces: TXRaces read FClassRaces write SetClassRaces;
    property Filename: string read FFilename write FFilename;
  end;

var
  vFormRaceList: TFormRaceList;

function FormRaceList: TFormRaceList;
procedure ReleaseFormRaceList;

implementation

uses
  frmObjectCollection, frmAIXEditor;

{$R *.dfm}

function FormRaceList: TFormRaceList;
begin
  if not Assigned(vFormRaceList) then
    vFormRaceList := TFormRaceList.Create(nil);
  Result := vFormRaceList;
end;

procedure ReleaseFormRaceList;
begin
  if Assigned(vFormRaceList) then
  begin
    vFormRaceList.Free;
    vFormRaceList := nil;
  end;
end;

procedure TFormRaceList.SetClassRaces(Value: TXRaces);
begin
  FClassRaces := Value;
  if Assigned(FClassRaces) then
  begin
    FModified := False;
    RefreshRacesList;
    RaceDisable;
    if ListBoxRaceList.Count > 0 then
      RaceListSaveAs.Enabled := True
    else
      RaceListSaveAs.Enabled := False;
  end;
end;

procedure TFormRaceList.SaveAs;
var
  Dir: string;
begin
  if Assigned(FClassRaces) and SaveDialogRaceList.Execute then
  begin
    FFilename := SaveDialogRaceList.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassRaces.SaveToFile(FFilename);
    ClassRaces := FClassRaces;
  end;
end;

procedure TFormRaceList.Save;
begin
  if Assigned(FClassRaces) then
        FClassRaces.SaveToFile(FFilename);
end;

procedure TFormRaceList.RefreshRacesList;
var
  I: Integer;
begin
  ListBoxRaceList.Clear;
  for I := 0 to FClassRaces.Count - 1 do
    ListBoxRaceList.Items.Add(FClassRaces.RaceByIndex[I].Name);
end;

procedure TFormRaceList.RaceDisable;
begin
  DATanILL;
  CheckBoxRaceEnabled.Checked := False;
  CheckBoxRaceEnabled.Enabled := False;
  LabelRaceListDescription.Enabled := False;
  MemoRaceListDescription.Clear;
  MemoRaceListDescription.Enabled := False;
  ButtonRaceNameEdit.Enabled := False;
  ButtonRaceRemove.Enabled := False;
  LabelRaceListPriority.Enabled := False;
  EditRaceListPriority.Text := '';
  EditRaceListPriority.Enabled := False;
  LabelTag.Enabled := False;
  EditTag.Text := '';
  EditTag.Enabled := False;
  LabelRaceListObjectCollection.Enabled := False;
  EditRaceListObjectCollection.Text := '';
  EditRaceListObjectCollection.Enabled := False;
  ButtonRaceListObjectCollectionEdit.Enabled := False;
  CheckBoxRaceListGlobalStateMachineEnabled.Checked := False;
  CheckBoxRaceListGlobalStateMachineEnabled.Enabled := False;
  LabelRaceListGlobalStateMachine.Enabled := False;
  EditRaceListGlobalStateMachine.Text := '';
  EditRaceListGlobalStateMachine.Enabled := False;
  ButtonRaceListGlobalStateMachineEdit.Enabled := False;
  LabelRaceListGlobalStateMachineInterval.Enabled := False;
  EditRaceListGlobalStateMachineInterval.Text := '';
  EditRaceListGlobalStateMachineInterval.Enabled := False;
  CheckBoxRaceListGroupsStateMachineEnabled.Checked := False;
  CheckBoxRaceListGroupsStateMachineEnabled.Enabled := False;
  LabelRaceListGroupsStateMachine.Enabled := False;
  EditRaceListGroupsStateMachine.Text := '';
  EditRaceListGroupsStateMachine.Enabled := False;
  ButtonRaceListGroupsStateMachineEdit.Enabled := False;
  LabelRaceListGroupsStateMachineInterval.Enabled := False;
  EditRaceListGroupsStateMachineInterval.Text := '';
  EditRaceListGroupsStateMachineInterval.Enabled := False;
  DataNonILL;
end;

procedure TFormRaceList.DATanILL;
begin
  CheckBoxRaceEnabled.OnClick := nil;
  CheckBoxRaceListGlobalStateMachineEnabled.OnClick := nil;
  CheckBoxRaceListGroupsStateMachineEnabled.OnClick := nil;
  MemoRaceListDescription.OnChange := nil;
  EditRaceListPriority.OnChange := nil;
  EditRaceListObjectCollection.OnChange := nil;
  EditRaceListGlobalStateMachine.OnChange := nil;
  EditRaceListGlobalStateMachineInterval.OnChange := nil;
  EditRaceListGroupsStateMachine.OnChange := nil;
  EditRaceListGroupsStateMachineInterval.OnChange := nil;
  EditTag.OnChange := nil;
end;

procedure TFormRaceList.DataNonILL;
begin
  CheckBoxRaceEnabled.OnClick := CheckBoxRaceEnabledClick;
  CheckBoxRaceListGlobalStateMachineEnabled.OnClick := CheckBoxRaceListGlobalStateMachineEnabledClick;
  CheckBoxRaceListGroupsStateMachineEnabled.OnClick := CheckBoxRaceListGroupsStateMachineEnabledClick;
  MemoRaceListDescription.OnChange := MemoRaceListDescriptionChange;
  EditRaceListPriority.OnChange := EditRaceListPriorityChange;
  EditRaceListObjectCollection.OnChange := EditRaceListObjectCollectionChange;
  EditRaceListGlobalStateMachine.OnChange := EditRaceListGlobalStateMachineChange;
  EditRaceListGlobalStateMachineInterval.OnChange := EditRaceListGlobalStateMachineIntervalChange;
  EditRaceListGroupsStateMachine.OnChange := EditRaceListGroupsStateMachineChange;
  EditRaceListGroupsStateMachineInterval.OnChange := EditRaceListGroupsStateMachineIntervalChange;
  EditTag.OnChange := EditTagChange;
end;

procedure TFormRaceList.RaceEnable;
begin
  DATanILL;
  CheckBoxRaceEnabled.Enabled := True;
  CheckBoxRaceEnabled.Checked := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Enabled;
  LabelRaceListDescription.Enabled := True;
  MemoRaceListDescription.Text := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Description;
  MemoRaceListDescription.Enabled := True;
  ButtonRaceNameEdit.Enabled := True;
  ButtonRaceRemove.Enabled := True;
  LabelRaceListPriority.Enabled := True;
  EditRaceListPriority.Enabled := True;
  EditRaceListPriority.Text := IntToStr(FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Priority);
  LabelTag.Enabled := True;
  EditTag.Enabled := True;
  EditTag.Text := IntToStr(FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Tag);
  LabelRaceListObjectCollection.Enabled := True;
  EditRaceListObjectCollection.Text := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].ObjectCollection.FileName;
  EditRaceListObjectCollection.Enabled := True;
  ButtonRaceListObjectCollectionEdit.Enabled := True;
  CheckBoxRaceListGlobalStateMachineEnabled.Enabled := True;
  CheckBoxRaceListGlobalStateMachineEnabled.Checked :=
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachineEnabled;
  LabelRaceListGlobalStateMachine.Enabled := True;
  EditRaceListGlobalStateMachine.Enabled := True;
  EditRaceListGlobalStateMachine.Text :=
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachine.FileScript;
  ButtonRaceListGlobalStateMachineEdit.Enabled := True;
  LabelRaceListGlobalStateMachineInterval.Enabled := True;
  EditRaceListGlobalStateMachineInterval.Enabled := True;
  EditRaceListGlobalStateMachineInterval.Text :=
    IntToStr(FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachineInterval);
  CheckBoxRaceListGroupsStateMachineEnabled.Enabled := True;
  CheckBoxRaceListGroupsStateMachineEnabled.Checked :=
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachineEnabled;
  LabelRaceListGroupsStateMachine.Enabled := True;
  EditRaceListGroupsStateMachine.Enabled := True;
  EditRaceListGroupsStateMachine.Text :=
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachine.FileScript;
  ButtonRaceListGroupsStateMachineEdit.Enabled := True;
  LabelRaceListGroupsStateMachineInterval.Enabled := True;
  EditRaceListGroupsStateMachineInterval.Enabled := True;
  EditRaceListGroupsStateMachineInterval.Text :=
    IntToStr(FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachineInterval);
  DataNonILL;
end;

procedure TFormRaceList.RaceListOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if Assigned(FClassRaces) and OpenDialogRaceList.Execute then
  begin
    FFilename := OpenDialogRaceList.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFilename, Dir) >= 0 then
      Delete(FFilename, 1, Length(Dir));
    FFilename := '.\' + FFilename;
    FClassRaces.LoadFromFile(FFilename);
    ClassRaces := FClassRaces;
    RaceListSaveAs.Enabled := True;
  end;
end;

procedure TFormRaceList.ListBoxRaceListClick(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
    RaceEnable;
end;

procedure TFormRaceList.RaceListSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormRaceList.EditRaceListPriorityChange(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Priority := StrToIntDef(EditRaceListPriority.Text, 0);
    FModified := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceEnabledClick(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Enabled := CheckBoxRaceEnabled.Checked;
    FModified := True;
  end;
end;

procedure TFormRaceList.MemoRaceListDescriptionChange(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Description := MemoRaceListDescription.Text;
    FModified := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachineEnabled :=
      CheckBoxRaceListGlobalStateMachineEnabled.Checked;
    FModified := True;
  end;
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineIntervalChange(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachineInterval :=
      StrToIntDef(EditRaceListGlobalStateMachineInterval.Text, 0);
    FModified := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachineEnabled :=
      CheckBoxRaceListGroupsStateMachineEnabled.Checked;
    FModified := True;
  end;
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineIntervalChange(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachineInterval :=
      StrToIntDef(EditRaceListGroupsStateMachineInterval.Text, 0);
    FModified := True;
  end;
end;

procedure TFormRaceList.ButtonRaceAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FClassRaces) then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FClassRaces.AddRace;
      FClassRaces.RaceByIndex[FClassRaces.Count - 1].Name := S;
      RefreshRacesList;
      RaceListSaveAs.Enabled := True;
      FModified := True;
    end;
  end;
end;

procedure TFormRaceList.ButtonRaceNameEditClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FClassRaces) then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FModified := True;
      FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Name := S;
      ListBoxRaceList.Items[ListBoxRaceList.ItemIndex] := S;
    end;
  end;
end;

procedure TFormRaceList.ButtonRaceRemoveClick(Sender: TObject);
begin
  if Assigned(FClassRaces) then
  begin
    FModified := True;
    FClassRaces.DeleteRace(ListBoxRaceList.ItemIndex);
    RefreshRacesList;
    RaceDisable;
    if ListBoxRaceList.Count = 0 then
      RaceListSaveAs.Enabled := False;
  end;
end;

procedure TFormRaceList.ButtonRaceListObjectCollectionEditClick(Sender: TObject);
begin
  if FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex] <> nil then
  begin
    FormObjectCollection.FileName := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].ObjectCollection.FileName;
    FormObjectCollection.ClassObjectCollection := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].ObjectCollection;
    FormObjectCollection.ShowModal;
    ClassRaces := FClassRaces;
  end;
end;

procedure TFormRaceList.ButtonRaceListGlobalStateMachineEditClick(Sender: TObject);
begin
  if Assigned(FClassRaces) then
  begin
    AIXEditor.StateMachine := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TFormRaceList.ButtonRaceListGroupsStateMachineEditClick(Sender: TObject);
begin
  if Assigned(FClassRaces) then
  begin
    AIXEditor.StateMachine := FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TFormRaceList.EditRaceListObjectCollectionChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex] <> nil) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].ObjectCollection.FileName := EditRaceListObjectCollection.Text;
    FModified := True;
  end;
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex] <> nil) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GlobalStateMachine.FileScript :=
      EditRaceListGlobalStateMachine.Text;
    FModified := True;
  end;
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex] <> nil) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].GroupsStateMachine.FileScript :=
      EditRaceListGroupsStateMachine.Text;
    FModified := True;
  end;
end;

procedure TFormRaceList.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (Assigned(FClassRaces) and (FModified = True)) and
    (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
  begin
    if FFilename = '' then
      SaveAs
    else
      Save;
  end;
end;

procedure TFormRaceList.EditTagChange(Sender: TObject);
begin
  if Assigned(FClassRaces) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FClassRaces.RaceByIndex[ListBoxRaceList.ItemIndex].Tag := StrToIntDef(EditTag.Text, 0);
    FModified := True;
  end;
end;

initialization

finalization
  ReleaseFormRaceList;

end.
