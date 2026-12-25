unit frmTriggerEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject, XTrigger;

type
  TFormTriggerEditor = class(TForm)
    LabelTrigger: TLabel;
    ListBoxTrigger: TListBox;
    ButtonTriggerAdd: TButton;
    ButtonTriggerRemove: TButton;
    LabelTriggerEvents: TLabel;
    ListBoxTriggerEvents: TListBox;
    ButtonAddTriggerEvent: TButton;
    ButtonRemoveTriggerEvent: TButton;
    CheckBoxEnabled: TCheckBox;
    CheckBoxFreeEventOnEnd: TCheckBox;
    ButtonStateMachine: TButton;
    LabelTriggerName: TLabel;
    EditTriggerName: TEdit;
    LabelTriggerDescription: TLabel;
    MemoTriggerDescription: TMemo;
    LabelEventStartTime: TLabel;
    EditEventStartTime: TEdit;
    LabelEventEndTime: TLabel;
    LabelEventName: TLabel;
    EditEventName: TEdit;
    EditEventEndTime: TEdit;
    LabelEventPeriod: TLabel;
    EditEventPeriod: TEdit;
    LabelEventType: TLabel;
    ComboBoxEventType: TComboBox;
    LabelEventMode: TLabel;
    ComboBoxEventMode: TComboBox;
    LabelOnEventState: TLabel;
    EditEventOnEventState: TEdit;
    CheckBoxEventEnabled: TCheckBox;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonExportBin: TButton;
    ButtonImportBin: TButton;
    ButtonExportText: TButton;
    ButtonImportText: TButton;
    procedure ListBoxTriggerClick(Sender: TObject);
    procedure ButtonTriggerAddClick(Sender: TObject);
    procedure ButtonTriggerRemoveClick(Sender: TObject);
    procedure ListBoxTriggerEventsClick(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure CheckBoxFreeEventOnEndClick(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
    procedure EditTriggerNameChange(Sender: TObject);
    procedure MemoTriggerDescriptionChange(Sender: TObject);
    procedure ButtonAddTriggerEventClick(Sender: TObject);
    procedure ButtonRemoveTriggerEventClick(Sender: TObject);
    procedure EditEventNameChange(Sender: TObject);
    procedure EditEventStartTimeChange(Sender: TObject);
    procedure SpeedButtonEventStartTimeClick(Sender: TObject);
    procedure SpeedButtonEventEndTimeClick(Sender: TObject);
    procedure CheckBoxEventEnabledClick(Sender: TObject);
    procedure EditEventPeriodChange(Sender: TObject);
    procedure SpeedButtonEventPeriodClick(Sender: TObject);
    procedure ComboBoxEventTypeChange(Sender: TObject);
    procedure ComboBoxEventModeChange(Sender: TObject);
    procedure EditEventOnEventStateChange(Sender: TObject);
    procedure EditEventEndTimeChange(Sender: TObject);
    procedure ButtonExportBinClick(Sender: TObject);
    procedure ButtonImportBinClick(Sender: TObject);
    procedure ButtonExportTextClick(Sender: TObject);
    procedure ButtonImportTextClick(Sender: TObject);
  private
    FProject: TXProject;
    function GetTriggerManager: TXTriggerManager;
    procedure SetProject(Value: TXProject);
    function GetSelectedTrigger: TXTrigger;
    procedure EventFieldDisabled;
    procedure EventFieldEnabled;
    function GetSelectedTriggerEvent: TXTriggerEvent;
  published
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property Project: TXProject read FProject write SetProject;
    property SelectedTrigger: TXTrigger read GetSelectedTrigger;
    property SelectedEvent: TXTriggerEvent read GetSelectedTriggerEvent;
  end;

var
  vFormTriggerEditor: TFormTriggerEditor;

function FormTriggerEditor: TFormTriggerEditor;
procedure ReleaseFormTriggerEditor;

implementation

procedure TFormTriggerEditor.ListBoxTriggerClick(Sender: TObject); {@006D8554}
begin
end;

procedure TFormTriggerEditor.ButtonTriggerAddClick(Sender: TObject); {@006D877C}
begin
end;

procedure TFormTriggerEditor.ButtonTriggerRemoveClick(Sender: TObject); {@006D8868}
begin
end;

procedure TFormTriggerEditor.ListBoxTriggerEventsClick(Sender: TObject); {@006D889C}
begin
end;

procedure TFormTriggerEditor.CheckBoxEnabledClick(Sender: TObject); {@006D8A1C}
begin
end;

procedure TFormTriggerEditor.CheckBoxFreeEventOnEndClick(Sender: TObject); {@006D8A48}
begin
end;

procedure TFormTriggerEditor.ButtonStateMachineClick(Sender: TObject); {@006D8A74}
begin
end;

procedure TFormTriggerEditor.EditTriggerNameChange(Sender: TObject); {@006D8AC0}
begin
end;

procedure TFormTriggerEditor.MemoTriggerDescriptionChange(Sender: TObject); {@006D8B50}
begin
end;

procedure TFormTriggerEditor.ButtonAddTriggerEventClick(Sender: TObject); {@006D8BB4}
begin
end;

procedure TFormTriggerEditor.ButtonRemoveTriggerEventClick(Sender: TObject); {@006D8CB8}
begin
end;

procedure TFormTriggerEditor.EditEventNameChange(Sender: TObject); {@006D8CF4}
begin
end;

procedure TFormTriggerEditor.EditEventStartTimeChange(Sender: TObject); {@006D8D94}
begin
end;

procedure TFormTriggerEditor.SpeedButtonEventStartTimeClick(Sender: TObject); {@006D8E40}
begin
end;

procedure TFormTriggerEditor.SpeedButtonEventEndTimeClick(Sender: TObject); {@006D8EF0}
begin
end;

procedure TFormTriggerEditor.CheckBoxEventEnabledClick(Sender: TObject); {@006D8EF4}
begin
end;

procedure TFormTriggerEditor.EditEventPeriodChange(Sender: TObject); {@006D8F20}
begin
end;

procedure TFormTriggerEditor.SpeedButtonEventPeriodClick(Sender: TObject); {@006D8FCC}
begin
end;

procedure TFormTriggerEditor.ComboBoxEventTypeChange(Sender: TObject); {@006D8FD0}
begin
end;

procedure TFormTriggerEditor.ComboBoxEventModeChange(Sender: TObject); {@006D9060}
begin
end;

procedure TFormTriggerEditor.EditEventOnEventStateChange(Sender: TObject); {@006D90F0}
begin
end;

procedure TFormTriggerEditor.EditEventEndTimeChange(Sender: TObject); {@006D8E44}
begin
end;

procedure TFormTriggerEditor.ButtonExportBinClick(Sender: TObject); {@006D9154}
begin
end;

procedure TFormTriggerEditor.ButtonImportBinClick(Sender: TObject); {@006D91C4}
begin
end;

procedure TFormTriggerEditor.ButtonExportTextClick(Sender: TObject); {@006D9244}
begin
end;

procedure TFormTriggerEditor.ButtonImportTextClick(Sender: TObject); {@006D92B4}
begin
end;

function TFormTriggerEditor.GetTriggerManager: TXTriggerManager; {@006D82D8}
begin
end;

procedure TFormTriggerEditor.SetProject(Value: TXProject); {@006D8354}
begin
end;

function TFormTriggerEditor.GetSelectedTrigger: TXTrigger; {@006D82F0}
begin
end;

procedure TFormTriggerEditor.EventFieldDisabled; {@006D8084}
begin
end;

procedure TFormTriggerEditor.EventFieldEnabled; {@006D81A0}
begin
end;

function TFormTriggerEditor.GetSelectedTriggerEvent: TXTriggerEvent; {@006D8320}
begin
end;

function FormTriggerEditor: TFormTriggerEditor; {@006D8044}
begin
end;

procedure ReleaseFormTriggerEditor; {@006D8068}
begin
end;

end.
