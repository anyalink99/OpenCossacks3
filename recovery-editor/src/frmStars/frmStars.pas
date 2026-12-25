unit frmStars;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XStars;

type
  TStarsForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    CheckBoxTwinkle: TCheckBox;
    EditRadius: TEdit;
    LabelRadius: TLabel;
    UpDownRadius: TUpDown;
    EditMaxStarsCount: TEdit;
    LabelMaxStars: TLabel;
    UpDownMaxStarsCount: TUpDown;
    EditStartHour: TEdit;
    LabelStartHour: TLabel;
    UpDownStartHour: TUpDown;
    EditEndHour: TEdit;
    LabelEndHour: TLabel;
    UpDownEndHour: TUpDown;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure CheckBoxTwinkleClick(Sender: TObject);
    procedure EditRadiusChange(Sender: TObject);
    procedure EditMaxStarsCountChange(Sender: TObject);
    procedure EditStartHourChange(Sender: TObject);
    procedure EditEndHourChange(Sender: TObject);
  private
    FStars: TXStars;
    procedure SetStars(Value: TXStars);
    procedure UpdateData;
  public
    property Stars: TXStars read FStars write SetStars;
  end;

var
  vStarsForm: TStarsForm;

function StarsForm: TStarsForm;
procedure ReleaseStarsForm;

implementation

{$R *.dfm}

procedure ReleaseStarsForm;
begin
  if Assigned(vStarsForm) then
  begin
    vStarsForm.Free;
    vStarsForm := nil;
  end;
end;

function StarsForm: TStarsForm;
begin
  if not Assigned(vStarsForm) then
    vStarsForm := TStarsForm.Create(nil);
  Result := vStarsForm;
end;

procedure TStarsForm.SetStars(Value: TXStars);
begin
  FStars := Value;
  UpdateData;
end;

procedure TStarsForm.UpdateData;
begin
  if Assigned(FStars) then
  begin
    CheckBoxVisible.Checked := FStars.Visible;
    CheckBoxActive.Checked := FStars.Active;
    CheckBoxTwinkle.Checked := FStars.Twinkle;
    UpDownRadius.Position := Round(FStars.Radius);
    UpDownMaxStarsCount.Position := FStars.MaxStarsCount;
    UpDownStartHour.Position := FStars.StartHour;
    UpDownEndHour.Position := FStars.EndHour;
  end;
end;

procedure TStarsForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(FStars) then
  begin
    if OpenDialog1.Execute then
    begin
      FStars.LoadFromFile(OpenDialog1.FileName);
      UpdateData;
    end;
  end;
end;

procedure TStarsForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.SaveToFile(FStars.FileName);
end;

procedure TStarsForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(FStars) then
  begin
    if SaveDialog1.Execute then
      FStars.SaveToFile(SaveDialog1.FileName);
  end;
end;

procedure TStarsForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.Visible := CheckBoxVisible.Checked;
end;

procedure TStarsForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.Active := CheckBoxActive.Checked;
end;

procedure TStarsForm.CheckBoxTwinkleClick(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.Twinkle := CheckBoxTwinkle.Checked;
end;

procedure TStarsForm.EditRadiusChange(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.Radius := UpDownRadius.Position;
end;

procedure TStarsForm.EditMaxStarsCountChange(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.MaxStarsCount := UpDownMaxStarsCount.Position;
end;

procedure TStarsForm.EditStartHourChange(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.StartHour := UpDownStartHour.Position;
end;

procedure TStarsForm.EditEndHourChange(Sender: TObject);
begin
  if Assigned(FStars) then
    FStars.EndHour := UpDownEndHour.Position;
end;

initialization

finalization
  ReleaseStarsForm;

end.
