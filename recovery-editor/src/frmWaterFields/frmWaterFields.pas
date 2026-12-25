unit frmWaterFields;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XWaterField;

type
  TWaterFieldsForm = class(TForm)
    LabelWaterFieldList: TLabel;
    LabelWaterFieldHeight: TLabel;
    LabelWaterFieldWidth: TLabel;
    SpeedButtonGetAreaFromTerrain: TSpeedButton;
    ListBoxWaterFieldList: TListBox;
    EditWaterFieldHeight: TEdit;
    EditWaterFieldWidth: TEdit;
    ButtonWaterFieldAdd: TButton;
    ButtonWaterFieldRemove: TButton;
    LabelWaterFieldName: TLabel;
    EditWaterFieldName: TEdit;
    LabelWaterFieldPosition: TLabel;
    ButtonWaterFieldPosition: TButton;
    EditWaterFieldPosition: TEdit;
    LabelOffsetY: TLabel;
    EditOffsetY: TEdit;
    procedure ButtonWaterFieldAddClick(Sender: TObject);
    procedure ButtonWaterFieldRemoveClick(Sender: TObject);
    procedure EditWaterFieldWidthChange(Sender: TObject);
    procedure EditWaterFieldHeightChange(Sender: TObject);
    procedure EditWaterFieldNameChange(Sender: TObject);
    procedure ListBoxWaterFieldListClick(Sender: TObject);
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
    procedure ButtonWaterFieldPositionClick(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
  private
    FWaterFields: TXWaterFields;
    procedure SetWaterFields(Value: TXWaterFields);
    procedure WaterFieldListRefresh;
    procedure WaterFieldEnable;
    procedure WaterFieldDisable;
    procedure OnGetArea(Sender: TObject);
  public
    property WaterFields: TXWaterFields read FWaterFields write SetWaterFields;
  end;

var
  vWaterFieldsForm: TWaterFieldsForm;

function WaterFieldsForm: TWaterFieldsForm;
procedure ReleaseWaterFieldsForm;

implementation

uses
  XMisc, OSWVectorTypes, XManager, WinMain, FVectorEditor, OSWGeometry;

{$R *.dfm}

procedure ReleaseWaterFieldsForm;
begin
  if Assigned(vWaterFieldsForm) then
  begin
    vWaterFieldsForm.Free;
    vWaterFieldsForm := nil;
  end;
end;

function WaterFieldsForm: TWaterFieldsForm;
begin
  if not Assigned(vWaterFieldsForm) then
    vWaterFieldsForm := TWaterFieldsForm.Create(nil);
  Result := vWaterFieldsForm;
end;

procedure TWaterFieldsForm.SetWaterFields(Value: TXWaterFields);
begin
  FWaterFields := Value;
  WaterFieldDisable;
  WaterFieldListRefresh;
end;

procedure TWaterFieldsForm.WaterFieldListRefresh;
var
  I: Integer;
begin
  if Assigned(FWaterFields) then
  begin
    ListBoxWaterFieldList.Clear;
    for I := 0 to FWaterFields.WaterFieldCount - 1 do
    begin
      ListBoxWaterFieldList.Items.Add(FWaterFields.ByIndex[I].FieldName);
    end;
  end;
end;

procedure TWaterFieldsForm.WaterFieldEnable;
begin
  if Assigned(FWaterFields) then
  begin
    LabelWaterFieldName.Enabled := True;
    EditWaterFieldName.Enabled := True;
    EditWaterFieldName.OnChange := nil;
    EditWaterFieldName.Text := FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].FieldName;
    EditWaterFieldName.OnChange := EditWaterFieldNameChange;
    LabelWaterFieldWidth.Enabled := True;
    EditWaterFieldWidth.Enabled := True;
    EditWaterFieldWidth.OnChange := nil;
    EditWaterFieldWidth.Text := FloatToStr(FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Width);
    EditWaterFieldWidth.OnChange := EditWaterFieldWidthChange;
    LabelWaterFieldHeight.Enabled := True;
    EditWaterFieldHeight.Enabled := True;
    EditWaterFieldHeight.OnChange := nil;
    EditWaterFieldHeight.Text := FloatToStr(FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Height);
    EditWaterFieldHeight.OnChange := EditWaterFieldHeightChange;
    LabelWaterFieldPosition.Enabled := True;
    EditWaterFieldPosition.Enabled := True;
    EditWaterFieldPosition.Text := VectorAsString(FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector);
    ButtonWaterFieldPosition.Enabled := True;
    LabelOffsetY.Enabled := True;
    EditOffsetY.Enabled := True;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := FloatToStr(FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Offsety);
    EditOffsetY.OnChange := EditOffsetYChange;
    SpeedButtonGetAreaFromTerrain.Enabled := True;
  end;
end;

