unit frmGameObjectEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XGameObject;

type
  TfrmGameObjectEditor = class(TForm)
    ButtonStateMachineEdit: TButton;
    LabelCurrentState: TLabel;
    ComboBoxCurrentState: TComboBox;
    CheckBoxStateMachineActive: TCheckBox;
    LabelStateTargetPosition: TLabel;
    EditTargetPosition: TEdit;
    SpeedButtonTargetPosition: TSpeedButton;
    ButtonRunState: TButton;
    procedure ComboBoxCurrentStateChange(Sender: TObject);
    procedure CheckBoxStateMachineActiveClick(Sender: TObject);
    procedure SpeedButtonTargetPositionClick(Sender: TObject);
    procedure ButtonStateMachineEditClick(Sender: TObject);
    procedure ButtonRunStateClick(Sender: TObject);
  private
    FGameObject: TXGameObject;
    procedure SetGameObject(Value: TXGameObject);
  published
    property GameObject: TXGameObject read FGameObject write SetGameObject;
  end;

function FrmGameObjectEditor: TfrmGameObjectEditor;
procedure ReleaseFrmGameObjectEditor;

implementation

procedure TfrmGameObjectEditor.ComboBoxCurrentStateChange(Sender: TObject); {@0068F4FC}
begin
end;

procedure TfrmGameObjectEditor.CheckBoxStateMachineActiveClick(Sender: TObject); {@0068F558}
begin
end;

procedure TfrmGameObjectEditor.SpeedButtonTargetPositionClick(Sender: TObject); {@0068F580}
begin
end;

procedure TfrmGameObjectEditor.ButtonStateMachineEditClick(Sender: TObject); {@0068F648}
begin
end;

procedure TfrmGameObjectEditor.ButtonRunStateClick(Sender: TObject); {@0068F6B8}
begin
end;

procedure TfrmGameObjectEditor.SetGameObject(Value: TXGameObject); {@0068F2E0}
begin
end;

function FrmGameObjectEditor: TfrmGameObjectEditor; {@0068F2A0}
begin
end;

procedure ReleaseFrmGameObjectEditor; {@0068F2C4}
begin
end;

end.
