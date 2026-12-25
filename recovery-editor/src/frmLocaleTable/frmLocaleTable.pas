unit frmLocaleTable;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XLocaleTable;

type
  TFormLocaleTable = class(TForm)
    MemoValue: TMemo;
    ListBoxTable: TListBox;
    EditKey: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonSearchKey: TButton;
    ButtonSearchByValue: TButton;
    MainMenu1: TMainMenu;
    MenuItemFile: TMenuItem;
    Save: TMenuItem;
    Load: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonDown: TButton;
    ButtonUp: TButton;
    LoadCSV: TMenuItem;
    SaveCSV: TMenuItem;
    SaveAsTXT: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    LoadAsTXT: TMenuItem;
    AddFromTXT: TMenuItem;
    AddFromCSV: TMenuItem;
    N3: TMenuItem;
    FindCyrillic: TMenuItem;
    SaveQuoted: TMenuItem;
    MergeFrom: TMenuItem;
    procedure ButtonAddClick(Sender: TObject);
    procedure ListBoxTableClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSearchKeyClick(Sender: TObject);
    procedure MemoValueChange(Sender: TObject);
    procedure ButtonSearchByValueClick(Sender: TObject);
    procedure SaveClick(Sender: TObject);
    procedure LoadClick(Sender: TObject);
    procedure EditKeyKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButtonUpClick(Sender: TObject);
    procedure SpeedButtonDownClick(Sender: TObject);
    procedure LoadCSVClick(Sender: TObject);
    procedure SaveCSVClick(Sender: TObject);
    procedure SaveAsTXTClick(Sender: TObject);
    procedure LoadAsTXTClick(Sender: TObject);
    procedure AddFromTXTClick(Sender: TObject);
    procedure AddFromCSVClick(Sender: TObject);
    procedure FindCyrillicClick(Sender: TObject);
    procedure MergeFromClick(Sender: TObject);
    procedure SaveQuotedClick(Sender: TObject);
  private
    FLocaleTable: TXLocaleTable;
    FChanged: Boolean;
    FFindPosition: Integer;
    FSearchText: string;
    procedure SetLocaleTable(Value: TXLocaleTable);
    procedure Refresh;
  public
    destructor Destroy; override;
    property LocaleTable: TXLocaleTable read FLocaleTable write SetLocaleTable;
  end;

function FormLocaleTable(ALocaleTable: TXLocaleTable): TFormLocaleTable;
procedure ReleaseLocaleTable;

implementation

uses
  Math;

{$R *.dfm}

var
  gTheFormlocaletable: TFormLocaleTable;

function FormLocaleTable(ALocaleTable: TXLocaleTable): TFormLocaleTable;
begin
  if gTheFormlocaletable = nil then
    gTheFormlocaletable := TFormLocaleTable.Create(Application);
  gTheFormlocaletable.LocaleTable := ALocaleTable;
  Result := gTheFormlocaletable;
end;

procedure ReleaseLocaleTable;
begin
  if gTheFormlocaletable <> nil then
  begin
    gTheFormlocaletable.Free;
    gTheFormlocaletable := nil;
  end;
end;

destructor TFormLocaleTable.Destroy;
begin
  if Self = gTheFormlocaletable then
    gTheFormlocaletable := nil;
  inherited Destroy;
end;

procedure TFormLocaleTable.SetLocaleTable(Value: TXLocaleTable);
begin
  FLocaleTable := Value;
  Refresh;
  FChanged := False;
end;

procedure TFormLocaleTable.Refresh;
var
  Top, Index, I: Integer;
begin
  Top := ListBoxTable.TopIndex;
  Index := ListBoxTable.ItemIndex;
  ListBoxTable.Items.BeginUpdate;
  ListBoxTable.Clear;
  if FLocaleTable <> nil then
  begin
    for I := 0 to FLocaleTable.GetCount - 1 do
      ListBoxTable.AddItem(FLocaleTable.KeyByIndex[I], nil);
    ButtonAdd.Enabled := True;
    ButtonRemove.Enabled := FLocaleTable.GetCount > 0;
    ButtonSearchKey.Enabled := FLocaleTable.GetCount > 0;
    ButtonSearchByValue.Enabled := FLocaleTable.GetCount > 0;
    MemoValue.Enabled := FLocaleTable.GetCount > 0;
    EditKey.Enabled := FLocaleTable.GetCount > 0;
    ListBoxTable.Enabled := FLocaleTable.GetCount > 0;
  end
  else
  begin
    ButtonAdd.Enabled := False;
    ButtonRemove.Enabled := False;
    ButtonSearchKey.Enabled := False;
    ButtonSearchByValue.Enabled := False;
    MemoValue.Enabled := False;
    EditKey.Enabled := False;
    ListBoxTable.Enabled := False;
  end;
  if Index < 0 then
    Index := 0;
  if Index >= ListBoxTable.Count then
    Index := ListBoxTable.Count - 1;
  ListBoxTable.ItemIndex := Index;
  ListBoxTable.TopIndex := Top;
  ListBoxTableClick(ListBoxTable);
  ListBoxTable.Items.EndUpdate;
  FFindPosition := ListBoxTable.ItemIndex;
