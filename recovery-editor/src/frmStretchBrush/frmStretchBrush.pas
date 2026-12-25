unit frmStretchBrush;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Buttons, ExtDlgs, StdCtrls, ExtCtrls,
  XStretchBrush;

type
  TFormStretchBrush = class(TForm)
    SpeedButtonStayOnTop: TSpeedButton;
    OpenPictureDialog: TOpenPictureDialog;
    ButtonBrushArrowSetup: TButton;
    LabelArrowOffset: TLabel;
    EditArrowOffset: TEdit;
    CheckBoxBrushBorder: TCheckBox;
    ButtonLineOption: TButton;
    BevelBrush: TBevel;
    BevelArrow: TBevel;
    CheckBoxArrowDraw: TCheckBox;
    LabelArrowLength: TLabel;
    EditArrowLength: TEdit;
    SpeedButtonLoadFromFile: TSpeedButton;
    SpeedButtonSaveToFile: TSpeedButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelMatUnitPosName: TLabel;
    EditMatUnitPosName: TEdit;
    LabelDefMaterialName: TLabel;
    EditDefMatName: TEdit;
    LabelArrowMoveMatName: TLabel;
    EditArrowMoveMatName: TEdit;
    LabelArrowAttackMatName: TLabel;
    EditArrowAttackMatName: TEdit;
    LabelArrowTestWidth: TLabel;
    EditArrowTestWidth: TEdit;
    LabelArrowTestHeight: TLabel;
    EditArrowTestHeight: TEdit;
    ButtonTargetArrowSetup: TButton;
    LabelFadeTime: TLabel;
    EditFadeTime: TEdit;
    EditTargetArrowMinAngle: TEdit;
    LabelTargetArrowMinAngle: TLabel;
    LabelTargetArrowOffset: TLabel;
    LabelTargetArrowLength: TLabel;
    EditTargetArrowLength: TEdit;
    EditTargetArrowOffset: TEdit;
    Bevel1: TBevel;
    procedure ButtonLineOptionClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure CheckBoxBrushBorderClick(Sender: TObject);
    procedure ButtonBrushArrowSetupClick(Sender: TObject);
    procedure EditArrowLengthChange(Sender: TObject);
    procedure EditArrowOffsetChange(Sender: TObject);
    procedure CheckBoxArrowDrawClick(Sender: TObject);
    procedure SpeedButtonLoadFromFileClick(Sender: TObject);
    procedure SpeedButtonSaveToFileClick(Sender: TObject);
    procedure EditMatUnitPosNameChange(Sender: TObject);
    procedure EditDefMatNameChange(Sender: TObject);
    procedure EditArrowMoveMatNameChange(Sender: TObject);
    procedure EditArrowTestWidthChange(Sender: TObject);
    procedure EditArrowTestHeightChange(Sender: TObject);
    procedure EditArrowAttackMatNameChange(Sender: TObject);
    procedure ButtonTargetArrowSetupClick(Sender: TObject);
    procedure EditFadeTimeChange(Sender: TObject);
    procedure EditTargetArrowMinAngleChange(Sender: TObject);
    procedure EditTargetArrowOffsetChange(Sender: TObject);
    procedure EditTargetArrowLengthChange(Sender: TObject);
  private
    FModified: Boolean;
    FStretchBrush: TXStretchBrush;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetStretchBrush(Value: TXStretchBrush);
    procedure DisableStretchBrush;
    procedure EnableStretchBrush;
    property StretchBrush: TXStretchBrush read FStretchBrush write SetStretchBrush;
    property Modified: Boolean read FModified write FModified;
  end;

function FormStretchBrush: TFormStretchBrush;

implementation

uses
  frmLineParameters, frmArrowBrush;

{$R *.dfm}

var
  gTheFormstretchbrush: TFormStretchBrush;

function FormStretchBrush: TFormStretchBrush;
begin
  if gTheFormstretchbrush = nil then
    gTheFormstretchbrush := TFormStretchBrush.Create(nil);
  Result := gTheFormstretchbrush;
end;

constructor TFormStretchBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FStretchBrush := nil;
  FModified := False;
  DisableStretchBrush;
end;

destructor TFormStretchBrush.Destroy;
begin
  inherited Destroy;
end;

procedure TFormStretchBrush.SetStretchBrush(Value: TXStretchBrush);
begin
  FStretchBrush := Value;
  FModified := False;
  if FStretchBrush <> nil then
    EnableStretchBrush
  else
    DisableStretchBrush;
end;

