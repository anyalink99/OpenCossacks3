unit frmLightSourceManager;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XLightSourceManager;

type
  TLightSourceManagerForm = class(TForm)
    OpenDialog: TOpenDialog;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    SaveDialog: TSaveDialog;
    LabelLightStyle: TLabel;
    LabelConstAttenuation: TLabel;
    LabelQuadraticAttenuation: TLabel;
    LabelSpotCutOff: TLabel;
    LabelSpotExponent: TLabel;
    ListBoxLights: TListBox;
    ComboBoxLightStyle: TComboBox;
    GroupBoxAmbient: TGroupBox;
    LabelRAmbient: TLabel;
    LabelGAmbient: TLabel;
    LabelBAmbient: TLabel;
    LabelAAmbient: TLabel;
    EditRAmbient: TEdit;
    UpDownRAmbient: TUpDown;
    EditGAmbient: TEdit;
    UpDownGAmbient: TUpDown;
    EditBAmbient: TEdit;
    UpDownBAmbient: TUpDown;
    EditAAmbient: TEdit;
    UpDownAAmbient: TUpDown;
    GroupBoxDiffuse: TGroupBox;
    LabelRDiffuse: TLabel;
    LabelGDiffuse: TLabel;
    LabelBDiffuse: TLabel;
    LabelADiffuse: TLabel;
    EditRDiffuse: TEdit;
    UpDownRDiffuse: TUpDown;
    EditGDiffuse: TEdit;
    UpDownGDiffuse: TUpDown;
    EditBDiffuse: TEdit;
    UpDownBDiffuse: TUpDown;
    EditADiffuse: TEdit;
    UpDownADiffuse: TUpDown;
    GroupBoxSpecular: TGroupBox;
    LabelRSpecular: TLabel;
    LabelGSpecular: TLabel;
    LabelBSpecular: TLabel;
    LabelASpecular: TLabel;
    EditRSpecular: TEdit;
    UpDownRSpecular: TUpDown;
    EditGSpecular: TEdit;
    UpDownGSpecular: TUpDown;
    EditBSpecular: TEdit;
    UpDownBSpecular: TUpDown;
    EditASpecular: TEdit;
    UpDownASpecular: TUpDown;
    CheckBoxShining: TCheckBox;
    GroupBoxPosition: TGroupBox;
    LabelPositionX: TLabel;
    LabelPositionY: TLabel;
    LabelPositionZ: TLabel;
    LabelPositionW: TLabel;
    EditPositionX: TEdit;
    EditPositionY: TEdit;
    EditPositionZ: TEdit;
    EditPositionW: TEdit;
    GroupBoxDirection: TGroupBox;
    LabelSpotDirectionX: TLabel;
    LabelSpotDirectionY: TLabel;
    LabelSpotDirectionZ: TLabel;
    LabelSpotDirectionW: TLabel;
    EditSpotDirectionX: TEdit;
    EditSpotDirectionY: TEdit;
    EditSpotDirectionZ: TEdit;
    EditSpotDirectionW: TEdit;
    EditConstAttenuation: TEdit;
    EditQuadraticAttenuation: TEdit;
    EditSpotCutOff: TEdit;
    EditSpotExponent: TEdit;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    CheckBoxAttached: TCheckBox;
    CheckBoxMainLight: TCheckBox;
    CheckBoxShadowLight: TCheckBox;
    CheckBoxLensFlareLight: TCheckBox;
    CheckBoxMoonLight: TCheckBox;
    ButtonPositionCamera: TButton;
    ButtonPositionShadow: TButton;
    ButtonPostionLensFlare: TButton;
    ButtonPositionMoon: TButton;
    ButtonSpotDirectionCamera: TButton;
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ListBoxLightsClick(Sender: TObject);
    procedure EditRAmbientChange(Sender: TObject);
    procedure EditGAmbientChange(Sender: TObject);
    procedure EditBAmbientChange(Sender: TObject);
    procedure EditAAmbientChange(Sender: TObject);
    procedure EditRDiffuseChange(Sender: TObject);
    procedure EditGDiffuseChange(Sender: TObject);
    procedure EditBDiffuseChange(Sender: TObject);
    procedure EditADiffuseChange(Sender: TObject);
    procedure EditRSpecularChange(Sender: TObject);
    procedure EditGSpecularChange(Sender: TObject);
    procedure EditBSpecularChange(Sender: TObject);
    procedure EditASpecularChange(Sender: TObject);
    procedure EditPositionXChange(Sender: TObject);
    procedure EditPositionYChange(Sender: TObject);
    procedure EditPositionZChange(Sender: TObject);
    procedure EditPositionWChange(Sender: TObject);
    procedure EditSpotDirectionXChange(Sender: TObject);
    procedure EditSpotDirectionYChange(Sender: TObject);
    procedure EditSpotDirectionZChange(Sender: TObject);
    procedure EditSpotDirectionWChange(Sender: TObject);
    procedure CheckBoxShiningClick(Sender: TObject);
    procedure EditConstAttenuationChange(Sender: TObject);
    procedure EditQuadraticAttenuationChange(Sender: TObject);
    procedure EditSpotCutOffChange(Sender: TObject);
    procedure EditSpotExponentChange(Sender: TObject);
    procedure ComboBoxLightStyleChange(Sender: TObject);
    procedure CheckBoxAttachedClick(Sender: TObject);
    procedure CheckBoxMainLightClick(Sender: TObject);
    procedure CheckBoxShadowLightClick(Sender: TObject);
    procedure CheckBoxLensFlareLightClick(Sender: TObject);
    procedure CheckBoxMoonLightClick(Sender: TObject);
    procedure ButtonPositionCameraClick(Sender: TObject);
    procedure ButtonPositionShadowClick(Sender: TObject);
    procedure ButtonPostionLensFlareClick(Sender: TObject);
    procedure ButtonPositionMoonClick(Sender: TObject);
    procedure ButtonSpotDirectionCameraClick(Sender: TObject);
  private
    FLightSourceManager: TXLightSourceManager;
    procedure SetLightSourceManager(Value: TXLightSourceManager);
  public
    procedure UpdateData;
    procedure UpdateList;
    property LightSourceManager: TXLightSourceManager read FLightSourceManager write SetLightSourceManager;
  end;

