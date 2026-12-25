unit frmStateMachines;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Buttons,
  XStateMachine, XStateMachineLibrary, XProject;

type
  TFormStateMachines = class(TForm)
    ListBoxStateMachines: TListBox;
    StaticTextStateMachines: TStaticText;
    PanelEdit: TPanel;
    ButtonEdit: TButton;
    ButtonReloadGlobal: TButton;
    ButtonWatchVars: TButton;
    ButtonWatchConsts: TButton;
    CheckBoxArray: TCheckBox;
    CheckBoxExcludePrivate: TCheckBox;
    SpeedButtonStayOnTop: TSpeedButton;
    CheckBoxModal: TCheckBox;
    CheckBoxSeparateWindow: TCheckBox;
    ButtonLibsrc: TButton;
    procedure ListBoxStateMachinesDblClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
    procedure ButtonReloadGlobalClick(Sender: TObject);
    procedure DoApplyVariables(Sender: TObject);
    procedure DoApplyConstants(Sender: TObject);
    procedure ButtonWatchVarsClick(Sender: TObject);
    procedure ButtonWatchConstsClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonLibsrcClick(Sender: TObject);
    procedure ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    FProject: TXProject;
    FStateMachineLibrary: TXStateMachineLibrary;
  public
    destructor Destroy; override;
    procedure OpenAIXEditor(Machine: TXStateMachine);
    procedure SetStateMachineLibrary(Value: TXStateMachineLibrary);
    property Project: TXProject read FProject write FProject;
    property StateMachineLibrary: TXStateMachineLibrary read FStateMachineLibrary write SetStateMachineLibrary;
  end;

function FormStateMachines: TFormStateMachines;
procedure ReleaseFormStateMachines;
function GetFrmSMDefModal: Boolean;
procedure SetFrmSMDefModal(Value: Boolean);
function GetFrmSMDefSepar: Boolean;
procedure SetFrmSMDefSepar(Value: Boolean);

implementation

procedure TFormStateMachines.ListBoxStateMachinesDblClick(Sender: TObject); {@00654638}
begin
end;

procedure TFormStateMachines.ButtonEditClick(Sender: TObject); {@00654788}
begin
end;

procedure TFormStateMachines.ButtonReloadGlobalClick(Sender: TObject); {@006548BC}
begin
end;

procedure TFormStateMachines.DoApplyVariables(Sender: TObject); {@006548E8}
begin
end;

procedure TFormStateMachines.DoApplyConstants(Sender: TObject); {@00654A00}
begin
end;

procedure TFormStateMachines.ButtonWatchVarsClick(Sender: TObject); {@00654A48}
begin
end;

procedure TFormStateMachines.ButtonWatchConstsClick(Sender: TObject); {@00654B7C}
begin
end;

procedure TFormStateMachines.SpeedButtonStayOnTopClick(Sender: TObject); {@00654C90}
begin
end;

procedure TFormStateMachines.ButtonLibsrcClick(Sender: TObject); {@00654CB0}
begin
end;

procedure TFormStateMachines.ListBoxStateMachinesKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); {@00654D04}
begin
end;

destructor TFormStateMachines.Destroy; {@00654888}
begin
end;

procedure TFormStateMachines.OpenAIXEditor(Machine: TXStateMachine); {@0065464C}
begin
end;

procedure TFormStateMachines.SetStateMachineLibrary(Value: TXStateMachineLibrary); {@006547C8}
begin
end;

function FormStateMachines: TFormStateMachines; {@006545A8}
begin
end;

procedure ReleaseFormStateMachines; {@006545FC}
begin
end;

function GetFrmSMDefModal: Boolean; {@00654618}
begin
end;

procedure SetFrmSMDefModal(Value: Boolean); {@00654620}
begin
end;

function GetFrmSMDefSepar: Boolean; {@00654628}
begin
end;

procedure SetFrmSMDefSepar(Value: Boolean); {@00654630}
begin
end;

end.
