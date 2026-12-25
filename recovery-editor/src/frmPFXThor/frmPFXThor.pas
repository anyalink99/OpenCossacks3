unit frmPFXThor;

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

uses
  frmTools;

{$R *.dfm}

function FormPFXThor: TFormPFXThor;
begin
  if not Assigned(gFormPFXThor) then
    gFormPFXThor := TFormPFXThor.Create(nil);
  Result := gFormPFXThor;
end;

procedure ReleaseFormPFXThor;
begin
  if Assigned(gFormPFXThor) then
  begin
    gFormPFXThor.Free;
    gFormPFXThor := nil;
  end;
end;

constructor TFormPFXThor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXThor.Destroy;
begin
  if Self = gFormPFXThor then
    gFormPFXThor := nil;
  inherited Destroy;
end;

procedure TFormPFXThor.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TFormPFXThor.EditIntKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9']) then
  begin
    Key := #0;
    TEdit(Sender).Color := clRed;
  end;
end;

procedure TFormPFXThor.EditChange(Sender: TObject);
begin
  if Sender is TEdit then
    TEdit(Sender).Color := clMedGray
  else if Sender is TComboBox then
    TComboBox(Sender).Color := clMedGray;

  if Sender = EditMaxPoints then
  begin
    FThorFXManager.MaxPoints := TXFrmTools.GetIntValue(EditMaxPoints, FThorFXManager.MaxPoints);
    TXFrmTools.SetIntValue(EditMaxPoints, FThorFXManager.MaxPoints);
  end;
end;

procedure TFormPFXThor.SetThorFXManager(Value: TOSWThorFXManager);
begin
  FThorFXManager := Value;
  if Assigned(FThorFXManager) then
  begin
    TXFrmTools.SetIntValue(EditMaxPoints, FThorFXManager.MaxPoints);
    EditMaxPoints.Enabled := True;
  end
  else
  begin
    EditMaxPoints.Text := '';
    EditMaxPoints.Enabled := False;
  end;
end;

initialization

finalization
  ReleaseFormPFXThor;

end.
