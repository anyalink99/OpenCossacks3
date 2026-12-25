unit frmPFXTrail;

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

uses
  frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXTrail: TFormPFXTrail;
begin
  if not Assigned(gFormPFXTrail) then
    gFormPFXTrail := TFormPFXTrail.Create(nil);
  Result := gFormPFXTrail;
end;

procedure ReleaseFormPFXTrail;
begin
  if Assigned(gFormPFXTrail) then
  begin
    gFormPFXTrail.Free;
    gFormPFXTrail := nil;
  end;
end;

constructor TFormPFXTrail.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXTrail.Destroy;
begin
  if Self = gFormPFXTrail then
    gFormPFXTrail := nil;
  inherited Destroy;
end;

procedure TFormPFXTrail.SetTrailFXManager(Value: TOSWTrailFXManager);
begin
  FTrailFXManager := Value;
  if Assigned(FTrailFXManager) then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FTrailFXManager.ManagerName);
    ButtonMaterialLibrary.Enabled := True;
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
  end;
end;

procedure TFormPFXTrail.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FTrailFXManager) then
  begin
    if Assigned(FTrailFXManager.MaterialLibrary) then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FTrailFXManager.MaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else
      ShowMessage('No material library assigned');
  end;
end;

initialization

finalization
  ReleaseFormPFXTrail;

end.
