unit frmCloudsBlock;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XClouds;

type
  TCloudsBlockForm = class(TForm)
    GroupBox1: TGroupBox;
    LabelWeather09: TLabel;
    LabelWeather19: TLabel;
    LabelWeather29: TLabel;
    LabelWeather39: TLabel;
    LabelWeather49: TLabel;
    LabelWeather59: TLabel;
    LabelWeather69: TLabel;
    LabelWeather79: TLabel;
    LabelWeather89: TLabel;
    LabelWeather99: TLabel;
    EditWeather09: TEdit;
    UpDownWeather09: TUpDown;
    EditWeather19: TEdit;
    EditWeather29: TEdit;
    EditWeather39: TEdit;
    UpDownWeather19: TUpDown;
    UpDownWeather29: TUpDown;
    UpDownWeather39: TUpDown;
    EditWeather49: TEdit;
    EditWeather59: TEdit;
    EditWeather69: TEdit;
    EditWeather79: TEdit;
    UpDownWeather49: TUpDown;
    UpDownWeather59: TUpDown;
    UpDownWeather69: TUpDown;
    UpDownWeather79: TUpDown;
    EditWeather89: TEdit;
    EditWeather99: TEdit;
    UpDownWeather89: TUpDown;
    UpDownWeather99: TUpDown;
    GroupBox2: TGroupBox;
    LabelCount09: TLabel;
    LabelCount59: TLabel;
    LabelCount69: TLabel;
    LabelCount19: TLabel;
    LabelCount29: TLabel;
    LabelCount79: TLabel;
    LabelCount89: TLabel;
    LabelCount99: TLabel;
    LabelCount39: TLabel;
    LabelCount49: TLabel;
    EditCount09: TEdit;
    UpDownCount09: TUpDown;
    EditCount59: TEdit;
    UpDownCount59: TUpDown;
    UpDownCount69: TUpDown;
    EditCount69: TEdit;
    EditCount19: TEdit;
    UpDownCount19: TUpDown;
    UpDownCount29: TUpDown;
    EditCount79: TEdit;
    UpDownCount79: TUpDown;
    UpDownCount89: TUpDown;
    UpDownCount99: TUpDown;
    EditCount89: TEdit;
    EditCount99: TEdit;
    EditCount29: TEdit;
    UpDownCount39: TUpDown;
    UpDownCount49: TUpDown;
    EditCount49: TEdit;
    EditCount39: TEdit;
    LabelHorizon: TLabel;
    EditHorizon: TEdit;
    UpDownHorizon: TUpDown;
    UpDownHeight: TUpDown;
    UpDownSpeedFactor: TUpDown;
    EditHeight: TEdit;
    EditSpeedFactor: TEdit;
    LabelHeight: TLabel;
    LabelSpeedFactor: TLabel;
    TrackBarFogDensity: TTrackBar;
    LabelFogDensity: TLabel;
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonSave: TButton;
    OpenDialog1: TOpenDialog;
    ButtonOpen: TButton;
    SaveDialog1: TSaveDialog;
    ButtonSaveAs: TButton;
    ButtonCloudsCollectionEdit: TButton;
    ButtonMaterialLibraryEditor: TButton;
    procedure EditHorizonChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditSpeedFactorChange(Sender: TObject);
    procedure TrackBarFogDensityChange(Sender: TObject);
    procedure EditWeather09Change(Sender: TObject);
    procedure EditWeather19Change(Sender: TObject);
    procedure EditWeather29Change(Sender: TObject);
    procedure EditWeather39Change(Sender: TObject);
    procedure EditWeather49Change(Sender: TObject);
    procedure EditWeather59Change(Sender: TObject);
    procedure EditWeather69Change(Sender: TObject);
    procedure EditWeather79Change(Sender: TObject);
    procedure EditWeather89Change(Sender: TObject);
    procedure EditWeather99Change(Sender: TObject);
    procedure EditCount09Change(Sender: TObject);
    procedure EditCount19Change(Sender: TObject);
    procedure EditCount29Change(Sender: TObject);
    procedure EditCount39Change(Sender: TObject);
    procedure EditCount49Change(Sender: TObject);
    procedure EditCount59Change(Sender: TObject);
    procedure EditCount69Change(Sender: TObject);
    procedure EditCount79Change(Sender: TObject);
    procedure EditCount89Change(Sender: TObject);
    procedure EditCount99Change(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonCloudsCollectionEditClick(Sender: TObject);
    procedure ButtonMaterialLibraryEditorClick(Sender: TObject);
  private
    FCloudsBlock: TXCloudsBlock;
    procedure SetCloudsBlock(Value: TXCloudsBlock);
    procedure UpdateData;
  public
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

var
  vCloudsBlockForm: TCloudsBlockForm;

function CloudsBlockForm: TCloudsBlockForm;
procedure ReleaseCloudsBlockForm;

implementation

uses
  frmCloudsCollection, frmMaterialLibrary;

{$R *.dfm}

procedure ReleaseCloudsBlockForm;
begin
  if Assigned(vCloudsBlockForm) then
  begin
    vCloudsBlockForm.Free;
    vCloudsBlockForm := nil;
  end;
end;

function CloudsBlockForm: TCloudsBlockForm;
begin
  if not Assigned(vCloudsBlockForm) then
    vCloudsBlockForm := TCloudsBlockForm.Create(nil);
  Result := vCloudsBlockForm;
end;

procedure TCloudsBlockForm.SetCloudsBlock(Value: TXCloudsBlock);
begin
  FCloudsBlock := Value;
  UpdateData;
end;

procedure TCloudsBlockForm.UpdateData;
begin
  if Assigned(FCloudsBlock) then
  begin
    CheckBoxVisible.Checked := FCloudsBlock.Visible;
    CheckBoxActive.Checked := FCloudsBlock.Active;
    UpDownHorizon.Position := Round(FCloudsBlock.Horizont);
    UpDownHeight.Position := Round(FCloudsBlock.Height);
    UpDownSpeedFactor.Position := Round(FCloudsBlock.SpeedFactor);
    TrackBarFogDensity.Position := Round((FCloudsBlock.FogDensity * 50000));
    TrackBarFogDensity.Hint := IntToStr(TrackBarFogDensity.Position);
    UpDownWeather09.Position := Round(FCloudsBlock.DeltaCreateTime[0]);
    UpDownWeather19.Position := Round(FCloudsBlock.DeltaCreateTime[1]);
    UpDownWeather29.Position := Round(FCloudsBlock.DeltaCreateTime[2]);
    UpDownWeather39.Position := Round(FCloudsBlock.DeltaCreateTime[3]);
    UpDownWeather49.Position := Round(FCloudsBlock.DeltaCreateTime[4]);
    UpDownWeather59.Position := Round(FCloudsBlock.DeltaCreateTime[5]);
    UpDownWeather69.Position := Round(FCloudsBlock.DeltaCreateTime[6]);
    UpDownWeather79.Position := Round(FCloudsBlock.DeltaCreateTime[7]);
    UpDownWeather89.Position := Round(FCloudsBlock.DeltaCreateTime[8]);
    UpDownWeather99.Position := Round(FCloudsBlock.DeltaCreateTime[9]);
    UpDownCount09.Position := FCloudsBlock.CloudsCount[0];
    UpDownCount19.Position := FCloudsBlock.CloudsCount[1];
    UpDownCount29.Position := FCloudsBlock.CloudsCount[2];
    UpDownCount39.Position := FCloudsBlock.CloudsCount[3];
    UpDownCount49.Position := FCloudsBlock.CloudsCount[4];
    UpDownCount59.Position := FCloudsBlock.CloudsCount[5];
    UpDownCount69.Position := FCloudsBlock.CloudsCount[6];
    UpDownCount79.Position := FCloudsBlock.CloudsCount[7];
    UpDownCount89.Position := FCloudsBlock.CloudsCount[8];
    UpDownCount99.Position := FCloudsBlock.CloudsCount[9];
  end;
end;

procedure TCloudsBlockForm.EditHorizonChange(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.Horizont := UpDownHorizon.Position;
end;

procedure TCloudsBlockForm.EditHeightChange(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.Height := UpDownHeight.Position;
end;

procedure TCloudsBlockForm.EditSpeedFactorChange(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.SpeedFactor := UpDownSpeedFactor.Position;
end;

procedure TCloudsBlockForm.TrackBarFogDensityChange(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
  begin
    FCloudsBlock.FogDensity := (TrackBarFogDensity.Position / 50000);
    TrackBarFogDensity.Hint := IntToStr(TrackBarFogDensity.Position);
  end;
end;

procedure TCloudsBlockForm.EditWeather09Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[0] := UpDownWeather09.Position;
end;

procedure TCloudsBlockForm.EditWeather19Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[1] := UpDownWeather19.Position;
end;

procedure TCloudsBlockForm.EditWeather29Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[2] := UpDownWeather29.Position;
end;

procedure TCloudsBlockForm.EditWeather39Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[3] := UpDownWeather39.Position;
end;

procedure TCloudsBlockForm.EditWeather49Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[4] := UpDownWeather49.Position;
end;

procedure TCloudsBlockForm.EditWeather59Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[5] := UpDownWeather59.Position;
end;

procedure TCloudsBlockForm.EditWeather69Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[6] := UpDownWeather69.Position;
end;

procedure TCloudsBlockForm.EditWeather79Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[7] := UpDownWeather79.Position;
end;

procedure TCloudsBlockForm.EditWeather89Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[8] := UpDownWeather89.Position;
end;

procedure TCloudsBlockForm.EditWeather99Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.DeltaCreateTime[9] := UpDownWeather99.Position;
end;

procedure TCloudsBlockForm.EditCount09Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[0] := UpDownCount09.Position;
end;

procedure TCloudsBlockForm.EditCount19Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[1] := UpDownCount19.Position;
end;

procedure TCloudsBlockForm.EditCount29Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[2] := UpDownCount29.Position;
end;

procedure TCloudsBlockForm.EditCount39Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[3] := UpDownCount39.Position;
end;

procedure TCloudsBlockForm.EditCount49Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[4] := UpDownCount49.Position;
end;

procedure TCloudsBlockForm.EditCount59Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[5] := UpDownCount59.Position;
end;

procedure TCloudsBlockForm.EditCount69Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[6] := UpDownCount69.Position;
end;

procedure TCloudsBlockForm.EditCount79Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[7] := UpDownCount79.Position;
end;

procedure TCloudsBlockForm.EditCount89Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[8] := UpDownCount89.Position;
end;

procedure TCloudsBlockForm.EditCount99Change(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.CloudsCount[9] := UpDownCount99.Position;
end;

procedure TCloudsBlockForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.Visible := CheckBoxVisible.Checked;
end;

procedure TCloudsBlockForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.Active := CheckBoxActive.Checked;
end;

procedure TCloudsBlockForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
  begin
    if OpenDialog1.Execute then
    begin
      FCloudsBlock.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TCloudsBlockForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FCloudsBlock.SaveToFile(FCloudsBlock.FileName);
end;

procedure TCloudsBlockForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
  begin
    if SaveDialog1.Execute then
      FCloudsBlock.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TCloudsBlockForm.ButtonCloudsCollectionEditClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
  begin
    CloudsCollectionForm.CloudsCollection := FCloudsBlock.CloudsCollection;
    CloudsCollectionForm.MaterialLibraryInterface := FCloudsBlock.MaterialLibraryInterface;
    CloudsCollectionForm.CloudsBlock := FCloudsBlock;
  end;
  CloudsCollectionForm.Show;
end;

procedure TCloudsBlockForm.ButtonMaterialLibraryEditorClick(Sender: TObject);
begin
  if Assigned(FCloudsBlock) then
    FormMaterialLibrary.ClassMaterialLibrary := FCloudsBlock.MaterialLibraryInterface;
  FormMaterialLibrary.Show;
end;

initialization

finalization
  ReleaseCloudsBlockForm;

end.
