unit frmScenario;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XScenario;

type
  TFormScenario = class(TForm)
    ListBoxActions: TListBox;
    ButtonAddActionCamera: TButton;
    ButtonRemoveAction: TButton;
    ButtonAddActionCameraTrack: TButton;
    ButtonAddActionGroup: TButton;
    ButtonInsertActionCameraTrack: TButton;
    ButtonInsertActionGroup: TButton;
    ButtonInsertActionCamera: TButton;
    ButtonClearActions: TButton;
    LabelOffsetFrom: TLabel;
    EditOffsetFrom: TEdit;
    LabelOffsetTo: TLabel;
    EditOffsetTo: TEdit;
    LabelOffsetDeltaTime: TLabel;
    EditOffsetDeltaTime: TEdit;
    ButtonOffsetDeltaTime: TButton;
    LabelDeltaTime: TLabel;
    EditDeltaTime: TEdit;
    LabelScenarioStateName: TLabel;
    EditScenarioStateName: TEdit;
    GroupBoxCamera: TGroupBox;
    LabelCameraName: TLabel;
    EditCameraName: TEdit;
    GroupBoxCameraTrack: TGroupBox;
    LabelCameraTrackName: TLabel;
    EditCameraTrackName: TEdit;
    GroupBoxGroup: TGroupBox;
    LabelGroupName: TLabel;
    EditGroupName: TEdit;
    LabelPlayerName: TLabel;
    EditPlayerName: TEdit;
    LabelStateName: TLabel;
    EditSMStateName: TEdit;
    CheckBoxGREnabled: TCheckBox;
    LabelGRStateTargetObjectPlayerName: TLabel;
    EditGRStateTargetObjectPlayerName: TEdit;
    LabelGRStateTargetObjectGroupName: TLabel;
    EditGRStateTargetObjectGroupName: TEdit;
    LabelGRStateTargetObjectCustomName: TLabel;
    EditGRStateTargetObjectCustomName: TEdit;
    MemoSMVariables: TMemo;
    LabelSMVariables: TLabel;
    LabelGRStateTargetPosition: TLabel;
    EditGRStateTargetPosition: TEdit;
    ButtonGRStateTargetPosition: TButton;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    ButtonMerge: TButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonAddAction: TButton;
    CheckBoxCanPlayImmediately: TCheckBox;
    procedure ListBoxActionsClick(Sender: TObject);
    procedure ButtonAddActionCameraClick(Sender: TObject);
    procedure ButtonAddActionCameraTrackClick(Sender: TObject);
    procedure ButtonAddActionGroupClick(Sender: TObject);
    procedure ButtonInsertActionCameraClick(Sender: TObject);
    procedure ButtonInsertActionCameraTrackClick(Sender: TObject);
    procedure ButtonInsertActionGroupClick(Sender: TObject);
    procedure ButtonRemoveActionClick(Sender: TObject);
    procedure ButtonClearActionsClick(Sender: TObject);
    procedure ButtonOffsetDeltaTimeClick(Sender: TObject);
    procedure EditDeltaTimeChange(Sender: TObject);
    procedure EditScenarioStateNameChange(Sender: TObject);
    procedure EditCameraNameChange(Sender: TObject);
    procedure EditCameraTrackNameChange(Sender: TObject);
    procedure EditGroupNameChange(Sender: TObject);
    procedure EditPlayerNameChange(Sender: TObject);
    procedure EditSMStateNameChange(Sender: TObject);
    procedure MemoSMVariablesChange(Sender: TObject);
    procedure EditGRStateTargetObjectPlayerNameChange(Sender: TObject);
    procedure EditGRStateTargetObjectGroupNameChange(Sender: TObject);
    procedure EditGRStateTargetObjectCustomNameChange(Sender: TObject);
    procedure ButtonGRStateTargetPositionClick(Sender: TObject);
    procedure CheckBoxGREnabledClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonMergeClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonAddActionClick(Sender: TObject);
    procedure CheckBoxCanPlayImmediatelyClick(Sender: TObject);
  private
    FScenario: TXScenario;
    procedure ListBoxActionsEnable;
    procedure ListBoxActionsDisable;
    procedure ListBoxActionsRefresh;
    procedure ListBoxActionStringRefresh;
    procedure SetScenario(Value: TXScenario);
    function GetAction: TXAction;
    procedure SetAction(Value: TXAction);
    function GetIsGroupAction: Boolean;
    function GetIsCameraAction: Boolean;
    function GetIsAction: Boolean;
    function GetIsCameraTrackAction: Boolean;
  published
    property Scenario: TXScenario read FScenario write SetScenario;
    property Action: TXAction read GetAction write SetAction;
    property IsGroupAction: Boolean read GetIsGroupAction;
    property IsCameraAction: Boolean read GetIsCameraAction;
    property IsCameraTrackAction: Boolean read GetIsCameraTrackAction;
    property IsAction: Boolean read GetIsAction;
  end;

