unit frmPFXFountain;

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

uses
  frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXFountain: TFormPFXFountain;
begin
  if not Assigned(gFormPFXFountain) then
    gFormPFXFountain := TFormPFXFountain.Create(nil);
  Result := gFormPFXFountain;
end;

procedure ReleaseFormPFXFountain;
begin
  if Assigned(gFormPFXFountain) then
  begin
    gFormPFXFountain.Free;
    gFormPFXFountain := nil;
  end;
end;

constructor TFormPFXFountain.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXFountain.Destroy;
begin
  if Self = gFormPFXFountain then
    gFormPFXFountain := nil;
  inherited Destroy;
end;

procedure TFormPFXFountain.SetFountainFXManager(Value: TOSWFountainFXManager);
begin
  FFountainFXManager := Value;
  if Assigned(FFountainFXManager) then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FFountainFXManager.ManagerName);
    ButtonMaterialLibrary.Enabled := True;
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
  end;
end;

procedure TFormPFXFountain.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FFountainFXManager) then
  begin
    if Assigned(FFountainFXManager.MaterialLibrary) then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FFountainFXManager.MaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else
      ShowMessage('No material library assigned');
  end;
end;

initialization

finalization
  ReleaseFormPFXFountain;

end.
