unit frmHeightTileZone;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover;

type
  THeightTileZoneForm = class(TForm)
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    LabelMaxHeight: TLabel;
    EditMaxHeight: TEdit;
    ButtonApply: TButton;
    EditName: TEdit;
    LabelName: TLabel;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
  private
    FHeightTileZoneItem: TXHeightTileZoneItem;
    FTreeNode: TTreeNode;
    procedure SetHeightTileZoneItem(Value: TXHeightTileZoneItem);
    procedure UpdateData;
    procedure RestoreEditBackground;
  public
    property HeightTileZoneItem: TXHeightTileZoneItem read FHeightTileZoneItem write SetHeightTileZoneItem;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

var
  vHeightTileZoneForm: THeightTileZoneForm;

function HeightTileZoneForm: THeightTileZoneForm;
procedure ReleaseHeightTileZoneForm;

implementation

{$R *.dfm}

function HeightTileZoneForm: THeightTileZoneForm;
begin
  if not Assigned(vHeightTileZoneForm) then
    vHeightTileZoneForm := THeightTileZoneForm.Create(nil);
  Result := vHeightTileZoneForm;
end;

procedure ReleaseHeightTileZoneForm;
begin
  if Assigned(vHeightTileZoneForm) then
  begin
    vHeightTileZoneForm.Free;
    vHeightTileZoneForm := nil;
  end;
end;

procedure THeightTileZoneForm.SetHeightTileZoneItem(Value: TXHeightTileZoneItem);
begin
  FHeightTileZoneItem := Value;
  UpdateData;
end;

procedure THeightTileZoneForm.UpdateData;
begin
  EditName.Text := FHeightTileZoneItem.Name;
  EditMinHeight.Text := FloatToStr(FHeightTileZoneItem.MinHeight);
  EditMaxHeight.Text := FloatToStr(FHeightTileZoneItem.MaxHeight);
  RestoreEditBackground;
end;

procedure THeightTileZoneForm.ButtonApplyClick(Sender: TObject);
begin
  FHeightTileZoneItem.Name := EditName.Text;
  FHeightTileZoneItem.MinHeight := StrToFloat(EditMinHeight.Text);
  FHeightTileZoneItem.MaxHeight := StrToFloat(EditMaxHeight.Text);
  RestoreEditBackground;
  FTreeNode.Text := FHeightTileZoneItem.Name;
end;

procedure THeightTileZoneForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure THeightTileZoneForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure THeightTileZoneForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TEdit then
      TEdit(Components[I]).Color := clWindow;
  end;
end;

end.
