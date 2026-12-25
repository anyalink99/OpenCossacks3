unit frmMMPrimitivesCollection;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons, Spin,
  ExtDlgs, XMMPrimitives;

type
  TFrmMMPrimitivesCollection = class(TForm)
    PanelImage: TPanel;
    ImageMaterial: TImage;
    OpenPictureDialog: TOpenPictureDialog;
    PanelSetup: TPanel;
    LabelPrimitiveName: TLabel;
    LabelPrimitiveUV_LT: TLabel;
    LabelPrimitiveUV_BR: TLabel;
    LabelCriticalScale: TLabel;
    LabelCriticalColor: TLabel;
    EditPrimitiveName: TEdit;
    EditCriticalScale: TEdit;
    PanelSetupBottom: TPanel;
    BevelPanelSetupTop: TBevel;
    ButtonLoadImage: TSpeedButton;
    ButtonEditMaterial: TButton;
    ButtonRemovePrimitive: TButton;
    ButtonAddPrimitive: TButton;
    PanelSetupTop: TPanel;
    BevelPanelSetupBottom: TBevel;
    LabelPrimitivesList: TLabel;
    PanelSetupLeft: TPanel;
    ListBoxPrimitives: TListBox;
    StaticTextCriticalColor: TStaticText;
    StaticTextCriticalColorInd: TStaticText;
    EditPrimitiveUV_LTX: TSpinEdit;
    EditPrimitiveUV_LTY: TSpinEdit;
    EditPrimitiveUV_RBX: TSpinEdit;
    EditPrimitiveUV_RBY: TSpinEdit;
    LabelSize: TLabel;
    StaticTextSize: TStaticText;
    Label1: TLabel;
    Label2: TLabel;
    procedure ListBoxPrimitivesClick(Sender: TObject);
    procedure EditPrimitiveNameChange(Sender: TObject);
    procedure EditPrimitiveUVChange(Sender: TObject);
    procedure EditCriticalScaleChange(Sender: TObject);
    procedure ButtonAddPrimitiveClick(Sender: TObject);
    procedure ButtonRemovePrimitiveClick(Sender: TObject);
    procedure ButtonEditMaterialClick(Sender: TObject);
    procedure ButtonLoadImageClick(Sender: TObject);
    procedure StaticTextCriticalColorDblClick(Sender: TObject);
    procedure ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
  private
    FPrimitiveCollection: TXMMPrimitiveCollection;
    FSelectionRect: TRect;
    procedure RefreshSelected;
    procedure RefreshCollection;
    procedure SetPrimitiveCollection(Value: TXMMPrimitiveCollection);
    function GetSelected: TXMMPrimitiveItem;
    procedure SetSelected(Value: TXMMPrimitiveItem);
    function GetImageLoaded: Boolean;
    procedure DrawRect(Item: TXMMPrimitiveItem);
  public
    property PrimitiveCollection: TXMMPrimitiveCollection read FPrimitiveCollection write SetPrimitiveCollection;
    property Selected: TXMMPrimitiveItem read GetSelected write SetSelected;
    property ImageLoaded: Boolean read GetImageLoaded;
  end;

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection;
procedure ReleaseFormMMPrimitivesCollection;

implementation

uses
  Math, OSWGeometry, OSWTexture, OSWApplicationFileIO, OSWGraphicsFormats, FMaterialEditorForm, XMisc,
  OSWVectorTypes, frmColorEditor;

{$R *.dfm}

var
  gTheFormmmprimitivescollection: TFrmMMPrimitivesCollection;

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection;
begin
  if not Assigned(gTheFormmmprimitivescollection) then
    gTheFormmmprimitivescollection := TFrmMMPrimitivesCollection.Create(nil);
  Result := gTheFormmmprimitivescollection;
end;

procedure ReleaseFormMMPrimitivesCollection;
begin
  if Assigned(gTheFormmmprimitivescollection) then
  begin
    gTheFormmmprimitivescollection.Free;
    gTheFormmmprimitivescollection := nil;
  end;
end;

