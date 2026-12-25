unit frmLocaleTableList;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLocaleTable;

type
  TFormLocaleTableList = class(TForm)
    ListBoxTable: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemSave: TMenuItem;
    MenuItemLoad: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelFileName: TLabel;
    EditFileName: TEdit;
    LabelID: TLabel;
    EditID: TEdit;
    ButtonEdit: TButton;
    ButtonReloadSelected: TButton;
    ButtonMain: TButton;
    ButtonFullReload: TButton;
    ButtonOptimizeTables: TButton;
    ButtonSaveAllAsTxt: TButton;
    procedure ButtonAddClick(Sender: TObject);
    procedure ListBoxTableClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure MenuItemSaveClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure EditFileNameChange(Sender: TObject);
    procedure EditIDChange(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonReloadSelectedClick(Sender: TObject);
    procedure ButtonFullReloadClick(Sender: TObject);
    procedure ButtonMainClick(Sender: TObject);
    procedure ButtonOptimizeTablesClick(Sender: TObject);
    procedure ButtonSaveAllAsTxtClick(Sender: TObject);
  private
    FLocaleTableList: TXLocaleTableList;
    FLocaleTable: TXLocaleTable;
    FChanged: Boolean;
    procedure SetLocaleTableList(Value: TXLocaleTableList);
    procedure SetLocaleTable(Value: TXLocaleTable);
    procedure Refresh;
    function GetSelectedLocaleTable: TXLocaleTable;
  public
    property LocaleTableList: TXLocaleTableList read FLocaleTableList write SetLocaleTableList;
    property LocaleTable: TXLocaleTable read FLocaleTable write SetLocaleTable;
    property SelectedLocaleTable: TXLocaleTable read GetSelectedLocaleTable;
  end;

function FormLocaleTableList(ALocaleTable: TXLocaleTable; ALocaleTableList: TXLocaleTableList): TFormLocaleTableList;
procedure ReleaseLocaleTableList;

implementation

uses
  XMisc, OSWApplicationFileIO, frmLocaleTable;

{$R *.dfm}

var
  vFormLocaleTableList: TFormLocaleTableList;

function FormLocaleTableList(ALocaleTable: TXLocaleTable; ALocaleTableList: TXLocaleTableList): TFormLocaleTableList;
begin
  if vFormLocaleTableList = nil then
    vFormLocaleTableList := TFormLocaleTableList.Create(Application);
  vFormLocaleTableList.LocaleTable := ALocaleTable;
  vFormLocaleTableList.LocaleTableList := ALocaleTableList;
  Result := vFormLocaleTableList;
end;

procedure ReleaseLocaleTableList;
begin
  if vFormLocaleTableList <> nil then
  begin
    vFormLocaleTableList.Free;
    vFormLocaleTableList := nil;
  end;
end;

procedure TFormLocaleTableList.SetLocaleTableList(Value: TXLocaleTableList);
begin
  FLocaleTableList := Value;
  Refresh;
  FChanged := False;
end;

procedure TFormLocaleTableList.SetLocaleTable(Value: TXLocaleTable);
begin
  FLocaleTable := Value;
  Refresh;
  FChanged := False;
end;

procedure TFormLocaleTableList.Refresh;
var
  Top, I, Index: Integer;
begin
  Top := ListBoxTable.TopIndex;
  Index := ListBoxTable.ItemIndex;
  ListBoxTable.Items.BeginUpdate;
  ListBoxTable.Clear;
  if FLocaleTableList <> nil then
  begin
    for I := 0 to FLocaleTableList.Count - 1 do
      ListBoxTable.AddItem(FLocaleTableList.Get(I).ID, nil);
    ButtonAdd.Enabled := True;
    ButtonRemove.Enabled := False;
    ListBoxTable.Enabled := FLocaleTableList.Count > 0;
    MenuItemFile.Enabled := True;
    MenuItemSave.Enabled := True;
    MenuItemLoad.Enabled := True;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    EditID.Text := '';
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
    ButtonFullReload.Enabled := True;
    ButtonMain.Enabled := FLocaleTable <> nil;
  end
  else
  begin
    ButtonAdd.Enabled := False;
    ButtonRemove.Enabled := False;
    ListBoxTable.Enabled := False;
    MenuItemFile.Enabled := False;
    MenuItemSave.Enabled := False;
    MenuItemLoad.Enabled := False;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    EditID.Text := '';
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
    ButtonFullReload.Enabled := False;
    ButtonMain.Enabled := False;
  end;
  if Index < 0 then
    Index := 0;
  if Index >= ListBoxTable.Count then
    Index := ListBoxTable.Count - 1;
  ListBoxTable.ItemIndex := Index;
  ListBoxTable.TopIndex := Top;
  ListBoxTableClick(ListBoxTable);
  ListBoxTable.Items.EndUpdate;
end;

function TFormLocaleTableList.GetSelectedLocaleTable: TXLocaleTable;
begin
  if (FLocaleTableList <> nil) and (ListBoxTable.ItemIndex >= 0) and (ListBoxTable.ItemIndex < FLocaleTableList.Count) then
    Result := FLocaleTableList.Get(ListBoxTable.ItemIndex)
  else
    Result := nil;
end;

procedure TFormLocaleTableList.ListBoxTableClick(Sender: TObject);
begin
  EditFileName.OnChange := nil;
  EditID.OnChange := nil;
  if SelectedLocaleTable <> nil then
  begin
    EditFileName.Text := SelectedLocaleTable.FFileName;
    EditID.Text := SelectedLocaleTable.ID;
    ButtonRemove.Enabled := True;
    EditFileName.Enabled := True;
    EditID.Enabled := True;
    ButtonEdit.Enabled := True;
    ButtonReloadSelected.Enabled := True;
  end
  else
  begin
    EditFileName.Text := '';
    EditID.Text := '';
    ButtonRemove.Enabled := False;
    EditFileName.Enabled := False;
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
  end;
  EditFileName.OnChange := EditFileNameChange;
  EditID.OnChange := EditIDChange;
end;

procedure TFormLocaleTableList.ButtonAddClick(Sender: TObject);
var
  ID: string;
begin
  if (FLocaleTableList <> nil) and InputQuery('Add locale table', 'ID', ID) and (ID <> '') then
  begin
    ID := Trim(ID);
    FLocaleTableList.Add.ID := ID;
    FChanged := True;
    Refresh;
    ListBoxTable.ItemIndex := FLocaleTableList.Count - 1;
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTableList.ButtonRemoveClick(Sender: TObject);
begin
  if (SelectedLocaleTable <> nil) and
    (MessageDlg('Delete locale table ''' + SelectedLocaleTable.ID + '''', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FLocaleTableList.Delete(ListBoxTable.ItemIndex);
    FChanged := True;
    Refresh;
  end;
end;

procedure TFormLocaleTableList.MenuItemSaveClick(Sender: TObject);
begin
  if FLocaleTableList <> nil then
  begin
    SaveDialog.DefaultExt := 'cfg';
    if (FLocaleTableList <> nil) and SaveDialog.Execute then
    begin
      FLocaleTableList.SaveToTextFile(SaveDialog.FileName);
      FChanged := False;
    end;
  end;
end;

procedure TFormLocaleTableList.MenuItemLoadClick(Sender: TObject);
begin
  if FLocaleTableList <> nil then
  begin
    OpenDialog.DefaultExt := 'cfg';
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      MenuItemSave.Click;
    if OpenDialog.Execute then
    begin
      FLocaleTableList.LoadFromTextFile(OpenDialog.FileName);
      LocaleTableList := FLocaleTableList;
    end;
  end;
end;

procedure TFormLocaleTableList.EditFileNameChange(Sender: TObject);
begin
  if SelectedLocaleTable <> nil then
  begin
    SelectedLocaleTable.FFileName := EditFileName.Text;
    FChanged := True;
  end;
end;

procedure TFormLocaleTableList.EditIDChange(Sender: TObject);
begin
  if SelectedLocaleTable <> nil then
  begin
    SelectedLocaleTable.ID := EditID.Text;
    FChanged := True;
  end;
end;

procedure TFormLocaleTableList.ButtonEditClick(Sender: TObject);
begin
  if SelectedLocaleTable <> nil then
    FormLocaleTable(SelectedLocaleTable).ShowModal;
end;

procedure TFormLocaleTableList.ButtonReloadSelectedClick(Sender: TObject);
begin
  if (SelectedLocaleTable <> nil) and FileStreamExists(SelectedLocaleTable.FFileName) then
    SelectedLocaleTable.LoadFromFile(SelectedLocaleTable.FFileName);
end;

procedure TFormLocaleTableList.ButtonFullReloadClick(Sender: TObject);
var
  I: Integer;
begin
  if FLocaleTableList <> nil then
  begin
    for I := 0 to FLocaleTableList.Count - 1 do
      if FileStreamExists(FLocaleTableList.Get(I).FFileName) then
        FLocaleTableList.Get(I).LoadFromFile(FLocaleTableList.Get(I).FFileName);
    if (FLocaleTable <> nil) and FileStreamExists(FLocaleTable.FFileName) then
      FLocaleTable.LoadFromFile(FLocaleTable.FFileName);
  end;
end;

procedure TFormLocaleTableList.ButtonMainClick(Sender: TObject);
begin
  if FLocaleTable <> nil then
    FormLocaleTable(FLocaleTable).ShowModal;
end;

procedure TFormLocaleTableList.ButtonOptimizeTablesClick(Sender: TObject);
var
  Count: Integer;
begin
  if FLocaleTableList <> nil then
  begin
    Count := FLocaleTableList.OptimizeTables;
    ShowMessage(IntToStr(Count) + ' keys optimized');
  end;
end;

procedure TFormLocaleTableList.ButtonSaveAllAsTxtClick(Sender: TObject);
var
  I: Integer;
  Table: TXLocaleTable;
  FileName, TxtFileName: string;
begin
  for I := 0 to FLocaleTableList.Count - 1 do
  begin
    Table := FLocaleTableList.Get(I);
    FileName := Table.FFileName;
    TxtFileName := ExtractFilePath(FileName) + ExtractFileName(FileName) + '.txt';
    Table.SaveToTXTFile(TxtFileName);
  end;
end;

initialization

finalization
  ReleaseLocaleTableList;

end.
