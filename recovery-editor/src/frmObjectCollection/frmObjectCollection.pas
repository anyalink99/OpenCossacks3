unit frmObjectCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Menus, Grids, ExtCtrls, Buttons,
  XObjectCollection;

type
  TFormObjectCollection = class(TForm)
    MainMenuObjectCollcetion: TMainMenu;
    OpenDialogObjectCollection: TOpenDialog;
    SaveDialogObjectCollection: TSaveDialog;
    ObjectCollcetionFile: TMenuItem;
    ObjectCollcetionOpen: TMenuItem;
    ObjectCollcetionSaveAs: TMenuItem;
    StringGridObjectCollection: TStringGrid;
    PanelTop: TPanel;
    SpeedButtonObjectCollectionItemAdd: TSpeedButton;
    SpeedButtonObjectCollectionItemRemove: TSpeedButton;
    SpeedButtonObjectCollectionItemEditProperties: TSpeedButton;
    SpeedButtonObjectCollectionItemEditLodActor: TSpeedButton;
    ObjectCollcetionSearch: TMenuItem;
    ObjectCollcetionSearchRaceName: TMenuItem;
    ObjectCollcetionSearchBaseName: TMenuItem;
    procedure ObjectCollcetionOpenClick(Sender: TObject);
    procedure ObjectCollcetionSaveAsClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemAddClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject);
    procedure SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject);
    procedure StringGridObjectCollectionClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject);
    procedure ObjectCollcetionSearchRaceNameClick(Sender: TObject);
    procedure ObjectCollcetionSearchBaseNameClick(Sender: TObject);
  private
    FFileName: string;
    FChanged: Boolean;
    FClassObjectCollection: TXObjectCollection;
    procedure SaveAs;
    procedure Save;
    procedure ItemEnabled;
    procedure ItemDisable;
    procedure SetClassObjectCollection(Value: TXObjectCollection);
    procedure RefreshObjectCollectionList;
    procedure ClearObjectCollectionList;
  published
    property ClassObjectCollection: TXObjectCollection read FClassObjectCollection write SetClassObjectCollection;
    property FileName: string read FFileName write FFileName;
  end;

function FormObjectCollection: TFormObjectCollection;
procedure ReleaseFormObjectCollection;

implementation

uses
  Math, frmProperties, formActorEdit;

{$R *.dfm}

var
  vFormObjectCollection: TFormObjectCollection;

function FormObjectCollection: TFormObjectCollection;
begin
  if vFormObjectCollection = nil then
    vFormObjectCollection := TFormObjectCollection.Create(nil);
  Result := vFormObjectCollection;
end;

procedure ReleaseFormObjectCollection;
begin
  if vFormObjectCollection <> nil then
  begin
    vFormObjectCollection.Free;
    vFormObjectCollection := nil;
  end;
end;

procedure TFormObjectCollection.SaveAs;
var
  Dir: string;
begin
  if (FClassObjectCollection <> nil) and SaveDialogObjectCollection.Execute and
    (SaveDialogObjectCollection.FileName <> '') then
  begin
    FFileName := SaveDialogObjectCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FClassObjectCollection.SaveToFile(FFileName);
    ClassObjectCollection := FClassObjectCollection;
  end;
end;

procedure TFormObjectCollection.Save;
begin
  if FClassObjectCollection <> nil then
    FClassObjectCollection.SaveToFile(FFileName);
  FClassObjectCollection.FileName := FFileName;
end;

procedure TFormObjectCollection.ItemEnabled;
begin
  SpeedButtonObjectCollectionItemRemove.Enabled := True;
  SpeedButtonObjectCollectionItemEditProperties.Enabled := True;
  SpeedButtonObjectCollectionItemEditLodActor.Enabled := True;
end;

procedure TFormObjectCollection.ItemDisable;
begin
  SpeedButtonObjectCollectionItemRemove.Enabled := False;
  SpeedButtonObjectCollectionItemEditProperties.Enabled := False;
  SpeedButtonObjectCollectionItemEditLodActor.Enabled := False;
end;

procedure TFormObjectCollection.SetClassObjectCollection(Value: TXObjectCollection);
begin
  FClassObjectCollection := Value;
  if FClassObjectCollection <> nil then
  begin
    ItemDisable;
    FChanged := False;
    FFileName := FClassObjectCollection.FileName;
    StringGridObjectCollection.Cells[0, 0] := 'Race Name';
    StringGridObjectCollection.Cells[1, 0] := 'Base Name';
    StringGridObjectCollection.Cells[2, 0] := 'Base ID';
    if FClassObjectCollection.Count <= 0 then
      ObjectCollcetionSaveAs.Enabled := False
    else
      ObjectCollcetionSaveAs.Enabled := True;
    ClearObjectCollectionList;
    RefreshObjectCollectionList;
  end;
  StringGridObjectCollectionClick(StringGridObjectCollection);
