unit frmPFXThor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWThorFX;

type
  TFormPFXThor = class(TForm)
    LabelMaxPoints: TLabel;
    EditMaxPoints: TEdit;
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure EditIntKeyPress(Sender: TObject; var Key: Char);
    procedure EditChange(Sender: TObject);
  private
    FThorFXManager: TOSWThorFXManager;
    procedure SetThorFXManager(Value: TOSWThorFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property ThorFXManager: TOSWThorFXManager read FThorFXManager write SetThorFXManager;
  end;

var
  gFormPFXThor: TFormPFXThor;

function FormPFXThor: TFormPFXThor;
procedure ReleaseFormPFXThor;

implementation

procedure TFormPFXThor.EditFloatKeyPress(Sender: TObject; var Key: Char); {@00663334}
begin
end;

procedure TFormPFXThor.EditIntKeyPress(Sender: TObject; var Key: Char); {@00663348}
begin
end;

procedure TFormPFXThor.EditChange(Sender: TObject); {@00663360}
begin
end;

procedure TFormPFXThor.SetThorFXManager(Value: TOSWThorFXManager); {@006633E8}
begin
end;

constructor TFormPFXThor.Create(AOwner: TComponent); {@006632C8}
begin
end;

destructor TFormPFXThor.Destroy; {@00663300}
begin
end;

function FormPFXThor: TFormPFXThor; {@00663288}
begin
end;

procedure ReleaseFormPFXThor; {@006632AC}
begin
end;

end.
