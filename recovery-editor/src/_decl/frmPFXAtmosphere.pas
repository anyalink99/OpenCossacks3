unit frmPFXAtmosphere;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, OSWAtmosphere;

type
  TFormPFXAtmosphere = class(TForm)
    LabelManagerName: TLabel;
  private
    FAtmosphereFXManager: TOSWAtmosphereFXManager;
    procedure SetAtmosphereFXManager(Value: TOSWAtmosphereFXManager);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    property AtmosphereFXManager: TOSWAtmosphereFXManager read FAtmosphereFXManager write SetAtmosphereFXManager;
  end;

var
  gFormPFXAtmosphere: TFormPFXAtmosphere;

function FormPFXAtmosphere: TFormPFXAtmosphere;
procedure ReleaseFormPFXAtmosphere;

implementation

procedure TFormPFXAtmosphere.SetAtmosphereFXManager(Value: TOSWAtmosphereFXManager); {@00665D40}
begin
end;

constructor TFormPFXAtmosphere.Create(AOwner: TComponent); {@00665CD4}
begin
end;

destructor TFormPFXAtmosphere.Destroy; {@00665D0C}
begin
end;

function FormPFXAtmosphere: TFormPFXAtmosphere; {@00665C94}
begin
end;

procedure ReleaseFormPFXAtmosphere; {@00665CB8}
begin
end;

end.
