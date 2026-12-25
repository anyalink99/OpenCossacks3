unit frmSelectionBrushEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons,
  frmLineParameters, XSelectionBrush;

type
  TSelectionBrushForm = class(TLineParametersForm)
    BevelLineSetup: TBevel;
    EditLineStep: TEdit;
    LabelLineStep: TLabel;
    SpeedButtonSaveToFile: TSpeedButton;
    SpeedButtonLoadFromFile: TSpeedButton;
    Bevel1: TBevel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    procedure SpeedButtonSaveToFileClick(Sender: TObject);
    procedure SpeedButtonLoadFromFileClick(Sender: TObject);
    procedure EditLineStepChange(Sender: TObject);
  private
    FSelectionBrush: TXSelectionBrush;
    procedure SetSelectionBrush(Value: TXSelectionBrush);
  public
    property SelectionBrush: TXSelectionBrush read FSelectionBrush write SetSelectionBrush;
  end;

function SelectionBrushForm: TSelectionBrushForm;
procedure ReleaseSelectionBrushForm;

implementation

procedure TSelectionBrushForm.SpeedButtonSaveToFileClick(Sender: TObject); {@006FAD40}
begin
end;

procedure TSelectionBrushForm.SpeedButtonLoadFromFileClick(Sender: TObject); {@006FADAC}
begin
end;

procedure TSelectionBrushForm.EditLineStepChange(Sender: TObject); {@006FAE24}
begin
end;

procedure TSelectionBrushForm.SetSelectionBrush(Value: TXSelectionBrush); {@006FACEC}
begin
end;

function SelectionBrushForm: TSelectionBrushForm; {@006FACC8}
begin
end;

procedure ReleaseSelectionBrushForm;
begin
end;

end.
