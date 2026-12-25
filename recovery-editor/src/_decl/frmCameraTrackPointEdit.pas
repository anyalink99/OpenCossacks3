unit frmCameraTrackPointEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, OSWScene, XTypes,
  XCameraTrack;

type
  TCameraTrackPointEdit = class(TForm)
    LabelRotationMode: TLabel;
    ComboBoxRotationMode: TComboBox;
    GroupBoxMove: TGroupBox;
    ComboBoxAccelerationModeMove: TComboBox;
    LabelAccelerationModeMove: TLabel;
    LabelTargetCoord: TLabel;
    EditTargetCoord: TEdit;
    SpeedButtonTargetCoord: TSpeedButton;
    ButtonGetCurrentTargetCoord: TButton;
    GroupBoxLocalMove: TGroupBox;
    LabelAccelerationModeLocalMove: TLabel;
    LabelLocalEyeCoord: TLabel;
    SpeedButtonLocalEyeCoord: TSpeedButton;
    ComboBoxAccelerationModeLocalMove: TComboBox;
    EditLocalEyeCoord: TEdit;
    ButtonGetCurrentLocalEyeCoord: TButton;
    EditMoveStepInterval: TEdit;
    LabelMoveStepInterval: TLabel;
    LabelMoveStep: TLabel;
    EditMoveStep: TEdit;
    LabelLocalMoveStepInterval: TLabel;
    EditLocalMoveStepInterval: TEdit;
    LabelLocalMoveStep: TLabel;
    EditLocalMoveStep: TEdit;
    LabelLerpModeLocalMove: TLabel;
    ComboBoxLerpModeLocalMove: TComboBox;
    LabelLerpModeMove: TLabel;
    ComboBoxLerpModeMove: TComboBox;
    procedure ComboBoxRotationModeChange(Sender: TObject);
    procedure ComboBoxAccelerationModeMoveChange(Sender: TObject);
    procedure SpeedButtonTargetCoordClick(Sender: TObject);
    procedure ButtonGetCurrentTargetCoordClick(Sender: TObject);
    procedure EditMoveStepIntervalChange(Sender: TObject);
    procedure EditMoveStepChange(Sender: TObject);
    procedure ComboBoxAccelerationModeLocalMoveChange(Sender: TObject);
    procedure SpeedButtonLocalEyeCoordClick(Sender: TObject);
    procedure ButtonGetCurrentLocalEyeCoordClick(Sender: TObject);
    procedure EditLocalMoveStepIntervalChange(Sender: TObject);
    procedure EditLocalMoveStepChange(Sender: TObject);
    procedure ComboBoxLerpModeLocalMoveChange(Sender: TObject);
    procedure ComboBoxLerpModeMoveChange(Sender: TObject);
  private
    FCameraTrackPoint: TXCameraTrackPoint;
    FCurrentCamera: TOSWCamera;
    procedure SetCameraTrackPoint(Value: TXCameraTrackPoint);
    procedure SetCurrentCamera(Value: TOSWCamera);
  public
    procedure UpdateData;
  published
    property CameraTrackPoint: TXCameraTrackPoint read FCameraTrackPoint write SetCameraTrackPoint;
    property CurrentCamera: TOSWCamera read FCurrentCamera write SetCurrentCamera;
  end;

procedure ReleaseCameraTrackPointEdit;
function CameraTrackPointEdit: TCameraTrackPointEdit;

implementation

procedure TCameraTrackPointEdit.ComboBoxRotationModeChange(Sender: TObject); {@006D9D70}
begin
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeMoveChange(Sender: TObject); {@006D9DCC}
begin
end;

procedure TCameraTrackPointEdit.SpeedButtonTargetCoordClick(Sender: TObject); {@006D9E28}
begin
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentTargetCoordClick(Sender: TObject); {@006D9F10}
begin
end;

procedure TCameraTrackPointEdit.EditMoveStepIntervalChange(Sender: TObject); {@006D9FAC}
begin
end;

procedure TCameraTrackPointEdit.EditMoveStepChange(Sender: TObject); {@006DA010}
begin
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeLocalMoveChange(Sender: TObject); {@006DA07C}
begin
end;

procedure TCameraTrackPointEdit.SpeedButtonLocalEyeCoordClick(Sender: TObject); {@006DA0D8}
begin
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentLocalEyeCoordClick(Sender: TObject); {@006DA1C0}
begin
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepIntervalChange(Sender: TObject); {@006DA250}
begin
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepChange(Sender: TObject); {@006DA2B4}
begin
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeLocalMoveChange(Sender: TObject); {@006DA320}
begin
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeMoveChange(Sender: TObject); {@006DA35C}
begin
end;

procedure TCameraTrackPointEdit.SetCameraTrackPoint(Value: TXCameraTrackPoint); {@006D9D5C}
begin
end;

procedure TCameraTrackPointEdit.SetCurrentCamera(Value: TOSWCamera); {@006D9D68}
begin
end;

procedure TCameraTrackPointEdit.UpdateData; {@006D9AA4}
begin
end;

procedure ReleaseCameraTrackPointEdit; {@006D9A64}
begin
end;

function CameraTrackPointEdit: TCameraTrackPointEdit; {@006D9A80}
begin
end;

end.