procedure TFormStretchBrush.DisableStretchBrush;
begin
  CheckBoxBrushBorder.Enabled := False;
  CheckBoxBrushBorder.Checked := False;
  CheckBoxBrushBorder.OnClick := nil;
  LabelArrowOffset.Enabled := False;
  EditArrowOffset.Enabled := False;
  EditArrowOffset.OnChange := nil;
  EditArrowOffset.Text := '';
  LabelArrowLength.Enabled := False;
  EditArrowLength.Enabled := False;
  EditArrowLength.OnChange := nil;
  EditArrowLength.Text := '';
  LabelTargetArrowOffset.Enabled := False;
  EditTargetArrowOffset.Enabled := False;
  EditTargetArrowOffset.OnChange := nil;
  EditTargetArrowOffset.Text := '';
  LabelTargetArrowLength.Enabled := False;
  EditTargetArrowLength.Enabled := False;
  EditTargetArrowLength.OnChange := nil;
  EditTargetArrowLength.Text := '';
  LabelDefMaterialName.Enabled := False;
  EditDefMatName.Enabled := False;
  EditDefMatName.OnChange := nil;
  EditDefMatName.Text := '';
  LabelArrowMoveMatName.Enabled := False;
  EditArrowMoveMatName.Enabled := False;
  EditArrowMoveMatName.OnChange := nil;
  EditArrowMoveMatName.Text := '';
  LabelArrowAttackMatName.Enabled := False;
  EditArrowAttackMatName.Enabled := False;
  EditArrowAttackMatName.OnChange := nil;
  EditArrowAttackMatName.Text := '';
  LabelArrowTestWidth.Enabled := False;
  EditArrowTestWidth.Enabled := False;
  EditArrowTestWidth.OnChange := nil;
  EditArrowTestWidth.Text := '';
  LabelArrowTestHeight.Enabled := False;
  EditArrowTestHeight.Enabled := False;
  EditArrowTestHeight.OnChange := nil;
  EditArrowTestHeight.Text := '';
  LabelFadeTime.Enabled := False;
  EditFadeTime.Enabled := False;
  EditFadeTime.OnChange := nil;
  EditFadeTime.Text := '';
  LabelTargetArrowMinAngle.Enabled := False;
  EditTargetArrowMinAngle.Enabled := False;
  EditTargetArrowMinAngle.OnChange := nil;
  EditTargetArrowMinAngle.Text := '';
  CheckBoxArrowDraw.Enabled := False;
  CheckBoxArrowDraw.Checked := False;
  CheckBoxArrowDraw.OnClick := nil;
  ButtonLineOption.Enabled := False;
  ButtonBrushArrowSetup.Enabled := False;
  ButtonTargetArrowSetup.Enabled := False;
  LabelMatUnitPosName.Enabled := False;
  EditMatUnitPosName.Enabled := False;
  EditMatUnitPosName.OnChange := nil;
  EditMatUnitPosName.Text := '';
end;

procedure TFormStretchBrush.EnableStretchBrush;
begin
  CheckBoxBrushBorder.Enabled := True;
  CheckBoxBrushBorder.OnClick := nil;
  CheckBoxBrushBorder.Checked := FStretchBrush.DrawBorder;
  CheckBoxBrushBorder.OnClick := CheckBoxBrushBorderClick;
  LabelArrowOffset.Enabled := True;
  EditArrowOffset.Enabled := True;
  EditArrowOffset.OnChange := nil;
  EditArrowOffset.Text := Format('%0.3f', [FStretchBrush.ArrowOffset]);
  EditArrowOffset.OnChange := EditArrowOffsetChange;
  LabelArrowLength.Enabled := True;
  EditArrowLength.Enabled := True;
  EditArrowLength.OnChange := nil;
  EditArrowLength.Text := Format('%0.3f', [FStretchBrush.ArrowLength]);
  EditArrowLength.OnChange := EditArrowLengthChange;
  LabelTargetArrowOffset.Enabled := True;
  EditTargetArrowOffset.Enabled := True;
  EditTargetArrowOffset.OnChange := nil;
  EditTargetArrowOffset.Text := Format('%0.3f', [FStretchBrush.TargetArrowOffset]);
  EditTargetArrowOffset.OnChange := EditTargetArrowOffsetChange;
  LabelTargetArrowLength.Enabled := True;
  EditTargetArrowLength.Enabled := True;
  EditTargetArrowLength.OnChange := nil;
  EditTargetArrowLength.Text := Format('%0.3f', [FStretchBrush.TargetArrowLength]);
  EditTargetArrowLength.OnChange := EditTargetArrowLengthChange;
  LabelDefMaterialName.Enabled := True;
  EditDefMatName.Enabled := True;
  EditDefMatName.OnChange := nil;
  EditDefMatName.Text := FStretchBrush.DefaultMaterialName;
  EditDefMatName.OnChange := EditDefMatNameChange;
  LabelArrowMoveMatName.Enabled := True;
  EditArrowMoveMatName.Enabled := True;
  EditArrowMoveMatName.OnChange := nil;
  EditArrowMoveMatName.Text := FStretchBrush.ArrowMoveMatName;
  EditArrowMoveMatName.OnChange := EditArrowMoveMatNameChange;
  LabelArrowAttackMatName.Enabled := True;
  EditArrowAttackMatName.Enabled := True;
  EditArrowAttackMatName.OnChange := nil;
  EditArrowAttackMatName.Text := FStretchBrush.ArrowAttackMatName;
  EditArrowAttackMatName.OnChange := EditArrowAttackMatNameChange;
  LabelArrowTestHeight.Enabled := True;
  EditArrowTestHeight.Enabled := True;
  EditArrowTestHeight.OnChange := nil;
  EditArrowTestHeight.Text := Format('%0.3f', [FStretchBrush.ArrowTestHeight]);
  EditArrowTestHeight.OnChange := EditArrowTestHeightChange;
  LabelArrowTestWidth.Enabled := True;
  EditArrowTestWidth.Enabled := True;
  EditArrowTestWidth.OnChange := nil;
  EditArrowTestWidth.Text := Format('%0.3f', [FStretchBrush.ArrowTestWidth]);
  EditArrowTestWidth.OnChange := EditArrowTestWidthChange;
  LabelFadeTime.Enabled := True;
  EditFadeTime.Enabled := True;
  EditFadeTime.OnChange := nil;
  EditFadeTime.Text := Format('%0.3f', [FStretchBrush.FadeTime]);
  EditFadeTime.OnChange := EditFadeTimeChange;
  LabelTargetArrowMinAngle.Enabled := True;
  EditTargetArrowMinAngle.Enabled := True;
  EditTargetArrowMinAngle.OnChange := nil;
  EditTargetArrowMinAngle.Text := Format('%0.3f', [FStretchBrush.MinTargetAngle]);
  EditTargetArrowMinAngle.OnChange := EditTargetArrowMinAngleChange;
  CheckBoxArrowDraw.Enabled := True;
  CheckBoxArrowDraw.OnClick := nil;
  CheckBoxArrowDraw.Checked := FStretchBrush.DrawArrow;
  CheckBoxArrowDraw.OnClick := CheckBoxArrowDrawClick;
  ButtonLineOption.Enabled := True;
  ButtonBrushArrowSetup.Enabled := True;
  ButtonTargetArrowSetup.Enabled := True;
  LabelMatUnitPosName.Enabled := True;
  EditMatUnitPosName.Enabled := True;
  EditMatUnitPosName.OnChange := nil;
  EditMatUnitPosName.Text := FStretchBrush.MatUnitPosName;
  EditMatUnitPosName.OnChange := EditMatUnitPosNameChange;
