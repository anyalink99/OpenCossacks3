unit frmMiniMapEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMiniMap;

type
  TMiniMapEditor = class(TForm)
    LabelImageWidth: TLabel;
    EditImageWidth: TEdit;
    LabelImageHeight: TLabel;
    EditImageHeight: TEdit;
    CheckBoxFrustumVisible: TCheckBox;
    LabelWidth: TLabel;
    EditWidth: TEdit;
    LabelHeight: TLabel;
    EditHeight: TEdit;
    LabelVAlign: TLabel;
    ComboBoxVAlign: TComboBox;
    LabelHAlign: TLabel;
    ComboBoxHAlign: TComboBox;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    ButtonPosition: TButton;
    CheckBoxVisible: TCheckBox;
    CheckBoxFrustumAntiAliased: TCheckBox;
    LabelFrustumLineColor: TLabel;
    EditFrustumLineColor: TEdit;
    ButtonFrustumLineColor: TButton;
    LabelLinePattern: TLabel;
    EditFrustumLinePattern: TEdit;
    LabelFrustumLineWidth: TLabel;
    EditFrustumLineWidth: TEdit;
    CheckBoxLineVisible: TCheckBox;
    ButtonSave: TButton;
    ButtonOpen: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonEditPrimitives: TButton;
    procedure ComboBoxVAlignChange(Sender: TObject);
    procedure EditImageWidthChange(Sender: TObject);
    procedure EditImageHeightChange(Sender: TObject);
    procedure CheckBoxFrustumVisibleClick(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure ComboBoxHAlignChange(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxFrustumAntiAliasedClick(Sender: TObject);
    procedure ButtonFrustumLineColorClick(Sender: TObject);
    procedure EditFrustumLinePatternChange(Sender: TObject);
    procedure EditFrustumLineWidthChange(Sender: TObject);
    procedure CheckBoxLineVisibleClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonEditPrimitivesClick(Sender: TObject);
  private
    FMiniMap: TXMiniMap;
    procedure SetMiniMap(Value: TXMiniMap);
  published
    property MiniMap: TXMiniMap read FMiniMap write SetMiniMap;
  end;

function FormMiniMapEditor: TMiniMapEditor;
procedure ReleaseMiniMapEditor;

implementation

uses
  OSWUtils, OSWGui, OSWMisc, OSWVectorTypes, OSWObjects, FVectorEditor, frmColorEditor, frmMMPrimitivesCollection;

{$R *.dfm}

var
  vMiniMapEditor: TMiniMapEditor;

function FormMiniMapEditor: TMiniMapEditor;
begin
  if vMiniMapEditor = nil then
    vMiniMapEditor := TMiniMapEditor.Create(nil);
  Result := vMiniMapEditor;
end;

procedure ReleaseMiniMapEditor;
begin
  if vMiniMapEditor <> nil then
  begin
    vMiniMapEditor.Free;
    vMiniMapEditor := nil;
  end;
end;

procedure TMiniMapEditor.SetMiniMap(Value: TXMiniMap);
var
  V: TOSWVAlign;
  H: TOSWHAlign;
begin
  ComboBoxVAlign.Items.BeginUpdate;
  ComboBoxVAlign.Clear;
  for V := Low(TOSWVAlign) to High(TOSWVAlign) do
    ComboBoxVAlign.AddItem(ctOSWVAlign[V], nil);
  ComboBoxVAlign.Items.EndUpdate;
  ComboBoxHAlign.Items.BeginUpdate;
  ComboBoxHAlign.Clear;
  for H := Low(TOSWHAlign) to High(TOSWHAlign) do
    ComboBoxHAlign.AddItem(ctOSWHAlign[H], nil);
  ComboBoxHAlign.Items.EndUpdate;
  FMiniMap := nil;
  ButtonEditPrimitives.Enabled := False;
  EditImageWidth.Enabled := False;
  EditImageWidth.Text := '';
  EditImageHeight.Enabled := False;
  EditImageHeight.Text := '';
  CheckBoxFrustumVisible.Enabled := False;
  CheckBoxFrustumVisible.Checked := False;
  EditWidth.Enabled := False;
  EditWidth.Text := '';
  EditHeight.Enabled := False;
  EditHeight.Text := '';
  ComboBoxVAlign.Enabled := False;
  ComboBoxVAlign.ItemIndex := 0;
  ComboBoxHAlign.Enabled := False;
  ComboBoxHAlign.ItemIndex := 0;
  EditPosition.Enabled := False;
  EditPosition.Text := '';
  ButtonPosition.Enabled := False;
  CheckBoxVisible.Enabled := False;
  CheckBoxVisible.Checked := False;
  CheckBoxFrustumAntiAliased.Enabled := False;
  CheckBoxFrustumAntiAliased.Checked := False;
  EditFrustumLineColor.Enabled := False;
  EditFrustumLineColor.Text := '';
  ButtonFrustumLineColor.Enabled := False;
  EditFrustumLinePattern.Enabled := False;
  EditFrustumLinePattern.Text := '';
  EditFrustumLineWidth.Enabled := False;
  EditFrustumLineWidth.Text := '';
  CheckBoxLineVisible.Enabled := False;
  CheckBoxLineVisible.Checked := False;
  ButtonSave.Enabled := False;
  ButtonOpen.Enabled := False;
  if Value <> nil then
  begin
    ButtonEditPrimitives.Enabled := True;
    EditImageWidth.Enabled := True;
    EditImageWidth.Text := IntToStr(Value.TextureWidth);
    EditImageHeight.Enabled := True;
    EditImageHeight.Text := IntToStr(Value.TextureHeight);
    CheckBoxFrustumVisible.Enabled := True;
    CheckBoxFrustumVisible.Checked := Value.FrustumVisible;
    EditWidth.Enabled := True;
    EditWidth.Text := FloatToStrDot(Value.Width);
    EditHeight.Enabled := True;
    EditHeight.Text := FloatToStrDot(Value.Height);
    ComboBoxVAlign.Enabled := True;
    ComboBoxVAlign.ItemIndex := Ord(Value.VAlign);
    ComboBoxHAlign.Enabled := True;
    ComboBoxHAlign.ItemIndex := Ord(Value.HAlign);
    EditPosition.Enabled := True;
    EditPosition.Text := Value.Position.AsString;
    ButtonPosition.Enabled := True;
    CheckBoxVisible.Enabled := True;
    CheckBoxVisible.Checked := Value.Visible;
    CheckBoxFrustumAntiAliased.Enabled := True;
    CheckBoxFrustumAntiAliased.Checked := Value.FrustumLineStyle.AntiAliased;
    EditFrustumLineColor.Enabled := True;
    EditFrustumLineColor.Text := Value.FrustumLineStyle.LineColor.AsString;
    ButtonFrustumLineColor.Enabled := True;
    EditFrustumLinePattern.Enabled := True;
    EditFrustumLinePattern.Text := IntToStr(Value.FrustumLineStyle.LinePattern);
    EditFrustumLineWidth.Enabled := True;
    EditFrustumLineWidth.Text := FloatToStrDot(Value.FrustumLineStyle.LineWidth);
    CheckBoxLineVisible.Enabled := True;
    CheckBoxLineVisible.Checked := Value.FrustumLineStyle.Visible;
    ButtonSave.Enabled := True;
    ButtonOpen.Enabled := True;
  end;
  FMiniMap := Value;
end;

procedure TMiniMapEditor.ComboBoxVAlignChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.VAlign := TOSWVAlign(ComboBoxVAlign.ItemIndex);
end;

procedure TMiniMapEditor.EditImageWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.TextureWidth := StrToIntDef(EditImageWidth.Text, 256);
end;

procedure TMiniMapEditor.EditImageHeightChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.TextureHeight := StrToIntDef(EditImageHeight.Text, 256);
end;

procedure TMiniMapEditor.CheckBoxFrustumVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumVisible := CheckBoxFrustumVisible.Checked;
end;

procedure TMiniMapEditor.EditWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.Width := StrToFloatDef(EditWidth.Text, 256);
end;

procedure TMiniMapEditor.EditHeightChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.Height := StrToFloatDef(EditHeight.Text, 256);
end;

procedure TMiniMapEditor.ComboBoxHAlignChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.HAlign := TOSWHAlign(ComboBoxHAlign.ItemIndex);
end;

procedure TMiniMapEditor.ButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FMiniMap <> nil then
  begin
    X := FMiniMap.Position.X;
    Y := FMiniMap.Position.Y;
    Z := FMiniMap.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FMiniMap.Position.X := X;
      FMiniMap.Position.Y := Y;
      FMiniMap.Position.Z := Z;
      EditPosition.Text := FMiniMap.Position.AsString;
    end;
  end;
end;

procedure TMiniMapEditor.CheckBoxVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.Visible := CheckBoxVisible.Checked;
end;

procedure TMiniMapEditor.CheckBoxFrustumAntiAliasedClick(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.AntiAliased := CheckBoxFrustumAntiAliased.Checked;
end;

procedure TMiniMapEditor.ButtonFrustumLineColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if FMiniMap <> nil then
  begin
    Color := FMiniMap.FrustumLineStyle.LineColor.Color;
    if ColorEditorForm.Execute(Color) then
    begin
      FMiniMap.FrustumLineStyle.LineColor.Color := Color;
      EditFrustumLineColor.Text := FMiniMap.FrustumLineStyle.LineColor.AsString;
    end;
  end;
end;

procedure TMiniMapEditor.EditFrustumLinePatternChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.LinePattern := StrToIntDef(EditFrustumLinePattern.Text, $FFFF);
end;

procedure TMiniMapEditor.EditFrustumLineWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.LineWidth := StrToFloatDef(EditFrustumLineWidth.Text, 1);
end;

procedure TMiniMapEditor.CheckBoxLineVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.Visible := CheckBoxLineVisible.Checked;
end;

procedure TMiniMapEditor.ButtonOpenClick(Sender: TObject);
begin
  if (FMiniMap <> nil) and OpenDialog.Execute then
  begin
    FMiniMap.LoadFromFile(OpenDialog.FileName);
    MiniMap := FMiniMap;
  end;
end;

procedure TMiniMapEditor.ButtonSaveClick(Sender: TObject);
begin
  if (FMiniMap <> nil) and SaveDialog.Execute then
    FMiniMap.SaveToFile(SaveDialog.FileName);
end;

procedure TMiniMapEditor.ButtonEditPrimitivesClick(Sender: TObject);
begin
  if FMiniMap <> nil then
  begin
    FormMMPrimitivesCollection.PrimitiveCollection := FMiniMap.MMPrimitives;
    FormMMPrimitivesCollection.Show;
  end;
end;

initialization

finalization
  ReleaseMiniMapEditor;

end.
