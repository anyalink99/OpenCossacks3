unit frmColorEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons,
  FRColorEditor, OSWVectorTypes;

type
  TColorEditorForm = class(TForm)
    SpeedButtonStayOnTop: TSpeedButton;
    RColorEditor: TRColorEditor;
    ButtonApply: TButton;
    ButtonCancel: TButton;
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
  public
    function Execute(var Color: TVector4f): Boolean;
  end;

procedure ReleaseColorEditorForm;
function ColorEditorForm: TColorEditorForm;

var
  vColorEditorForm: TColorEditorForm;

implementation

{$R *.dfm}

procedure ReleaseColorEditorForm;
begin
  if Assigned(vColorEditorForm) then
  begin
    vColorEditorForm.Free;
    vColorEditorForm := nil;
  end;
end;

function ColorEditorForm: TColorEditorForm;
begin
  if not Assigned(vColorEditorForm) then
    vColorEditorForm := TColorEditorForm.Create(nil);
  Result := vColorEditorForm;
end;

function TColorEditorForm.Execute(var Color: TVector4f): Boolean;
begin
  RColorEditor.Color := Color;
  Result := ShowModal = mrOk;
  if Result then
    Color := RColorEditor.Color;
end;

procedure TColorEditorForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

initialization

finalization
  ReleaseColorEditorForm;

end.
