unit frmAngleTileZone;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TAngleTileZoneForm = class(TForm)
    ComboBoxSummerTileName: TComboBox;
    LabelSummerTileName: TLabel;
    LabelAutumnTileName: TLabel;
    ComboBoxAutumnTileName: TComboBox;
    ComboBoxWinterTileName: TComboBox;
    LabelWinterTileName: TLabel;
    LabelSpringTileName: TLabel;
    ComboBoxSpringTileName: TComboBox;
    ButtonApply: TButton;
    LabelMinAngle: TLabel;
    EditMinAngle: TEdit;
    EditMaxAngle: TEdit;
    LabelMaxAngle: TLabel;
    EditProbability: TEdit;
    LabelProbability: TLabel;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditChange(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
  private
    FAngleTileZoneItem: TXAngleTileZoneItem;
    FProject: TObject;
    procedure SetAngleTileZoneItem(Value: TXAngleTileZoneItem);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
    procedure RestoreEditBackground;
    procedure RestoreCOMBOBOXBackground;
  public
    property AngleTileZoneItem: TXAngleTileZoneItem read FAngleTileZoneItem write SetAngleTileZoneItem;
    property Project: TObject read FProject write SetProject;
  end;

var
  vAngleTileZoneForm: TAngleTileZoneForm;

function AngleTileZoneForm: TAngleTileZoneForm;
procedure ReleaseAngleTileZoneForm;

implementation

procedure TAngleTileZoneForm.ButtonApplyClick(Sender: TObject); {@0073CB08}
begin
end;

procedure TAngleTileZoneForm.FormDeactivate(Sender: TObject); {@0073CC90}
begin
end;

procedure TAngleTileZoneForm.EditChange(Sender: TObject); {@0073CC98}
begin
end;

procedure TAngleTileZoneForm.ComboBoxChange(Sender: TObject); {@0073CCF4}
begin
end;

procedure TAngleTileZoneForm.SetAngleTileZoneItem(Value: TXAngleTileZoneItem); {@0073C764}
begin
end;

procedure TAngleTileZoneForm.SetProject(Value: TObject); {@0073C770}
begin
end;

procedure TAngleTileZoneForm.UpdateData; {@0073C954}
begin
end;

procedure TAngleTileZoneForm.RestoreEditBackground; {@0073CCA8}
begin
end;

procedure TAngleTileZoneForm.RestoreCOMBOBOXBackground; {@0073CD04}
begin
end;

function AngleTileZoneForm: TAngleTileZoneForm; {@0073C740}
begin
end;

procedure ReleaseAngleTileZoneForm;
begin
end;

end.
