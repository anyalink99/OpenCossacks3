unit frmGameObjectEdit;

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

uses
  XMisc, OSWGeometry, OSWVectorTypes, FVectorEditor, frmAIXEditor;

{$R *.dfm}

var
  vFrmGameObjectEditor: TfrmGameObjectEditor;

function FrmGameObjectEditor: TfrmGameObjectEditor;
begin
  if vFrmGameObjectEditor = nil then
    vFrmGameObjectEditor := TfrmGameObjectEditor.Create(nil);
  Result := vFrmGameObjectEditor;
end;

procedure ReleaseFrmGameObjectEditor;
begin
  if vFrmGameObjectEditor <> nil then
  begin
    vFrmGameObjectEditor.Free;
    vFrmGameObjectEditor := nil;
  end;
end;

procedure TfrmGameObjectEditor.SetGameObject(Value: TXGameObject);
var
  I: Integer;
begin
  ComboBoxCurrentState.OnChange := nil;
  CheckBoxStateMachineActive.OnClick := nil;
  FGameObject := Value;
  ButtonStateMachineEdit.Enabled := False;
  ComboBoxCurrentState.Clear;
  ComboBoxCurrentState.Enabled := False;
  CheckBoxStateMachineActive.Enabled := False;
  EditTargetPosition.Enabled := False;
  SpeedButtonTargetPosition.Enabled := False;
  if (FGameObject <> nil) and FGameObject.StateMachineEnabled then
  begin
    ButtonStateMachineEdit.Enabled := True;
    ComboBoxCurrentState.Enabled := True;
    CheckBoxStateMachineActive.Enabled := True;
    EditTargetPosition.Enabled := True;
    SpeedButtonTargetPosition.Enabled := True;
    ComboBoxCurrentState.Items.Add(' ');
    for I := 0 to FGameObject.ObjectData.StateMachineProperty.StateMachine.StateCount - 1 do
      ComboBoxCurrentState.Items.Add(FGameObject.ObjectData.StateMachineProperty.StateMachine.States[I].Name);
    if FGameObject.ObjectData.StateMachineProperty.StateMachine.CurrentIndex >= 0 then
      ComboBoxCurrentState.ItemIndex := FGameObject.ObjectData.StateMachineProperty.StateMachine.CurrentIndex + 1;
    CheckBoxStateMachineActive.Checked := FGameObject.StateMachineActive;
    EditTargetPosition.Text := VectorAsString(FGameObject.StateTargetPosition);
  end;
  ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
  CheckBoxStateMachineActive.OnClick := CheckBoxStateMachineActiveClick;
end;

procedure TfrmGameObjectEditor.ComboBoxCurrentStateChange(Sender: TObject);
begin
  if FGameObject <> nil then
    FGameObject.SwitchToState(ComboBoxCurrentState.Text);
end;

procedure TfrmGameObjectEditor.CheckBoxStateMachineActiveClick(Sender: TObject);
begin
  if FGameObject <> nil then
    FGameObject.StateMachineActive := CheckBoxStateMachineActive.Checked;
end;

procedure TfrmGameObjectEditor.SpeedButtonTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FGameObject <> nil then
  begin
    X := FGameObject.StateTargetPosition[0];
    Y := FGameObject.StateTargetPosition[1];
    Z := FGameObject.StateTargetPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FGameObject.StateTargetPosition := AffineVectorMake(X, Y, Z);
      EditTargetPosition.Text := VectorAsString(FGameObject.StateTargetPosition);
    end;
  end;
end;

procedure TfrmGameObjectEditor.ButtonStateMachineEditClick(Sender: TObject);
begin
  if FGameObject <> nil then
  begin
    AIXEditor.StateMachine := FGameObject.ObjectData.StateMachineProperty.StateMachine;
    AIXEditor.OnEnter := nil;
    AIXEditor.OnExit := nil;
    AIXEditorShowModal;
    FGameObject.ObjectData.StateMachineProperty.StateMachine.Flush;
    GameObject := FGameObject;
  end;
end;

procedure TfrmGameObjectEditor.ButtonRunStateClick(Sender: TObject);
begin
  if FGameObject <> nil then
    FGameObject.ExecuteState(FGameObject.CurrentStateName);
end;

initialization

finalization
  ReleaseFrmGameObjectEditor;

end.