function LightSourceManagerForm: TLightSourceManagerForm;
procedure ReleaseLightSourceManagerForm;

implementation

procedure TLightSourceManagerForm.ButtonOpenClick(Sender: TObject); {@006EDD44}
begin
end;

procedure TLightSourceManagerForm.ButtonSaveClick(Sender: TObject); {@006EDDB8}
begin
end;

procedure TLightSourceManagerForm.ButtonSaveAsClick(Sender: TObject); {@006EDDD0}
begin
end;

procedure TLightSourceManagerForm.ButtonAddClick(Sender: TObject); {@006EDE3C}
begin
end;

procedure TLightSourceManagerForm.ButtonDeleteClick(Sender: TObject); {@006EDE58}
begin
end;

procedure TLightSourceManagerForm.ListBoxLightsClick(Sender: TObject); {@006EDE88}
begin
end;

procedure TLightSourceManagerForm.EditRAmbientChange(Sender: TObject); {@006EDE90}
begin
end;

procedure TLightSourceManagerForm.EditGAmbientChange(Sender: TObject); {@006EDF20}
begin
end;

procedure TLightSourceManagerForm.EditBAmbientChange(Sender: TObject); {@006EDFB4}
begin
end;

procedure TLightSourceManagerForm.EditAAmbientChange(Sender: TObject); {@006EE048}
begin
end;

procedure TLightSourceManagerForm.EditRDiffuseChange(Sender: TObject); {@006EE0DC}
begin
end;

procedure TLightSourceManagerForm.EditGDiffuseChange(Sender: TObject); {@006EE16C}
begin
end;

procedure TLightSourceManagerForm.EditBDiffuseChange(Sender: TObject); {@006EE200}
begin
end;

procedure TLightSourceManagerForm.EditADiffuseChange(Sender: TObject); {@006EE294}
begin
end;

