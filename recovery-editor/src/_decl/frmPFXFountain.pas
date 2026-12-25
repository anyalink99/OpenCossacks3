unit frmPFXFountain;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWFountainFX;

type
  TFormPFXFountain = class(TForm)
    LabelManagerName: TLabel;
    ButtonMaterialLibrary: TButton;
    procedure ButtonMaterialLibraryClick(Sender: TObject);
  private
    FFountainFXManager: TOSWFountainFXManager;
    procedure SetFountainFXManager(Value: TOSWFountainFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property FountainFXManager: TOSWFountainFXManager read FFountainFXManager write SetFountainFXManager;
  end;

var
  gFormPFXFountain: TFormPFXFountain;

function FormPFXFountain: TFormPFXFountain;
procedure ReleaseFormPFXFountain;

implementation

procedure TFormPFXFountain.ButtonMaterialLibraryClick(Sender: TObject); {@00665600}
begin
end;

procedure TFormPFXFountain.SetFountainFXManager(Value: TOSWFountainFXManager); {@00665554}
begin
end;

constructor TFormPFXFountain.Create(AOwner: TComponent); {@006654E8}
begin
end;

destructor TFormPFXFountain.Destroy; {@00665520}
begin
end;

function FormPFXFountain: TFormPFXFountain; {@006654A8}
begin
end;

procedure ReleaseFormPFXFountain; {@006654CC}
begin
end;

end.
