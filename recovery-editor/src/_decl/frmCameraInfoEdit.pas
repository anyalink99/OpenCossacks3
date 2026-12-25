unit frmCameraInfoEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons, ExtCtrls,
  OSWVectorTypes, XCamera;

type
  TCameraInfoEditForm = class(TForm)
    EditCameraName: TEdit;
    LabelCameraName: TLabel;
    LabelFocalLength: TLabel;
    LabelDepthOfView: TLabel;
    EditFocalLength: TEdit;
    EditDepthOfView: TEdit;
    UpDownFocalLength: TUpDown;
    UpDownDepthOfView: TUpDown;
    ButtonOK: TButton;
    ButtonCancel: TButton;
    ButtonSet: TButton;
    ButtonGet: TButton;
    LabelMarkObject: TLabel;
    LabelPlayer: TLabel;
    ComboBoxMarkObject: TComboBox;
    ComboBoxPlayer: TComboBox;
    CheckBoxMoveToMarkObject: TCheckBox;
    CheckBoxTurnToMarkObject: TCheckBox;
    ComboBoxRelativeMarkQuarter: TComboBox;
    CheckBoxAutoRayCast: TCheckBox;
    LabelRelativeMarkQuarter: TLabel;
    LabelMoveSpeedToMark: TLabel;
    LabelTurnSpeedToMark: TLabel;
    LabelRadPerSec: TLabel;
    LabelMetersPerSec: TLabel;
    EditMoveSpeedToMark: TEdit;
    EditTurnSpeedToMark: TEdit;
    CheckBoxTracking: TCheckBox;
    EditTrackingDistance: TEdit;
    Label1: TLabel;
    SpeedButtonTargetPosition: TSpeedButton;
    EditTargetPosition: TEdit;
    LabelTargetPosition: TLabel;
    SpeedButtonPosition: TSpeedButton;
    EditPosition: TEdit;
    Position: TLabel;
    SpeedButtonTrackingOffset: TSpeedButton;
    EditTrackingOffset: TEdit;
    LabelTrackingOffset: TLabel;
    BevelCameraInfo: TBevel;
    BevelButtonsPanel: TBevel;
    procedure ButtonOKClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure ButtonSetClick(Sender: TObject);
    procedure ButtonGetClick(Sender: TObject);
    procedure ComboBoxPlayerChange(Sender: TObject);
    procedure SpeedButtonTargetPositionClick(Sender: TObject);
    procedure SpeedButtonPositionClick(Sender: TObject);
    procedure SpeedButtonTrackingOffsetClick(Sender: TObject);
    procedure EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char);
    procedure EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
  private
    FTargetPosition: TAffineVector;
    FPosition: TAffineVector;
    FTrackingOffset: TAffineVector;
    FCameraInfo: PXCameraInfo;
  public
    procedure SetPCameraInfo(Value: PXCameraInfo);
    procedure UpdateData;
    procedure LoadData;
  end;

procedure ReleaseCameraInfoEditForm;
function CameraInfoEditForm: TCameraInfoEditForm;

implementation

procedure TCameraInfoEditForm.ButtonOKClick(Sender: TObject); {@00702A90}
begin
end;

procedure TCameraInfoEditForm.ButtonCancelClick(Sender: TObject); {@00702AA4}
begin
end;

procedure TCameraInfoEditForm.ButtonSetClick(Sender: TObject); {@00702AAC}
begin
end;

procedure TCameraInfoEditForm.ButtonGetClick(Sender: TObject); {@00702AD0}
begin
end;

procedure TCameraInfoEditForm.ComboBoxPlayerChange(Sender: TObject); {@00702B14}
begin
end;

procedure TCameraInfoEditForm.SpeedButtonTargetPositionClick(Sender: TObject); {@00702C10}
begin
end;

procedure TCameraInfoEditForm.SpeedButtonPositionClick(Sender: TObject); {@00702CB4}
begin
end;

procedure TCameraInfoEditForm.SpeedButtonTrackingOffsetClick(Sender: TObject); {@00702D58}
begin
end;

procedure TCameraInfoEditForm.EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char); {@00702DFC}
begin
end;

procedure TCameraInfoEditForm.EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char); {@00702E24}
begin
end;

procedure TCameraInfoEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); {@00702E40}
begin
end;

procedure TCameraInfoEditForm.SetPCameraInfo(Value: PXCameraInfo); {@007023B0}
begin
end;

procedure TCameraInfoEditForm.UpdateData; {@007023BC}
begin
end;

procedure TCameraInfoEditForm.LoadData; {@00702780}
begin
end;

procedure ReleaseCameraInfoEditForm; {@00702370}
begin
end;

function CameraInfoEditForm: TCameraInfoEditForm; {@0070238C}
begin
end;

end.
