unit frmPatternCover;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, XMapCover,
  XProject;

type
  TPatternCoverForm = class(TForm)
    LabelPatternName: TLabel;
    EditMinHeight: TEdit;
    LabelMinHeight: TLabel;
    LabelMaxHeight: TLabel;
    EditMaxHeight: TEdit;
    EditFrequency: TEdit;
    LabelFrequency: TLabel;
    EditMaxMapCount: TEdit;
    LabelMaxMapCount: TLabel;
    EditMaxAngle: TEdit;
    LabelMaxAngle: TLabel;
    CheckBoxOnMap: TCheckBox;
    CheckBoxOnBorder: TCheckBox;
    ButtonApply: TButton;
    ComboBoxPatternName: TComboBox;
    CheckBoxNoIntersect: TCheckBox;
    GroupBoxLocalZones: TGroupBox;
    ListBoxLocalZones: TListBox;
    LabelLocalZones: TLabel;
    LabelLocalZoneFrequency: TLabel;
    EditLocalZoneFrequency: TEdit;
    ComboBoxLocalZones: TComboBox;
    ButtonAddLocalZone: TButton;
    ButtonDeleteLocalZone: TButton;
    CheckBoxNoObjectsOnBorder: TCheckBox;
    EditMaxBorderCount: TEdit;
    LabelMaxBorderCount: TLabel;
    EditMinDeltaHeight: TEdit;
    LabelMinDeltaHeight: TLabel;
    CheckBoxBorderIntersect: TCheckBox;
    CheckBoxObjectAngleEnabled: TCheckBox;
    EditMaxObjectAngle: TEdit;
    LabelMaxObjectAngle: TLabel;
    EditMaxDeltaHeight: TEdit;
    LabelMaxDeltaHeight: TLabel;
    CheckBoxLastStand: TCheckBox;
    EditMinObjectAngle: TEdit;
    LabelMinObjectAngle: TLabel;
    EditMinAngle: TEdit;
    LabelMinAngle: TLabel;
    CheckBoxRandomAngle: TCheckBox;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure ComboBoxPatternNameChange(Sender: TObject);
    procedure ButtonAddLocalZoneClick(Sender: TObject);
    procedure ComboBoxLocalZonesChange(Sender: TObject);
    procedure ListBoxLocalZonesClick(Sender: TObject);
    procedure ButtonDeleteLocalZoneClick(Sender: TObject);
  private
    FPatternCover: TXPatternCover;
    FNode: TTreeNode;
    FProject: TXProject;
    procedure SetPatternCover(Value: TXPatternCover);
    procedure UpdateData;
    procedure SetProject(Value: TObject);
    procedure RestoreEditBackground;
  public
    property CoverOfPattern: TXPatternCover read FPatternCover write SetPatternCover;
    property Project: TObject write SetProject;
    property Node: TTreeNode read FNode write FNode;
  end;

var
  vPatternCoverForm: TPatternCoverForm;

function PatternCoverForm: TPatternCoverForm;
procedure ReleasePatternCoverForm;

implementation

procedure TPatternCoverForm.ButtonApplyClick(Sender: TObject); {@0073D884}
begin
end;

procedure TPatternCoverForm.FormDeactivate(Sender: TObject); {@0073DB74}
begin
end;

procedure TPatternCoverForm.EditChange(Sender: TObject); {@0073DBC8}
begin
end;

procedure TPatternCoverForm.ComboBoxPatternNameChange(Sender: TObject); {@0073DBD8}
begin
end;

procedure TPatternCoverForm.ButtonAddLocalZoneClick(Sender: TObject); {@0073DBEC}
begin
end;

procedure TPatternCoverForm.ComboBoxLocalZonesChange(Sender: TObject); {@0073DD5C}
begin
end;

procedure TPatternCoverForm.ListBoxLocalZonesClick(Sender: TObject); {@0073DD90}
begin
end;

procedure TPatternCoverForm.ButtonDeleteLocalZoneClick(Sender: TObject); {@0073DE84}
begin
end;

procedure TPatternCoverForm.SetPatternCover(Value: TXPatternCover); {@0073D410}
begin
end;

procedure TPatternCoverForm.UpdateData; {@0073D41C}
begin
end;

procedure TPatternCoverForm.SetProject(Value: TObject); {@0073D814}
begin
end;

procedure TPatternCoverForm.RestoreEditBackground; {@0073DB7C}
begin
end;

function PatternCoverForm: TPatternCoverForm; {@0073D3EC}
begin
end;

procedure ReleasePatternCoverForm;
begin
end;

end.
