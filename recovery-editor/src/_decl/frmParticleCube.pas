unit frmParticleCube;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XSedimentInterface;

type
  TParticleCubeForm = class(TForm)
    CheckBoxVisible: TCheckBox;
    LabelName: TLabel;
    EditName: TEdit;
    CheckBoxActive: TCheckBox;
    EditWidth: TEdit;
    EditHeight: TEdit;
    EditDepth: TEdit;
    LabelWidth: TLabel;
    LabelHeight: TLabel;
    LabelDepth: TLabel;
    CheckBoxAutoOffsetFromCamera: TCheckBox;
    ButtonPosition: TButton;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    GroupBoxParticleCollection: TGroupBox;
    ListBoxParticles: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonEdit: TButton;
    ButtonSave: TButton;
    ButtonSaveAs: TButton;
    ButtonOpen: TButton;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    procedure EditNameChange(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxActiveClick(Sender: TObject);
    procedure EditWidthChange(Sender: TObject);
    procedure EditHeightChange(Sender: TObject);
    procedure EditDepthChange(Sender: TObject);
    procedure CheckBoxAutoOffsetFromCameraClick(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonSaveAsClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxParticlesDblClick(Sender: TObject);
  private
    FParticleCube: TXParticleCube;
  public
    procedure SetParticleCube(AParticleCube: TXParticleCube);
    procedure UpdateData;
  end;

procedure ReleaseParticleCubeForm;
function ParticleCubeForm: TParticleCubeForm;

implementation

procedure TParticleCubeForm.EditNameChange(Sender: TObject); {@006F5CA8}
begin
end;

procedure TParticleCubeForm.CheckBoxVisibleClick(Sender: TObject); {@006F5D14}
begin
end;

procedure TParticleCubeForm.CheckBoxActiveClick(Sender: TObject); {@006F5D3C}
begin
end;

procedure TParticleCubeForm.EditWidthChange(Sender: TObject); {@006F5D64}
begin
end;

procedure TParticleCubeForm.EditHeightChange(Sender: TObject); {@006F5DDC}
begin
end;

procedure TParticleCubeForm.EditDepthChange(Sender: TObject); {@006F5E54}
begin
end;

procedure TParticleCubeForm.CheckBoxAutoOffsetFromCameraClick(Sender: TObject); {@006F5ECC}
begin
end;

procedure TParticleCubeForm.ButtonPositionClick(Sender: TObject); {@006F5EF4}
begin
end;

procedure TParticleCubeForm.ButtonAddClick(Sender: TObject); {@006F5FA0}
begin
end;

procedure TParticleCubeForm.ButtonRemoveClick(Sender: TObject); {@006F5FC4}
begin
end;

procedure TParticleCubeForm.ButtonSaveClick(Sender: TObject); {@006F600C}
begin
end;

procedure TParticleCubeForm.ButtonSaveAsClick(Sender: TObject); {@006F6034}
begin
end;

procedure TParticleCubeForm.ButtonOpenClick(Sender: TObject); {@006F60A8}
begin
end;

procedure TParticleCubeForm.ButtonEditClick(Sender: TObject); {@006F6120}
begin
end;

procedure TParticleCubeForm.ListBoxParticlesDblClick(Sender: TObject); {@006F6190}
begin
end;

procedure TParticleCubeForm.SetParticleCube(AParticleCube: TXParticleCube); {@006F5AF0}
begin
end;

procedure TParticleCubeForm.UpdateData; {@006F5AFC}
begin
end;

procedure ReleaseParticleCubeForm; {@006F5AB0}
begin
end;

function ParticleCubeForm: TParticleCubeForm; {@006F5ACC}
begin
end;

end.
