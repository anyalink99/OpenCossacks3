unit frmColorEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TColorEditorForm.SpeedButtonStayOnTopClick(Sender: TObject); {@0062DCE8}
begin
end;

function TColorEditorForm.Execute(var Color: TVector4f): Boolean; {@0062DCA0}
begin
end;

procedure ReleaseColorEditorForm; {@0062DC60}
begin
end;

function ColorEditorForm: TColorEditorForm; {@0062DC7C}
begin
end;

end.