procedure TFrmMMPrimitivesCollection.RefreshSelected;
begin
  EditPrimitiveName.OnChange := nil;
  EditCriticalScale.OnChange := nil;
  EditPrimitiveUV_LTX.OnChange := nil;
  EditPrimitiveUV_LTY.OnChange := nil;
  EditPrimitiveUV_RBX.OnChange := nil;
  EditPrimitiveUV_RBY.OnChange := nil;
  if Selected = nil then
  begin
    EditPrimitiveName.Enabled := False;
    EditPrimitiveName.Text := '';
    EditCriticalScale.Enabled := False;
    EditCriticalScale.Text := '';
    EditPrimitiveUV_LTX.Enabled := False;
    EditPrimitiveUV_LTX.Text := '';
    EditPrimitiveUV_LTY.Enabled := False;
    EditPrimitiveUV_LTY.Text := '';
    EditPrimitiveUV_RBX.Enabled := False;
    EditPrimitiveUV_RBX.Text := '';
    EditPrimitiveUV_RBY.Enabled := False;
    EditPrimitiveUV_RBY.Text := '';
    StaticTextCriticalColor.Caption := '-';
    StaticTextSize.Caption := '-';
    DrawRect(nil);
  end
  else
  begin
    EditPrimitiveName.Enabled := True;
    EditPrimitiveName.Text := Selected.Name;
    EditCriticalScale.Enabled := True;
    EditCriticalScale.Text := Format('%.3f', [Selected.CriticalScale]);
    if ImageLoaded then
    begin
      EditPrimitiveUV_LTX.Enabled := True;
      EditPrimitiveUV_LTX.Value := Round(Selected.Left * ImageMaterial.Picture.Width);
      EditPrimitiveUV_LTY.Enabled := True;
      EditPrimitiveUV_LTY.Value := Round(Selected.Top * ImageMaterial.Picture.Height);
      EditPrimitiveUV_RBX.Enabled := True;
      EditPrimitiveUV_RBX.Value := Round(Selected.Right * ImageMaterial.Picture.Width);
      EditPrimitiveUV_RBY.Enabled := True;
      EditPrimitiveUV_RBY.Value := Round(Selected.Bottom * ImageMaterial.Picture.Height);
      StaticTextSize.Caption := Format('(%.3f  x  %.3f)', [Selected.Width, Selected.Height]);
    end;
    StaticTextCriticalColor.Caption :=
      Format('(%.3f; %.3f; %.3f; %.3f)',
        [Selected.CriticalColor[0], Selected.CriticalColor[1], Selected.CriticalColor[2], Selected.CriticalColor[3]]);
    StaticTextCriticalColorInd.Color := ConvertColorVector(Selected.CriticalColor);
    EditPrimitiveName.OnChange := EditPrimitiveNameChange;
    EditCriticalScale.OnChange := EditCriticalScaleChange;
    EditPrimitiveUV_LTX.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_LTY.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_RBX.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_RBY.OnChange := EditPrimitiveUVChange;
    DrawRect(Selected);
  end;
end;

procedure TFrmMMPrimitivesCollection.RefreshCollection;
var
  TopIndex, ItemIndex, I: Integer;
  Item: TXMMPrimitiveItem;
begin
  ListBoxPrimitives.Items.BeginUpdate;
  TopIndex := ListBoxPrimitives.TopIndex;
  ItemIndex := ListBoxPrimitives.ItemIndex;
  ListBoxPrimitives.Clear;
  ImageMaterial.Visible := False;
  FSelectionRect := Rect(-1, -1, -1, -1);
  if Assigned(FPrimitiveCollection) then
  begin
    for I := 0 to FPrimitiveCollection.Count - 1 do
    begin
      Item := FPrimitiveCollection.Item[I];
      ListBoxPrimitives.AddItem(Item.Name, Item);
    end;
    if FileStreamExists(FPrimitiveCollection.MaterialTextureImage) then
    begin
      TOSWGraphicFormats.LoadPictureFromFileStream(FPrimitiveCollection.MaterialTextureImage, ImageMaterial.Picture);
      ImageMaterial.Visible := True;
    end;
  end;
  ListBoxPrimitives.Items.EndUpdate;
  ListBoxPrimitives.ItemIndex := Min(ItemIndex, ListBoxPrimitives.Count - 1);
  ListBoxPrimitives.TopIndex := TopIndex;
end;

procedure TFrmMMPrimitivesCollection.SetPrimitiveCollection(Value: TXMMPrimitiveCollection);
begin
  FPrimitiveCollection := Value;
  RefreshCollection;
  RefreshSelected;
end;

function TFrmMMPrimitivesCollection.GetSelected: TXMMPrimitiveItem;
begin
  Result := nil;
  if ListBoxPrimitives.ItemIndex >= 0 then
    Result := TXMMPrimitiveItem(ListBoxPrimitives.Items.Objects[ListBoxPrimitives.ItemIndex]);
end;

procedure TFrmMMPrimitivesCollection.SetSelected(Value: TXMMPrimitiveItem);
begin
  ListBoxPrimitives.ItemIndex := ListBoxPrimitives.Items.IndexOfObject(Value);
  RefreshSelected;
end;

procedure TFrmMMPrimitivesCollection.ListBoxPrimitivesClick(Sender: TObject);
begin
  RefreshSelected;
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := Trim(EditPrimitiveName.Text);
    ListBoxPrimitives.Items[ListBoxPrimitives.ItemIndex] := Selected.Name;
  end;
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveUVChange(Sender: TObject);
var
  P: TTexPoint;
