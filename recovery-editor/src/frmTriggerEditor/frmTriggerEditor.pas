unit frmTriggerEditor;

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

uses
  frmAIXEditor;

{$R *.dfm}

function FormTriggerEditor: TFormTriggerEditor;
begin
  if not Assigned(vFormTriggerEditor) then
    vFormTriggerEditor := TFormTriggerEditor.Create(nil);
  Result := vFormTriggerEditor;
end;

procedure ReleaseFormTriggerEditor;
begin
  if Assigned(vFormTriggerEditor) then
  begin
    vFormTriggerEditor.Free;
    vFormTriggerEditor := nil;
  end;
end;

procedure TFormTriggerEditor.EventFieldDisabled;
begin
  ListBoxTrigger.OnClick := nil;
  ListBoxTriggerEvents.OnClick := nil;
  CheckBoxEnabled.OnClick := nil;
  CheckBoxFreeEventOnEnd.OnClick := nil;
  EditTriggerName.OnChange := nil;
  MemoTriggerDescription.OnChange := nil;
  EditEventName.OnChange := nil;
  EditEventStartTime.OnChange := nil;
  CheckBoxEventEnabled.OnClick := nil;
  EditEventPeriod.OnChange := nil;
  ComboBoxEventType.OnChange := nil;
  ComboBoxEventMode.OnChange := nil;
  EditEventOnEventState.OnChange := nil;
  EditEventEndTime.OnChange := nil;
end;

procedure TFormTriggerEditor.EventFieldEnabled;
begin
  ListBoxTrigger.OnClick := ListBoxTriggerClick;
  ListBoxTriggerEvents.OnClick := ListBoxTriggerEventsClick;
  CheckBoxEnabled.OnClick := CheckBoxEnabledClick;
  CheckBoxFreeEventOnEnd.OnClick := CheckBoxFreeEventOnEndClick;
  EditTriggerName.OnChange := EditTriggerNameChange;
  MemoTriggerDescription.OnChange := MemoTriggerDescriptionChange;
  EditEventName.OnChange := EditEventNameChange;
  EditEventStartTime.OnChange := EditEventStartTimeChange;
  CheckBoxEventEnabled.OnClick := CheckBoxEventEnabledClick;
  EditEventPeriod.OnChange := EditEventPeriodChange;
  ComboBoxEventType.OnChange := ComboBoxEventTypeChange;
  ComboBoxEventMode.OnChange := ComboBoxEventModeChange;
  EditEventOnEventState.OnChange := EditEventOnEventStateChange;
  EditEventEndTime.OnChange := EditEventEndTimeChange;
end;

function TFormTriggerEditor.GetTriggerManager: TXTriggerManager;
begin
  if Assigned(FProject) then
    Result := FProject.TriggerManager
  else
    Result := nil;
end;

function TFormTriggerEditor.GetSelectedTrigger: TXTrigger;
begin
  if TriggerManager <> nil then
    Result := TriggerManager.Trigger[ListBoxTrigger.ItemIndex]
  else
    Result := nil;
end;

function TFormTriggerEditor.GetSelectedTriggerEvent: TXTriggerEvent;
begin
  if SelectedTrigger <> nil then
    Result := SelectedTrigger.Events[ListBoxTriggerEvents.ItemIndex]
  else
    Result := nil;
end;

procedure TFormTriggerEditor.SetProject(Value: TXProject);
var
  I: Integer;
