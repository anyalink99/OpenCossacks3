unit frmPFXTrail;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWTrail;

type
  TFormPFXTrail = class(TForm)
    LabelManagerName: TLabel;
    ButtonMaterialLibrary: TButton;
    procedure ButtonMaterialLibraryClick(Sender: TObject);
  private
    FTrailFXManager: TOSWTrailFXManager;
    procedure SetTrailFXManager(Value: TOSWTrailFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property TrailFXManager: TOSWTrailFXManager read FTrailFXManager write SetTrailFXManager;
  end;

var
  gFormPFXTrail: TFormPFXTrail;

function FormPFXTrail: TFormPFXTrail;
procedure ReleaseFormPFXTrail;

implementation

procedure TFormPFXTrail.ButtonMaterialLibraryClick(Sender: TObject); {@00665A0C}
begin
end;

procedure TFormPFXTrail.SetTrailFXManager(Value: TOSWTrailFXManager); {@00665960}
begin
end;

constructor TFormPFXTrail.Create(AOwner: TComponent); {@006658F4}
begin
end;

destructor TFormPFXTrail.Destroy; {@0066592C}
begin
end;

function FormPFXTrail: TFormPFXTrail; {@006658B4}
begin
end;

procedure ReleaseFormPFXTrail; {@006658D8}
begin
end;

end.
