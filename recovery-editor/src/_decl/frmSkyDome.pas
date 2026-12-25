unit frmSkyDome;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSkyDome;

type
  TSkyDomeForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    CheckBoxActive: TCheckBox;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    GroupBoxUpSkyDomeBand: TGroupBox;
    EditStartAngleUp: TEdit;
    EditStopAngleUp: TEdit;
    EditSlicesUp: TEdit;
    EditStacksUp: TEdit;
    LabelStartAngleUp: TLabel;
    LabelStopAngleUp: TLabel;
    LabelSlicesUp: TLabel;
    LabelStacksUp: TLabel;
    GroupBoxDownSkyDomeBand: TGroupBox;
    LabelStartAngleDown: TLabel;
    LabelStopAngleDown: TLabel;
    LabelSlicesDown: TLabel;
    LabelStacksDown: TLabel;
    EditStartAngleDown: TEdit;
    EditStopAngleDown: TEdit;
    EditSlicesDown: TEdit;
    EditStacksDown: TEdit;
    ButtonStars: TButton;
    ButtonMaterialLibrary: TButton;
    LabelStartAngleUVUp: TLabel;
    EditStartAngleUVUp: TEdit;
    LabelStopAngleUVUp: TLabel;
    EditStopAngleUVUp: TEdit;
    LabelStartAngleUVDown: TLabel;
    EditStartAngleUVDown: TEdit;
    LabelStopAngleUVDown: TLabel;
    EditStopAngleUVDown: TEdit;
    ComboBoxLibMaterial: TComboBox;
    EditScaleFactor: TEdit;
    ComboBoxCamInvarianceMode: TComboBox;
    EditFocalLength: TEdit;
    EditSceneScaleX: TEdit;
    EditSceneScaleY: TEdit;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure EditStartAngleUpChange(Sender: TObject);
    procedure EditStopAngleUpChange(Sender: TObject);
    procedure EditSlicesUpChange(Sender: TObject);
    procedure EditStacksUpChange(Sender: TObject);
    procedure ButtonStarsClick(Sender: TObject);
    procedure EditStartAngleDownChange(Sender: TObject);
    procedure EditStopAngleDownChange(Sender: TObject);
    procedure EditSlicesDownChange(Sender: TObject);
    procedure EditStacksDownChange(Sender: TObject);
    procedure ButtonMaterialLibraryClick(Sender: TObject);
    procedure EditStartAngleUVUpChange(Sender: TObject);
    procedure EditStopAngleUVUpChange(Sender: TObject);
    procedure EditStartAngleUVDownChange(Sender: TObject);
    procedure EditStopAngleUVDownChange(Sender: TObject);
    procedure ComboBoxLibMaterialChange(Sender: TObject);
    procedure EditScaleFactorDblClick(Sender: TObject);
    procedure ComboBoxCamInvarianceModeChange(Sender: TObject);
    procedure EditFocalLengthChange(Sender: TObject);
    procedure EditSceneScaleXChange(Sender: TObject);
    procedure EditSceneScaleYChange(Sender: TObject);
  private
    FSkyDome: TXSkyDome;
    procedure SetSkyDome(Value: TXSkyDome);
    procedure UpdateData;
  public
    property SkyDome: TXSkyDome read FSkyDome write SetSkyDome;
  end;

var
  vSkyDomeForm: TSkyDomeForm;

function SkyDomeForm: TSkyDomeForm;
procedure ReleaseSkyDomeForm;

implementation

procedure TSkyDomeForm.ButtonOpenClick(Sender: TObject); {@006E331C}
begin
end;

procedure TSkyDomeForm.ButtonSaveClick(Sender: TObject); {@006E3390}
begin
end;

procedure TSkyDomeForm.ButtonSaveAsClick(Sender: TObject); {@006E33AC}
begin
end;

procedure TSkyDomeForm.CheckBoxVisibleClick(Sender: TObject); {@006E3418}
begin
end;

procedure TSkyDomeForm.CheckBoxActiveClick(Sender: TObject); {@006E3440}
begin
end;

procedure TSkyDomeForm.EditStartAngleUpChange(Sender: TObject); {@006E3468}
begin
end;

procedure TSkyDomeForm.EditStopAngleUpChange(Sender: TObject); {@006E34DC}
begin
end;

procedure TSkyDomeForm.EditSlicesUpChange(Sender: TObject); {@006E3554}
begin
end;

procedure TSkyDomeForm.EditStacksUpChange(Sender: TObject); {@006E35C0}
begin
end;

procedure TSkyDomeForm.ButtonStarsClick(Sender: TObject); {@006E362C}
begin
end;

procedure TSkyDomeForm.EditStartAngleDownChange(Sender: TObject); {@006E365C}
begin
end;

procedure TSkyDomeForm.EditStopAngleDownChange(Sender: TObject); {@006E36D0}
begin
end;

procedure TSkyDomeForm.EditSlicesDownChange(Sender: TObject); {@006E3744}
begin
end;

procedure TSkyDomeForm.EditStacksDownChange(Sender: TObject); {@006E37B0}
begin
end;

procedure TSkyDomeForm.ButtonMaterialLibraryClick(Sender: TObject); {@006E381C}
begin
end;

procedure TSkyDomeForm.EditStartAngleUVUpChange(Sender: TObject); {@006E3850}
begin
end;

procedure TSkyDomeForm.EditStopAngleUVUpChange(Sender: TObject); {@006E38C4}
begin
end;

procedure TSkyDomeForm.EditStartAngleUVDownChange(Sender: TObject); {@006E3938}
begin
end;

procedure TSkyDomeForm.EditStopAngleUVDownChange(Sender: TObject); {@006E39AC}
begin
end;

procedure TSkyDomeForm.ComboBoxLibMaterialChange(Sender: TObject); {@006E3A20}
begin
end;

procedure TSkyDomeForm.EditScaleFactorDblClick(Sender: TObject); {@006E3A80}
begin
end;

procedure TSkyDomeForm.ComboBoxCamInvarianceModeChange(Sender: TObject); {@006E3B80}
begin
end;

procedure TSkyDomeForm.EditFocalLengthChange(Sender: TObject); {@006E3BA8}
begin
end;

procedure TSkyDomeForm.EditSceneScaleXChange(Sender: TObject); {@006E3C14}
begin
end;

procedure TSkyDomeForm.EditSceneScaleYChange(Sender: TObject); {@006E3C80}
begin
end;

procedure TSkyDomeForm.SetSkyDome(Value: TXSkyDome); {@006E2EFC}
begin
end;

procedure TSkyDomeForm.UpdateData; {@006E2F10}
begin
end;

function SkyDomeForm: TSkyDomeForm; {@006E2ED8}
begin
end;

procedure ReleaseSkyDomeForm; {@006E2EBC}
begin
end;

end.