begin
  EventFieldDisabled;
  ListBoxTrigger.Clear;
  ListBoxTrigger.Enabled := False;
  ButtonTriggerAdd.Enabled := False;
  ButtonTriggerRemove.Enabled := False;
  ListBoxTriggerEvents.Clear;
  ListBoxTriggerEvents.Enabled := False;
  ButtonAddTriggerEvent.Enabled := False;
  ButtonRemoveTriggerEvent.Enabled := False;
  CheckBoxEnabled.Enabled := False;
  CheckBoxFreeEventOnEnd.Enabled := False;
  ButtonStateMachine.Enabled := False;
  EditTriggerName.Text := '';
  EditTriggerName.Enabled := False;
  MemoTriggerDescription.Text := '';
  MemoTriggerDescription.Enabled := False;
  EditEventStartTime.Text := '';
  EditEventStartTime.Enabled := False;
  EditEventName.Text := '';
  EditEventName.Enabled := False;
  EditEventEndTime.Text := '';
  EditEventEndTime.Enabled := False;
  EditEventPeriod.Text := '';
  EditEventPeriod.Enabled := False;
  ComboBoxEventType.Enabled := False;
  ComboBoxEventMode.Enabled := False;
  EditEventOnEventState.Text := '';
  EditEventOnEventState.Enabled := False;
  CheckBoxEventEnabled.Enabled := False;
  FProject := Value;
  if Assigned(FProject) then
  begin
    ListBoxTrigger.Enabled := True;
    ButtonTriggerAdd.Enabled := True;
    ButtonTriggerRemove.Enabled := True;
    for I := 0 to FProject.TriggerManager.Count - 1 do
      ListBoxTrigger.Items.Add(FProject.TriggerManager.Trigger[I].Name);
  end;
  EventFieldEnabled;
end;

procedure TFormTriggerEditor.ListBoxTriggerClick(Sender: TObject);
var
  I: Integer;
begin
  EventFieldDisabled;
  if SelectedTrigger <> nil then
  begin
    ListBoxTriggerEvents.Clear;
    ListBoxTriggerEvents.Enabled := True;
    for I := 0 to SelectedTrigger.Events.Count - 1 do
      ListBoxTriggerEvents.Items.Add(SelectedTrigger.Events[I].DisplayName);
    ButtonAddTriggerEvent.Enabled := True;
    ButtonRemoveTriggerEvent.Enabled := True;
    CheckBoxEnabled.Enabled := True;
    CheckBoxEnabled.Checked := SelectedTrigger.Enabled;
    CheckBoxFreeEventOnEnd.Enabled := True;
    CheckBoxFreeEventOnEnd.Checked := SelectedTrigger.FreeEventOnEnd;
    ButtonStateMachine.Enabled := True;
    EditTriggerName.Enabled := True;
    EditTriggerName.Text := SelectedTrigger.Name;
    MemoTriggerDescription.Enabled := True;
    MemoTriggerDescription.Text := SelectedTrigger.Description;
    EditEventStartTime.Text := '';
    EditEventStartTime.Enabled := False;
    EditEventName.Text := '';
    EditEventName.Enabled := False;
    EditEventEndTime.Text := '';
    EditEventEndTime.Enabled := False;
    EditEventPeriod.Text := '';
    EditEventPeriod.Enabled := False;
    ComboBoxEventType.Enabled := False;
    ComboBoxEventMode.Enabled := False;
    EditEventOnEventState.Text := '';
    EditEventOnEventState.Enabled := False;
    CheckBoxEventEnabled.Enabled := False;
  end;
  EventFieldEnabled;
end;

procedure TFormTriggerEditor.ButtonTriggerAddClick(Sender: TObject);
var
  Trigger: TXTrigger;
  S: string;
begin
  if TriggerManager <> nil then
  begin
    S := Format('Trigger%d', [TriggerManager.Count]);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      Trigger := TriggerManager.Add;
      Trigger.Name := S;
      ListBoxTrigger.Items.Add(Trigger.Name);
    end;
  end;
end;

procedure TFormTriggerEditor.ButtonTriggerRemoveClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    TriggerManager.Remove(SelectedTrigger);
    Project := FProject;
  end;
end;

procedure TFormTriggerEditor.ListBoxTriggerEventsClick(Sender: TObject);
var
  TriggerEvent: TXTriggerEvent;
begin
  EventFieldDisabled;
  TriggerEvent := SelectedEvent;
  if Assigned(TriggerEvent) then
  begin
    EditEventStartTime.Enabled := True;
    EditEventStartTime.Text := FloatToStr(TriggerEvent.StartTime);
    EditEventName.Enabled := True;
    EditEventName.Text := TriggerEvent.Name;
    EditEventEndTime.Enabled := True;
    EditEventEndTime.Text := FloatToStr(TriggerEvent.EndTime);
    EditEventPeriod.Enabled := True;
    EditEventPeriod.Text := FloatToStr(TriggerEvent.Period);
    ComboBoxEventType.Enabled := True;
    ComboBoxEventType.ItemIndex := Ord(TriggerEvent.EventType);
    ComboBoxEventMode.Enabled := True;
    ComboBoxEventMode.ItemIndex := Ord(TriggerEvent.EventMode);
    EditEventOnEventState.Enabled := True;
    EditEventOnEventState.Text := TriggerEvent.OnEventState;
    CheckBoxEventEnabled.Enabled := True;
    CheckBoxEventEnabled.Checked := TriggerEvent.Enabled;
  end;
  EventFieldEnabled;
