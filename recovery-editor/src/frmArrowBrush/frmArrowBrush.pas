unit frmArrowBrush;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, ExtDlgs, ExtCtrls,
  XArrowBrush;

type
  TFormArrowBrush = class(TForm)
    LabelArrowWidth: TLabel;
    EditArrowWidth: TEdit;
    LabelArrowHeight: TLabel;
    EditArrowHeight: TEdit;
    LabelArrowThickBase: TLabel;
    EditArrowThickBase: TEdit;
    ButtonLineOption: TButton;
    SpeedButtonStayOnTop: TSpeedButton;
    EditArrowThickTop: TEdit;
    LabelArrowThickTop: TLabel;
    EditArrowThickMiddle: TEdit;
    LabelArrowThickMiddle: TLabel;
    LabelArrowOffsetBase: TLabel;
    EditArrowOffsetBase: TEdit;
    LabelArrowOffsetTop: TLabel;
    EditArrowOffsetTop: TEdit;
    CheckBoxArrowProcedural: TCheckBox;
    OpenPictureDialog: TOpenPictureDialog;
    LabelArrowMaterialWidth: TLabel;
    EditArrowMaterialWidth: TEdit;
    SpeedButtonLoadFromFile: TSpeedButton;
    SpeedButtonSaveToFile: TSpeedButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    BevelSetup: TBevel;
    LabelArrowMaterialName: TLabel;
    EditArrowMaterialName: TEdit;
    procedure ButtonLineOptionClick(Sender: TObject);
    procedure EditArrowWidthChange(Sender: TObject);
    procedure EditArrowHeightChange(Sender: TObject);
    procedure EditArrowThickBaseChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure EditArrowThickTopChange(Sender: TObject);
    procedure EditArrowThickMiddleChange(Sender: TObject);
    procedure EditArrowOffsetBaseChange(Sender: TObject);
    procedure EditArrowOffsetTopChange(Sender: TObject);
    procedure EditArrowWidthKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBoxArrowProceduralClick(Sender: TObject);
    procedure EditArrowMaterialWidthChange(Sender: TObject);
    procedure SpeedButtonSaveToFileClick(Sender: TObject);
    procedure SpeedButtonLoadFromFileClick(Sender: TObject);
    procedure EditArrowMaterialNameChange(Sender: TObject);
  private
    FArrowBrush: TXArrowBrush;
    FModified: Boolean;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetArrowBrush(Value: TXArrowBrush);
    procedure DisableArrowBrush;
    procedure EnableArrowBrush;
    property ArrowBrush: TXArrowBrush read FArrowBrush write SetArrowBrush;
    property Modified: Boolean read FModified write FModified;
  end;

function FormArrowBrush: TFormArrowBrush;

implementation

uses
  frmLineParameters;

{$R *.dfm}

var
  gTheFormarrowbrush: TFormArrowBrush;

function FormArrowBrush: TFormArrowBrush;
begin
  if gTheFormarrowbrush = nil then
    gTheFormarrowbrush := TFormArrowBrush.Create(nil);
  Result := gTheFormarrowbrush;
end;

constructor TFormArrowBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FArrowBrush := nil;
  FModified := False;
  DisableArrowBrush;
end;

destructor TFormArrowBrush.Destroy;
begin
  inherited Destroy;
end;

procedure TFormArrowBrush.SetArrowBrush(Value: TXArrowBrush);
begin
  FArrowBrush := Value;
  FModified := False;
  if FArrowBrush <> nil then
    EnableArrowBrush
  else
    DisableArrowBrush;
end;

procedure TFormArrowBrush.DisableArrowBrush;
begin
  LabelArrowWidth.Enabled := False;
  EditArrowWidth.Enabled := False;
  EditArrowWidth.OnChange := nil;
  EditArrowWidth.Text := '0.0';
  LabelArrowHeight.Enabled := False;
  EditArrowHeight.Enabled := False;
  EditArrowHeight.OnChange := nil;
  EditArrowHeight.Text := '0.0';
  LabelArrowThickBase.Enabled := False;
  EditArrowThickBase.Enabled := False;
  EditArrowThickBase.OnChange := nil;
  EditArrowThickBase.Text := '0.0';
  LabelArrowThickTop.Enabled := False;
  EditArrowThickTop.Enabled := False;
  EditArrowThickTop.OnChange := nil;
  EditArrowThickTop.Text := '0.0';
  LabelArrowThickMiddle.Enabled := False;
  EditArrowThickMiddle.Enabled := False;
  EditArrowThickMiddle.OnChange := nil;
  EditArrowThickMiddle.Text := '0.0';
  LabelArrowOffsetBase.Enabled := False;
  EditArrowOffsetBase.Enabled := False;
  EditArrowOffsetBase.OnChange := nil;
  EditArrowOffsetBase.Text := '0.0';
  LabelArrowOffsetTop.Enabled := False;
  EditArrowOffsetTop.Enabled := False;
  EditArrowOffsetTop.OnChange := nil;
  EditArrowOffsetTop.Text := '0.0';
  LabelArrowMaterialWidth.Enabled := False;
  EditArrowMaterialWidth.Enabled := False;
  EditArrowMaterialWidth.OnChange := nil;
  EditArrowMaterialWidth.Text := '0.0';
  CheckBoxArrowProcedural.Enabled := False;
  CheckBoxArrowProcedural.Checked := False;
  CheckBoxArrowProcedural.OnClick := nil;
  ButtonLineOption.Enabled := False;
  LabelArrowMaterialName.Enabled := False;
  EditArrowMaterialName.Enabled := False;
  EditArrowMaterialName.OnChange := nil;
  EditArrowMaterialName.Text := '';
