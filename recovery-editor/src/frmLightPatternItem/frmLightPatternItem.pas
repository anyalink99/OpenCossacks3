unit frmLightPatternItem;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover;

type
  TLightPatternItemForm = class(TForm)
    LabelLightPatternID: TLabel;
    EditLightPatternFrequency: TEdit;
    LabelLightPatternFrequency: TLabel;
    ButtonApply: TButton;
    ComboBoxLightPatternID: TComboBox;
    procedure EditLightPatternFrequencyChange(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
  private
    FProject: TObject;
    FLightPattern: TXLightPatternItem;
    FTreeNode: TTreeNode;
    procedure SetProject(Value: TObject);
    procedure SetLightPattern(Value: TXLightPatternItem);
    procedure UpdateData;
  published
    property Project: TObject read FProject write SetProject;
    property LightPattern: TXLightPatternItem read FLightPattern write SetLightPattern;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

var
  vLightPatternItemForm: TLightPatternItemForm;

function LightPatternItemForm: TLightPatternItemForm;
procedure ReleaseLightPatternItemForm;

implementation

uses
  XLightPatterns, XProject;

{$R *.dfm}

function LightPatternItemForm: TLightPatternItemForm;
begin
  if not Assigned(vLightPatternItemForm) then
    vLightPatternItemForm := TLightPatternItemForm.Create(nil);
  Result := vLightPatternItemForm;
end;

procedure ReleaseLightPatternItemForm;
begin
  if Assigned(vLightPatternItemForm) then
  begin
    vLightPatternItemForm.Free;
    vLightPatternItemForm := nil;
  end;
end;

procedure TLightPatternItemForm.SetLightPattern(Value: TXLightPatternItem);
begin
  FLightPattern := Value;
  UpdateData;
end;

procedure TLightPatternItemForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  ComboBoxLightPatternID.Clear;
  for I := 0 to TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).Count - 1 do
    ComboBoxLightPatternID.AddItem(TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).LightPattern[I].ID, nil);
end;

procedure TLightPatternItemForm.UpdateData;
begin
  ComboBoxLightPatternID.ItemIndex := TXLightPatterns(TXProject(FProject).Resource.LightPatternsLibrary).IndexByID[FLightPattern.ID];
  EditLightPatternFrequency.Text := Format('%0.9f', [FLightPattern.Frequency]);
  EditLightPatternFrequency.Color := clWindow;
end;

procedure TLightPatternItemForm.EditLightPatternFrequencyChange(Sender: TObject);
begin
  EditLightPatternFrequency.Color := clSilver;
end;

procedure TLightPatternItemForm.ButtonApplyClick(Sender: TObject);
begin
  if ComboBoxLightPatternID.ItemIndex > -1 then
    FLightPattern.ID := ComboBoxLightPatternID.Items[ComboBoxLightPatternID.ItemIndex];
  FLightPattern.Frequency := StrToFloat(EditLightPatternFrequency.Text);
  EditLightPatternFrequency.Color := clWindow;
  FTreeNode.Text := FLightPattern.ID;
end;

procedure TLightPatternItemForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

end.
