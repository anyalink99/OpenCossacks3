unit frmPFXManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XParticleFX;

type
  TFormPFXManager = class(TForm)
    LabelPFXManagerList: TLabel;
    ListBoxPFXManager: TListBox;
    ButtonAddPFX: TButton;
    ButtonRemovePFX: TButton;
    LabelPFXName: TLabel;
    EditPFXName: TEdit;
    LabelPFXType: TLabel;
    ComboBoxPFXType: TComboBox;
    ButtonEditPFX: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    CheckBoxEnabled: TCheckBox;
    ButtonMaterialLibrary: TButton;
    ComboBoxAssignFrom: TComboBox;
    ButtonAssignFrom: TButton;
    procedure ListBoxPFXManagerClick(Sender: TObject);
    procedure ButtonAddPFXClick(Sender: TObject);
    procedure ButtonRemovePFXClick(Sender: TObject);
    procedure EditPFXNameChange(Sender: TObject);
    procedure ComboBoxPFXTypeChange(Sender: TObject);
    procedure ButtonEditPFXClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ListBoxPFXManagerDblClick(Sender: TObject);
    procedure ButtonAssignFromClick(Sender: TObject);
    procedure ComboBoxAssignFromChange(Sender: TObject);
  private
    FPFXCollection: TXPFXCollection;
    procedure SetPFXCollection(Value: TXPFXCollection);
    function GetSelectedPFXItem: TXPFXItem;
    function GetSelectedAssignFromPFXItem: TXPFXItem;
  public
    property SelectedAssignFromPFXItem: TXPFXItem read GetSelectedAssignFromPFXItem;
  published
    property PFXCollection: TXPFXCollection read FPFXCollection write SetPFXCollection;
    property SelectedPFXItem: TXPFXItem read GetSelectedPFXItem;
  end;

var
  vFormPFXManager: TFormPFXManager;

function FormPFXManager: TFormPFXManager;
procedure ReleaseFormPFXManager;

implementation

uses
  frmPFXFire, OSWFireFX, frmPFXPerlin, OSWPerlinPFX, frmPFXTracer, XTracerFX, frmPFXThor, OSWThorFX,
  frmPFXFountain, OSWFountainFX, frmPFXTrail, OSWTrail, frmPFXAtmosphere, OSWAtmosphere, frmPFXSprite,
  OSWSpriteFX, frmPFXAnimatedSprite, OSWAnimatedSprite, frmMaterialLibrary;

{$R *.dfm}

function FormPFXManager: TFormPFXManager;
begin
  if not Assigned(vFormPFXManager) then
    vFormPFXManager := TFormPFXManager.Create(nil);
  Result := vFormPFXManager;
end;

procedure ReleaseFormPFXManager;
begin
  if Assigned(vFormPFXManager) then
  begin
    vFormPFXManager.Free;
    vFormPFXManager := nil;
  end;
end;

procedure TFormPFXManager.SetPFXCollection(Value: TXPFXCollection);
var
  N: Integer;
  I: Integer;
begin
  FPFXCollection := Value;
  ListBoxPFXManager.Enabled := False;
  ListBoxPFXManager.Clear;
  EditPFXName.Enabled := False;
  EditPFXName.Text := '';
  ComboBoxPFXType.Enabled := False;
  ButtonAddPFX.Enabled := False;
  ButtonRemovePFX.Enabled := False;
  ButtonEditPFX.Enabled := False;
  ButtonAssignFrom.Enabled := False;
  ComboBoxAssignFrom.Enabled := False;
  ComboBoxAssignFrom.Clear;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  if Assigned(FPFXCollection) then
  begin
    ListBoxPFXManager.Enabled := True;
    N := FPFXCollection.Count;
    for I := 0 to N - 1 do
    begin
      ListBoxPFXManager.Items.Add(FPFXCollection.Items[I].Name);
      ComboBoxAssignFrom.Items.Add(FPFXCollection.Items[I].Name);
    end;
    ButtonAddPFX.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
  end;
end;

function TFormPFXManager.GetSelectedPFXItem: TXPFXItem;
begin
  if Assigned(FPFXCollection) then
    Result := FPFXCollection.Items[ListBoxPFXManager.ItemIndex]
  else
    Result := nil;
end;

