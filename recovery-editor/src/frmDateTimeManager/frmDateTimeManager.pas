unit frmDateTimeManager;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, ExtCtrls, StdCtrls, ComCtrls,
  XDateTimeManager;

type
  TDateTimeManagerForm = class(TForm)
    TimerDateTimeManagerForm: TTimer;
    LabelYear: TLabel;
    LabelMonth: TLabel;
    LabelDay: TLabel;
    Hour: TLabel;
    Minute: TLabel;
    Second: TLabel;
    LabelSpeedFactor: TLabel;
    LabelNormalSpeedFactor: TLabel;
    EditYear: TEdit;
    EditMonth: TEdit;
    EditDay: TEdit;
    UpDownYear: TUpDown;
    UpDownMonth: TUpDown;
    UpDownDay: TUpDown;
    EditHour: TEdit;
    EditMinute: TEdit;
    EditSecond: TEdit;
    UpDownHour: TUpDown;
    UpDownMinute: TUpDown;
    UpDownSecond: TUpDown;
    EditSpeedFactor: TEdit;
    UpDownSpeedFactor: TUpDown;
    EditNormalSpeedFactor: TEdit;
    UpDownNormalSpeedFactor: TUpDown;
    CheckBoxEnable: TCheckBox;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure TimerDateTimeManagerFormTimer(Sender: TObject);
    procedure UpDownYearClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownMonthClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownDayClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownHourClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownMinuteClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownSecondClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
    procedure UpDownNormalSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
    procedure CheckBoxEnableClick(Sender: TObject);
    procedure EditYearChange(Sender: TObject);
    procedure EditMonthChange(Sender: TObject);
    procedure EditDayChange(Sender: TObject);
    procedure EditHourChange(Sender: TObject);
    procedure EditMinuteChange(Sender: TObject);
    procedure EditSecondChange(Sender: TObject);
    procedure EditSpeedFactorChange(Sender: TObject);
    procedure EditNormalSpeedFactorChange(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
  private
    FDateTimeManager: TXDateTimeManager;
  public
    procedure SetDateTimeManager(Value: TXDateTimeManager);
    procedure UpdateData;
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
  end;

procedure ReleaseDateTimeManagerForm;
function DateTimeManagerForm: TDateTimeManagerForm;

implementation

{$R *.dfm}

var
  vDateTimeManagerForm: TDateTimeManagerForm;

procedure ReleaseDateTimeManagerForm;
begin
  if vDateTimeManagerForm <> nil then
  begin
    vDateTimeManagerForm.Free;
    vDateTimeManagerForm := nil;
  end;
end;

function DateTimeManagerForm: TDateTimeManagerForm;
begin
  if vDateTimeManagerForm = nil then
    vDateTimeManagerForm := TDateTimeManagerForm.Create(nil);
  Result := vDateTimeManagerForm;
end;

procedure TDateTimeManagerForm.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
  UpdateData;
end;

procedure TDateTimeManagerForm.UpdateData;
begin
  if FDateTimeManager <> nil then
  begin
    UpDownYear.Position := FDateTimeManager.Year;
    UpDownMonth.Position := FDateTimeManager.Month;
    UpDownDay.Position := FDateTimeManager.Day;
    UpDownHour.Position := FDateTimeManager.Hour;
    UpDownMinute.Position := FDateTimeManager.Minute;
    UpDownSecond.Position := FDateTimeManager.Second;
    UpDownSpeedFactor.Position := Round(FDateTimeManager.SpeedFactor);
    UpDownNormalSpeedFactor.Position := Round(FDateTimeManager.NormalSpeedFactor);
    CheckBoxEnable.Checked := FDateTimeManager.Enabled;
  end;
end;

procedure TDateTimeManagerForm.TimerDateTimeManagerFormTimer(Sender: TObject);
begin
  UpdateData;
end;

procedure TDateTimeManagerForm.UpDownYearClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Year := UpDownYear.Position;
end;

procedure TDateTimeManagerForm.UpDownMonthClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Month := UpDownMonth.Position;
end;

procedure TDateTimeManagerForm.UpDownDayClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Day := UpDownDay.Position;
end;

procedure TDateTimeManagerForm.UpDownHourClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Hour := UpDownHour.Position;
end;

procedure TDateTimeManagerForm.UpDownMinuteClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Minute := UpDownMinute.Position;
end;

procedure TDateTimeManagerForm.UpDownSecondClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Second := UpDownSecond.Position;
end;

procedure TDateTimeManagerForm.UpDownSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.SpeedFactor := UpDownSpeedFactor.Position;
end;

procedure TDateTimeManagerForm.UpDownNormalSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.NormalSpeedFactor := UpDownNormalSpeedFactor.Position;
end;

procedure TDateTimeManagerForm.CheckBoxEnableClick(Sender: TObject);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.Enabled := CheckBoxEnable.Checked;
end;

procedure TDateTimeManagerForm.EditYearChange(Sender: TObject);
begin
  UpDownYearClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditMonthChange(Sender: TObject);
begin
  UpDownMonthClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditDayChange(Sender: TObject);
begin
  UpDownDayClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditHourChange(Sender: TObject);
begin
  UpDownHourClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditMinuteChange(Sender: TObject);
begin
  UpDownMinuteClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditSecondChange(Sender: TObject);
begin
  UpDownSecondClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditSpeedFactorChange(Sender: TObject);
begin
  UpDownSpeedFactorClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.EditNormalSpeedFactorChange(Sender: TObject);
begin
  UpDownNormalSpeedFactorClick(Sender, btNext);
end;

procedure TDateTimeManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if (FDateTimeManager <> nil) and OpenDialog1.Execute then
  begin
    FDateTimeManager.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TDateTimeManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if FDateTimeManager <> nil then
    FDateTimeManager.SaveToFile(FDateTimeManager.FileName);
end;

procedure TDateTimeManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FDateTimeManager <> nil) and SaveDialog1.Execute then
    FDateTimeManager.SaveToFile(SaveDialog1.FileName);
end;

initialization

finalization
  ReleaseDateTimeManagerForm;

end.
