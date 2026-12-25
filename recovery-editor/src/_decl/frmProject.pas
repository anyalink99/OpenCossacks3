unit frmProject;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XProject;

type
  TFormProject = class(TForm)
    LabelProjectName: TLabel;
    EditProjectName: TEdit;
    LabelResource: TLabel;
    EditResource: TEdit;
    LabelProfile: TLabel;
    LabelProjectFileName: TLabel;
    ButtonResource: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ComboBoxProfile: TComboBox;
    SpeedButtonCreateProfile: TSpeedButton;
    SpeedButtonDeleteProfile: TSpeedButton;
    ButtonStateMachine: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure EditProjectNameChange(Sender: TObject);
    procedure ButtonResourceClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ComboBoxProfileChange(Sender: TObject);
    procedure SpeedButtonCreateProfileClick(Sender: TObject);
    procedure SpeedButtonDeleteProfileClick(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
  private
    FProject: TXProject;
    procedure SetProject(Value: TXProject);
  published
    property Project: TXProject read FProject write SetProject;
  end;

function FormProject: TFormProject;
procedure ReleaseFormProject;

implementation

procedure TFormProject.FormClose(Sender: TObject; var Action: TCloseAction); {@006DE130}
begin
end;

procedure TFormProject.FormCreate(Sender: TObject); {@006DE014}
begin
end;

procedure TFormProject.EditProjectNameChange(Sender: TObject); {@006DE01C}
begin
end;

procedure TFormProject.ButtonResourceClick(Sender: TObject); {@006DE07C}
begin
end;

procedure TFormProject.FormShow(Sender: TObject); {@006DE1B8}
begin
end;

procedure TFormProject.ComboBoxProfileChange(Sender: TObject); {@006DE1C0}
begin
end;

procedure TFormProject.SpeedButtonCreateProfileClick(Sender: TObject); {@006DE220}
begin
end;

procedure TFormProject.SpeedButtonDeleteProfileClick(Sender: TObject); {@006DE2D4}
begin
end;

procedure TFormProject.ButtonStateMachineClick(Sender: TObject); {@006DE328}
begin
end;

procedure TFormProject.SetProject(Value: TXProject); {@006DDE2C}
begin
end;

function FormProject: TFormProject; {@006DDDEC}
begin
end;

procedure ReleaseFormProject; {@006DDE10}
begin
end;

end.
