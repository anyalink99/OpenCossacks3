unit frmMaterialLibraryInterfaceCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMaterialLibraryInterface,
  XProject;

type
  TFormMaterialLibraryInterfaceCollection = class(TForm)
    ListBoxMaterialLibraryInterface: TListBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    LabelFileName: TLabel;
    EditFileName: TEdit;
    CheckBoxLoaded: TCheckBox;
    ButtonMaterialLibrary: TButton;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ListBoxMaterialLibraryInterfaceClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure EditFileNameChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
    function GetSelected: TXMaterialLibraryInterfaceItem;
    procedure RefreshList;
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXMaterialLibraryInterfaceItem read GetSelected;
  end;

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection;
procedure ReleaseFormMaterialLibraryInterfaceCollection;

implementation

uses
  frmMaterialLibrary;

{$R *.dfm}

var
  vFormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection;

resourcestring
  SSaveChanges = 'Save changes to project ?';

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection;
begin
  if vFormMaterialLibraryInterfaceCollection = nil then
    vFormMaterialLibraryInterfaceCollection := TFormMaterialLibraryInterfaceCollection.Create(nil);
  Result := vFormMaterialLibraryInterfaceCollection;
end;

procedure ReleaseFormMaterialLibraryInterfaceCollection;
begin
  if vFormMaterialLibraryInterfaceCollection <> nil then
  begin
    vFormMaterialLibraryInterfaceCollection.Free;
    vFormMaterialLibraryInterfaceCollection := nil;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.SetProject(Value: TXProject);
var
  I: Integer;
begin
  FProject := nil;
  ListBoxMaterialLibraryInterface.Clear;
  EditName.Text := '';
  EditFileName.Text := '';
  CheckBoxLoaded.Checked := False;
  ListBoxMaterialLibraryInterface.Enabled := False;
  EditName.Enabled := False;
  EditFileName.Enabled := False;
  CheckBoxLoaded.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  ButtonMaterialLibrary.Enabled := False;
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  if Value <> nil then
  begin
    for I := 0 to Value.Resource.MaterialLibraryInterfaceCollection.Count - 1 do
      ListBoxMaterialLibraryInterface.Items.Add(
        Value.Resource.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterfaceName);
    ListBoxMaterialLibraryInterface.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    ButtonAdd.Enabled := True;
    FProject := Value;
  end;
end;

function TFormMaterialLibraryInterfaceCollection.GetSelected: TXMaterialLibraryInterfaceItem;
begin
  if FProject <> nil then
    Result := FProject.Resource.MaterialLibraryInterfaceCollection.GetItems(ListBoxMaterialLibraryInterface.ItemIndex)
  else
    Result := nil;
end;

procedure TFormMaterialLibraryInterfaceCollection.RefreshList;
var
  I: Integer;
begin
  ListBoxMaterialLibraryInterface.Clear;
  if FProject <> nil then
    for I := 0 to FProject.Resource.MaterialLibraryInterfaceCollection.Count - 1 do
      ListBoxMaterialLibraryInterface.Items.Add(
        FProject.Resource.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterfaceName);
end;

procedure TFormMaterialLibraryInterfaceCollection.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormMaterialLibraryInterfaceCollection.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
  begin
    case MessageDlg(SSaveChanges, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes:
        FProject.Resource.MaterialLibraryInterfaceCollection.SaveToFile(
          FProject.Resource.MaterialLibraryInterfaceCollectionFileName);
      mrCancel:
        Action := caNone;
    end;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ListBoxMaterialLibraryInterfaceClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    EditName.Text := Selected.MaterialLibraryInterfaceName;
    EditName.Enabled := True;
    EditFileName.Text := Selected.MaterialLibraryInterfaceFileName;
    EditFileName.Enabled := True;
    CheckBoxLoaded.Checked := Selected.MaterialLibraryInterfaceLoaded;
    ButtonMaterialLibrary.Enabled := True;
    ButtonRemove.Enabled := True;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.EditNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.MaterialLibraryInterfaceName := EditName.Text;
end;

procedure TFormMaterialLibraryInterfaceCollection.EditFileNameChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.MaterialLibraryInterfaceFileName := EditFileName.Text;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Selected <> nil then
    if not Selected.MaterialLibraryInterfaceLoaded then
    begin
      Selected.MaterialLibraryInterfaceLoaded := True;
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
      Selected.MaterialLibraryInterfaceLoaded := False;
    end
    else
    begin
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
    end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonAddClick(Sender: TObject);
var
  Name: string;
  Item: TXMaterialLibraryInterfaceItem;
begin
  if FProject <> nil then
  begin
    Name := 'MaterialLibraryInterfaceName' + IntToStr(FProject.Resource.MaterialLibraryInterfaceCollection.Count);
    if InputQuery('Input Box', 'Prompt', Name) then
    begin
      Item := FProject.Resource.MaterialLibraryInterfaceCollection.FindItemID;
      Item.MaterialLibraryInterfaceName := Name;
      RefreshList;
    end;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FProject.Resource.MaterialLibraryInterfaceCollection.Delete(Selected.Index);
    RefreshList;
    EditName.Text := '';
    EditName.Enabled := False;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    CheckBoxLoaded.Checked := False;
    ButtonMaterialLibrary.Enabled := False;
    ButtonRemove.Enabled := False;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonOpenClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resource.MaterialLibraryInterfaceCollection.LoadFromFile(OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonSaveClick(Sender: TObject);
begin
  if (FProject <> nil) and SaveDialog.Execute then
    FProject.Resource.MaterialLibraryInterfaceCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMaterialLibraryInterfaceCollection.FormShow(Sender: TObject);
begin
  if FProject <> nil then
  begin
  end;
end;

initialization

finalization
  ReleaseFormMaterialLibraryInterfaceCollection;

end.
