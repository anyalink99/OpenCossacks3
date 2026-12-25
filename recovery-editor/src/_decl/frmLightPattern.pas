unit frmLightPattern;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls;

type
  TLightPatternForm = class(TForm)
    ComboBoxLightPattern: TComboBox;
    LabelLightPattern: TLabel;
    ButtonLoad: TButton;
    ButtonAdd: TButton;
    ButtonSetCurrToPattern: TButton;
    ButtonSave: TButton;
    CheckBoxBlend: TCheckBox;
    EditBlendInterval: TEdit;
    procedure FormShow(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ComboBoxLightPatternChange(Sender: TObject);
    procedure ButtonSetCurrToPatternClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
  private
    FProject: TObject;
    procedure UpdateData;
  published
    property Project: TObject read FProject write FProject;
  end;

var
  vLightPatternForm: TLightPatternForm;

function LightPatternForm: TLightPatternForm;
procedure ReleaseLightPatternForm;

implementation

procedure TLightPatternForm.FormShow(Sender: TObject); {@0073819C}
begin
end;

procedure TLightPatternForm.ButtonLoadClick(Sender: TObject); {@00738278}
begin
end;

procedure TLightPatternForm.ComboBoxLightPatternChange(Sender: TObject); {@007382E4}
begin
end;

procedure TLightPatternForm.ButtonSetCurrToPatternClick(Sender: TObject); {@007383FC}
begin
end;

procedure TLightPatternForm.ButtonAddClick(Sender: TObject); {@007384E0}
begin
end;

procedure TLightPatternForm.ButtonSaveClick(Sender: TObject); {@007385CC}
begin
end;

procedure TLightPatternForm.UpdateData; {@00738208}
begin
end;

function LightPatternForm: TLightPatternForm; {@00738178}
begin
end;

procedure ReleaseLightPatternForm;
begin
end;

end.
