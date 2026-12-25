unit frmMoon;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, OSWLensFlare,
  XEnvironment;

type
  TMoonForm = class(TForm)
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    LabelSize: TLabel;
    LabelSeed: TLabel;
    EditSize: TEdit;
    UpDownSize: TUpDown;
    EditSeed: TEdit;
    UpDownSeed: TUpDown;
    UpDownNumSecs: TUpDown;
    EditNumSecs: TEdit;
    LabelNumSecs: TLabel;
    CheckBoxAutoZTest: TCheckBox;
    CheckBoxVisible: TCheckBox;
    CheckBox1: TCheckBox;
    CheckBoxActive: TCheckBox;
    GroupBoxMoonTime: TGroupBox;
    LabelSunriseHour: TLabel;
    LabelDawnHour: TLabel;
    EditSunriseHour: TEdit;
    UpDownSunriseHour: TUpDown;
    UpDownDawnHour: TUpDown;
    EditDawnHour: TEdit;
    LabelImgGlow: TLabel;
    LabelImgRays: TLabel;
    LabelImgRing: TLabel;
    LabelImgSecondaries: TLabel;
    ButtonImgRing: TButton;
    ButtonImgSecondaries: TButton;
    ButtonImgGlow: TButton;
    ButtonImgRays: TButton;
    PageControl1: TPageControl;
    TabSheetImgGlow: TTabSheet;
    TabSheetImgRays: TTabSheet;
    TabSheetImgRing: TTabSheet;
    TabSheetImgSecondaries: TTabSheet;
    EditZOffset: TEdit;
    LabelZOffset: TLabel;
    EditAngle: TEdit;
    LabelAngle: TLabel;
    UpDownAngle: TUpDown;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxAutoZTestClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure EditSizeChange(Sender: TObject);
    procedure EditSeedChange(Sender: TObject);
    procedure EditNumSecsChange(Sender: TObject);
    procedure EditSunriseHourChange(Sender: TObject);
    procedure EditDawnHourChange(Sender: TObject);
    procedure ButtonImgGlowClick(Sender: TObject);
    procedure ButtonImgRaysClick(Sender: TObject);
    procedure ButtonImgRingClick(Sender: TObject);
    procedure ButtonImgSecondariesClick(Sender: TObject);
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure EditAngleChange(Sender: TObject);
    procedure EditZOffsetChange(Sender: TObject);
  private
    FMoon: TOSWTextureLensFlare;
    FEnvironment: TXEnvironment;
    procedure SetMoon(Value: TOSWTextureLensFlare);
    procedure SetEnvironment(Value: TXEnvironment);
    procedure UpdateData;
  public
    property Moon: TOSWTextureLensFlare read FMoon write SetMoon;
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

var
  vMoonForm: TMoonForm;

function MoonForm: TMoonForm;
procedure ReleaseMoonForm;

implementation

procedure TMoonForm.ButtonOpenClick(Sender: TObject); {@006E1BC4}
begin
end;

procedure TMoonForm.ButtonSaveClick(Sender: TObject); {@006E1C38}
begin
end;

procedure TMoonForm.ButtonSaveAsClick(Sender: TObject); {@006E1C54}
begin
end;

procedure TMoonForm.CheckBoxAutoZTestClick(Sender: TObject); {@006E1CC0}
begin
end;

procedure TMoonForm.CheckBoxVisibleClick(Sender: TObject); {@006E1CE8}
begin
end;

procedure TMoonForm.EditSizeChange(Sender: TObject); {@006E1D10}
begin
end;

procedure TMoonForm.EditSeedChange(Sender: TObject); {@006E1D38}
begin
end;

procedure TMoonForm.EditNumSecsChange(Sender: TObject); {@006E1D60}
begin
end;

procedure TMoonForm.EditSunriseHourChange(Sender: TObject); {@006E1D88}
begin
end;

procedure TMoonForm.EditDawnHourChange(Sender: TObject); {@006E1DB0}
begin
end;

procedure TMoonForm.ButtonImgGlowClick(Sender: TObject); {@006E1DD8}
begin
end;

procedure TMoonForm.ButtonImgRaysClick(Sender: TObject); {@006E1DF4}
begin
end;

procedure TMoonForm.ButtonImgRingClick(Sender: TObject); {@006E1E10}
begin
end;

procedure TMoonForm.ButtonImgSecondariesClick(Sender: TObject); {@006E1E2C}
begin
end;

procedure TMoonForm.PageControl1Changing(Sender: TObject; var AllowChange: Boolean); {@006E1E48}
begin
end;

procedure TMoonForm.EditAngleChange(Sender: TObject); {@006E1E4C}
begin
end;

procedure TMoonForm.EditZOffsetChange(Sender: TObject); {@006E1E7C}
begin
end;

procedure TMoonForm.SetMoon(Value: TOSWTextureLensFlare); {@006E1A74}
begin
end;

procedure TMoonForm.SetEnvironment(Value: TXEnvironment); {@006E1A84}
begin
end;

procedure TMoonForm.UpdateData; {@006E1A94}
begin
end;

function MoonForm: TMoonForm; {@006E1A50}
begin
end;

procedure ReleaseMoonForm; {@006E1A34}
begin
end;

end.