begin
  if (Selected <> nil) and ImageLoaded then
  begin
    P.S := StrToIntDef(EditPrimitiveUV_LTX.Text, 0) / ImageMaterial.Picture.Width;
    P.T := StrToIntDef(EditPrimitiveUV_LTY.Text, 0) / ImageMaterial.Picture.Height;
    with Selected do
    begin
      Left := P.S;
      Top := P.T;
    end;
    P.S := MaxFloat(P.S, StrToIntDef(EditPrimitiveUV_RBX.Text, 0) / ImageMaterial.Picture.Width);
    P.T := MaxFloat(P.T, StrToIntDef(EditPrimitiveUV_RBY.Text, 0) / ImageMaterial.Picture.Height);
    with Selected do
    begin
      Right := P.S;
      Bottom := P.T;
    end;
    Selected.Width := ImageMaterial.Picture.Width * (Selected.Right - Selected.Left);
    Selected.Height := ImageMaterial.Picture.Height * (Selected.Bottom - Selected.Top);
    RefreshSelected;
  end;
end;

procedure TFrmMMPrimitivesCollection.EditCriticalScaleChange(Sender: TObject);
begin
  if Selected <> nil then
    Selected.CriticalScale := StrToFloatDef(EditCriticalScale.Text, 0);
end;

procedure TFrmMMPrimitivesCollection.ButtonAddPrimitiveClick(Sender: TObject);
var
  Item: TXMMPrimitiveItem;
begin
  if Assigned(FPrimitiveCollection) then
  begin
    Item := FPrimitiveCollection.Add;
    RefreshCollection;
    Selected := Item;
  end;
end;

procedure TFrmMMPrimitivesCollection.ButtonRemovePrimitiveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Free;
    RefreshCollection;
    RefreshSelected;
  end;
end;

procedure TFrmMMPrimitivesCollection.ButtonEditMaterialClick(Sender: TObject);
begin
  if Assigned(FPrimitiveCollection) then
    MaterialEditorForm.Execute(FPrimitiveCollection.Material);
end;

procedure TFrmMMPrimitivesCollection.ButtonLoadImageClick(Sender: TObject);
begin
  if Assigned(FPrimitiveCollection) and OpenPictureDialog.Execute then
  begin
    FPrimitiveCollection.ImageFile := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    RefreshCollection;
    RefreshSelected;
  end;
end;

procedure TFrmMMPrimitivesCollection.StaticTextCriticalColorDblClick(Sender: TObject);
var
  Color: TVector;
begin
  if Selected <> nil then
  begin
    Color := Selected.CriticalColor;
    if ColorEditorForm.Execute(Color) then
    begin
      Selected.CriticalColor := Color;
      StaticTextCriticalColor.Caption := Format('(%.3f; %.3f; %.3f; %.3f)', [Color[0], Color[1], Color[2], Color[3]]);
      StaticTextCriticalColorInd.Color := ConvertColorVector(Selected.CriticalColor);
    end;
  end;
end;

function TFrmMMPrimitivesCollection.GetImageLoaded: Boolean;
begin
  Result := ImageMaterial.Visible;
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  if ImageLoaded and (Selected <> nil) and (ssCtrl in Shift) and (Button = mbLeft) then
  begin
    EditPrimitiveUV_LTX.Text := IntToStr(X);
    EditPrimitiveUV_LTY.Text := IntToStr(Y);
  end;
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if ImageLoaded and (Selected <> nil) and (ssCtrl in Shift) and (ssLeft in Shift) then
  begin
    EditPrimitiveUV_RBX.Text := IntToStr(X);
    EditPrimitiveUV_RBY.Text := IntToStr(Y);
  end;
end;

procedure TFrmMMPrimitivesCollection.DrawRect(Item: TXMMPrimitiveItem);
var
  R: TRect;
begin
  if ImageLoaded then
  begin
    ImageMaterial.Canvas.Pen.Mode := pmNot;
    ImageMaterial.Canvas.DrawFocusRect(FSelectionRect);
    if Assigned(Item) then
    begin
      R.Left := Round(Selected.Left * ImageMaterial.Picture.Width);
      R.Top := Round(Selected.Top * ImageMaterial.Picture.Height);
      R.Right := Round(Selected.Right * ImageMaterial.Picture.Width);
      R.Bottom := Round(Selected.Bottom * ImageMaterial.Picture.Height);
      ImageMaterial.Canvas.DrawFocusRect(R);
    end
    else
      R := Rect(-1, -1, -1, -1);
    FSelectionRect := R;
  end;
end;

end.