procedure TWaterFieldsForm.WaterFieldDisable;
begin
  if Assigned(FWaterFields) then
  begin
    LabelWaterFieldName.Enabled := False;
    EditWaterFieldName.Enabled := False;
    EditWaterFieldName.OnChange := nil;
    EditWaterFieldName.Text := '';
    EditWaterFieldName.OnChange := EditWaterFieldNameChange;
    LabelWaterFieldWidth.Enabled := False;
    EditWaterFieldWidth.Enabled := False;
    EditWaterFieldWidth.OnChange := nil;
    EditWaterFieldWidth.Text := '';
    EditWaterFieldWidth.OnChange := EditWaterFieldWidthChange;
    LabelWaterFieldHeight.Enabled := False;
    EditWaterFieldHeight.Enabled := False;
    EditWaterFieldHeight.OnChange := nil;
    EditWaterFieldHeight.Text := '';
    EditWaterFieldHeight.OnChange := EditWaterFieldHeightChange;
    LabelOffsetY.Enabled := False;
    EditOffsetY.Enabled := False;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := '';
    EditOffsetY.OnChange := EditOffsetYChange;
    LabelWaterFieldPosition.Enabled := False;
    EditWaterFieldPosition.Enabled := False;
    EditWaterFieldPosition.Text := '';
    ButtonWaterFieldPosition.Enabled := True;
    SpeedButtonGetAreaFromTerrain.Enabled := False;
  end;
end;

procedure TWaterFieldsForm.OnGetArea(Sender: TObject);
var
  Corner1, Corner2: TAffineVector;
begin
  if Assigned(FWaterFields) then
  begin
    if Sender is TXEditManager then
    begin
      with TXEditManager(Sender) do
      begin
        Corner1 := MainForm.Project.PixelRayToWorld(X1, Y1);
        Corner2 := MainForm.Project.PixelRayToWorld(X2, Y2);
      end;
      FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].SetRectangle(Corner1[0], -Corner1[2], Corner2[0], -Corner2[2]);
      WaterFieldEnable;
    end;
  end;
end;

procedure TWaterFieldsForm.ButtonWaterFieldAddClick(Sender: TObject);
var
  S: string;
begin
  if Assigned(FWaterFields) then
  begin
    S := 'WaterFieldDef' + IntToStr(FWaterFields.WaterFieldCount);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FWaterFields.AddWaterField.FieldName := S;
      WaterFieldListRefresh;
    end;
  end;
end;

procedure TWaterFieldsForm.ButtonWaterFieldRemoveClick(Sender: TObject);
begin
  if Assigned(FWaterFields) then
  begin
    FWaterFields.DeleteWaterField(ListBoxWaterFieldList.ItemIndex);
    WaterFieldListRefresh;
    WaterFieldDisable;
  end;
end;

procedure TWaterFieldsForm.EditWaterFieldHeightChange(Sender: TObject);
begin
  if Assigned(FWaterFields) then
    FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Height := StrToFloatDef(EditWaterFieldHeight.Text, -1);
end;

procedure TWaterFieldsForm.EditWaterFieldWidthChange(Sender: TObject);
begin
  if Assigned(FWaterFields) then
    FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Width := StrToFloatDef(EditWaterFieldWidth.Text, -1);
end;

procedure TWaterFieldsForm.EditWaterFieldNameChange(Sender: TObject);
begin
  if Assigned(FWaterFields) then
  begin
    FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].FieldName := EditWaterFieldName.Text;
    ListBoxWaterFieldList.Items[ListBoxWaterFieldList.ItemIndex] := EditWaterFieldName.Text;
  end;
end;

procedure TWaterFieldsForm.ListBoxWaterFieldListClick(Sender: TObject);
var
  Index: Integer;
begin
  if Assigned(FWaterFields) then
  begin
    if ListBoxWaterFieldList.ItemIndex >= 0 then
    begin
      Index := ListBoxWaterFieldList.ItemIndex;
      if Index < ListBoxWaterFieldList.Count then
        WaterFieldEnable;
    end;
  end;
end;

procedure TWaterFieldsForm.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  MainForm.Project.EditManager.OnGetAreaNotify := OnGetArea;
end;

procedure TWaterFieldsForm.ButtonWaterFieldPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(FWaterFields) then
  begin
    X := FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector[0];
    Y := FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector[1];
    Z := FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector := V;
      WaterFieldEnable;
    end;
  end;
end;

procedure TWaterFieldsForm.EditOffsetYChange(Sender: TObject);
begin
  if Assigned(FWaterFields) then
  begin
    FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Offsety := StrToFloatDef(EditOffsetY.Text, 0);
    EditWaterFieldPosition.Text := VectorAsString(FWaterFields.ByIndex[ListBoxWaterFieldList.ItemIndex].Position.AsAffineVector);
  end;
end;

initialization

finalization
  ReleaseWaterFieldsForm;

end.
