unit frmPFXAnimatedSprite;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWAnimatedSprite;

type
  TFormPFXAnimatedSprite = class(TForm)
    LabelManagerName: TLabel;
    ButtonMaterialLibrary: TButton;
    ComboBoxSorting: TComboBox;
    EditShaderID: TEdit;
    LabelSorting: TLabel;
    LabelShaderID: TLabel;
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ComboBoxSortingChange(Sender: TObject);
    procedure EditShaderIDChange(Sender: TObject);
  private
    FAnimatedSpriteFXManager: TOSWAnimatedSpriteFXManager;
    procedure SetAnimatedSpriteFXManager(Value: TOSWAnimatedSpriteFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AnimatedSpriteFXManager: TOSWAnimatedSpriteFXManager read FAnimatedSpriteFXManager write SetAnimatedSpriteFXManager;
  end;

var
  gFormPFXAnimatedSprite: TFormPFXAnimatedSprite;

function FormPFXAnimatedSprite: TFormPFXAnimatedSprite;
procedure ReleaseFormPFXAnimatedSprite;

implementation

procedure TFormPFXAnimatedSprite.ButtonMaterialLibraryClick(Sender: TObject); {@00666744}
begin
end;

procedure TFormPFXAnimatedSprite.ComboBoxSortingChange(Sender: TObject); {@006667B0}
begin
end;

procedure TFormPFXAnimatedSprite.EditShaderIDChange(Sender: TObject); {@006667D8}
begin
end;

procedure TFormPFXAnimatedSprite.SetAnimatedSpriteFXManager(Value: TOSWAnimatedSpriteFXManager); {@00666620}
begin
end;

constructor TFormPFXAnimatedSprite.Create(AOwner: TComponent); {@006665B4}
begin
end;

destructor TFormPFXAnimatedSprite.Destroy; {@006665EC}
begin
end;

function FormPFXAnimatedSprite: TFormPFXAnimatedSprite; {@00666574}
begin
end;

procedure ReleaseFormPFXAnimatedSprite; {@00666598}
begin
end;

end.