end;

procedure TFormLocaleTable.ListBoxTableClick(Sender: TObject);
begin
  MemoValue.OnChange := nil;
  if (FLocaleTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
  begin
    EditKey.Text := FLocaleTable.KeyByIndex[ListBoxTable.ItemIndex];
    MemoValue.Text := FLocaleTable.ValueByIndex[ListBoxTable.ItemIndex];
  end
  else
  begin
    EditKey.Text := '';
    MemoValue.Text := '';
  end;
  MemoValue.OnChange := MemoValueChange;
  FFindPosition := ListBoxTable.ItemIndex;
end;

procedure TFormLocaleTable.ButtonAddClick(Sender: TObject);
var
  Key: string;
begin
  if (FLocaleTable <> nil) and InputQuery('Add locale item', 'Key name', Key) and (Key <> '') then
  begin
    Key := Trim(Key);
    FLocaleTable.ValueByKey[Key] := FLocaleTable.ValueByKey[Key];
    FChanged := True;
    Refresh;
    ListBoxTable.ItemIndex := FLocaleTable.IndexOfKey(Key);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.ButtonRemoveClick(Sender: TObject);
begin
  if (FLocaleTable <> nil) and (MessageDlg('Delete key ''' + FLocaleTable.KeyByIndex[ListBoxTable.ItemIndex] + '''',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FLocaleTable.Delete(ListBoxTable.ItemIndex);
    FChanged := True;
    Refresh;
  end;
end;

procedure TFormLocaleTable.ButtonSearchKeyClick(Sender: TObject);
var
  I: Integer;
  S: string;
begin
  if (FLocaleTable <> nil) and InputQuery('Search locale item', 'Key (sub)name', FSearchText) and (FSearchText <> '') then
  begin
    S := UpperCase(FSearchText);
    for I := FFindPosition + 1 to FLocaleTable.GetCount - 1 do
      if Pos(S, UpperCase(FLocaleTable.KeyByIndex[I])) > 0 then
      begin
        ListBoxTable.ItemIndex := I;
        ListBoxTableClick(ListBoxTable);
        FFindPosition := I;
        Break;
      end;
  end;
end;

procedure TFormLocaleTable.MemoValueChange(Sender: TObject);
begin
  if (FLocaleTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
    FLocaleTable.ValueByKey[EditKey.Text] := MemoValue.Text;
end;

procedure TFormLocaleTable.ButtonSearchByValueClick(Sender: TObject);
var
  I: Integer;
  S: string;
begin
  if (FLocaleTable <> nil) and InputQuery('Search locale item', 'Value (sub)name', FSearchText) and (FSearchText <> '') then
  begin
    S := UpperCase(FSearchText);
    for I := FFindPosition + 1 to FLocaleTable.GetCount - 1 do
      if Pos(S, UpperCase(FLocaleTable.ValueByIndex[I])) > 0 then
      begin
        ListBoxTable.ItemIndex := I;
        ListBoxTableClick(ListBoxTable);
        FFindPosition := I;
        Break;
      end;
  end;
end;

procedure TFormLocaleTable.SaveClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'lng';
  if (FLocaleTable <> nil) and SaveDialog.Execute then
  begin
    FLocaleTable.ReplaceFromCSVFile(SaveDialog.FileName);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.LoadClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'lng';
  if FLocaleTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      FLocaleTable.LoadFromFile(OpenDialog.FileName);
      LocaleTable := FLocaleTable;
    end;
  end;
end;

procedure TFormLocaleTable.EditKeyKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (FLocaleTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
    if FLocaleTable.IndexOfKey(EditKey.Text) >= 0 then
      ShowMessage('Key is busy')
    else
    begin
      FLocaleTable.KeyByIndex[ListBoxTable.ItemIndex] := EditKey.Text;
      Refresh;
    end;
end;

procedure TFormLocaleTable.SpeedButtonUpClick(Sender: TObject);
begin
  if FLocaleTable <> nil then
  begin
    FLocaleTable.Swap(ListBoxTable.ItemIndex, ListBoxTable.ItemIndex - 1);
    Refresh;
    ListBoxTable.ItemIndex := Max(ListBoxTable.ItemIndex - 1, 0);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.SpeedButtonDownClick(Sender: TObject);
begin
  if FLocaleTable <> nil then
  begin
    FLocaleTable.Swap(ListBoxTable.ItemIndex, ListBoxTable.ItemIndex + 1);
    Refresh;
    ListBoxTable.ItemIndex := Min(ListBoxTable.ItemIndex + 1, ListBoxTable.Count - 1);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.LoadCSVClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'csv';
  if FLocaleTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCSV.Click;
    if OpenDialog.Execute then
    begin
      FLocaleTable.LoadFromCSVFile(OpenDialog.FileName, False);
      LocaleTable := FLocaleTable;
    end;
  end;
end;

procedure TFormLocaleTable.SaveCSVClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'csv';
  if (FLocaleTable <> nil) and SaveDialog.Execute then
  begin
    FLocaleTable.SaveToCSVFile(SaveDialog.FileName, SaveQuoted.Checked);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.SaveAsTXTClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'txt';
  if (FLocaleTable <> nil) and SaveDialog.Execute then
  begin
    FLocaleTable.SaveToTXTFile(SaveDialog.FileName);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.LoadAsTXTClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'txt';
  if FLocaleTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      FLocaleTable.LoadFromTXTFile(OpenDialog.FileName, False);
      LocaleTable := FLocaleTable;
    end;
  end;
end;

procedure TFormLocaleTable.AddFromTXTClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'txt';
  if (FLocaleTable <> nil) and OpenDialog.Execute then
  begin
    FLocaleTable.LoadFromTXTFile(OpenDialog.FileName, True);
    LocaleTable := FLocaleTable;
    FChanged := True;
  end;
end;

procedure TFormLocaleTable.AddFromCSVClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'csv';
  if (FLocaleTable <> nil) and OpenDialog.Execute then
  begin
    FLocaleTable.LoadFromCSVFile(OpenDialog.FileName, True);
    LocaleTable := FLocaleTable;
    FChanged := True;
  end;
end;

procedure TFormLocaleTable.FindCyrillicClick(Sender: TObject);
var
  I, J: Integer;
  S: string;
begin
  if FLocaleTable <> nil then
    for I := FFindPosition + 1 to FLocaleTable.GetCount - 1 do
    begin
      S := FLocaleTable.ValueByIndex[I];
      for J := Length(S) downto 1 do
        if Pos(S[J], '???'#$A6#$A7'??'#$AB'??????AAAAAA?CEEEEIIII?NOOOOO?OUUUUY??aaaaaa?ceeeeiiii?nooooo?ouuuuy?y') > 0 then
        begin
          ListBoxTable.ItemIndex := ListBoxTable.Items.IndexOf(FLocaleTable.KeyByIndex[I]);
          ListBoxTableClick(ListBoxTable);
          FFindPosition := I;
          Exit;
        end;
    end;
end;

procedure TFormLocaleTable.MergeFromClick(Sender: TObject);
var
  Source: TXLocaleTable;
  I: Integer;
begin
  OpenDialog.DefaultExt := 'lng';
  if FLocaleTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      Source := TXLocaleTable.Create;
      Source.LoadFromFile(OpenDialog.FileName);
      for I := 0 to FLocaleTable.GetCount - 1 do
        if Source.IndexOfKey(FLocaleTable.KeyByIndex[I]) >= 0 then
          FLocaleTable.ValueByKey[FLocaleTable.KeyByIndex[I]] := Source.ValueByKey[FLocaleTable.KeyByIndex[I]];
      Source.Free;
      LocaleTable := FLocaleTable;
    end;
  end;
end;

procedure TFormLocaleTable.SaveQuotedClick(Sender: TObject);
begin
  SaveQuoted.Checked := not SaveQuoted.Checked;
end;

initialization

finalization
  ReleaseLocaleTable;

end.
