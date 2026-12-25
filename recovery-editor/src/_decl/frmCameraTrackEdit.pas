unit frmCameraTrackEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XTypes, XCameraTrack;

type
  TCameraTrackEditForm = class(TForm)
    ListBoxCameraTrackPoints: TListBox;
    ButtonAdd: TButton;
    ButtonDelete: TButton;
    ButtonIncert: TButton;
    ButtonClear: TButton;
    LabelMovementMode: TLabel;
    ComboBoxMovementMode: TComboBox;
    ButtonEdit: TButton;
    ButtonView: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    EditAccelerationFactor: TEdit;
    LabelAccelerationFactor: TLabel;
    LabelSmoothMoveStepInterval: TLabel;
    EditSmoothMoveStepInterval: TEdit;
    LabelSmoothMoveStep: TLabel;
    EditSmoothMoveStep: TEdit;
    LabelSmoothLocalMoveStepInterval: TLabel;
    EditSmoothLocalMoveStepInterval: TEdit;
    LabelSmoothLocalMoveStep: TLabel;
    EditSmoothLocalMoveStep: TEdit;
    CheckBoxSmooth: TCheckBox;
    EditSmoothStartPoint: TEdit;
    EditSmoothEndPoint: TEdit;
    LabelSmoothEndPoint: TLabel;
    LabelSmoothStartPoint: TLabel;
    UpDownSmoothStartPoint: TUpDown;
    UpDownSmoothEndPoint: TUpDown;
    EditSmoothMoveTime: TEdit;
    LabelSmoothMoveTime: TLabel;
    EditSmoothLocalMoveTime: TEdit;
    Label1: TLabel;
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonIncertClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ListBoxCameraTrackPointsClick(Sender: TObject);
    procedure ButtonViewClick(Sender: TObject);
    procedure ListBoxCameraTrackPointsDblClick(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure EditAccelerationFactorChange(Sender: TObject);
    procedure EditSmoothMoveStepIntervalChange(Sender: TObject);
    procedure EditSmoothMoveStepChange(Sender: TObject);
    procedure EditSmoothLocalMoveStepIntervalChange(Sender: TObject);
    procedure EditSmoothLocalMoveStepChange(Sender: TObject);
    procedure CheckBoxSmoothClick(Sender: TObject);
    procedure EditSmoothStartPointChange(Sender: TObject);
    procedure EditSmoothEndPointChange(Sender: TObject);
    procedure EditSmoothMoveTimeChange(Sender: TObject);
    procedure EditSmoothLocalMoveTimeChange(Sender: TObject);
  private
    FCameraTrack: TXCameraTrack;
    procedure SetCameraTrack(Value: TXCameraTrack);
  public
    procedure UpdateData;
  published
    property CameraTrack: TXCameraTrack read FCameraTrack write SetCameraTrack;
  end;

procedure ReleaseCameraTrackEditForm;
function CameraTrackEditForm: TCameraTrackEditForm;

implementation

procedure TCameraTrackEditForm.ComboBoxMovementModeChange(Sender: TObject); {@006DAEFC}
begin
end;

procedure TCameraTrackEditForm.EditNameChange(Sender: TObject); {@006DAF84}
begin
end;

procedure TCameraTrackEditForm.ButtonAddClick(Sender: TObject); {@006DAFE4}
begin
end;

procedure TCameraTrackEditForm.ButtonDeleteClick(Sender: TObject); {@006DB03C}
begin
end;

procedure TCameraTrackEditForm.ButtonIncertClick(Sender: TObject); {@006DB08C}
begin
end;

procedure TCameraTrackEditForm.ButtonClearClick(Sender: TObject); {@006DB108}
begin
end;

procedure TCameraTrackEditForm.ButtonEditClick(Sender: TObject); {@006DB124}
begin
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsClick(Sender: TObject); {@006DB198}
begin
end;

procedure TCameraTrackEditForm.ButtonViewClick(Sender: TObject); {@006DB1A0}
begin
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsDblClick(Sender: TObject); {@006DB1F8}
begin
end;

procedure TCameraTrackEditForm.FormHide(Sender: TObject); {@006DB200}
begin
end;

procedure TCameraTrackEditForm.EditAccelerationFactorChange(Sender: TObject); {@006DB20C}
begin
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepIntervalChange(Sender: TObject); {@006DB368}
begin
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepChange(Sender: TObject); {@006DB450}
begin
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepIntervalChange(Sender: TObject); {@006DB540}
begin
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepChange(Sender: TObject); {@006DB628}
begin
end;

procedure TCameraTrackEditForm.CheckBoxSmoothClick(Sender: TObject); {@006DB718}
begin
end;

procedure TCameraTrackEditForm.EditSmoothStartPointChange(Sender: TObject); {@006DB740}
begin
end;

procedure TCameraTrackEditForm.EditSmoothEndPointChange(Sender: TObject); {@006DB884}
begin
end;

procedure TCameraTrackEditForm.EditSmoothMoveTimeChange(Sender: TObject); {@006DB9C8}
begin
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveTimeChange(Sender: TObject); {@006DBABC}
begin
end;

procedure TCameraTrackEditForm.SetCameraTrack(Value: TXCameraTrack); {@006DAB8C}
begin
end;

procedure TCameraTrackEditForm.UpdateData; {@006DAB98}
begin
end;

procedure ReleaseCameraTrackEditForm; {@006DAB4C}
begin
end;

function CameraTrackEditForm: TCameraTrackEditForm; {@006DAB68}
begin
end;

end.
