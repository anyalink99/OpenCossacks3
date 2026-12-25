unit frmDateTimeManager;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TDateTimeManagerForm.TimerDateTimeManagerFormTimer(Sender: TObject); {@006E50D4}
begin
end;

procedure TDateTimeManagerForm.UpDownYearClick(Sender: TObject; Button: TUDBtnType); {@006E50DC}
begin
end;

procedure TDateTimeManagerForm.UpDownMonthClick(Sender: TObject; Button: TUDBtnType); {@006E5104}
begin
end;

procedure TDateTimeManagerForm.UpDownDayClick(Sender: TObject; Button: TUDBtnType); {@006E512C}
begin
end;

procedure TDateTimeManagerForm.UpDownHourClick(Sender: TObject; Button: TUDBtnType); {@006E5154}
begin
end;

procedure TDateTimeManagerForm.UpDownMinuteClick(Sender: TObject; Button: TUDBtnType); {@006E517C}
begin
end;

procedure TDateTimeManagerForm.UpDownSecondClick(Sender: TObject; Button: TUDBtnType); {@006E51A4}
begin
end;

procedure TDateTimeManagerForm.UpDownSpeedFactorClick(Sender: TObject; Button: TUDBtnType); {@006E51CC}
begin
end;

procedure TDateTimeManagerForm.UpDownNormalSpeedFactorClick(Sender: TObject; Button: TUDBtnType); {@006E5200}
begin
end;

procedure TDateTimeManagerForm.CheckBoxEnableClick(Sender: TObject); {@006E5234}
begin
end;

procedure TDateTimeManagerForm.EditYearChange(Sender: TObject); {@006E525C}
begin
end;

procedure TDateTimeManagerForm.EditMonthChange(Sender: TObject); {@006E5264}
begin
end;

procedure TDateTimeManagerForm.EditDayChange(Sender: TObject); {@006E526C}
begin
end;

procedure TDateTimeManagerForm.EditHourChange(Sender: TObject); {@006E5274}
begin
end;

procedure TDateTimeManagerForm.EditMinuteChange(Sender: TObject); {@006E527C}
begin
end;

procedure TDateTimeManagerForm.EditSecondChange(Sender: TObject); {@006E5284}
begin
end;

procedure TDateTimeManagerForm.EditSpeedFactorChange(Sender: TObject); {@006E528C}
begin
end;

procedure TDateTimeManagerForm.EditNormalSpeedFactorChange(Sender: TObject); {@006E5294}
begin
end;

procedure TDateTimeManagerForm.ButtonOpenClick(Sender: TObject); {@006E529C}
begin
end;

procedure TDateTimeManagerForm.ButtonSaveClick(Sender: TObject); {@006E5310}
begin
end;

procedure TDateTimeManagerForm.ButtonSaveAsClick(Sender: TObject); {@006E5328}
begin
end;

procedure TDateTimeManagerForm.SetDateTimeManager(Value: TXDateTimeManager); {@006E4FD4}
begin
end;

procedure TDateTimeManagerForm.UpdateData; {@006E4FE0}
begin
end;

procedure ReleaseDateTimeManagerForm; {@006E4F94}
begin
end;

function DateTimeManagerForm: TDateTimeManagerForm; {@006E4FB0}
begin
end;

end.
