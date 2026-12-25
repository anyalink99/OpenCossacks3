unit frmRestartProperties;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, XProject;

type
  TFormRestartProperties = class(TForm)
    CheckBoxMainProperty: TCheckBox;
    CheckBoxDebugProperty: TCheckBox;
    CheckBoxDesignProperty: TCheckBox;
    CheckBoxStringProperty: TCheckBox;
    CheckBoxCollisionMaskProperty: TCheckBox;
    CheckBoxCollisionMeshProperty: TCheckBox;
    CheckBoxActorProperty: TCheckBox;
    CheckBoxMaterialProperty: TCheckBox;
    CheckBoxStateMachineProperty: TCheckBox;
    CheckBoxMiniMapProperty: TCheckBox;
    CheckBoxInterfaceIconProperty: TCheckBox;
    CheckBoxMoveProperty: TCheckBox;
    CheckBoxRotateProperty: TCheckBox;
    CheckBoxSoundProperty: TCheckBox;
    CheckBoxPFXProperty: TCheckBox;
    CheckBoxFrameAnimationProperty: TCheckBox;
    CheckBoxScaleProperty: TCheckBox;
    CheckBoxDirectionUpProperty: TCheckBox;
    CheckBoxDispersitionProperty: TCheckBox;
    CheckBoxOffsetProperty: TCheckBox;
    CheckBoxAutoChildrenProperty: TCheckBox;
    CheckBoxSelectionProperty: TCheckBox;
    CheckBoxDecalProperty: TCheckBox;
    CheckBoxCmdsProperty: TCheckBox;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Bevel4: TBevel;
    Bevel5: TBevel;
    ButtonRestartSelected: TButton;
    ButtonSetRunProperties: TButton;
    EditVariation: TEdit;
    ButtonMaterialVariationIndex: TButton;
    ButtonActorVariationIndex: TButton;
    procedure ButtonRestartSelectedClick(Sender: TObject);
    procedure ButtonSetRunPropertiesClick(Sender: TObject);
    procedure ButtonMaterialVariationIndexClick(Sender: TObject);
    procedure ButtonActorVariationIndexClick(Sender: TObject);
  private
    FProject: TXProject;
  public
    destructor Destroy; override;
    property Project: TXProject read FProject write FProject;
  end;

function FormRestartProperties: TFormRestartProperties;

implementation

procedure TFormRestartProperties.ButtonRestartSelectedClick(Sender: TObject); {@00733B50}
begin
end;

procedure TFormRestartProperties.ButtonSetRunPropertiesClick(Sender: TObject); {@00733F20}
begin
end;

procedure TFormRestartProperties.ButtonMaterialVariationIndexClick(Sender: TObject); {@00733FE0}
begin
end;

procedure TFormRestartProperties.ButtonActorVariationIndexClick(Sender: TObject); {@007340BC}
begin
end;

destructor TFormRestartProperties.Destroy; {@00733B1C}
begin
end;

function FormRestartProperties: TFormRestartProperties; {@00733AF8}
begin
end;

end.
