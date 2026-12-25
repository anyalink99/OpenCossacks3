unit frmScenarios;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, Buttons, XScenario;

type
  TFormScenarios = class(TForm)
    LabelScenarioList: TLabel;
    ListBoxScenarioList: TListBox;
    ButtonAdd: TButton;
    ButtonRemove: TButton;
    ButtonEdit: TButton;
    LabelCurrentScenario: TLabel;
    ButtonStateMachine: TButton;
    ButtonLoad: TButton;
    ButtonSave: TButton;
    ComboBoxCurrentScenario: TComboBox;
    ProgressBar: TProgressBar;
    ButtonPlay: TButton;
    ButtonStop: TButton;
    ButtonPause: TButton;
    ButtonRecord: TButton;
    SpeedButtonStayOnTop: TSpeedButton;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    ButtonMerge: TButton;
    procedure ListBoxScenarioListClick(Sender: TObject);
    procedure ComboBoxCurrentScenarioChange(Sender: TObject);
    procedure ButtonPlayClick(Sender: TObject);
    procedure ButtonStopClick(Sender: TObject);
    procedure ButtonPauseClick(Sender: TObject);
    procedure ButtonRecordClick(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure FormHide(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonMergeClick(Sender: TObject);
    procedure ButtonAddClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonEditClick(Sender: TObject);
  private
    FScenarioList: TXScenarioList;
    procedure SetScenarioList(Value: TXScenarioList);
    function GetCurrentScenarioListBox: TXScenario;
    function GetCurrentScenarioComboBox: TXScenario;
    procedure CurrentScenarioRecordingActionEvent(Sender: TObject);
    procedure CurrentScenarioPlayingActionEvent(Sender: TObject);
    procedure ListBoxScenarioListEnable;
    procedure ListBoxScenarioListDisable;
    procedure ListBoxScenarioListRefresh;
    procedure ComboBoxCurrentScenarioRefresh;
    procedure PlayerButtonsDisable;
    procedure PlayerButtonsCurrentScenarioRefresh;
    procedure PlayerButtonSTOPlayStateRefresh;
    procedure PlayerButtonSTOStopStateRefresh;
    procedure PlayerButtonSTOPauseStateRefresh;
    procedure PlayerButtonSTORecordStateRefresh;
    procedure PlayerProgressBarRefresh;
  published
    property ScenarioList: TXScenarioList read FScenarioList write SetScenarioList;
    property CurrentScenarioListBox: TXScenario read GetCurrentScenarioListBox;
    property CurrentScenarioComboBox: TXScenario read GetCurrentScenarioComboBox;
  end;

function FormScenarios: TFormScenarios;
procedure ReleaseFormScenarios;

implementation

uses
  frmAIXEditor, frmScenario;

{$R *.dfm}

var
  vFormScenarios: TFormScenarios;

function FormScenarios: TFormScenarios;
begin
  if vFormScenarios = nil then
    vFormScenarios := TFormScenarios.Create(nil);
  Result := vFormScenarios;
end;

procedure ReleaseFormScenarios;
begin
  if vFormScenarios <> nil then
  begin
    vFormScenarios.Free;
    vFormScenarios := nil;
  end;
end;

procedure TFormScenarios.SetScenarioList(Value: TXScenarioList);
begin
  FScenarioList := Value;
  if FScenarioList <> nil then
  begin
    ListBoxScenarioListEnable;
    ListBoxScenarioListRefresh;
    ComboBoxCurrentScenarioRefresh;
    FScenarioList.OnActionPlayed := CurrentScenarioPlayingActionEvent;
    FScenarioList.OnActionRecorded := CurrentScenarioRecordingActionEvent;
  end
  else
  begin
    ListBoxScenarioListDisable;
    ListBoxScenarioListRefresh;
    ComboBoxCurrentScenarioRefresh;
    FScenarioList.OnActionPlayed := nil;
    FScenarioList.OnActionRecorded := nil;
  end;
end;

function TFormScenarios.GetCurrentScenarioListBox: TXScenario;
begin
  Result := nil;
  if (FScenarioList <> nil) and (ListBoxScenarioList.ItemIndex >= 0) and
    (ListBoxScenarioList.ItemIndex < FScenarioList.CountScenarios) then
    Result := FScenarioList.GetScenario(ListBoxScenarioList.ItemIndex);
end;

function TFormScenarios.GetCurrentScenarioComboBox: TXScenario;
begin
  Result := nil;
  if (FScenarioList <> nil) and (ComboBoxCurrentScenario.ItemIndex > 0) and
    (ComboBoxCurrentScenario.ItemIndex <= FScenarioList.CountScenarios) then
    Result := FScenarioList.GetScenario(ComboBoxCurrentScenario.ItemIndex - 1);
end;

procedure TFormScenarios.CurrentScenarioRecordingActionEvent(Sender: TObject);
begin
  ProgressBar.Max := TXScenario(Sender).CountActions;
  if ProgressBar.Position < ProgressBar.Max then
    ProgressBar.Position := ProgressBar.Position + 1
  else
    ProgressBar.Position := 0;
end;

procedure TFormScenarios.CurrentScenarioPlayingActionEvent(Sender: TObject);
begin
  if ProgressBar.Max < TXScenario(Sender).Index then
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := TXScenario(Sender).CountActions;
  end;
  ProgressBar.Position := TXScenario(Sender).Index;
end;

procedure TFormScenarios.ListBoxScenarioListEnable;
begin
  ButtonAdd.Enabled := True;
  ButtonRemove.Enabled := False;
  ButtonEdit.Enabled := False;
  ButtonStateMachine.Enabled := True;
  ButtonLoad.Enabled := True;
  ButtonMerge.Enabled := True;
  ButtonSave.Enabled := True;
end;

procedure TFormScenarios.ListBoxScenarioListDisable;
begin
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonEdit.Enabled := False;
  ButtonStateMachine.Enabled := False;
  ButtonLoad.Enabled := False;
  ButtonMerge.Enabled := False;
  ButtonSave.Enabled := False;
end;

procedure TFormScenarios.ListBoxScenarioListRefresh;
var
  I: Integer;
begin
  ListBoxScenarioList.Clear;
  if FScenarioList <> nil then
  begin
    ListBoxScenarioList.Enabled := True;
    for I := 0 to FScenarioList.CountScenarios - 1 do
      ListBoxScenarioList.Items.Add(FScenarioList.GetScenario(I).Name);
  end
  else
    ListBoxScenarioList.Enabled := False;
end;

procedure TFormScenarios.ComboBoxCurrentScenarioRefresh;
var
  I: Integer;
begin
  ComboBoxCurrentScenario.Clear;
  if FScenarioList <> nil then
  begin
    ComboBoxCurrentScenario.Enabled := True;
    ComboBoxCurrentScenario.Items.Add('');
    for I := 0 to FScenarioList.CountScenarios - 1 do
      ComboBoxCurrentScenario.Items.Add(FScenarioList.GetScenario(I).Name);
    ComboBoxCurrentScenario.ItemIndex := 0;
    if FScenarioList.CurrentScenario <> nil then
      ComboBoxCurrentScenario.ItemIndex := FScenarioList.CurrentScenarioIndex + 1;
  end
  else
  begin
    ComboBoxCurrentScenario.Enabled := False;
    ComboBoxCurrentScenario.ItemIndex := 0;
  end;
  PlayerButtonsCurrentScenarioRefresh;
end;

procedure TFormScenarios.PlayerButtonsDisable;
begin
  ButtonPlay.Enabled := False;
  ButtonStop.Enabled := False;
  ButtonPause.Enabled := False;
  ButtonRecord.Enabled := False;
end;

procedure TFormScenarios.PlayerButtonsCurrentScenarioRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    if CurrentScenarioComboBox.State = spmNone then
      PlayerButtonSTOStopStateRefresh
    else if CurrentScenarioComboBox.State = spmPlaying then
      PlayerButtonSTOPlayStateRefresh
    else if CurrentScenarioComboBox.State = spmRecording then
      PlayerButtonSTORecordStateRefresh;
  end
  else
    PlayerButtonsDisable;
  PlayerProgressBarRefresh;
end;

procedure TFormScenarios.PlayerButtonSTOPlayStateRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    ButtonPlay.Enabled := False;
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := True;
    ButtonRecord.Enabled := False;
  end
  else
    PlayerButtonsDisable;
end;

procedure TFormScenarios.PlayerButtonSTOStopStateRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    ButtonPlay.Enabled := True;
    ButtonStop.Enabled := False;
    ButtonPause.Enabled := False;
    ButtonRecord.Enabled := True;
  end
  else
    PlayerButtonsDisable;
end;

procedure TFormScenarios.PlayerButtonSTOPauseStateRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := False;
  end
  else
    PlayerButtonsDisable;
end;

procedure TFormScenarios.PlayerButtonSTORecordStateRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    ButtonPlay.Enabled := False;
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := True;
    ButtonRecord.Enabled := False;
  end
  else
    PlayerButtonsDisable;
end;

procedure TFormScenarios.PlayerProgressBarRefresh;
begin
  if CurrentScenarioComboBox <> nil then
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := CurrentScenarioComboBox.CountActions;
    ProgressBar.Position := CurrentScenarioComboBox.Index;
  end
  else
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := 0;
    ProgressBar.Position := 0;
  end;
end;

procedure TFormScenarios.ListBoxScenarioListClick(Sender: TObject);
begin
  if CurrentScenarioListBox <> nil then
  begin
    ButtonRemove.Enabled := True;
    ButtonEdit.Enabled := True;
  end
  else
  begin
    ButtonRemove.Enabled := False;
    ButtonEdit.Enabled := False;
  end;
end;

procedure TFormScenarios.ComboBoxCurrentScenarioChange(Sender: TObject);
begin
  if (CurrentScenarioComboBox <> nil) and (FScenarioList.CurrentScenario <> CurrentScenarioComboBox) then
  begin
    FScenarioList.CurrentScenario := CurrentScenarioComboBox;
    PlayerButtonsCurrentScenarioRefresh;
  end
  else if CurrentScenarioComboBox = nil then
    PlayerButtonsCurrentScenarioRefresh;
end;

procedure TFormScenarios.ButtonPlayClick(Sender: TObject);
begin
  if (CurrentScenarioComboBox <> nil) and (FScenarioList.CurrentScenario = CurrentScenarioComboBox) then
  begin
    if not ButtonRecord.Enabled then
      FScenarioList.CurrentScenario.ContinuePlayingScenario
    else
      FScenarioList.CurrentScenario.BeginPlayingScenario;
    PlayerButtonSTOPlayStateRefresh;
  end;
  PlayerProgressBarRefresh;
end;

procedure TFormScenarios.ButtonStopClick(Sender: TObject);
begin
  if (CurrentScenarioComboBox <> nil) and (FScenarioList.CurrentScenario = CurrentScenarioComboBox) then
  begin
    PlayerButtonSTOStopStateRefresh;
    if FScenarioList.CurrentScenarioProgressMode = spmRecording then
      FScenarioList.CurrentScenario.EndRecordingScenario
    else if FScenarioList.CurrentScenarioProgressMode = spmPlaying then
      FScenarioList.CurrentScenario.EndPlayingScenario
    else
    begin
      FScenarioList.CurrentScenario.EndRecordingScenario;
      FScenarioList.CurrentScenario.EndPlayingScenario;
    end;
  end;
  PlayerProgressBarRefresh;
end;

procedure TFormScenarios.ButtonPauseClick(Sender: TObject);
begin
  if (CurrentScenarioComboBox <> nil) and (FScenarioList.CurrentScenario = CurrentScenarioComboBox) then
  begin
    PlayerButtonSTOPauseStateRefresh;
    if FScenarioList.CurrentScenarioProgressMode = spmRecording then
    begin
      FScenarioList.CurrentScenario.SetScenarioProgressMode(spmNone);
      ButtonRecord.Enabled := True;
    end
    else if FScenarioList.CurrentScenarioProgressMode = spmRecording then
    begin
      FScenarioList.CurrentScenario.SetScenarioProgressMode(spmNone);
      ButtonPlay.Enabled := True;
    end;
  end;
  PlayerProgressBarRefresh;
end;

procedure TFormScenarios.ButtonRecordClick(Sender: TObject);
begin
  if (CurrentScenarioComboBox <> nil) and (FScenarioList.CurrentScenario = CurrentScenarioComboBox) then
  begin
    if not ButtonPlay.Enabled then
      FScenarioList.CurrentScenario.ContinueRecordingScenario
    else
      FScenarioList.CurrentScenario.BeginRecordingScenario;
    PlayerButtonSTORecordStateRefresh;
  end;
  PlayerProgressBarRefresh;
end;

procedure TFormScenarios.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TFormScenarios.FormHide(Sender: TObject);
begin
  if FScenarioList <> nil then
  begin
    FScenarioList.OnActionPlayed := nil;
    FScenarioList.OnActionRecorded := nil;
  end;
end;

procedure TFormScenarios.FormShow(Sender: TObject);
begin
  if FScenarioList <> nil then
  begin
    FScenarioList.OnActionPlayed := CurrentScenarioPlayingActionEvent;
    FScenarioList.OnActionRecorded := CurrentScenarioRecordingActionEvent;
  end;
end;

procedure TFormScenarios.ButtonStateMachineClick(Sender: TObject);
begin
  if FScenarioList <> nil then
  begin
    AIXEditor.StateMachine := FScenarioList.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
    AIXEditor.StateMachine := nil;
  end;
end;

procedure TFormScenarios.ButtonLoadClick(Sender: TObject);
begin
  if (FScenarioList <> nil) and OpenDialog.Execute then
  begin
    FScenarioList.LoadFromTextFile(OpenDialog.FileName, False);
    ScenarioList := FScenarioList;
  end;
end;

procedure TFormScenarios.ButtonSaveClick(Sender: TObject);
begin
  if (FScenarioList <> nil) and SaveDialog.Execute then
    FScenarioList.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormScenarios.ButtonMergeClick(Sender: TObject);
begin
  if (FScenarioList <> nil) and OpenDialog.Execute then
  begin
    FScenarioList.LoadFromTextFile(OpenDialog.FileName, True);
    ScenarioList := FScenarioList;
  end;
end;

procedure TFormScenarios.ButtonAddClick(Sender: TObject);
var
  Name: string;
  Confirmed: Boolean;
begin
  if FScenarioList <> nil then
  begin
    Name := 'Scenario' + IntToStr(FScenarioList.CountScenarios);
    Confirmed := InputQuery('Input Box', 'Prompt', Name);
    if Confirmed then
    begin
      FScenarioList.AddScenario;
      FScenarioList.GetScenario(FScenarioList.CountScenarios - 1).Name := Name;
      ListBoxScenarioListRefresh;
      ListBoxScenarioListClick(Sender);
      ComboBoxCurrentScenarioRefresh;
    end;
  end;
end;

procedure TFormScenarios.ButtonRemoveClick(Sender: TObject);
begin
  if CurrentScenarioListBox <> nil then
  begin
    FScenarioList.RemoveScenario(CurrentScenarioListBox);
    ListBoxScenarioList.ItemIndex := -1;
    ComboBoxCurrentScenario.ItemIndex := FScenarioList.CurrentScenarioIndex;
    ListBoxScenarioListRefresh;
    ListBoxScenarioListClick(Sender);
    ComboBoxCurrentScenarioRefresh;
  end;
end;

procedure TFormScenarios.ButtonEditClick(Sender: TObject);
begin
  if CurrentScenarioListBox <> nil then
  begin
    FormScenario.Scenario := CurrentScenarioListBox;
    FormScenario.ShowModal;
  end;
end;

initialization

finalization
  ReleaseFormScenarios;

end.