function TFormPFXManager.GetSelectedAssignFromPFXItem: TXPFXItem;
begin
  if Assigned(FPFXCollection) then
    Result := FPFXCollection.Items[ComboBoxAssignFrom.ItemIndex]
  else
    Result := nil;
end;

procedure TFormPFXManager.ListBoxPFXManagerClick(Sender: TObject);
begin
  if Assigned(SelectedPFXItem) then
  begin
    ButtonRemovePFX.Enabled := True;
    EditPFXName.Text := SelectedPFXItem.Name;
    EditPFXName.Enabled := True;
    CheckBoxEnabled.Checked := FPFXCollection.Enabled;
    ButtonEditPFX.Enabled := True;
    ButtonAssignFrom.Enabled := Assigned(SelectedAssignFromPFXItem);
    ComboBoxAssignFrom.Enabled := True;
    ComboBoxPFXType.Enabled := True;
    ComboBoxPFXType.ItemIndex := Integer(SelectedPFXItem.PFXType);
  end
  else
  begin
    ButtonRemovePFX.Enabled := False;
    EditPFXName.Text := '';
    EditPFXName.Enabled := False;
    CheckBoxEnabled.Checked := False;
    ButtonEditPFX.Enabled := False;
    ButtonAssignFrom.Enabled := False;
    ComboBoxAssignFrom.Enabled := False;
    ComboBoxPFXType.Enabled := False;
    ComboBoxPFXType.ItemIndex := -1;
  end;
end;

procedure TFormPFXManager.ButtonAddPFXClick(Sender: TObject);
var
  ItemName: string;
  PFXItem: TXPFXItem;
  Confirmed: Boolean;
begin
  if Assigned(FPFXCollection) then
  begin
    ItemName := 'PFX' + IntToStr(FPFXCollection.Count);
    Confirmed := InputQuery('Input Name', 'Prompt', ItemName);
    if Confirmed then
    begin
      PFXItem := FPFXCollection.Add;
      PFXItem.Name := ItemName;
      PFXCollection := FPFXCollection;
      ListBoxPFXManager.ItemIndex := PFXItem.Index;
      ListBoxPFXManagerClick(Sender);
    end;
  end;
end;

procedure TFormPFXManager.ButtonRemovePFXClick(Sender: TObject);
begin
  if Assigned(SelectedPFXItem) then
  begin
    FPFXCollection.Delete(ListBoxPFXManager.ItemIndex);
    PFXCollection := FPFXCollection;
  end;
end;

procedure TFormPFXManager.EditPFXNameChange(Sender: TObject);
begin
  if Assigned(SelectedPFXItem) then
  begin
    SelectedPFXItem.Name := EditPFXName.Text;
    ListBoxPFXManager.Items[ListBoxPFXManager.ItemIndex] := SelectedPFXItem.Name;
  end;
end;

procedure TFormPFXManager.ComboBoxPFXTypeChange(Sender: TObject);
begin
  if Assigned(SelectedPFXItem) then
    SelectedPFXItem.PFXType := TXPFXType(ComboBoxPFXType.ItemIndex);
end;

