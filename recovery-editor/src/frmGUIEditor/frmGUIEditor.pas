unit frmGUIEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons, Spin,
  XGui;

type
  TGUIEditor = class(TForm)
    PageControlSetup: TPageControl;
    TabSheet1: TTabSheet;
    LabelStateCreateGUI: TLabel;
    LabelStateDestroyGUI: TLabel;
    LabelStateUpdateGUI: TLabel;
    LabelStateOnPressGUI: TLabel;
    LabelStateOnUnPressGUI: TLabel;
    LabelStateProgressGUI: TLabel;
    LabelStateResizeGUI: TLabel;
    LabelProgressInterval: TLabel;
    LabelStateOnMouseEnterGUI: TLabel;
    LabelStateOnMouseLeaveGUI: TLabel;
    EditStateCreateGUI: TEdit;
    EditStateDestroyGUI: TEdit;
    EditStateUpdateGUI: TEdit;
    EditStateOnPressGUI: TEdit;
    EditStateOnUnPressGUI: TEdit;
    EditStateProgressGUI: TEdit;
    EditStateResizeGUI: TEdit;
    EditProgressInterval: TEdit;
    EditStateOnMouseEnterGUI: TEdit;
    EditStateOnMouseLeaveGUI: TEdit;
    TabSheet2: TTabSheet;
    LabelDefaultIndex: TLabel;
    SpinEditDefaultCursorIndex: TSpinEdit;
    PanelCommon: TPanel;
    ButtonOpen: TButton;
    ButtonSave: TButton;
    PanelFileSetup: TPanel;
    ButtonStateMachine: TButton;
    EditStateMachineFileName: TEdit;
    LabelStateMachineFileName: TLabel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    LabelStateOnPressMiniMap: TLabel;
    EditStateOnPressMiniMap: TEdit;
    ButtonMiniMap: TButton;
    PanelDecorDivide: TPanel;
    LabelStateOnEndSelection: TLabel;
    EditStateOnEndSelection: TEdit;
    EditStateOnBeginSelection: TEdit;
    LabelStateOnBeginSelection: TLabel;
    EditStateOnProcessSelection: TEdit;
    LabelStateOnProcessSelection: TLabel;
    CheckBoxProgressEnabled: TCheckBox;
    LabelStateOnKeyDown: TLabel;
    EditStateOnKeyDown: TEdit;
    EditKeyRepeatDelay: TEdit;
    LabelKeyRepeatDelay: TLabel;
    LabelKeyDoubleDelay: TLabel;
    EditKeyDoubleDelay: TEdit;
    LabelStateOnHintGUI: TLabel;
    EditStateOnHintGUI: TEdit;
    EditHintWaitDelay: TEdit;
    LabelHintWaitDelay: TLabel;
    LabelStateOnMouseMove: TLabel;
    EditStateOnMouseMove: TEdit;
    LabelStateOnCmdExecute: TLabel;
    EditStateOnCmdExecute: TEdit;
    LabelStateOnChange: TLabel;
    EditStateOnChange: TEdit;
    LabelStateOnClick: TLabel;
    EditStateOnClick: TEdit;
    LabelStateOnGUIHookEvent: TLabel;
    EditStateOnGUIHookEvent: TEdit;
    LabelStateOnLanChange: TLabel;
    EditStateOnLanChange: TEdit;
    EditStateOnBeforeCmdExecute: TEdit;
    LabelStateOnBeforeCmdExecute: TLabel;
    SpeedButtonStayOnTop: TSpeedButton;
    ButtonStateMachineNoModal: TButton;
    procedure EditStateMachineFileNameChange(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
    procedure EditStateCreateGUIChange(Sender: TObject);
    procedure EditStateDestroyGUIChange(Sender: TObject);
    procedure EditStateUpdateGUIChange(Sender: TObject);
    procedure EditStateOnPressGUIChange(Sender: TObject);
    procedure EditStateOnUnPressGUIChange(Sender: TObject);
    procedure EditStateOnPressMiniMapChange(Sender: TObject);
    procedure ButtonMiniMapClick(Sender: TObject);
    procedure EditStateProgressGUIChange(Sender: TObject);
    procedure EditStateResizeGUIChange(Sender: TObject);
    procedure EditProgressIntervalChange(Sender: TObject);
    procedure CheckBoxProgressEnabledClick(Sender: TObject);
    procedure ButtonOpenClick(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure EditStateOnMouseEnterGUIChange(Sender: TObject);
    procedure EditStateOnMouseLeaveGUIChange(Sender: TObject);
    procedure SpinEditDefaultCursorIndexChange(Sender: TObject);
    procedure EditStateOnBeginSelectionChange(Sender: TObject);
    procedure EditStateOnEndSelectionChange(Sender: TObject);
    procedure EditStateOnProcessSelectionChange(Sender: TObject);
    procedure EditStateOnKeyDownChange(Sender: TObject);
    procedure EditKeyRepeatDelayChange(Sender: TObject);
    procedure EditKeyDoubleDelayChange(Sender: TObject);
    procedure EditStateOnHintGUIChange(Sender: TObject);
    procedure EditHintWaitDelayChange(Sender: TObject);
    procedure EditStateOnMouseMoveChange(Sender: TObject);
    procedure EditStateOnCmdExecuteChange(Sender: TObject);
    procedure EditStateOnChangeChange(Sender: TObject);
    procedure EditStateOnClickChange(Sender: TObject);
    procedure EditStateOnGUIHookEventChange(Sender: TObject);
    procedure EditStateOnLanChangeChange(Sender: TObject);
    procedure EditStateOnBeforeCmdExecuteChange(Sender: TObject);
    procedure SpeedButtonStayOnTopClick(Sender: TObject);
    procedure ButtonStateMachineNoModalClick(Sender: TObject);
  private
    FBaseControl: TXBaseControl;
    procedure SetBaseControl(Value: TXBaseControl);
  published
    property BaseControl: TXBaseControl read FBaseControl write SetBaseControl;
  end;

function FormGUIEditor: TGUIEditor;
procedure ReleaseGUIEditor;

implementation

uses
  frmAIXEditor, frmMiniMapEditor, frmTools;

{$R *.dfm}

var
  vGUIEditor: TGUIEditor;

function FormGUIEditor: TGUIEditor;
begin
  if vGUIEditor = nil then
    vGUIEditor := TGUIEditor.Create(nil);
  Result := vGUIEditor;
end;

procedure ReleaseGUIEditor;
begin
  if vGUIEditor <> nil then
  begin
    vGUIEditor.Free;
    vGUIEditor := nil;
  end;
end;

procedure TGUIEditor.SetBaseControl(Value: TXBaseControl);
begin
  FBaseControl := nil;
  EditStateMachineFileName.Enabled := False;
  EditStateMachineFileName.Text := '';
  ButtonStateMachine.Enabled := False;
  EditStateCreateGUI.Enabled := False;
  EditStateCreateGUI.Text := '';
  EditStateDestroyGUI.Enabled := False;
  EditStateDestroyGUI.Text := '';
  EditStateUpdateGUI.Enabled := False;
  EditStateUpdateGUI.Text := '';
  EditStateOnPressGUI.Enabled := False;
  EditStateOnPressGUI.Text := '';
  EditStateOnUnPressGUI.Enabled := False;
  EditStateOnUnPressGUI.Text := '';
  EditStateOnClick.Enabled := False;
  EditStateOnClick.Text := '';
  EditStateOnGUIHookEvent.Enabled := False;
  EditStateOnGUIHookEvent.Text := '';
  EditStateOnMouseEnterGUI.Enabled := False;
  EditStateOnMouseEnterGUI.Text := '';
  EditStateOnMouseLeaveGUI.Enabled := False;
  EditStateOnMouseLeaveGUI.Text := '';
  EditStateOnProcessSelection.Enabled := False;
  EditStateOnProcessSelection.Text := '';
  EditStateOnBeginSelection.Enabled := False;
  EditStateOnBeginSelection.Text := '';
  EditStateOnEndSelection.Enabled := False;
  EditStateOnEndSelection.Text := '';
  EditStateOnKeyDown.Enabled := False;
  EditStateOnKeyDown.Text := '';
  EditStateProgressGUI.Enabled := False;
  EditStateProgressGUI.Text := '';
  EditStateOnPressMiniMap.Enabled := False;
  EditStateOnPressMiniMap.Text := '';
  EditStateResizeGUI.Enabled := False;
  EditStateResizeGUI.Text := '';
  EditProgressInterval.Enabled := False;
  EditProgressInterval.Text := '';
  CheckBoxProgressEnabled.Enabled := False;
  CheckBoxProgressEnabled.Checked := False;
  ButtonMiniMap.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  SpinEditDefaultCursorIndex.Value := 0;
  SpinEditDefaultCursorIndex.Enabled := False;
  EditKeyRepeatDelay.Enabled := False;
  EditKeyDoubleDelay.Enabled := False;
  TXFrmTools.SetValue(EditKeyRepeatDelay, '');
  TXFrmTools.SetValue(EditKeyDoubleDelay, '');
  EditStateOnHintGUI.Enabled := False;
  TXFrmTools.SetValue(EditStateOnHintGUI, '');
  EditHintWaitDelay.Enabled := False;
  TXFrmTools.SetValue(EditHintWaitDelay, '');
  EditStateOnMouseMove.Enabled := False;
  TXFrmTools.SetValue(EditStateOnMouseMove, '');
  EditStateOnCmdExecute.Enabled := False;
  TXFrmTools.SetValue(EditStateOnCmdExecute, '');
  EditStateOnBeforeCmdExecute.Enabled := False;
  TXFrmTools.SetValue(EditStateOnBeforeCmdExecute, '');
  EditStateOnChange.Enabled := False;
  TXFrmTools.SetValue(EditStateOnChange, '');
  EditStateOnLanChange.Enabled := False;
  TXFrmTools.SetValue(EditStateOnLanChange, '');
  if Value <> nil then
  begin
    EditStateMachineFileName.Enabled := True;
    EditStateMachineFileName.Text := Value.StateMachineFileName;
    ButtonStateMachine.Enabled := True;
    EditStateCreateGUI.Enabled := True;
    EditStateCreateGUI.Text := Value.StateOnCreateGUI;
    EditStateDestroyGUI.Enabled := True;
    EditStateDestroyGUI.Text := Value.StateOnDestroyGUI;
    EditStateUpdateGUI.Enabled := True;
    EditStateUpdateGUI.Text := Value.StateOnUpdateGUI;
    EditStateOnPressGUI.Enabled := True;
    EditStateOnPressGUI.Text := Value.StateOnPressGUI;
    EditStateOnUnPressGUI.Enabled := True;
    EditStateOnUnPressGUI.Text := Value.StateOnUnPressGUI;
    EditStateOnClick.Enabled := True;
    EditStateOnClick.Text := Value.StateOnClickGUI;
    EditStateOnGUIHookEvent.Enabled := True;
    EditStateOnGUIHookEvent.Text := Value.StateOnGUIHookEvent;
    EditStateOnMouseEnterGUI.Enabled := True;
    EditStateOnMouseEnterGUI.Text := Value.StateOnMouseEnterGUI;
    EditStateOnMouseLeaveGUI.Enabled := True;
    EditStateOnMouseLeaveGUI.Text := Value.StateOnMouseLeaveGUI;
    EditStateOnProcessSelection.Enabled := True;
    EditStateOnProcessSelection.Text := Value.StateOnProcessSelection;
    EditStateOnBeginSelection.Enabled := True;
    EditStateOnBeginSelection.Text := Value.StateOnBeginSelection;
    EditStateOnEndSelection.Enabled := True;
    EditStateOnEndSelection.Text := Value.StateOnEndSelection;
    EditStateOnKeyDown.Enabled := True;
    EditStateOnKeyDown.Text := Value.StateOnKeyDown;
    EditStateProgressGUI.Enabled := True;
    EditStateProgressGUI.Text := Value.StateOnProgressGUI;
    EditStateOnPressMiniMap.Enabled := True;
    EditStateOnPressMiniMap.Text := Value.StateOnPressMiniMap;
    EditStateResizeGUI.Enabled := True;
    EditStateResizeGUI.Text := Value.StateOnResizeGUI;
    EditProgressInterval.Enabled := True;
    EditProgressInterval.Text := IntToStr(Value.ProgressInterval);
    CheckBoxProgressEnabled.Enabled := True;
    CheckBoxProgressEnabled.Checked := Value.ProgressEnabled;
    ButtonMiniMap.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    SpinEditDefaultCursorIndex.Value := Value.DefaultCursorIndex;
    SpinEditDefaultCursorIndex.Enabled := True;
    EditKeyRepeatDelay.Enabled := True;
    EditKeyDoubleDelay.Enabled := True;
    TXFrmTools.SetValue(EditKeyRepeatDelay, Value.KeyRepeatDelay, '%0.4f');
    TXFrmTools.SetValue(EditKeyDoubleDelay, Value.KeyDoubleDelay, '%0.4f');
    EditStateOnHintGUI.Enabled := True;
    TXFrmTools.SetValue(EditStateOnHintGUI, Value.StateOnHintGUI);
    EditStateOnMouseMove.Enabled := True;
    TXFrmTools.SetValue(EditStateOnMouseMove, Value.StateOnMouseMove);
    EditStateOnCmdExecute.Enabled := True;
    TXFrmTools.SetValue(EditStateOnCmdExecute, Value.StateOnCmdExecute);
    EditStateOnBeforeCmdExecute.Enabled := True;
    TXFrmTools.SetValue(EditStateOnBeforeCmdExecute, Value.StateOnBeforeCmdExecute);
    EditStateOnChange.Enabled := True;
    TXFrmTools.SetValue(EditStateOnChange, Value.StateOnChange);
    EditStateOnLanChange.Enabled := True;
    TXFrmTools.SetValue(EditStateOnLanChange, Value.StateOnLanChange);
    EditHintWaitDelay.Enabled := True;
    TXFrmTools.SetValue(EditHintWaitDelay, Value.HintWaitDelay, '%0.4f');
  end;
  FBaseControl := Value;
end;

procedure TGUIEditor.EditStateMachineFileNameChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateMachineFileName := EditStateMachineFileName.Text;
end;

procedure TGUIEditor.ButtonStateMachineClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    AIXEditor.Hide;
    AIXEditor.FormStyle := fsNormal;
    AIXEditor.StateMachine := FBaseControl.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
  end;
end;

procedure TGUIEditor.EditStateCreateGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnCreateGUI := Trim(EditStateCreateGUI.Text);
end;

procedure TGUIEditor.EditStateDestroyGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnDestroyGUI := Trim(EditStateDestroyGUI.Text);
end;

procedure TGUIEditor.EditStateUpdateGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnUpdateGUI := Trim(EditStateUpdateGUI.Text);
end;

procedure TGUIEditor.EditStateOnPressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnPressGUI := Trim(EditStateOnPressGUI.Text);
end;

procedure TGUIEditor.EditStateOnClickChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnClickGUI := Trim(EditStateOnClick.Text);
end;

procedure TGUIEditor.EditStateOnGUIHookEventChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnGUIHookEvent := Trim(EditStateOnGUIHookEvent.Text);
end;

procedure TGUIEditor.EditStateOnMouseEnterGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnMouseEnterGUI := Trim(EditStateOnMouseEnterGUI.Text);
end;

procedure TGUIEditor.EditStateOnMouseLeaveGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnMouseLeaveGUI := Trim(EditStateOnMouseLeaveGUI.Text);
end;

procedure TGUIEditor.EditStateOnUnPressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnUnPressGUI := Trim(EditStateOnUnPressGUI.Text);
end;

procedure TGUIEditor.EditStateOnPressMiniMapChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnPressMiniMap := Trim(EditStateOnPressMiniMap.Text);
end;

procedure TGUIEditor.ButtonMiniMapClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    FormMiniMapEditor.MiniMap := FBaseControl.MiniMap;
    FormMiniMapEditor.ShowModal;
  end;
end;

procedure TGUIEditor.EditStateProgressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnProgressGUI := Trim(EditStateProgressGUI.Text);
end;

procedure TGUIEditor.EditStateResizeGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnResizeGUI := Trim(EditStateResizeGUI.Text);
end;

procedure TGUIEditor.EditProgressIntervalChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.ProgressInterval := StrToIntDef(EditProgressInterval.Text, 0);
end;

procedure TGUIEditor.CheckBoxProgressEnabledClick(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.ProgressEnabled := CheckBoxProgressEnabled.Checked;
end;

procedure TGUIEditor.ButtonOpenClick(Sender: TObject);
begin
  if FBaseControl <> nil then
    if OpenDialog.Execute then
    begin
      FBaseControl.LoadFromFile(OpenDialog.FileName);
      SetBaseControl(FBaseControl);
    end;
end;

procedure TGUIEditor.ButtonSaveClick(Sender: TObject);
begin
  if FBaseControl <> nil then
    if SaveDialog.Execute then
      FBaseControl.SaveToFile(SaveDialog.FileName);
end;

procedure TGUIEditor.SpinEditDefaultCursorIndexChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.DefaultCursorIndex := StrToIntDef(SpinEditDefaultCursorIndex.Text, 1);
end;

procedure TGUIEditor.EditStateOnBeginSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnBeginSelection := Trim(EditStateOnBeginSelection.Text);
end;

procedure TGUIEditor.EditStateOnEndSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnEndSelection := Trim(EditStateOnEndSelection.Text);
end;

procedure TGUIEditor.EditStateOnProcessSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnProcessSelection := Trim(EditStateOnProcessSelection.Text);
end;

procedure TGUIEditor.EditStateOnKeyDownChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnKeyDown := Trim(EditStateOnKeyDown.Text);
end;

procedure TGUIEditor.EditKeyRepeatDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.KeyRepeatDelay := StrToFloatDef(EditKeyRepeatDelay.Text, 0.2);
end;

procedure TGUIEditor.EditKeyDoubleDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.KeyDoubleDelay := StrToFloatDef(EditKeyDoubleDelay.Text, 0.5);
end;

procedure TGUIEditor.EditStateOnHintGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnHintGUI := Trim(EditStateOnHintGUI.Text);
end;

procedure TGUIEditor.EditHintWaitDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.HintWaitDelay := StrToFloatDef(EditHintWaitDelay.Text, 1);
end;

procedure TGUIEditor.EditStateOnMouseMoveChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnMouseMove := Trim(EditStateOnMouseMove.Text);
end;

procedure TGUIEditor.EditStateOnCmdExecuteChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnCmdExecute := Trim(EditStateOnCmdExecute.Text);
end;

procedure TGUIEditor.EditStateOnBeforeCmdExecuteChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnBeforeCmdExecute := Trim(EditStateOnBeforeCmdExecute.Text);
end;

procedure TGUIEditor.EditStateOnChangeChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnChange := Trim(EditStateOnChange.Text);
end;

procedure TGUIEditor.EditStateOnLanChangeChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.StateOnLanChange := Trim(EditStateOnLanChange.Text);
end;

procedure TGUIEditor.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then
    FormStyle := fsStayOnTop
  else
    FormStyle := fsNormal;
end;

procedure TGUIEditor.ButtonStateMachineNoModalClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    AIXEditor.StateMachine := FBaseControl.StateMachine;
    AIXEditor.Show;
  end;
end;

initialization

finalization
  ReleaseGUIEditor;

end.
