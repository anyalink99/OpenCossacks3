unit frmLineParameters;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, FRColorEditor,
  OSWObjects;

type
  TLineParametersForm = class(TForm)
    CheckBoxAntiAliased: TCheckBox;
    EditLinePattern: TEdit;
    LabelLinePattern: TLabel;
    EditLineWidth: TEdit;
    LabelLineWidth: TLabel;
    CheckBoxVisible: TCheckBox;
    RColorEditorLineColor: TRColorEditor;
    SpeedButtonStayOnTop: TSpeedButton;
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxAntiAliasedClick(Sender: TObject);
    procedure EditLinePatternChange(Sender: TObject);
    procedure EditLineWidthChange(Sender: TObject);
    procedure RColorEditorLineColorOnChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
  private
    FLineParameters: TOSWLineBase;
    procedure SetLineParameters(Value: TOSWLineBase);
    procedure UpdateData;
  public
    property LineParameters: TOSWLineBase read FLineParameters write SetLineParameters;
  end;

function LineParametersForm: TLineParametersForm;
procedure ReleaseLineParametersForm;

implementation

{$R *.dfm}

var
  gTheLineparametersform: TLineParametersForm;

procedure ReleaseLineParametersForm;
begin
  if Assigned(gTheLineparametersform) then
  begin
    gTheLineparametersform.Free;
    gTheLineparametersform := nil;
  end;
end;

function LineParametersForm: TLineParametersForm;
begin
  if not Assigned(gTheLineparametersform) then
    gTheLineparametersform := TLineParametersForm.Create(nil);
  Result := gTheLineparametersform;
end;

procedure TLineParametersForm.SetLineParameters(Value: TOSWLineBase);
begin
  if Assigned(Value) then
  begin
    FLineParameters := Value;
    UpdateData;
  end;
end;

procedure TLineParametersForm.UpdateData;
begin
  if Assigned(FLineParameters) then
  begin
    CheckBoxVisible.Checked := FLineParameters.Visible;
    CheckBoxAntiAliased.Checked := FLineParameters.AntiAliased;
    RColorEditorLineColor.OnChange := nil;
    RColorEditorLineColor.Color := FLineParameters.LineColor.Color;
    RColorEditorLineColor.OnChange := RColorEditorLineColorOnChange;
    EditLinePattern.Text := IntToStr(FLineParameters.LinePattern);
    EditLineWidth.Text := FloatToStr(FLineParameters.LineWidth);
  end;
end;

procedure TLineParametersForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FLineParameters) then
    FLineParameters.Visible := CheckBoxVisible.Checked;
end;

procedure TLineParametersForm.CheckBoxAntiAliasedClick(Sender: TObject);
begin
  if Assigned(FLineParameters) then
    FLineParameters.AntiAliased := CheckBoxAntiAliased.Checked;
end;

procedure TLineParametersForm.EditLinePatternChange(Sender: TObject);
begin
  if Assigned(FLineParameters) then
    FLineParameters.LinePattern := StrToIntDef(EditLinePattern.Text, 65535);
end;

procedure TLineParametersForm.EditLineWidthChange(Sender: TObject);
begin
  if Assigned(FLineParameters) then
    FLineParameters.LineWidth := StrToFloatDef(EditLineWidth.Text, 1);
end;

procedure TLineParametersForm.RColorEditorLineColorOnChange(Sender: TObject);
begin
  FLineParameters.LineColor.Color := RColorEditorLineColor.Color;
end;

procedure TLineParametersForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

initialization

finalization
  ReleaseLineParametersForm;

end.