end;

procedure TFormTriggerEditor.CheckBoxEnabledClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
    SelectedTrigger.Enabled := CheckBoxEnabled.Checked;
end;

procedure TFormTriggerEditor.CheckBoxFreeEventOnEndClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
    SelectedTrigger.FreeEventOnEnd := CheckBoxFreeEventOnEnd.Checked;
end;

procedure TFormTriggerEditor.ButtonStateMachineClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    SetAIXEditor(GetAIXEditorList(SelectedTrigger.StateMachine, nil));
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditor.Show;
  end;
end;

procedure TFormTriggerEditor.EditTriggerNameChange(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    SelectedTrigger.Name := EditTriggerName.Text;
    ListBoxTrigger.Items[ListBoxTrigger.ItemIndex] := SelectedTrigger.Name;
  end;
end;

procedure TFormTriggerEditor.MemoTriggerDescriptionChange(Sender: TObject);
begin
  if SelectedTrigger <> nil then
    SelectedTrigger.Description := MemoTriggerDescription.Text;
end;

procedure TFormTriggerEditor.ButtonAddTriggerEventClick(Sender: TObject);
var
  TriggerEvent: TXTriggerEvent;
  S: string;
begin
  if SelectedTrigger <> nil then
  begin
    S := Format('Event%d', [SelectedTrigger.Events.Count]);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      TriggerEvent := SelectedTrigger.Events.Add;
      TriggerEvent.Name := S;
      ListBoxTriggerEvents.Items.Add(TriggerEvent.DisplayName);
    end;
  end;
end;

procedure TFormTriggerEditor.ButtonRemoveTriggerEventClick(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedTrigger.Events.Delete(ListBoxTriggerEvents.ItemIndex);
    ListBoxTriggerClick(Sender);
  end;
end;

procedure TFormTriggerEditor.EditEventNameChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.Name := EditEventName.Text;
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.EditEventStartTimeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.StartTime := StrToFloatDef(EditEventStartTime.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventStartTimeClick(Sender: TObject);
begin

end;

procedure TFormTriggerEditor.EditEventEndTimeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EndTime := StrToFloatDef(EditEventEndTime.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventEndTimeClick(Sender: TObject);
begin

end;

procedure TFormTriggerEditor.CheckBoxEventEnabledClick(Sender: TObject);
begin
  if SelectedEvent <> nil then
    SelectedEvent.Enabled := CheckBoxEventEnabled.Checked;
end;

procedure TFormTriggerEditor.EditEventPeriodChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.Period := StrToFloatDef(EditEventPeriod.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventPeriodClick(Sender: TObject);
begin

end;

procedure TFormTriggerEditor.ComboBoxEventTypeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EventType := TXTriggerEventType(ComboBoxEventType.ItemIndex);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.ComboBoxEventModeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EventMode := TXTriggerEventMode(ComboBoxEventMode.ItemIndex);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.EditEventOnEventStateChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
    SelectedEvent.OnEventState := EditEventOnEventState.Text;
end;

procedure TFormTriggerEditor.ButtonExportBinClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and SaveDialog.Execute then
    TriggerManager.SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormTriggerEditor.ButtonImportBinClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and OpenDialog.Execute then
  begin
    TriggerManager.LoadFromBinFile(OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormTriggerEditor.ButtonExportTextClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and SaveDialog.Execute then
    TriggerManager.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormTriggerEditor.ButtonImportTextClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and OpenDialog.Execute then
  begin
    TriggerManager.LoadFromTextFile(OpenDialog.FileName);
    Project := FProject;
  end;
end;

initialization

finalization
  ReleaseFormTriggerEditor;

end.
