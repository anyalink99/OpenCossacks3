unit frmPFXSprite;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWSpriteFX;

type
  TFormPFXSprite = class(TForm)
    LabelManagerName: TLabel;
    ButtonMaterialLibrary: TButton;
    ComboBoxSorting: TComboBox;
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure ComboBoxSortingChange(Sender: TObject);
  private
    FSpriteFXManager: TOSWSpriteFXManager;
    procedure SetSpriteFXManager(Value: TOSWSpriteFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property SpriteFXManager: TOSWSpriteFXManager read FSpriteFXManager write SetSpriteFXManager;
  end;

var
  gFormPFXSprite: TFormPFXSprite;

function FormPFXSprite: TFormPFXSprite;
procedure ReleaseFormPFXSprite;

implementation

procedure TFormPFXSprite.ButtonMaterialLibraryClick(Sender: TObject); {@006661E4}
begin
end;

procedure TFormPFXSprite.ComboBoxSortingChange(Sender: TObject); {@00666250}
begin
end;

procedure TFormPFXSprite.SetSpriteFXManager(Value: TOSWSpriteFXManager); {@00666104}
begin
end;

constructor TFormPFXSprite.Create(AOwner: TComponent); {@00666098}
begin
end;

destructor TFormPFXSprite.Destroy; {@006660D0}
begin
end;

function FormPFXSprite: TFormPFXSprite; {@00666058}
begin
end;

procedure ReleaseFormPFXSprite; {@0066607C}
begin
end;

end.
