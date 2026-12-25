unit frmSoundCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, StdCtrls, Buttons, XSoundLibrary;

type
  TFormSoundCollection = class(TForm)
    OpenDialogSoundCollection: TOpenDialog;
    SaveDialogSoundCollection: TSaveDialog;
    MainMenuSoundCollection: TMainMenu;
    MainMenuSoundCollectionFile: TMenuItem;
    MainMenuSoundCollectionOpen: TMenuItem;
    MainMenuSoundCollectionSaveAs: TMenuItem;
    ListBoxSoundCollection: TListBox;
    ButtonSoundLibraryAdd: TButton;
    ButtonSoundLibraryRemove: TButton;
    LabelSoundLibraryName: TLabel;
    EditSoundLibraryName: TEdit;
    ButtonSoundLibraryEdit: TButton;
    LabelSoundLibraryList: TLabel;
    SpeedButtonStayOnTop: TSpeedButton;
    ButtonSoundLibraryReload: TButton;
    procedure MainMenuSoundCollectionOpenClick(Sender: TObject);
    procedure MainMenuSoundCollectionSaveAsClick(Sender: TObject);
    procedure ButtonSoundLibraryAddClick(Sender: TObject);
    procedure ButtonSoundLibraryRemoveClick(Sender: TObject);
    procedure ListBoxSoundCollectionClick(Sender: TObject);
    procedure EditSoundLibraryNameChange(Sender: TObject);
    procedure ButtonSoundLibraryEditClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonSoundLibraryReloadClick(Sender: TObject);
  private
    FClassSoundCollection: TXSoundLibraryCollection;
    FFileName: string;
    FChanged: Boolean;
    procedure SetClassSoundCollection(Value: TXSoundLibraryCollection);
    procedure SoundLibraryEnabled;
    procedure SoundLibraryDisabled;
    procedure SaveAs;
    procedure Save;
    procedure RefreshSoundCollectionList;
  published
    property ClassSoundCollection: TXSoundLibraryCollection read FClassSoundCollection write SetClassSoundCollection;
  end;

function FormSoundCollection: TFormSoundCollection;
procedure ReleaseFormSoundCollection;

implementation

uses
  frmSoundLibrary;

{$R *.dfm}

var
  vFormSoundCollection: TFormSoundCollection;

function FormSoundCollection: TFormSoundCollection;
begin
  if vFormSoundCollection = nil then
    vFormSoundCollection := TFormSoundCollection.Create(nil);
  Result := vFormSoundCollection;
end;

procedure ReleaseFormSoundCollection;
begin
  if vFormSoundCollection <> nil then
  begin
    vFormSoundCollection.Free;
    vFormSoundCollection := nil;
  end;
end;

procedure TFormSoundCollection.SetClassSoundCollection(Value: TXSoundLibraryCollection);
begin
  FClassSoundCollection := Value;
  if FClassSoundCollection <> nil then
  begin
    MainMenuSoundCollectionSaveAs.Enabled := False;
    RefreshSoundCollectionList;
    SoundLibraryDisabled;
  end;
end;

procedure TFormSoundCollection.SoundLibraryEnabled;
begin
  ButtonSoundLibraryRemove.Enabled := True;
  LabelSoundLibraryName.Enabled := True;
  EditSoundLibraryName.Enabled := True;
  EditSoundLibraryName.OnChange := nil;
  EditSoundLibraryName.Text := FClassSoundCollection[ListBoxSoundCollection.ItemIndex].NameLibrary;
  EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
  ButtonSoundLibraryEdit.Enabled := True;
  ButtonSoundLibraryReload.Enabled := True;
end;

procedure TFormSoundCollection.SoundLibraryDisabled;
begin
  ButtonSoundLibraryRemove.Enabled := False;
  LabelSoundLibraryName.Enabled := False;
  EditSoundLibraryName.OnChange := nil;
  EditSoundLibraryName.Text := '';
  EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
  EditSoundLibraryName.Enabled := False;
  ButtonSoundLibraryEdit.Enabled := False;
  ButtonSoundLibraryReload.Enabled := False;
end;

procedure TFormSoundCollection.SaveAs;
var
  Dir: string;
begin
  if (FClassSoundCollection <> nil) and SaveDialogSoundCollection.Execute then
  begin
    FFileName := SaveDialogSoundCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FClassSoundCollection.SaveToFile(FFileName);
    ClassSoundCollection := FClassSoundCollection;
  end;
end;

procedure TFormSoundCollection.Save;
begin
  if FClassSoundCollection <> nil then
    FClassSoundCollection.SaveToFile(FFileName);
end;

procedure TFormSoundCollection.RefreshSoundCollectionList;
var
  I: Integer;
begin
  if FClassSoundCollection <> nil then
  begin
    ListBoxSoundCollection.Clear;
    for I := 0 to FClassSoundCollection.Count - 1 do
      ListBoxSoundCollection.Items.Add(FClassSoundCollection[I].NameLibrary);
  end;
end;

procedure TFormSoundCollection.MainMenuSoundCollectionOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (FClassSoundCollection <> nil) and OpenDialogSoundCollection.Execute then
  begin
    FFileName := OpenDialogSoundCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FClassSoundCollection.LoadFromFile(FFileName);
    ClassSoundCollection := FClassSoundCollection;
    MainMenuSoundCollectionSaveAs.Enabled := True;
  end;
end;

procedure TFormSoundCollection.MainMenuSoundCollectionSaveAsClick(Sender: TObject);
begin
  if FClassSoundCollection <> nil then
    SaveAs;
end;

procedure TFormSoundCollection.ButtonSoundLibraryAddClick(Sender: TObject);
var
  Name: string;
begin
  if FClassSoundCollection <> nil then
    Name := 'Default String';
  if InputQuery('Input Box', 'Prompt', Name) then
  begin
    FClassSoundCollection.Add;
    FClassSoundCollection[FClassSoundCollection.Count - 1].NameLibrary := Name;
    RefreshSoundCollectionList;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ButtonSoundLibraryRemoveClick(Sender: TObject);
begin
  if FClassSoundCollection <> nil then
  begin
    FClassSoundCollection.Delete(ListBoxSoundCollection.ItemIndex);
    RefreshSoundCollectionList;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    ListBoxSoundCollection.ItemIndex := -1;
    SoundLibraryDisabled;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ListBoxSoundCollectionClick(Sender: TObject);
begin
  if FClassSoundCollection <> nil then
    SoundLibraryEnabled;
end;

procedure TFormSoundCollection.EditSoundLibraryNameChange(Sender: TObject);
begin
  if FClassSoundCollection <> nil then
  begin
    FClassSoundCollection[ListBoxSoundCollection.ItemIndex].NameLibrary := EditSoundLibraryName.Text;
    ListBoxSoundCollection.Items[ListBoxSoundCollection.ItemIndex] := EditSoundLibraryName.Text;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := FClassSoundCollection[ListBoxSoundCollection.ItemIndex].SoundLibrary;
  FormSoundLibrary.ShowModal;
end;

procedure TFormSoundCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FClassSoundCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then
        SaveAs
      else
        Save;
end;

procedure TFormSoundCollection.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormSoundCollection.ButtonSoundLibraryReloadClick(Sender: TObject);
begin
  if ListBoxSoundCollection.ItemIndex >= 0 then
    FClassSoundCollection[ListBoxSoundCollection.ItemIndex].SoundLibrary.Samples.ReloadSoundSamples;
end;

initialization

finalization
  ReleaseFormSoundCollection;

end.
