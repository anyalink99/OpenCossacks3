unit frmEnvironment;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XEnvironment;

type
  TEnvironmentForm = class(TForm)
    ButtonDateTimeManager: TButton;
    ButtonColorTableInterface: TButton;
    ButtonSkyDome: TButton;
    ButtonAir: TButton;
    ButtonCloudsBlock: TButton;
    ButtonLightSourceManager: TButton;
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    ButtonLensFlare: TButton;
    SaveDialog1: TSaveDialog;
    ButtonSaveAs: TButton;
    ButtonSave: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    ButtonMoon: TButton;
    ButtonParticleCubeManager: TButton;
    procedure ButtonDateTimeManagerClick(Sender: TObject);
    procedure ButtonColorTableInterfaceClick(Sender: TObject);
    procedure ButtonSkyDomeClick(Sender: TObject);
    procedure ButtonAirClick(Sender: TObject);
    procedure ButtonCloudsBlockClick(Sender: TObject);
    procedure ButtonLightSourceManagerClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure ButtonLensFlareClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonMoonClick(Sender: TObject);
    procedure ButtonParticleCubeManagerClick(Sender: TObject);
  private
    FEnvironment: TXEnvironment;
    procedure SetEnvironment(Value: TXEnvironment);
    procedure UpdateData;
  public
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

var
  vEnvironmentForm: TEnvironmentForm;

function EnvironmentForm: TEnvironmentForm;
procedure ReleaseEnvironmentForm;

implementation

procedure TEnvironmentForm.ButtonDateTimeManagerClick(Sender: TObject); {@006F6CF4}
begin
end;

procedure TEnvironmentForm.ButtonColorTableInterfaceClick(Sender: TObject); {@006F6D24}
begin
end;

procedure TEnvironmentForm.ButtonSkyDomeClick(Sender: TObject); {@006F6D4C}
begin
end;

procedure TEnvironmentForm.ButtonAirClick(Sender: TObject); {@006F6D7C}
begin
end;

procedure TEnvironmentForm.ButtonCloudsBlockClick(Sender: TObject); {@006F6DAC}
begin
end;

procedure TEnvironmentForm.ButtonLightSourceManagerClick(Sender: TObject); {@006F6DDC}
begin
end;

procedure TEnvironmentForm.CheckBoxVisibleClick(Sender: TObject); {@006F6E60}
begin
end;

procedure TEnvironmentForm.CheckBoxActiveClick(Sender: TObject); {@006F6E88}
begin
end;

procedure TEnvironmentForm.ButtonLensFlareClick(Sender: TObject); {@006F6E0C}
begin
end;

procedure TEnvironmentForm.ButtonSaveClick(Sender: TObject); {@006F6EB0}
begin
end;

procedure TEnvironmentForm.ButtonSaveAsClick(Sender: TObject); {@006F6ECC}
begin
end;

procedure TEnvironmentForm.ButtonOpenClick(Sender: TObject); {@006F6F38}
begin
end;

procedure TEnvironmentForm.ButtonMoonClick(Sender: TObject); {@006F6FAC}
begin
end;

procedure TEnvironmentForm.ButtonParticleCubeManagerClick(Sender: TObject); {@006F6FEC}
begin
end;

procedure TEnvironmentForm.SetEnvironment(Value: TXEnvironment); {@006F6CA8}
begin
end;

procedure TEnvironmentForm.UpdateData; {@006F6CB4}
begin
end;

function EnvironmentForm: TEnvironmentForm; {@006F6C68}
begin
end;

procedure ReleaseEnvironmentForm; {@006F6C8C}
begin
end;

end.