procedure TFormPFXManager.ButtonEditPFXClick(Sender: TObject);
begin
  if Assigned(SelectedPFXItem) then
  begin
    if SelectedPFXItem.PFXType = pfxFire then
    begin
      FormPFXFire.FireFXManager := TOSWFireFXManager(SelectedPFXItem.Manager);
      FormPFXFire.Caption := 'PFXFire editor [' + SelectedPFXItem.Name + ']';
      FormPFXFire.Show;
    end
    else if SelectedPFXItem.PFXType = pfxPerlin then
    begin
      FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(SelectedPFXItem.Manager);
      FormPFXPerlin.Caption := 'PFXPerlin editor [' + SelectedPFXItem.Name + ']';
      FormPFXPerlin.Show;
    end
    else if SelectedPFXItem.PFXType = pfxTracer then
    begin
      FormPFXTracer.TracerFXManager := TXTracerFXManager(SelectedPFXItem.Manager);
      FormPFXTracer.Caption := 'PFXTracer editor [' + SelectedPFXItem.Name + ']';
      FormPFXTracer.Show;
    end
    else if SelectedPFXItem.PFXType = pfxThor then
    begin
      FormPFXThor.ThorFXManager := TOSWThorFXManager(SelectedPFXItem.Manager);
      FormPFXThor.Caption := 'PFXThor editor [' + SelectedPFXItem.Name + ']';
      FormPFXThor.Show;
    end
    else if SelectedPFXItem.PFXType = pfxFountain then
    begin
      FormPFXFountain.FountainFXManager := TOSWFountainFXManager(SelectedPFXItem.Manager);
      FormPFXFountain.Caption := 'PFXFountain editor [' + SelectedPFXItem.Name + ']';
      FormPFXFountain.Show;
    end
    else if SelectedPFXItem.PFXType = pfxTrail then
    begin
      FormPFXTrail.TrailFXManager := TOSWTrailFXManager(SelectedPFXItem.Manager);
      FormPFXTrail.Caption := 'PFXTrail editor [' + SelectedPFXItem.Name + ']';
      FormPFXTrail.Show;
    end
    else if SelectedPFXItem.PFXType = pfxAtmosphere then
    begin
      FormPFXAtmosphere.AtmosphereFXManager := TOSWAtmosphereFXManager(SelectedPFXItem.Manager);
      FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' + SelectedPFXItem.Name + ']';
      FormPFXAtmosphere.Show;
    end
    else if SelectedPFXItem.PFXType = pfxSprite then
    begin
      FormPFXSprite.SpriteFXManager := TOSWSpriteFXManager(SelectedPFXItem.Manager);
      FormPFXSprite.Caption := 'PFXSprite editor [' + SelectedPFXItem.Name + ']';
      FormPFXSprite.Show;
    end
    else if SelectedPFXItem.PFXType = pfxAnimatedSprite then
    begin
      FormPFXAnimatedSprite.AnimatedSpriteFXManager := TOSWAnimatedSpriteFXManager(SelectedPFXItem.Manager);
      FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' + SelectedPFXItem.Name + ']';
      FormPFXAnimatedSprite.Show;
    end;
  end;
end;

procedure TFormPFXManager.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FPFXCollection) then
  begin
    if OpenDialog.Execute then
    begin
      FPFXCollection.LoadFromFile(OpenDialog.FileName);
      PFXCollection := FPFXCollection;
    end;
  end;
end;

procedure TFormPFXManager.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FPFXCollection) then
  begin
    if SaveDialog.Execute then
      FPFXCollection.SaveToFile(SaveDialog.FileName);
  end;
end;

procedure TFormPFXManager.CheckBoxEnabledClick(Sender: TObject);
begin
  if Assigned(FPFXCollection) then
    FPFXCollection.Enabled := CheckBoxEnabled.Checked;
end;

procedure TFormPFXManager.FormCreate(Sender: TObject);
var
  I: TXPFXType;
begin
  for I := Low(TXPFXType) to High(TXPFXType) do
    ComboBoxPFXType.AddItem(cPFXTypeNames[I], nil);
end;

procedure TFormPFXManager.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FPFXCollection) then
  begin
    if Assigned(FPFXCollection.MaterialLibrary) then
    begin
      FormMaterialLibrary.ClassMaterialLibrary := FPFXCollection.MaterialInterface;
      FormMaterialLibrary.ShowModal;
    end
    else
      ShowMessage('No material library assigned');
  end;
end;

procedure TFormPFXManager.ListBoxPFXManagerDblClick(Sender: TObject);
begin
  ButtonEditPFX.Click;
end;

procedure TFormPFXManager.ButtonAssignFromClick(Sender: TObject);
var
  Item, Source: TXPFXItem;
  ItemName: string;
begin
  if Assigned(SelectedPFXItem) then
  begin
    if Assigned(SelectedAssignFromPFXItem) then
    begin
      if SelectedPFXItem <> SelectedAssignFromPFXItem then
      begin
        Item := SelectedPFXItem;
        Source := SelectedAssignFromPFXItem;
        ItemName := Item.Name;
        Item.Assign(Source);
        Item.Name := ItemName;
        PFXCollection := FPFXCollection;
        ListBoxPFXManager.ItemIndex := Item.Index;
        ListBoxPFXManagerClick(Sender);
        ComboBoxAssignFrom.ItemIndex := Source.Index;
        ComboBoxAssignFromChange(Self);
      end;
    end;
  end;
end;

procedure TFormPFXManager.ComboBoxAssignFromChange(Sender: TObject);
begin
  ButtonAssignFrom.Enabled := Assigned(SelectedAssignFromPFXItem);
end;

initialization

finalization
  ReleaseFormPFXManager;

end.
