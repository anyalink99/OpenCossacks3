unit frmLineParameters;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, FRColorEditor,
  OSWObjects;

type
  TLineParametersForm = class(TForm)
    CheckBoxAntiAliased: TCheckBox;
    EditLinePattern: TEdit;
    LabelLinePattern: TLabel;
    EditLineWidth: TEdit;
    LabelLineWidth: TLabel;
    CheckBoxVisible: TCheckBox;
    RColorEditorLineColor: TRColorEditor;
    SpeedButtonStayOnTop: TSpeedButton;
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxAntiAliasedClick(Sender: TObject);
    procedure EditLinePatternChange(Sender: TObject);
    procedure EditLineWidthChange(Sender: TObject);
    procedure RColorEditorLineColorOnChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
  private
    FLineParameters: TOSWLineBase;
    procedure SetLineParameters(Value: TOSWLineBase);
    procedure UpdateData;
  public
    property LineParameters: TOSWLineBase read FLineParameters write SetLineParameters;
  end;

function LineParametersForm: TLineParametersForm;
procedure ReleaseLineParametersForm;

implementation

procedure TLineParametersForm.CheckBoxVisibleClick(Sender: TObject); {@006FA85C}
begin
end;

procedure TLineParametersForm.CheckBoxAntiAliasedClick(Sender: TObject); {@006FA884}
begin
end;

procedure TLineParametersForm.EditLinePatternChange(Sender: TObject); {@006FA8AC}
begin
end;

procedure TLineParametersForm.EditLineWidthChange(Sender: TObject); {@006FA914}
begin
end;

procedure TLineParametersForm.RColorEditorLineColorOnChange(Sender: TObject); {@006FA988}
begin
end;

procedure TLineParametersForm.SpeedButtonStayOnTopClick(Sender: TObject); {@006FA9B4}
begin
end;

procedure TLineParametersForm.SetLineParameters(Value: TOSWLineBase); {@006FA748}
begin
end;

procedure TLineParametersForm.UpdateData; {@006FA758}
begin
end;

function LineParametersForm: TLineParametersForm; {@006FA724}
begin
end;

procedure ReleaseLineParametersForm; {@006FA708}
begin
end;

end.
