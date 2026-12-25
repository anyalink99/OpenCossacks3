unit frmCameraEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, OSWVectorTypes,
  XCamera;

type
  TCameraEditForm = class(TForm)
    ButtonOK: TButton;
    BevelCameraRestrict: TBevel;
    BevelButtonsPanel: TBevel;
    LabelRestrictLeftX: TLabel;
    EditRestrictLeftX: TEdit;
    LabelRestrictRightX: TLabel;
    LabelRestrictTopY: TLabel;
    LabelRestrictBottomY: TLabel;
    LabelRestrictTargetHeightMin: TLabel;
    LabelElasticMaxVelocity: TLabel;
    LabelElasticTargetOffset: TLabel;
    LabelElasticCameraOffset: TLabel;
    LabelElasticAccelStep: TLabel;
    EditRestrictRightX: TEdit;
    EditRestrictTopY: TEdit;
    EditRestrictBottomY: TEdit;
    EditRestrictTargetHeightMin: TEdit;
    EditElasticMoveVelocity: TEdit;
    EditElasticTargetOffset: TEdit;
    EditElasticCameraOffset: TEdit;
    EditElasticAccelStep: TEdit;
    LabelElasticDecelStep: TLabel;
    LabelElasticInterpolationStep: TLabel;
    LabelElasticTOffsStep: TLabel;
    LabelElasticCOffsStep: TLabel;
    LabelElasticDistanceStep: TLabel;
    EditElasticDecelStep: TEdit;
    EditElasticInterpolationStep: TEdit;
    EditElasticTOffsStep: TEdit;
    EditElasticCOffsStep: TEdit;
    EditElasticDistanceStep: TEdit;
    LabelRestrictHint: TLabel;
    LabelElasticHint: TLabel;
    ButtonRefresh: TButton;
    LabelRestrictSphereHeight: TLabel;
    EditRestrictSphereHeight: TEdit;
    LabelRestrictSphereHeightMin: TLabel;
    EditRestrictSphereHeightMin: TEdit;
    LabelRestrictSphereLengthMin: TLabel;
    EditRestrictSphereLengthMin: TEdit;
    LabelRestrictSphereLength: TLabel;
    EditRestrictSphereLength: TEdit;
    CheckBoxElasticEnableTargetRaycast: TCheckBox;
    CheckBoxElasticEnableCameraRaycast: TCheckBox;
    CheckBoxElasticEnableCameraRestrict: TCheckBox;
    LabelLabelRestrictTargetHeight: TLabel;
    EditRestrictTargetHeight: TEdit;
    LabelElasticInterval: TLabel;
    EditElasticIntervalTime: TEdit;
    BevelCameraElastic: TBevel;
    LabelElasticRotationStep: TLabel;
    EditElasticRotationStep: TEdit;
    LabelElasticMoveStep: TLabel;
    EditElasticMoveStep: TEdit;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonSaveToFile: TButton;
    ButtonLoadFromFile: TButton;
    EditElasticRotationVelocity: TEdit;
    LabelElasticRotationVelocity: TLabel;
    EditElasticHeightVelocityFactor: TEdit;
    LabelElasticHeightVelocityFactor: TLabel;
    Bevel1: TBevel;
    CheckBoxBounded: TCheckBox;
    EditDistToGroups: TEdit;
    LabelRestrictDistance: TLabel;
    CheckBoxElasticEnableFreeRotation: TCheckBox;
    LabelFreeRotation: TLabel;
    EditMinHeightMinAngle: TEdit;
    LabelMinHeightMinAngle: TLabel;
    EditMinHeightMaxAngle: TEdit;
    LabelMinHeightMaxAngle: TLabel;
    EditMaxHeightMinAngle: TEdit;
    EditMaxHeightMaxAngle: TEdit;
    LabelMaxHeightMinAngle: TLabel;
    LabelMaxHeightMaxAngle: TLabel;
    EditMinDistToTargetObject: TEdit;
    LabelMinDistToTargetObject: TLabel;
    EditMaxDistToTargetObject: TEdit;
    LabelMaxDistToTargetObject: TLabel;
    EditMinFocalLength: TEdit;
    LabelMinFocalLength: TLabel;
    EditMaxFocalLength: TEdit;
    LabelMaxFocalLength: TLabel;
    EditFocalLengthPower: TEdit;
    LabelFocalLengthPower: TLabel;
    EditAngleLerpPower: TEdit;
    LabelAngleLerpPower: TLabel;
    EditMaxHeightLerpFactor: TEdit;
    LabelMaxHeightLerpFactor: TLabel;
    LabelPowerDOF: TLabel;
    LabelMinLengthDOF: TLabel;
    LabelMaxLengthDOF: TLabel;
    LabelMinNearDOF: TLabel;
    LabelMaxNearDOF: TLabel;
    LabelMinFarDOF: TLabel;
    LabelMaxFarDOF: TLabel;
    EditPowerDOF: TEdit;
    EditMinLengthDOF: TEdit;
    EditMaxLengthDOF: TEdit;
    EditMinNearDOF: TEdit;
    EditMaxNearDOF: TEdit;
    EditMinFarDOF: TEdit;
    EditMaxFarDOF: TEdit;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure EditIntegerKeyPress(Sender: TObject; var Key: Char);
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure ButtonRefreshClick(Sender: TObject);
    procedure EditRestrictLeftXChange(Sender: TObject);
    procedure ButtonSaveToFileClick(Sender: TObject);
    procedure ButtonLoadFromFileClick(Sender: TObject);
  private
    FTargetPosition: TAffineVector;
    FPosition: TAffineVector;
    FTrackingOffset: TAffineVector;
    FCamera: TXCamera;
  public
    procedure SetCamera(Value: TXCamera);
    procedure RefreshCamera;
    procedure ApplyData;
  end;

procedure ReleaseCameraEditForm;
function CameraEditForm: TCameraEditForm;

implementation

procedure TCameraEditForm.ButtonOKClick(Sender: TObject); {@00705A94}
begin
end;

procedure TCameraEditForm.ButtonCancelClick(Sender: TObject); {@00705AA8}
begin
end;

procedure TCameraEditForm.EditIntegerKeyPress(Sender: TObject; var Key: Char); {@00705AB0}
begin
end;

procedure TCameraEditForm.EditFloatKeyPress(Sender: TObject; var Key: Char); {@00705ACC}
begin
end;

procedure TCameraEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@00705AF4}
begin
end;

procedure TCameraEditForm.ButtonRefreshClick(Sender: TObject); {@00705C6C}
begin
end;

procedure TCameraEditForm.EditRestrictLeftXChange(Sender: TObject); {@00705C74}
begin
end;

procedure TCameraEditForm.ButtonSaveToFileClick(Sender: TObject); {@00705C84}
begin
end;

procedure TCameraEditForm.ButtonLoadFromFileClick(Sender: TObject); {@00705CE8}
begin
end;

procedure TCameraEditForm.SetCamera(Value: TXCamera); {@007047DC}
begin
end;

procedure TCameraEditForm.RefreshCamera; {@007047E8}
begin
end;

procedure TCameraEditForm.ApplyData; {@0070535C}
begin
end;

procedure ReleaseCameraEditForm; {@0070479C}
begin
end;

function CameraEditForm: TCameraEditForm; {@007047B8}
begin
end;

end.
