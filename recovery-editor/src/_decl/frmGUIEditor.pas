unit frmGUIEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TGUIEditor.EditStateMachineFileNameChange(Sender: TObject); {@007163E8}
begin
end;

procedure TGUIEditor.ButtonStateMachineClick(Sender: TObject); {@00716444}
begin
end;

procedure TGUIEditor.EditStateCreateGUIChange(Sender: TObject); {@007164A0}
begin
end;

procedure TGUIEditor.EditStateDestroyGUIChange(Sender: TObject); {@00716518}
begin
end;

procedure TGUIEditor.EditStateUpdateGUIChange(Sender: TObject); {@00716590}
begin
end;

procedure TGUIEditor.EditStateOnPressGUIChange(Sender: TObject); {@00716608}
begin
end;

procedure TGUIEditor.EditStateOnUnPressGUIChange(Sender: TObject); {@00716860}
begin
end;

procedure TGUIEditor.EditStateOnPressMiniMapChange(Sender: TObject); {@007168D8}
begin
end;

procedure TGUIEditor.ButtonMiniMapClick(Sender: TObject); {@00716950}
begin
end;

procedure TGUIEditor.EditStateProgressGUIChange(Sender: TObject); {@00716984}
begin
end;

procedure TGUIEditor.EditStateResizeGUIChange(Sender: TObject); {@007169FC}
begin
end;

procedure TGUIEditor.EditProgressIntervalChange(Sender: TObject); {@00716A74}
begin
end;

procedure TGUIEditor.CheckBoxProgressEnabledClick(Sender: TObject); {@00716AD8}
begin
end;

procedure TGUIEditor.ButtonOpenClick(Sender: TObject); {@00716B00}
begin
end;

procedure TGUIEditor.ButtonSaveClick(Sender: TObject); {@00716B78}
begin
end;

procedure TGUIEditor.EditStateOnMouseEnterGUIChange(Sender: TObject); {@00716770}
begin
end;

procedure TGUIEditor.EditStateOnMouseLeaveGUIChange(Sender: TObject); {@007167E8}
begin
end;

procedure TGUIEditor.SpinEditDefaultCursorIndexChange(Sender: TObject); {@00716BE4}
begin
end;

procedure TGUIEditor.EditStateOnBeginSelectionChange(Sender: TObject); {@00716C4C}
begin
end;

procedure TGUIEditor.EditStateOnEndSelectionChange(Sender: TObject); {@00716CC4}
begin
end;

procedure TGUIEditor.EditStateOnProcessSelectionChange(Sender: TObject); {@00716D3C}
begin
end;

procedure TGUIEditor.EditStateOnKeyDownChange(Sender: TObject); {@00716DB4}
begin
end;

procedure TGUIEditor.EditKeyRepeatDelayChange(Sender: TObject); {@00716E2C}
begin
end;

procedure TGUIEditor.EditKeyDoubleDelayChange(Sender: TObject); {@00716EA0}
begin
end;

procedure TGUIEditor.EditStateOnHintGUIChange(Sender: TObject); {@00716F10}
begin
end;

procedure TGUIEditor.EditHintWaitDelayChange(Sender: TObject); {@00716F88}
begin
end;

procedure TGUIEditor.EditStateOnMouseMoveChange(Sender: TObject); {@00716FF8}
begin
end;

procedure TGUIEditor.EditStateOnCmdExecuteChange(Sender: TObject); {@00717070}
begin
end;

procedure TGUIEditor.EditStateOnChangeChange(Sender: TObject); {@00717160}
begin
end;

procedure TGUIEditor.EditStateOnClickChange(Sender: TObject); {@00716680}
begin
end;

procedure TGUIEditor.EditStateOnGUIHookEventChange(Sender: TObject); {@007166F8}
begin
end;

procedure TGUIEditor.EditStateOnLanChangeChange(Sender: TObject); {@007171D8}
begin
end;

procedure TGUIEditor.EditStateOnBeforeCmdExecuteChange(Sender: TObject); {@007170E8}
begin
end;

procedure TGUIEditor.SpeedButtonStayOnTopClick(Sender: TObject); {@00717250}
begin
end;

procedure TGUIEditor.ButtonStateMachineNoModalClick(Sender: TObject); {@00717270}
begin
end;

procedure TGUIEditor.SetBaseControl(Value: TXBaseControl); {@00715C28}
begin
end;

function FormGUIEditor: TGUIEditor; {@00715BE8}
begin
end;

procedure ReleaseGUIEditor; {@00715C0C}
begin
end;

end.
