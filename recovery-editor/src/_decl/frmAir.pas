unit frmAir;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, XAir;

type
  TAirForm = class(TForm)
    TimerActive: TTimer;
    CheckBoxActive: TCheckBox;
    GroupBoxWeather: TGroupBox;
    LabelWeather: TLabel;
    LabelWeatherTarget: TLabel;
    LabelWeatherIntervalTarget: TLabel;
    UpDownWeather: TUpDown;
    EditWeather: TEdit;
    CheckBoxWeatherRandom: TCheckBox;
    EditWeatherTarget: TEdit;
    UpDownWeatherTarget: TUpDown;
    EditWeatherIntervalTarget: TEdit;
    UpDownWeatherIntervalTarget: TUpDown;
    GroupBoxWind: TGroupBox;
    Label1: TLabel;
    EditWindVector: TEdit;
    ButtonWindVector: TButton;
    LabelWindVectorTarget: TLabel;
    EditWindVectorTarget: TEdit;
    ButtonWindVectorTarget: TButton;
    UpDownWindIntervalTarget: TUpDown;
    EditWindIntervalTarget: TEdit;
    LabelWindIntervalTarget: TLabel;
    CheckBoxWindRandom: TCheckBox;
    OpenDialog1: TOpenDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog1: TSaveDialog;
    LabelRandomStart: TLabel;
    EditRandomStart: TEdit;
    UpDownRandomStart: TUpDown;
    UpDownRandomEnd: TUpDown;
    EditRandomEnd: TEdit;
    LabelRandomEnd: TLabel;
    procedure TimerActiveTimer(Sender: TObject);
    procedure EditWeatherChange(Sender: TObject);
    procedure CheckBoxWeatherRandomClick(Sender: TObject);
    procedure EditWeatherTargetChange(Sender: TObject);
    procedure EditWeatherIntervalTargetChange(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonWindVectorClick(Sender: TObject);
    procedure ButtonWindVectorTargetClick(Sender: TObject);
    procedure EditWindIntervalTargetChange(Sender: TObject);
    procedure CheckBoxWindRandomClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure EditRandomStartChange(Sender: TObject);
    procedure EditRandomEndChange(Sender: TObject);
  private
    FAir: TXAir;
    procedure SetAir(Value: TXAir);
    procedure UpdateData;
  public
    property Air: TXAir read FAir write SetAir;
  end;

var
  vAirForm: TAirForm;

function AirForm: TAirForm;
procedure ReleaseAirForm;

implementation

procedure TAirForm.TimerActiveTimer(Sender: TObject); {@006E4630}
begin
end;

procedure TAirForm.EditWeatherChange(Sender: TObject); {@006E4638}
begin
end;

procedure TAirForm.CheckBoxWeatherRandomClick(Sender: TObject); {@006E46B0}
begin
end;

procedure TAirForm.EditWeatherTargetChange(Sender: TObject); {@006E4660}
begin
end;

procedure TAirForm.EditWeatherIntervalTargetChange(Sender: TObject); {@006E4688}
begin
end;

procedure TAirForm.CheckBoxActiveClick(Sender: TObject); {@006E46D8}
begin
end;

procedure TAirForm.ButtonWindVectorClick(Sender: TObject); {@006E4700}
begin
end;

procedure TAirForm.ButtonWindVectorTargetClick(Sender: TObject); {@006E4758}
begin
end;

procedure TAirForm.EditWindIntervalTargetChange(Sender: TObject); {@006E47B0}
begin
end;

procedure TAirForm.CheckBoxWindRandomClick(Sender: TObject); {@006E47D8}
begin
end;

procedure TAirForm.ButtonOpenClick(Sender: TObject); {@006E4800}
begin
end;

procedure TAirForm.ButtonSaveClick(Sender: TObject); {@006E4874}
begin
end;

procedure TAirForm.ButtonSaveAsClick(Sender: TObject); {@006E488C}
begin
end;

procedure TAirForm.EditRandomStartChange(Sender: TObject); {@006E48F8}
begin
end;

procedure TAirForm.EditRandomEndChange(Sender: TObject); {@006E4920}
begin
end;

procedure TAirForm.SetAir(Value: TXAir); {@006E43E0}
begin
end;

procedure TAirForm.UpdateData; {@006E43EC}
begin
end;

function AirForm: TAirForm; {@006E43BC}
begin
end;

procedure ReleaseAirForm; {@006E43A0}
begin
end;

end.