function FormScenario: TFormScenario;

implementation

procedure TFormScenario.ListBoxActionsClick(Sender: TObject); {@0071BD50}
begin
end;

procedure TFormScenario.ButtonAddActionCameraClick(Sender: TObject); {@0071C3E4}
begin
end;

procedure TFormScenario.ButtonAddActionCameraTrackClick(Sender: TObject); {@0071C408}
begin
end;

procedure TFormScenario.ButtonAddActionGroupClick(Sender: TObject); {@0071C42C}
begin
end;

procedure TFormScenario.ButtonInsertActionCameraClick(Sender: TObject); {@0071C450}
begin
end;

procedure TFormScenario.ButtonInsertActionCameraTrackClick(Sender: TObject); {@0071C488}
begin
end;

procedure TFormScenario.ButtonInsertActionGroupClick(Sender: TObject); {@0071C4C0}
begin
end;

procedure TFormScenario.ButtonRemoveActionClick(Sender: TObject); {@0071C4F8}
begin
end;

procedure TFormScenario.ButtonClearActionsClick(Sender: TObject); {@0071C52C}
begin
end;

procedure TFormScenario.ButtonOffsetDeltaTimeClick(Sender: TObject); {@0071C548}
begin
end;

procedure TFormScenario.EditDeltaTimeChange(Sender: TObject); {@0071C618}
begin
end;

procedure TFormScenario.EditScenarioStateNameChange(Sender: TObject); {@0071C690}
begin
end;

procedure TFormScenario.EditCameraNameChange(Sender: TObject); {@0071C6FC}
begin
end;

procedure TFormScenario.EditCameraTrackNameChange(Sender: TObject); {@0071C774}
begin
end;

procedure TFormScenario.EditGroupNameChange(Sender: TObject); {@0071C7EC}
begin
end;

procedure TFormScenario.EditPlayerNameChange(Sender: TObject); {@0071C864}
begin
end;

procedure TFormScenario.EditSMStateNameChange(Sender: TObject); {@0071C8DC}
begin
end;

procedure TFormScenario.MemoSMVariablesChange(Sender: TObject); {@0071C954}
begin
end;

procedure TFormScenario.EditGRStateTargetObjectPlayerNameChange(Sender: TObject); {@0071C9CC}
begin
end;

procedure TFormScenario.EditGRStateTargetObjectGroupNameChange(Sender: TObject); {@0071CA44}
begin
end;

procedure TFormScenario.EditGRStateTargetObjectCustomNameChange(Sender: TObject); {@0071CABC}
begin
end;

procedure TFormScenario.ButtonGRStateTargetPositionClick(Sender: TObject); {@0071CB34}
begin
end;

procedure TFormScenario.CheckBoxGREnabledClick(Sender: TObject); {@0071CC40}
begin
end;

procedure TFormScenario.ButtonOpenClick(Sender: TObject); {@0071CC7C}
begin
end;

procedure TFormScenario.ButtonMergeClick(Sender: TObject); {@0071CCF8}
begin
end;

procedure TFormScenario.ButtonSaveClick(Sender: TObject); {@0071CD74}
begin
end;

procedure TFormScenario.ButtonAddActionClick(Sender: TObject); {@0071CDE0}
begin
end;

procedure TFormScenario.CheckBoxCanPlayImmediatelyClick(Sender: TObject); {@0071CE04}
begin
end;

procedure TFormScenario.ListBoxActionsEnable; {@0071B0F4}
begin
end;

procedure TFormScenario.ListBoxActionsDisable; {@0071B324}
begin
end;

procedure TFormScenario.ListBoxActionsRefresh; {@0071B554}
begin
end;

procedure TFormScenario.ListBoxActionStringRefresh; {@0071B920}
begin
end;

procedure TFormScenario.SetScenario(Value: TXScenario); {@0071BBF0}
begin
end;

function TFormScenario.GetAction: TXAction; {@0071BC18}
begin
end;

procedure TFormScenario.SetAction(Value: TXAction); {@0071BC7C}
begin
end;

function TFormScenario.GetIsGroupAction: Boolean; {@0071BCB8}
begin
end;

function TFormScenario.GetIsCameraAction: Boolean; {@0071BCE0}
begin
end;

function TFormScenario.GetIsAction: Boolean; {@0071BD08}
begin
end;

function TFormScenario.GetIsCameraTrackAction: Boolean; {@0071BD28}
begin
end;

function FormScenario: TFormScenario; {@0071B0D0}
begin
end;

end.
