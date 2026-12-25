unit frmParticleItem;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls,
  XMaterialLibraryInterface, XSedimentInterface;

type
  TParticleItemForm = class(TForm)
    EditName: TEdit;
    LabelName: TLabel;
    EditWidth: TEdit;
    LabelWidth: TLabel;
    EditHeight: TEdit;
    LabelHeight: TLabel;
    EditAlphaChannel: TEdit;
    LabelAlphaChannel: TLabel;
    CheckBoxNoZWrite: TCheckBox;
    CheckBoxMirrorU: TCheckBox;
    CheckBoxMirrorV: TCheckBox;
    CheckBoxWindInteraction: TCheckBox;
    CheckBoxWeatherInteraction: TCheckBox;
    EditRotation: TEdit;
    LabelRotation: TLabel;
    EditRotationSpeed: TEdit;
    LabelRotationSpeed: TLabel;
    LabelSpiralRotatingRadius: TLabel;
    EditSpiralRotatingRadius: TEdit;
    EditSpiralRotatingSpeed: TEdit;
    LabelSpiralRotatingSpeed: TLabel;
    LabelWeatherStart: TLabel;
    EditWeatherStart: TEdit;
    UpDownWeatherStart: TUpDown;
    LabelWeatherEnd: TLabel;
    EditWeatherEnd: TEdit;
    UpDownWeatherEnd: TUpDown;
    LabelMonthStart: TLabel;
    EditMonthStart: TEdit;
    UpDownMonthStart: TUpDown;
    LabelMonthEnd: TLabel;
    EditMonthEnd: TEdit;
    UpDownMonthEnd: TUpDown;
    LabelSpeed: TLabel;
    EditSpeed: TEdit;
    LabelCount: TLabel;
    EditCount: TEdit;
    UpDownCount: TUpDown;
    LabelCreatingCubeStart: TLabel;
    EditCreatingCubeStart: TEdit;
    ButtonCreatingCubeStart: TButton;
    LabelCreatingCubeEnd: TLabel;
    EditCreatingCubeEnd: TEdit;
    ButtonCreatingCubeEnd: TButton;
    LabelMoveDirection: TLabel;
    EditMoveDirection: TEdit;
    ButtonMoveDirection: TButton;
    LabelCurrentDirection: TLabel;
    EditCurrentDirection: TEdit;
    ButtonCurrentDirection: TButton;
    ComboBoxLibMaterialName: TComboBox;
    LabelLibMaterialName: TLabel;
    LabelBillboardType: TLabel;
    ComboBoxBillboardType: TComboBox;
    LabelCameraSpeedFactor: TLabel;
    EditCameraSpeedFactor: TEdit;
    procedure EditNameChange(Sender: TObject);
    procedure ComboBoxLibMaterialNameChange(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditAlphaChannelChange(Sender: TObject);
    procedure CheckBoxNoZWriteClick(Sender: TObject);
    procedure CheckBoxMirrorUClick(Sender: TObject);
    procedure CheckBoxMirrorVClick(Sender: TObject);
    procedure CheckBoxWindInteractionClick(Sender: TObject);
    procedure CheckBoxWeatherInteractionClick(Sender: TObject);
    procedure EditRotationChange(Sender: TObject);
    procedure EditRotationSpeedChange(Sender: TObject);
    procedure EditSpiralRotatingRadiusChange(Sender: TObject);
    procedure EditSpiralRotatingSpeedChange(Sender: TObject);
    procedure ComboBoxBillboardTypeChange(Sender: TObject);
    procedure EditWeatherStartChange(Sender: TObject);
    procedure EditWeatherEndChange(Sender: TObject);
    procedure EditMonthStartChange(Sender: TObject);
    procedure EditMonthEndChange(Sender: TObject);
    procedure EditSpeedChange(Sender: TObject);
    procedure EditCountChange(Sender: TObject);
    procedure ButtonCreatingCubeStartClick(Sender: TObject);
    procedure ButtonCreatingCubeEndClick(Sender: TObject);
    procedure ButtonMoveDirectionClick(Sender: TObject);
    procedure ButtonCurrentDirectionClick(Sender: TObject);
    procedure EditCameraSpeedFactorChange(Sender: TObject);
  private
    FParticleItem: TXParticleItem;
    FMaterialLibraryInterface: TXMaterialLibraryInterface;
  public
    procedure SetParticleItem(AParticleItem: TXParticleItem);
    procedure SetMaterialLibraryInterface(AMaterialLibraryInterface: TXMaterialLibraryInterface);
    procedure UpdateData;
  end;

procedure ReleaseParticleItemForm;
function ParticleItemForm: TParticleItemForm;

implementation

procedure TParticleItemForm.EditNameChange(Sender: TObject); {@006F4CB8}
begin
end;

procedure TParticleItemForm.ComboBoxLibMaterialNameChange(Sender: TObject); {@006F4D28}
begin
end;

procedure TParticleItemForm.EditWidthChange(Sender: TObject); {@006F4D9C}
begin
end;

procedure TParticleItemForm.EditHeightChange(Sender: TObject); {@006F4E0C}
begin
end;

procedure TParticleItemForm.EditAlphaChannelChange(Sender: TObject); {@006F4E7C}
begin
end;

procedure TParticleItemForm.CheckBoxNoZWriteClick(Sender: TObject); {@006F4EEC}
begin
end;

procedure TParticleItemForm.CheckBoxMirrorUClick(Sender: TObject); {@006F4F14}
begin
end;

procedure TParticleItemForm.CheckBoxMirrorVClick(Sender: TObject); {@006F4F3C}
begin
end;

procedure TParticleItemForm.CheckBoxWindInteractionClick(Sender: TObject); {@006F4F64}
begin
end;

procedure TParticleItemForm.CheckBoxWeatherInteractionClick(Sender: TObject); {@006F4F8C}
begin
end;

procedure TParticleItemForm.EditRotationChange(Sender: TObject); {@006F4FB4}
begin
end;

procedure TParticleItemForm.EditRotationSpeedChange(Sender: TObject); {@006F5024}
begin
end;

procedure TParticleItemForm.EditSpiralRotatingRadiusChange(Sender: TObject); {@006F5094}
begin
end;

procedure TParticleItemForm.EditSpiralRotatingSpeedChange(Sender: TObject); {@006F5104}
begin
end;

procedure TParticleItemForm.ComboBoxBillboardTypeChange(Sender: TObject); {@006F5174}
begin
end;

procedure TParticleItemForm.EditWeatherStartChange(Sender: TObject); {@006F51BC}
begin
end;

procedure TParticleItemForm.EditWeatherEndChange(Sender: TObject); {@006F51E0}
begin
end;

procedure TParticleItemForm.EditMonthStartChange(Sender: TObject); {@006F5204}
begin
end;

procedure TParticleItemForm.EditMonthEndChange(Sender: TObject); {@006F5228}
begin
end;

procedure TParticleItemForm.EditSpeedChange(Sender: TObject); {@006F524C}
begin
end;

procedure TParticleItemForm.EditCountChange(Sender: TObject); {@006F52BC}
begin
end;

procedure TParticleItemForm.ButtonCreatingCubeStartClick(Sender: TObject); {@006F52E4}
begin
end;

procedure TParticleItemForm.ButtonCreatingCubeEndClick(Sender: TObject); {@006F536C}
begin
end;

procedure TParticleItemForm.ButtonMoveDirectionClick(Sender: TObject); {@006F53F4}
begin
end;

procedure TParticleItemForm.ButtonCurrentDirectionClick(Sender: TObject); {@006F547C}
begin
end;

procedure TParticleItemForm.EditCameraSpeedFactorChange(Sender: TObject); {@006F5508}
begin
end;

procedure TParticleItemForm.SetParticleItem(AParticleItem: TXParticleItem); {@006F4894}
begin
end;

procedure TParticleItemForm.SetMaterialLibraryInterface(AMaterialLibraryInterface: TXMaterialLibraryInterface); {@006F48A0}
begin
end;

procedure TParticleItemForm.UpdateData; {@006F48AC}
begin
end;

procedure ReleaseParticleItemForm; {@006F4854}
begin
end;

function ParticleItemForm: TParticleItemForm; {@006F4870}
begin
end;

end.
