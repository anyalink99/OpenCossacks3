unit frmProject;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XProject;

type
  TFormProject = class(TForm)
    LabelProjectName: TLabel;
    EditProjectName: TEdit;
    LabelResource: TLabel;
    EditResource: TEdit;
    LabelProfile: TLabel;
    LabelProjectFileName: TLabel;
    ButtonResource: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ComboBoxProfile: TComboBox;
    SpeedButtonCreateProfile: TSpeedButton;
    SpeedButtonDeleteProfile: TSpeedButton;
    ButtonStateMachine: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure EditProjectNameChange(Sender: TObject);
    procedure ButtonResourceClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ComboBoxProfileChange(Sender: TObject);
    procedure SpeedButtonCreateProfileClick(Sender: TObject);
    procedure SpeedButtonDeleteProfileClick(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
  published
    property Project: TXProject read FProject write SetProject;
  end;

function FormProject: TFormProject;
procedure ReleaseFormProject;

implementation

uses
  XMisc, frmAIXEditor;

{$R *.dfm}

var
  vFormProject: TFormProject;

resourcestring
  SSaveChanges = 'Save changes to project ?';

function FormProject: TFormProject;
begin
  if vFormProject = nil then
    vFormProject := TFormProject.Create(nil);
  Result := vFormProject;
end;

procedure ReleaseFormProject;
begin
  if vFormProject <> nil then
  begin
    vFormProject.Free;
    vFormProject := nil;
  end;
end;

procedure TFormProject.SetProject(Value: TXProject);
var
  I: Integer;
begin
  FProject := nil;
  ComboBoxProfile.OnChange := nil;
  ComboBoxProfile.Clear;
  EditProjectName.Enabled := False;
  EditResource.Enabled := False;
  ComboBoxProfile.Enabled := False;
  EditProjectName.Text := '';
  EditResource.Text := '';
  ComboBoxProfile.Clear;
  ButtonResource.Enabled := False;
  LabelProjectFileName.Caption := '';
  if Value <> nil then
  begin
    EditProjectName.Enabled := True;
    EditResource.Enabled := True;
    EditProjectName.Text := Value.ProjectName;
    EditResource.Text := Value.Resource.FileName;
    LabelProjectFileName.Caption := Value.FileNameProject;
    ButtonResource.Enabled := True;
    ComboBoxProfile.Enabled := True;
    Value.UserProfile.RefreshProfilesList;
    for I := 0 to Value.UserProfile.ProfilesCount - 1 do
    begin
      ComboBoxProfile.AddItem(Value.UserProfile.GetProfileNameByIndex(I), nil);
      if SameText(Value.UserProfile.GetProfileNameByIndex(I), Value.UserProfile.Name) then
        ComboBoxProfile.ItemIndex := I;
    end;
    ComboBoxProfile.OnChange := ComboBoxProfileChange;
    FProject := Value;
  end;
end;

procedure TFormProject.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormProject.EditProjectNameChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.ProjectName := EditProjectName.Text;
end;

procedure TFormProject.ButtonResourceClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resource.FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormProject.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
  begin
    case MessageDlg(SSaveChanges, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FProject.SaveToFileProject(FProject.FileNameProject);
      mrCancel: Action := caNone;
    end;
  end;
end;

procedure TFormProject.FormShow(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

procedure TFormProject.ComboBoxProfileChange(Sender: TObject);
begin
  if FProject <> nil then
    FProject.UserProfile.SelectProfile(ComboBoxProfile.Text);
end;

procedure TFormProject.SpeedButtonCreateProfileClick(Sender: TObject);
var
  Name: string;
begin
  if FProject <> nil then
  begin
    Name := '';
    if InputQuery('Create new profile', 'Profile name', Name) then
    begin
      FProject.UserProfile.CreateProfile(Name);
      Project := FProject;
    end;
  end;
end;

procedure TFormProject.SpeedButtonDeleteProfileClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.UserProfile.DeleteProfile(FProject.UserProfile.Name);
    FProject.UserProfile.SelectProfile('player0');
    Project := FProject;
  end;
end;

procedure TFormProject.ButtonStateMachineClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    AIXEditor.StateMachine := FProject.UserProfile.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

initialization

finalization
  ReleaseFormProject;

end.
