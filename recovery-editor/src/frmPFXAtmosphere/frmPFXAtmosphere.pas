unit frmPFXAtmosphere;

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

uses
  frmTools;

{$R *.dfm}

function FormPFXAtmosphere: TFormPFXAtmosphere;
begin
  if not Assigned(gFormPFXAtmosphere) then
    gFormPFXAtmosphere := TFormPFXAtmosphere.Create(nil);
  Result := gFormPFXAtmosphere;
end;

procedure ReleaseFormPFXAtmosphere;
begin
  if Assigned(gFormPFXAtmosphere) then
  begin
    gFormPFXAtmosphere.Free;
    gFormPFXAtmosphere := nil;
  end;
end;

constructor TFormPFXAtmosphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXAtmosphere.Destroy;
begin
  if Self = gFormPFXAtmosphere then
    gFormPFXAtmosphere := nil;
  inherited Destroy;
end;

procedure TFormPFXAtmosphere.SetAtmosphereFXManager(Value: TOSWAtmosphereFXManager);
begin
  FAtmosphereFXManager := Value;
  if Assigned(FAtmosphereFXManager) then
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FAtmosphereFXManager.ManagerName)
  else
    LabelManagerName.Caption := 'ManagerName : ';
end;

initialization

finalization
  ReleaseFormPFXAtmosphere;

end.
