unit frmLocalParamsItem;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TLocalParamsItemForm = class(TForm)
    ComboBoxLocalParamsItem: TComboBox;
    LabelLocalParamsItem: TLabel;
    EditMapFrequency: TEdit;
    LabelMapFrequency: TLabel;
    ButtonApply: TButton;
    CheckBoxOnMap: TCheckBox;
    CheckBoxOnBorder: TCheckBox;
    LabelBorderFrequency: TLabel;
    EditBorderFrequency: TEdit;
    procedure ButtonApplyClick(Sender: TObject);
    procedure ComboBoxLocalParamsItemChange(Sender: TObject);
    procedure EditMapFrequencyChange(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditBorderFrequencyChange(Sender: TObject);
  private
    FTerrainLocalParams: TXTerrainLocalParams;
    FProject: TObject;
    procedure SetTerrainLocalParams(Value: TXTerrainLocalParams);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
  public
    property TerrainLocalParams: TXTerrainLocalParams read FTerrainLocalParams write SetTerrainLocalParams;
    property Project: TObject read FProject write SetProject;
  end;

var
  vLocalParamsItemForm: TLocalParamsItemForm;

function LocalParamsItemForm: TLocalParamsItemForm;
procedure ReleaseLocalParamsItemForm;

implementation

uses
  XProject;

{$R *.dfm}

function LocalParamsItemForm: TLocalParamsItemForm;
begin
  if not Assigned(vLocalParamsItemForm) then
    vLocalParamsItemForm := TLocalParamsItemForm.Create(nil);
  Result := vLocalParamsItemForm;
end;

procedure ReleaseLocalParamsItemForm;
begin
  if Assigned(vLocalParamsItemForm) then
  begin
    vLocalParamsItemForm.Free;
    vLocalParamsItemForm := nil;
  end;
end;

procedure TLocalParamsItemForm.SetTerrainLocalParams(Value: TXTerrainLocalParams);
begin
  FTerrainLocalParams := Value;
  UpdateData;
end;

procedure TLocalParamsItemForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  ComboBoxLocalParamsItem.Clear;
  with TXProject(FProject).MapGen.LocalParams do
  begin
    for I := 0 to Count - 1 do
      ComboBoxLocalParamsItem.AddItem(TerrainParamsItem[I].Name, nil);
  end;
end;

procedure TLocalParamsItemForm.UpdateData;
var
  S: string;
begin
  S := FTerrainLocalParams.ItemName;
  ComboBoxLocalParamsItem.ItemIndex := TXProject(FProject).MapGen.LocalParams.IndexByName[S];
  EditMapFrequency.Text := FloatToStr(FTerrainLocalParams.MapFrequency);
  EditBorderFrequency.Text := FloatToStr(FTerrainLocalParams.BorderFrequency);
  CheckBoxOnMap.Checked := FTerrainLocalParams.OnMap;
  CheckBoxOnBorder.Checked := FTerrainLocalParams.OnBorder;
  ComboBoxLocalParamsItem.Color := clWindow;
  EditMapFrequency.Color := clWindow;
  EditBorderFrequency.Color := clWindow;
end;

procedure TLocalParamsItemForm.ButtonApplyClick(Sender: TObject);
var
  S: string;
begin
  S := ComboBoxLocalParamsItem.Items[ComboBoxLocalParamsItem.ItemIndex];
  with FTerrainLocalParams do
  begin
    ItemName := S;
    Item := TXProject(FProject).MapGen.LocalParams.ItemByName[S];
    MapFrequency := StrToFloat(EditMapFrequency.Text);
    BorderFrequency := StrToFloat(EditBorderFrequency.Text);
    OnMap := CheckBoxOnMap.Checked;
    OnBorder := CheckBoxOnBorder.Checked;
    ComboBoxLocalParamsItem.Color := clWindow;
    EditMapFrequency.Color := clWindow;
    EditBorderFrequency.Color := clWindow;
  end;
end;

procedure TLocalParamsItemForm.ComboBoxLocalParamsItemChange(Sender: TObject);
begin
  ComboBoxLocalParamsItem.Color := clSilver;
end;

procedure TLocalParamsItemForm.EditMapFrequencyChange(Sender: TObject);
begin
  EditMapFrequency.Color := clSilver;
end;

procedure TLocalParamsItemForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TLocalParamsItemForm.EditBorderFrequencyChange(Sender: TObject);
begin
  EditBorderFrequency.Color := clSilver;
end;

end.
