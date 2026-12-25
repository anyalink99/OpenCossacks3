unit frmTrackPointEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XTrackPoint;

type
  TTrackPointEditForm = class(TForm)
    LabelMoveStepInterval: TLabel;
    EditMoveStepInterval: TEdit;
    LabelMoveStep: TLabel;
    EditMoveStep: TEdit;
    LabelTurnStepInterval: TLabel;
    EditTurnStepInterval: TEdit;
    LabelTurnStep: TLabel;
    EditTurnStep: TEdit;
    LabelAnimationNameMove: TLabel;
    EditAnimationNameMove: TEdit;
    LabelAnimationNameStand: TLabel;
    EditAnimationNameStand: TEdit;
    CheckBoxUseAnimationCycles: TCheckBox;
    LabelCurrentAnimation: TLabel;
    EditCurrentAnimation: TEdit;
    ComboBoxMovementMode: TComboBox;
    LabelCurrentPointIndex: TLabel;
    EditCurrentPointIndex: TEdit;
    EditEpsilonDistance: TEdit;
    LabelEpsilonDistance: TLabel;
    EditEpsilonAngle: TEdit;
    LabelEpsilonAngle: TLabel;
    ListBoxPoints: TListBox;
    ButtonAdd: TButton;
    ButtonInsert: TButton;
    ButtonDelete: TButton;
    ButtonClear: TButton;
    LabelMovementMode: TLabel;
    CheckBoxVisible: TCheckBox;
    EditExtPoint: TEdit;
    CheckBoxUseExtPoint: TCheckBox;
    ButtonAddCurr: TButton;
    ButtonInsCurr: TButton;
    procedure EditMoveStepIntervalChange(Sender: TObject);
    procedure EditMoveStepChange(Sender: TObject);
    procedure EditTurnStepIntervalChange(Sender: TObject);
    procedure EditTurnStepChange(Sender: TObject);
    procedure EditAnimationNameMoveChange(Sender: TObject);
    procedure EditAnimationNameStandChange(Sender: TObject);
    procedure CheckBoxUseAnimationCyclesClick(Sender: TObject);
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure EditCurrentPointIndexChange(Sender: TObject);
    procedure EditEpsilonDistanceChange(Sender: TObject);
    procedure EditEpsilonAngleChange(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonInsertClick(Sender: TObject);
    procedure ButtonDeleteClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure EditExtPointChange(Sender: TObject);
    procedure CheckBoxUseExtPointClick(Sender: TObject);
    procedure ButtonAddCurrClick(Sender: TObject);
    procedure ButtonInsCurrClick(Sender: TObject);
  private
    FTrackPoint: TXTrackPoint;
    FUpdating: Boolean;
    procedure SetTrackPoint(Value: TXTrackPoint);
    procedure UpdateData;
  public
    property TrackPoint: TXTrackPoint read FTrackPoint write SetTrackPoint;
  end;

var
  vTrackPointEditForm: TTrackPointEditForm;

function TrackPointEditForm: TTrackPointEditForm;
procedure ReleaseTrackPointEditForm;

implementation

procedure TTrackPointEditForm.EditMoveStepIntervalChange(Sender: TObject); {@0066848C}
begin
end;

procedure TTrackPointEditForm.EditMoveStepChange(Sender: TObject); {@006684F0}
begin
end;

procedure TTrackPointEditForm.EditTurnStepIntervalChange(Sender: TObject); {@00668564}
begin
end;

procedure TTrackPointEditForm.EditTurnStepChange(Sender: TObject); {@006685C8}
begin
end;

procedure TTrackPointEditForm.EditAnimationNameMoveChange(Sender: TObject); {@00668634}
begin
end;

procedure TTrackPointEditForm.EditAnimationNameStandChange(Sender: TObject); {@00668694}
begin
end;

procedure TTrackPointEditForm.CheckBoxUseAnimationCyclesClick(Sender: TObject); {@006686FC}
begin
end;

procedure TTrackPointEditForm.ComboBoxMovementModeChange(Sender: TObject); {@0066874C}
begin
end;

procedure TTrackPointEditForm.EditCurrentPointIndexChange(Sender: TObject); {@0066877C}
begin
end;

procedure TTrackPointEditForm.EditEpsilonDistanceChange(Sender: TObject); {@006687E0}
begin
end;

procedure TTrackPointEditForm.EditEpsilonAngleChange(Sender: TObject); {@00668840}
begin
end;

procedure TTrackPointEditForm.ButtonAddClick(Sender: TObject); {@006688A0}
begin
end;

procedure TTrackPointEditForm.ButtonInsertClick(Sender: TObject); {@00668940}
begin
end;

procedure TTrackPointEditForm.ButtonDeleteClick(Sender: TObject); {@00668A28}
begin
end;

procedure TTrackPointEditForm.ButtonClearClick(Sender: TObject); {@00668A6C}
begin
end;

procedure TTrackPointEditForm.CheckBoxVisibleClick(Sender: TObject); {@00668A88}
begin
end;

procedure TTrackPointEditForm.EditExtPointChange(Sender: TObject); {@00668AC0}
begin
end;

procedure TTrackPointEditForm.CheckBoxUseExtPointClick(Sender: TObject); {@00668B24}
begin
end;

procedure TTrackPointEditForm.ButtonAddCurrClick(Sender: TObject); {@006688FC}
begin
end;

procedure TTrackPointEditForm.ButtonInsCurrClick(Sender: TObject); {@006689C0}
begin
end;

procedure TTrackPointEditForm.SetTrackPoint(Value: TXTrackPoint); {@006681C4}
begin
end;

procedure TTrackPointEditForm.UpdateData; {@00668214}
begin
end;

function TrackPointEditForm: TTrackPointEditForm; {@006681A0}
begin
end;

procedure ReleaseTrackPointEditForm; {@00668184}
begin
end;

end.