procedure TLightSourceManagerForm.EditRSpecularChange(Sender: TObject); {@006EE328}
begin
end;

procedure TLightSourceManagerForm.EditGSpecularChange(Sender: TObject); {@006EE3B8}
begin
end;

procedure TLightSourceManagerForm.EditBSpecularChange(Sender: TObject); {@006EE44C}
begin
end;

procedure TLightSourceManagerForm.EditASpecularChange(Sender: TObject); {@006EE4E0}
begin
end;

procedure TLightSourceManagerForm.EditPositionXChange(Sender: TObject); {@006EE574}
begin
end;

procedure TLightSourceManagerForm.EditPositionYChange(Sender: TObject); {@006EE630}
begin
end;

procedure TLightSourceManagerForm.EditPositionZChange(Sender: TObject); {@006EE6F0}
begin
end;

procedure TLightSourceManagerForm.EditPositionWChange(Sender: TObject); {@006EE7B0}
begin
end;

procedure TLightSourceManagerForm.EditSpotDirectionXChange(Sender: TObject); {@006EE878}
begin
end;

procedure TLightSourceManagerForm.EditSpotDirectionYChange(Sender: TObject); {@006EE938}
begin
end;

procedure TLightSourceManagerForm.EditSpotDirectionZChange(Sender: TObject); {@006EE9FC}
begin
end;

procedure TLightSourceManagerForm.EditSpotDirectionWChange(Sender: TObject); {@006EEAC0}
begin
end;

procedure TLightSourceManagerForm.CheckBoxShiningClick(Sender: TObject); {@006EEB84}
begin
end;

procedure TLightSourceManagerForm.EditConstAttenuationChange(Sender: TObject); {@006EEBF8}
begin
end;

procedure TLightSourceManagerForm.EditQuadraticAttenuationChange(Sender: TObject); {@006EECB0}
begin
end;

procedure TLightSourceManagerForm.EditSpotCutOffChange(Sender: TObject); {@006EED68}
begin
end;

procedure TLightSourceManagerForm.EditSpotExponentChange(Sender: TObject); {@006EEE20}
begin
end;

procedure TLightSourceManagerForm.ComboBoxLightStyleChange(Sender: TObject); {@006EEED8}
begin
end;

procedure TLightSourceManagerForm.CheckBoxAttachedClick(Sender: TObject); {@006EEFAC}
begin
end;

procedure TLightSourceManagerForm.CheckBoxMainLightClick(Sender: TObject); {@006EEFD0}
begin
end;

procedure TLightSourceManagerForm.CheckBoxShadowLightClick(Sender: TObject); {@006EF04C}
begin
end;

procedure TLightSourceManagerForm.CheckBoxLensFlareLightClick(Sender: TObject); {@006EF0C8}
begin
end;

procedure TLightSourceManagerForm.CheckBoxMoonLightClick(Sender: TObject); {@006EF16C}
begin
end;

procedure TLightSourceManagerForm.ButtonPositionCameraClick(Sender: TObject); {@006EF210}
begin
end;

procedure TLightSourceManagerForm.ButtonPositionShadowClick(Sender: TObject); {@006EF2A0}
begin
end;

procedure TLightSourceManagerForm.ButtonPostionLensFlareClick(Sender: TObject); {@006EF32C}
begin
end;

procedure TLightSourceManagerForm.ButtonPositionMoonClick(Sender: TObject); {@006EF3C0}
begin
end;

procedure TLightSourceManagerForm.ButtonSpotDirectionCameraClick(Sender: TObject); {@006EF454}
begin
end;

procedure TLightSourceManagerForm.SetLightSourceManager(Value: TXLightSourceManager); {@006EC7E4}
begin
end;

procedure TLightSourceManagerForm.UpdateData; {@006EC7F0}
begin
end;

procedure TLightSourceManagerForm.UpdateList; {@006EDCAC}
begin
end;

function LightSourceManagerForm: TLightSourceManagerForm; {@006EC7C0}
begin
end;

procedure ReleaseLightSourceManagerForm; {@006EC7A4}
begin
end;

end.