end;

procedure TFormStretchBrush.ButtonLineOptionClick(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    LineParametersForm.LineParameters := FStretchBrush.Border;
    LineParametersForm.ShowModal;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormStretchBrush.CheckBoxBrushBorderClick(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.DrawBorder := CheckBoxBrushBorder.Checked;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.ButtonBrushArrowSetupClick(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FormArrowBrush.SetArrowBrush(FStretchBrush.Arrow);
    FormArrowBrush.ShowModal;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowLengthChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowLength := StrToFloatDef(EditArrowLength.Text, 1);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowLengthChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.TargetArrowLength := StrToFloatDef(EditTargetArrowLength.Text, 1);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowOffsetChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowOffset := StrToFloatDef(EditArrowOffset.Text, 1);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowOffsetChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.TargetArrowOffset := StrToFloatDef(EditTargetArrowOffset.Text, 1);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.CheckBoxArrowDrawClick(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.DrawArrow := CheckBoxArrowDraw.Checked;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if (FStretchBrush <> nil) and OpenDialog.Execute then
  begin
    FStretchBrush.LoadFromFile(OpenDialog.FileName);
    SetStretchBrush(FStretchBrush);
  end;
end;

procedure TFormStretchBrush.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if (FStretchBrush <> nil) and SaveDialog.Execute then
    FStretchBrush.SaveToFile(SaveDialog.FileName);
end;

procedure TFormStretchBrush.EditMatUnitPosNameChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.MatUnitPosName := EditMatUnitPosName.Text;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditDefMatNameChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.DefaultMaterialName := Trim(EditDefMatName.Text);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowMoveMatNameChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowMoveMatName := Trim(EditArrowMoveMatName.Text);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowTestWidthChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowTestWidth := StrToFloatDef(EditArrowTestWidth.Text, 0);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowTestHeightChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowTestHeight := StrToFloatDef(EditArrowTestHeight.Text, 0);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditArrowAttackMatNameChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.ArrowAttackMatName := Trim(EditArrowAttackMatName.Text);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.ButtonTargetArrowSetupClick(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FormArrowBrush.SetArrowBrush(FStretchBrush.TargetArrow);
    FormArrowBrush.ShowModal;
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditFadeTimeChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.FadeTime := StrToFloatDef(EditFadeTime.Text, 0);
    FModified := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowMinAngleChange(Sender: TObject);
begin
  if FStretchBrush <> nil then
  begin
    FStretchBrush.MinTargetAngle := StrToFloatDef(EditTargetArrowMinAngle.Text, 0);
    FModified := True;
  end;
end;

end.