end;

procedure TFormArrowBrush.EnableArrowBrush;
begin
  LabelArrowWidth.Enabled := True;
  EditArrowWidth.Enabled := True;
  EditArrowWidth.OnChange := nil;
  EditArrowWidth.Text := Format('%0.3f', [FArrowBrush.ArrowWidth]);
  EditArrowWidth.OnChange := EditArrowWidthChange;
  LabelArrowHeight.Enabled := True;
  EditArrowHeight.Enabled := True;
  EditArrowHeight.OnChange := nil;
  EditArrowHeight.Text := Format('%0.3f', [FArrowBrush.ArrowHeight]);
  EditArrowHeight.OnChange := EditArrowHeightChange;
  LabelArrowThickBase.Enabled := True;
  EditArrowThickBase.Enabled := True;
  EditArrowThickBase.OnChange := nil;
  EditArrowThickBase.Text := Format('%0.3f', [FArrowBrush.ArrowThickBase]);
  EditArrowThickBase.OnChange := EditArrowThickBaseChange;
  LabelArrowThickTop.Enabled := True;
  EditArrowThickTop.Enabled := True;
  EditArrowThickTop.OnChange := nil;
  EditArrowThickTop.Text := Format('%0.3f', [FArrowBrush.ArrowThickTop]);
  EditArrowThickTop.OnChange := EditArrowThickTopChange;
  LabelArrowThickMiddle.Enabled := True;
  EditArrowThickMiddle.Enabled := True;
  EditArrowThickMiddle.OnChange := nil;
  EditArrowThickMiddle.Text := Format('%0.3f', [FArrowBrush.ArrowThickMiddle]);
  EditArrowThickMiddle.OnChange := EditArrowThickMiddleChange;
  LabelArrowOffsetBase.Enabled := True;
  EditArrowOffsetBase.Enabled := True;
  EditArrowOffsetBase.OnChange := nil;
  EditArrowOffsetBase.Text := Format('%0.3f', [FArrowBrush.ArrowOffsetBase]);
  EditArrowOffsetBase.OnChange := EditArrowOffsetBaseChange;
  LabelArrowOffsetTop.Enabled := True;
  EditArrowOffsetTop.Enabled := True;
  EditArrowOffsetTop.OnChange := nil;
  EditArrowOffsetTop.Text := Format('%0.3f', [FArrowBrush.ArrowOffsetTop]);
  EditArrowOffsetTop.OnChange := EditArrowOffsetTopChange;
  LabelArrowMaterialWidth.Enabled := True;
  EditArrowMaterialWidth.Enabled := True;
  EditArrowMaterialWidth.OnChange := nil;
  EditArrowMaterialWidth.Text := Format('%0.3f', [FArrowBrush.ArrowMaterialWidth]);
  EditArrowMaterialWidth.OnChange := EditArrowMaterialWidthChange;
  CheckBoxArrowProcedural.Enabled := True;
  CheckBoxArrowProcedural.OnClick := nil;
  CheckBoxArrowProcedural.Checked := FArrowBrush.Procedural;
  CheckBoxArrowProcedural.OnClick := CheckBoxArrowProceduralClick;
  ButtonLineOption.Enabled := True;
  LabelArrowMaterialName.Enabled := True;
  EditArrowMaterialName.Enabled := True;
  EditArrowMaterialName.OnChange := nil;
  EditArrowMaterialName.Text := FArrowBrush.MaterialName;
  EditArrowMaterialName.OnChange := EditArrowMaterialNameChange;
end;

procedure TFormArrowBrush.EditArrowWidthChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowWidth := StrToFloatDef(EditArrowWidth.Text, 0.1);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowHeightChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowHeight := StrToFloatDef(EditArrowHeight.Text, 0.3);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowThickBaseChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowThickBase := StrToFloatDef(EditArrowThickBase.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.ButtonLineOptionClick(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    LineParametersForm.LineParameters := FArrowBrush.LineStyle;
    LineParametersForm.ShowModal;
    FModified := True;
  end;
end;

procedure TFormArrowBrush.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormArrowBrush.EditArrowThickTopChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowThickTop := StrToFloatDef(EditArrowThickTop.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowThickMiddleChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowThickMiddle := StrToFloatDef(EditArrowThickMiddle.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowOffsetBaseChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowOffsetBase := StrToFloatDef(EditArrowOffsetBase.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowOffsetTopChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowOffsetTop := StrToFloatDef(EditArrowOffsetTop.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowWidthKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then
    Key := DecimalSeparator;
end;

procedure TFormArrowBrush.CheckBoxArrowProceduralClick(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.Procedural := CheckBoxArrowProcedural.Checked;
    FModified := True;
  end;
end;

procedure TFormArrowBrush.EditArrowMaterialWidthChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.ArrowMaterialWidth := StrToFloatDef(EditArrowMaterialWidth.Text, 0.05);
    FModified := True;
  end;
end;

procedure TFormArrowBrush.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if (FArrowBrush <> nil) and SaveDialog.Execute then
    FArrowBrush.SaveToFile(SaveDialog.FileName);
end;

procedure TFormArrowBrush.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if (FArrowBrush <> nil) and OpenDialog.Execute then
  begin
    FArrowBrush.LoadFromFile(OpenDialog.FileName);
    SetArrowBrush(FArrowBrush);
  end;
end;

procedure TFormArrowBrush.EditArrowMaterialNameChange(Sender: TObject);
begin
  if FArrowBrush <> nil then
  begin
    FArrowBrush.MaterialName := EditArrowMaterialName.Text;
    FModified := True;
  end;
end;

end.
