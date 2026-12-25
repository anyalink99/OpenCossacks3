unit frmPFXSprite;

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

uses
  frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXSprite: TFormPFXSprite;
begin
  if not Assigned(gFormPFXSprite) then
    gFormPFXSprite := TFormPFXSprite.Create(nil);
  Result := gFormPFXSprite;
end;

procedure ReleaseFormPFXSprite;
begin
  if Assigned(gFormPFXSprite) then
  begin
    gFormPFXSprite.Free;
    gFormPFXSprite := nil;
  end;
end;

constructor TFormPFXSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXSprite.Destroy;
begin
  if Self = gFormPFXSprite then
    gFormPFXSprite := nil;
  inherited Destroy;
end;

procedure TFormPFXSprite.SetSpriteFXManager(Value: TOSWSpriteFXManager);
begin
  FSpriteFXManager := Value;
  if Assigned(FSpriteFXManager) then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FSpriteFXManager.ManagerName);
    ButtonMaterialLibrary.Enabled := True;
    ComboBoxSorting.Enabled := True;
    ComboBoxSorting.ItemIndex := Integer(FSpriteFXManager.Sorting);
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
    ComboBoxSorting.Enabled := False;
  end;
end;

procedure TFormPFXSprite.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(FSpriteFXManager) then
  begin
    if Assigned(FSpriteFXManager.MaterialLibrary) then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FSpriteFXManager.MaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else
      ShowMessage('No material library assigned');
  end;
end;

procedure TFormPFXSprite.ComboBoxSortingChange(Sender: TObject);
begin
  if Assigned(FSpriteFXManager) then
    FSpriteFXManager.Sorting := TSpriteFXSorting(ComboBoxSorting.ItemIndex);
end;

initialization

finalization
  ReleaseFormPFXSprite;

end.