end;

procedure TFormObjectCollection.RefreshObjectCollectionList;
var
  I: Integer;
begin
  StringGridObjectCollection.RowCount := Max(2, FClassObjectCollection.Count + 1);
  for I := 0 to FClassObjectCollection.Count - 1 do
  begin
    StringGridObjectCollection.Cells[0, I + 1] := FClassObjectCollection.ObjectItems[I].RaceName;
    StringGridObjectCollection.Cells[1, I + 1] := FClassObjectCollection.ObjectItems[I].BaseName;
    StringGridObjectCollection.Cells[2, I + 1] := IntToStr(FClassObjectCollection.ObjectItems[I].Priority);
  end;
end;

procedure TFormObjectCollection.ClearObjectCollectionList;
var
  I: Integer;
begin
  for I := StringGridObjectCollection.RowCount downto 1 do
  begin
    StringGridObjectCollection.Cells[0, I] := '';
    StringGridObjectCollection.Cells[1, I] := '';
    StringGridObjectCollection.Cells[2, I] := '';
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (FClassObjectCollection <> nil) and OpenDialogObjectCollection.Execute then
  begin
    ClearObjectCollectionList;
    FFileName := OpenDialogObjectCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then
      Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FClassObjectCollection.LoadFromFile(FFileName);
    RefreshObjectCollectionList;
    if FClassObjectCollection.Count > 0 then
      ObjectCollcetionSaveAs.Enabled := True;
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemAddClick(Sender: TObject);
begin
  if FClassObjectCollection <> nil then
  begin
    FClassObjectCollection.Add;
    ClearObjectCollectionList;
    RefreshObjectCollectionList;
    FChanged := True;
    if FClassObjectCollection.Count > 0 then
    begin
      ObjectCollcetionSaveAs.Enabled := True;
      ItemEnabled;
    end
    else
      ItemDisable;
  end;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject);
begin
  if FClassObjectCollection <> nil then
  begin
    if FClassObjectCollection.Count <> 0 then
      FClassObjectCollection.Delete(StringGridObjectCollection.Row - 1);
    ClearObjectCollectionList;
    RefreshObjectCollectionList;
    FChanged := True;
    if FClassObjectCollection.Count = 0 then
      ObjectCollcetionSaveAs.Enabled := False;
    if FClassObjectCollection.Count > 0 then
    begin
      ObjectCollcetionSaveAs.Enabled := True;
      ItemEnabled;
    end
    else
      ItemDisable;
  end;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject);
begin
  if FClassObjectCollection <> nil then
  begin
    FormProperties.ClassProperties := FClassObjectCollection.ObjectItems[StringGridObjectCollection.Row - 1].Properties;
    FormProperties.FileName := FClassObjectCollection.ObjectItems[StringGridObjectCollection.Row - 1].PropertiesFileName;
    FormProperties.ShowModal;
    ClassObjectCollection := FClassObjectCollection;
  end;
end;

procedure TFormObjectCollection.StringGridObjectCollectionClick(Sender: TObject);
begin
  if FClassObjectCollection <> nil then
  begin
    if FClassObjectCollection.Count > 0 then
      ItemEnabled
    else
      ItemDisable;
  end;
end;

procedure TFormObjectCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FClassObjectCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then
        SaveAs
      else
        Save;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject);
begin
  if FClassObjectCollection <> nil then
  begin
    FormEditActor.FileName := FClassObjectCollection.ObjectItems[StringGridObjectCollection.Row - 1].LODActorFileName;
    FormEditActor.ClassLODActor := FClassObjectCollection.ObjectItems[StringGridObjectCollection.Row - 1].LODActor;
    FormEditActor.ShowModal;
    ClassObjectCollection := FClassObjectCollection;
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSearchRaceNameClick(Sender: TObject);
var
  I: Integer;
  Name: string;
begin
  if FClassObjectCollection <> nil then
  begin
    Name := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', Name) then
      for I := 0 to FClassObjectCollection.Count - 1 do
        if FClassObjectCollection.ObjectItems[I].RaceName = Name then
        begin
          StringGridObjectCollection.Refresh;
          StringGridObjectCollection.Row := I + 1;
        end;
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSearchBaseNameClick(Sender: TObject);
var
  I: Integer;
  Name: string;
begin
  if FClassObjectCollection <> nil then
  begin
    Name := 'Enter Base Name';
    if InputQuery('Input Box', 'Prompt', Name) then
      for I := 0 to FClassObjectCollection.Count - 1 do
        if FClassObjectCollection.ObjectItems[I].BaseName = Name then
        begin
          StringGridObjectCollection.Refresh;
          StringGridObjectCollection.Row := I + 1;
        end;
  end;
end;

initialization

finalization
  ReleaseFormObjectCollection;

end.
