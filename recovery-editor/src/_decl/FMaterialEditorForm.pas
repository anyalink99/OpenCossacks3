unit FMaterialEditorForm;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TMaterialEditorForm.OnMaterialChanged(Sender: TObject); {@0061B7AC}
begin
end;

procedure TMaterialEditorForm.RTextureEditCBImageClassChange(Sender: TObject); {@0061B898}
begin
end;

procedure TMaterialEditorForm.RTextureEditSBEditImageClick(Sender: TObject); {@0061B8A4}
begin
end;

procedure TMaterialEditorForm.MPPreviewCBBackgroundChange(Sender: TObject); {@0061B8B0}
begin
end;

procedure TMaterialEditorForm.BBApplyClick(Sender: TObject); {@0061B8BC}
begin
end;

constructor TMaterialEditorForm.Create(AOwner: TComponent); {@0061B628}
begin
end;

function TMaterialEditorForm.Execute(Material: TOSWMaterial): Boolean; {@0061B6C4}
begin
end;

function MaterialEditorForm: TMaterialEditorForm; {@0061B5E8}
begin
end;

procedure ReleaseMaterialEditorForm; {@0061B60C}
begin
end;

end.
