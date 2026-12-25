unit FMaterialEditorForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ComCtrls,
  FRMaterialPreview, FRTextureEdit, FRFaceEditor, OSWTexture;

type
  TMaterialEditorForm = class(TForm)
    PageControl1: TPageControl;
    TSFront: TTabSheet;
    TSBack: TTabSheet;
    TSTexture: TTabSheet;
    FEFront: TRFaceEditor;
    FEBack: TRFaceEditor;
    GroupBox1: TGroupBox;
    MPPreview: TRMaterialPreview;
    BBOk: TBitBtn;
    BBCancel: TBitBtn;
    RTextureEdit: TRTextureEdit;
    CBBlending: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    CBFaceCulling: TComboBox;
    Label3: TLabel;
    ChBIgnoreFog: TCheckBox;
    ChBNoLighting: TCheckBox;
    BBApply: TButton;
    procedure OnMaterialChanged(Sender: TObject);
    procedure RTextureEditCBImageClassChange(Sender: TObject);
    procedure RTextureEditSBEditImageClick(Sender: TObject);
    procedure MPPreviewCBBackgroundChange(Sender: TObject);
    procedure BBApplyClick(Sender: TObject);
  private
    FMaterial: TOSWMaterial;
  public
    constructor Create(AOwner: TComponent); override;
    function Execute(Material: TOSWMaterial): Boolean;
  end;

function MaterialEditorForm: TMaterialEditorForm;
procedure ReleaseMaterialEditorForm;

implementation

{$R *.dfm}

var
  gTheMaterialeditorform: TMaterialEditorForm;

function MaterialEditorForm: TMaterialEditorForm;
begin
  if not Assigned(gTheMaterialeditorform) then
    gTheMaterialeditorform := TMaterialEditorForm.Create(nil);
  Result := gTheMaterialeditorform;
end;

procedure ReleaseMaterialEditorForm;
begin
  if Assigned(gTheMaterialeditorform) then
  begin
    gTheMaterialeditorform.Free;
    gTheMaterialeditorform := nil;
  end;
end;

constructor TMaterialEditorForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  MPPreview.SetHandle(GroupBox1, GroupBox1.Handle);
  FEFront.OnChange := OnMaterialChanged;
  FEBack.OnChange := OnMaterialChanged;
  RTextureEdit.OnChange := OnMaterialChanged;
end;

function TMaterialEditorForm.Execute(Material: TOSWMaterial): Boolean;
begin
  FMaterial := Material;
  with Material do
  begin
    FEFront.OSWFaceProperties := FrontProperties;
    FEBack.OSWFaceProperties := BackProperties;
    RTextureEdit.Texture := Texture;
    CBBlending.ItemIndex := Integer(BlendingMode);
    CBFaceCulling.ItemIndex := Integer(FaceCulling);
    if moIgnoreFog in MaterialOptions then
      ChBIgnoreFog.Checked := True
    else
      ChBIgnoreFog.Checked := False;
    if moNoLighting in MaterialOptions then
      ChBNoLighting.Checked := True
    else
      ChBNoLighting.Checked := False;
  end;
  MPPreview.OSWMaterial := Material;
  Result := ShowModal = mrOk;
  if Result then
    BBApplyClick(Self);
end;

procedure TMaterialEditorForm.OnMaterialChanged(Sender: TObject);
begin
  with MPPreview.OSWMaterial do
  begin
    FrontProperties := FEFront.OSWFaceProperties;
    BackProperties := FEBack.OSWFaceProperties;
    Texture := RTextureEdit.Texture;
    BlendingMode := TBlendingMode(CBBlending.ItemIndex);
    FaceCulling := TFaceCulling(CBFaceCulling.ItemIndex);
    MaterialOptions := [];
    if ChBIgnoreFog.Checked then
      MaterialOptions := MaterialOptions + [moIgnoreFog];
    if ChBNoLighting.Checked then
      MaterialOptions := MaterialOptions + [moNoLighting];
  end;
  MPPreview.SceneViewer.Invalidate;
end;

procedure TMaterialEditorForm.RTextureEditCBImageClassChange(Sender: TObject);
begin
  RTextureEdit.CBImageClassChange(Sender);
end;

procedure TMaterialEditorForm.RTextureEditSBEditImageClick(Sender: TObject);
begin
  RTextureEdit.SBEditImageClick(Sender);
end;

procedure TMaterialEditorForm.MPPreviewCBBackgroundChange(Sender: TObject);
begin
  MPPreview.CBBackgroundChange(Sender);
end;

procedure TMaterialEditorForm.BBApplyClick(Sender: TObject);
begin
  with FMaterial do
  begin
    FrontProperties := FEFront.OSWFaceProperties;
    BackProperties := FEBack.OSWFaceProperties;
    Texture := RTextureEdit.Texture;
    BlendingMode := TBlendingMode(CBBlending.ItemIndex);
    FaceCulling := TFaceCulling(CBFaceCulling.ItemIndex);
    MaterialOptions := [];
    if ChBIgnoreFog.Checked then
      MaterialOptions := MaterialOptions + [moIgnoreFog];
    if ChBNoLighting.Checked then
      MaterialOptions := MaterialOptions + [moNoLighting];
  end;
end;

initialization

finalization
  ReleaseMaterialEditorForm;

end.
