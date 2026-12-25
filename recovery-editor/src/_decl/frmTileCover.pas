unit frmTileCover;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XMapCover;

type
  TTileCoverForm = class(TForm)
    EditFrequency: TEdit;
    LabelFrequency: TLabel;
    ComboBoxSummerTileName: TComboBox;
    LabelSummerTileName: TLabel;
    ComboBoxAutumnTileName: TComboBox;
    LabelAutumnTileName: TLabel;
    ComboBoxWinterTileName: TComboBox;
    LabelWinterTileName: TLabel;
    ComboBoxSpringTileName: TComboBox;
    LabelSpringTileName: TLabel;
    ButtonApply: TButton;
    procedure ButtonApplyClick(Sender: TObject);
    procedure FormDeactivate(Sender: TObject);
    procedure EditFrequencyChange(Sender: TObject);
    procedure ComboBoxChange(Sender: TObject);
  private
    FTileCoverEntry: TXTileCoverItem;
    FProject: TObject;
    procedure SetTileCoverItem(Value: TXTileCoverItem);
    procedure SetProject(Value: TObject);
    procedure UpdateData;
    procedure RestoreCOMBOBOXBackground;
  public
    property TileCoverEntry: TXTileCoverItem read FTileCoverEntry write SetTileCoverItem;
    property Project: TObject read FProject write SetProject;
  end;

var
  vTileCoverForm: TTileCoverForm;

function TileCoverForm: TTileCoverForm;
procedure ReleaseTileCoverForm;

implementation

procedure TTileCoverForm.ButtonApplyClick(Sender: TObject); {@0073C1E8}
begin
end;

procedure TTileCoverForm.FormDeactivate(Sender: TObject); {@0073C330}
begin
end;

procedure TTileCoverForm.EditFrequencyChange(Sender: TObject); {@0073C338}
begin
end;

procedure TTileCoverForm.ComboBoxChange(Sender: TObject); {@0073C34C}
begin
end;

procedure TTileCoverForm.SetTileCoverItem(Value: TXTileCoverItem); {@0073BE8C}
begin
end;

procedure TTileCoverForm.SetProject(Value: TObject); {@0073BE98}
begin
end;

procedure TTileCoverForm.UpdateData; {@0073C07C}
begin
end;

procedure TTileCoverForm.RestoreCOMBOBOXBackground; {@0073C35C}
begin
end;

function TileCoverForm: TTileCoverForm; {@0073BE68}
begin
end;

procedure ReleaseTileCoverForm;
begin
end;

end.
