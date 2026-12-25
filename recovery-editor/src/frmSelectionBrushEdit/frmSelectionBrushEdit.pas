unit frmSelectionBrushEdit;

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

uses
  frmTools;

{$R *.dfm}

var
  gTheSelectionbrushform: TSelectionBrushForm;

function SelectionBrushForm: TSelectionBrushForm;
begin
  if not Assigned(gTheSelectionbrushform) then
    gTheSelectionbrushform := TSelectionBrushForm.Create(nil);
  Result := gTheSelectionbrushform;
end;

procedure ReleaseSelectionBrushForm;
begin
  if Assigned(gTheSelectionbrushform) then
  begin
    gTheSelectionbrushform.Free;
    gTheSelectionbrushform := nil;
  end;
end;

procedure TSelectionBrushForm.SetSelectionBrush(Value: TXSelectionBrush);
begin
  FSelectionBrush := Value;
  LineParameters := FSelectionBrush.Lines;
  TXFrmTools.SetValue(EditLineStep, FSelectionBrush.LineStep, '%0.4f');
end;

procedure TSelectionBrushForm.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if Assigned(FSelectionBrush) then
  begin
    if SaveDialog.Execute then
      FSelectionBrush.SaveToFile(SaveDialog.FileName);
  end;
end;

procedure TSelectionBrushForm.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if Assigned(FSelectionBrush) then
  begin
    if OpenDialog.Execute then
    begin
      FSelectionBrush.LoadFromFile(OpenDialog.FileName);
      SelectionBrush := FSelectionBrush;
    end;
  end;
end;

procedure TSelectionBrushForm.EditLineStepChange(Sender: TObject);
begin
  if Assigned(FSelectionBrush) then
    FSelectionBrush.LineStep := TXFrmTools.GetValue(EditLineStep, 1.0);
end;

end.
