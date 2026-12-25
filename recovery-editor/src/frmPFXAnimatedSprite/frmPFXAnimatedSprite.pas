unit frmPFXAnimatedSprite;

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

uses
  frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXAnimatedSprite: TFormPFXAnimatedSprite;
begin
  if not Assigned(gFormPFXAnimatedSprite) then
    gFormPFXAnimatedSprite := TFormPFXAnimatedSprite.Create(nil);
  Result := gFormPFXAnimatedSprite;
end;

procedure ReleaseFormPFXAnimatedSprite;
begin
  if Assigned(gFormPFXAnimatedSprite) then
  begin
    gFormPFXAnimatedSprite.Free;
    gFormPFXAnimatedSprite := nil;
  end;
end;

constructor TFormPFXAnimatedSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXAnimatedSprite.Destroy;
begin
  if Self = gFormPFXAnimatedSprite then
    gFormPFXAnimatedSprite := nil;
  inherited Destroy;
end;

procedure TFormPFXAnimatedSprite.SetAnimatedSpriteFXManager(Value: TOSWAnimatedSpriteFXManager);
begin
  FAnimatedSpriteFXManager := Value;
  if Assigned(FAnimatedSpriteFXManager) then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FAnimatedSpriteFXManager.ManagerName);
    ButtonMaterialLibrary.Enabled := True;
    ComboBoxSorting.Enabled := True;
    ComboBoxSorting.ItemIndex := Integer(FAnimatedSpriteFXManager.Sorting);
    EditShaderID.Enabled := True;
    EditShaderID.Text := IntToStr(FAnimatedSpriteFXManager.ShaderID);
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
    ComboBoxSorting.Enabled := False;
    EditShaderID.Enabled := False;
  end;
end;

procedure TFormPFXAnimatedSprite.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FAnimatedSpriteFXManager) then
  begin
    if Assigned(FAnimatedSpriteFXManager.MaterialLibrary) then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FAnimatedSpriteFXManager.MaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else
      ShowMessage('No material library assigned');
  end;
end;

procedure TFormPFXAnimatedSprite.ComboBoxSortingChange(Sender: TObject);
begin
  if Assigned(FAnimatedSpriteFXManager) then
    FAnimatedSpriteFXManager.Sorting := TAnimatedSpriteFXSorting(ComboBoxSorting.ItemIndex);
end;

procedure TFormPFXAnimatedSprite.EditShaderIDChange(Sender: TObject);
begin
  if Assigned(FAnimatedSpriteFXManager) then
    FAnimatedSpriteFXManager.ShaderID := StrToIntDef(EditShaderID.Text, FAnimatedSpriteFXManager.ShaderID);
end;

initialization

finalization
  ReleaseFormPFXAnimatedSprite;

end.
