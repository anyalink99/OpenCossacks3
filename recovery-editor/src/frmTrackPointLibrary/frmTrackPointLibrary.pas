unit frmTrackPointLibrary;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XTrackPointPreset;

type
  TFormTrackPointLibrary = class(TForm)
    LabelPresetList: TLabel;
    ListBoxPreset: TListBox;
    EditPresetName: TEdit;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    MainMenu: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemLoad: TMenuItem;
    MenuItemSave: TMenuItem;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure OnControInfoChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ListBoxPresetClick(Sender: TObject);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure MenuItemSaveClick(Sender: TObject);
    procedure ListBoxPresetDblClick(Sender: TObject);
  private
    FTrackPointLibrary: TXTrackPointLibrary;
    FModified: Boolean;
    FUpdateCount: Integer;
    procedure SetTrackPointLibrary(Value: TXTrackPointLibrary);
    procedure RefreshList(APreset: TXTrackPointPreset);
    procedure RefreshCurrent;
    procedure ApplyCurrent;
    procedure BeginUpdateInfo;
    procedure EndUpdateInfo;
    function GetSelectedPreset: TXTrackPointPreset;
    function PresetToString(APreset: TXTrackPointPreset): string;
  public
    destructor Destroy; override;
    function Execute(ATrackPointLibrary: TXTrackPointLibrary): TFormTrackPointLibrary;
    property TrackPointLibrary: TXTrackPointLibrary read FTrackPointLibrary write SetTrackPointLibrary;
    property SelectedPreset: TXTrackPointPreset read GetSelectedPreset;
  end;

function FormTrackPointLibrary: TFormTrackPointLibrary;

implementation

uses
  Math, frmTrackPointPreset;

{$R *.dfm}

var
  gTheFormtrackpointlibrary: TFormTrackPointLibrary;

function FormTrackPointLibrary: TFormTrackPointLibrary;
begin
  if not Assigned(gTheFormtrackpointlibrary) then
    gTheFormtrackpointlibrary := TFormTrackPointLibrary.Create(nil);
  Result := gTheFormtrackpointlibrary;
end;

destructor TFormTrackPointLibrary.Destroy;
begin
  if Self = gTheFormtrackpointlibrary then
    gTheFormtrackpointlibrary := nil;
  inherited Destroy;
end;

procedure TFormTrackPointLibrary.SetTrackPointLibrary(Value: TXTrackPointLibrary);
begin
  FTrackPointLibrary := Value;
  FModified := False;
  FUpdateCount := 0;
  RefreshList(nil);
end;

procedure TFormTrackPointLibrary.RefreshList(APreset: TXTrackPointPreset);
var
  I, Top, Index: Integer;
begin
  Top := ListBoxPreset.TopIndex;
  Index := Max(ListBoxPreset.ItemIndex, 0);
  ListBoxPreset.Items.BeginUpdate;
  ListBoxPreset.Clear;
  for I := 0 to FTrackPointLibrary.Count - 1 do
    ListBoxPreset.AddItem(PresetToString(FTrackPointLibrary.ItemByIndex[I]), FTrackPointLibrary.ItemByIndex[I]);
  if Assigned(APreset) then
    Index := ListBoxPreset.Items.IndexOfObject(APreset);
  with ListBoxPreset do
    ItemIndex := Min(Index, Count - 1);
  ListBoxPreset.TopIndex := Top;
  RefreshCurrent;
  ListBoxPreset.Items.EndUpdate;
end;

procedure TFormTrackPointLibrary.RefreshCurrent;
begin
  BeginUpdateInfo;
  if Assigned(SelectedPreset) then
    EditPresetName.Text := SelectedPreset.Name;
  EndUpdateInfo;
end;

procedure TFormTrackPointLibrary.ApplyCurrent;
begin
  if (FUpdateCount <= 0) and Assigned(SelectedPreset) then
  begin
    SelectedPreset.Name := EditPresetName.Text;
    ListBoxPreset.Items[ListBoxPreset.Items.IndexOfObject(SelectedPreset)] := PresetToString(SelectedPreset);
    FModified := True;
  end;
end;

procedure TFormTrackPointLibrary.BeginUpdateInfo;
begin
  Inc(FUpdateCount);
end;

procedure TFormTrackPointLibrary.EndUpdateInfo;
begin
  FUpdateCount := Max(FUpdateCount - 1, 0);
end;

procedure TFormTrackPointLibrary.OnControInfoChange(Sender: TObject);
begin
  ApplyCurrent;
end;

function TFormTrackPointLibrary.GetSelectedPreset: TXTrackPointPreset;
begin
  if Cardinal(ListBoxPreset.ItemIndex) < ListBoxPreset.Count then
    Result := TXTrackPointPreset(ListBoxPreset.Items.Objects[ListBoxPreset.ItemIndex])
  else
    Result := nil;
end;

function TFormTrackPointLibrary.PresetToString(APreset: TXTrackPointPreset): string;
begin
  if not Assigned(APreset) then
    Result := '<nil>'
  else
    Result := APreset.Name;
end;

function TFormTrackPointLibrary.Execute(ATrackPointLibrary: TXTrackPointLibrary): TFormTrackPointLibrary;
begin
  TrackPointLibrary := ATrackPointLibrary;
  Result := Self;
end;

procedure TFormTrackPointLibrary.ButtonAddClick(Sender: TObject);
begin
  if Assigned(FTrackPointLibrary) then
    RefreshList(FTrackPointLibrary.Add);
end;

procedure TFormTrackPointLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Assigned(FTrackPointLibrary) then
  begin
    if Assigned(SelectedPreset) then
    begin
      FTrackPointLibrary.Delete(FTrackPointLibrary.IndexOf(SelectedPreset));
      RefreshList(nil);
    end;
  end;
end;

procedure TFormTrackPointLibrary.ListBoxPresetClick(Sender: TObject);
begin
  RefreshCurrent;
end;

procedure TFormTrackPointLibrary.MenuItemLoadClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    FTrackPointLibrary.LoadFromFile(OpenDialog.FileName);
    FModified := False;
    RefreshList(nil);
  end;
end;

procedure TFormTrackPointLibrary.MenuItemSaveClick(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    FTrackPointLibrary.SaveToFile(SaveDialog.FileName);
    FModified := False;
  end;
end;

procedure TFormTrackPointLibrary.ListBoxPresetDblClick(Sender: TObject);
begin
  if Assigned(SelectedPreset) then
  begin
    FormTrackPointPreset.Execute(SelectedPreset).ShowModal;
    SelectedPreset.ReSort;
    FModified := True;
    RefreshCurrent;
  end;
end;

end.
