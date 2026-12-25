unit frmScenarios;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormScenarios.ListBoxScenarioListClick(Sender: TObject); {@0071DA18}
begin
end;

procedure TFormScenarios.ComboBoxCurrentScenarioChange(Sender: TObject); {@0071DA60}
begin
end;

procedure TFormScenarios.ButtonPlayClick(Sender: TObject); {@0071DABC}
begin
end;

procedure TFormScenarios.ButtonStopClick(Sender: TObject); {@0071DB28}
begin
end;

procedure TFormScenarios.ButtonPauseClick(Sender: TObject); {@0071DBC8}
begin
end;

procedure TFormScenarios.ButtonRecordClick(Sender: TObject); {@0071DC60}
begin
end;

procedure TFormScenarios.SpeedButtonStayOnTopClick(Sender: TObject); {@0071DCCC}
begin
end;

procedure TFormScenarios.FormHide(Sender: TObject); {@0071DCEC}
begin
end;

procedure TFormScenarios.FormShow(Sender: TObject); {@0071DD08}
begin
end;

procedure TFormScenarios.ButtonStateMachineClick(Sender: TObject); {@0071DD28}
begin
end;

procedure TFormScenarios.ButtonLoadClick(Sender: TObject); {@0071DD78}
begin
end;

procedure TFormScenarios.ButtonSaveClick(Sender: TObject); {@0071DDF4}
begin
end;

procedure TFormScenarios.ButtonMergeClick(Sender: TObject); {@0071DE60}
begin
end;

procedure TFormScenarios.ButtonAddClick(Sender: TObject); {@0071DEDC}
begin
end;

procedure TFormScenarios.ButtonRemoveClick(Sender: TObject); {@0071DFE0}
begin
end;

procedure TFormScenarios.ButtonEditClick(Sender: TObject); {@0071E04C}
begin
end;

procedure TFormScenarios.SetScenarioList(Value: TXScenarioList); {@0071D3E4}
begin
end;

function TFormScenarios.GetCurrentScenarioListBox: TXScenario; {@0071D454}
begin
end;

function TFormScenarios.GetCurrentScenarioComboBox: TXScenario; {@0071D4B8}
begin
end;

procedure TFormScenarios.CurrentScenarioRecordingActionEvent(Sender: TObject); {@0071D520}
begin
end;

procedure TFormScenarios.CurrentScenarioPlayingActionEvent(Sender: TObject); {@0071D580}
begin
end;

procedure TFormScenarios.ListBoxScenarioListEnable; {@0071D5CC}
begin
end;

procedure TFormScenarios.ListBoxScenarioListDisable; {@0071D62C}
begin
end;

procedure TFormScenarios.ListBoxScenarioListRefresh; {@0071D68C}
begin
end;

procedure TFormScenarios.ComboBoxCurrentScenarioRefresh; {@0071D704}
begin
end;

procedure TFormScenarios.PlayerButtonsDisable; {@0071D7E4}
begin
end;

procedure TFormScenarios.PlayerButtonsCurrentScenarioRefresh; {@0071D820}
begin
end;

procedure TFormScenarios.PlayerButtonSTOPlayStateRefresh; {@0071D880}
begin
end;

procedure TFormScenarios.PlayerButtonSTOStopStateRefresh; {@0071D8D0}
begin
end;

procedure TFormScenarios.PlayerButtonSTOPauseStateRefresh; {@0071D920}
begin
end;

procedure TFormScenarios.PlayerButtonSTORecordStateRefresh; {@0071D954}
begin
end;

procedure TFormScenarios.PlayerProgressBarRefresh; {@0071D9A4}
begin
end;

function FormScenarios: TFormScenarios; {@0071D3A4}
begin
end;

procedure ReleaseFormScenarios; {@0071D3C8}
begin
end;

end.
