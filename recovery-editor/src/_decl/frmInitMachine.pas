unit frmInitMachine;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XProject;

type
  TFormInitMachine = class(TForm)
    ButtonAIXEditor: TButton;
    EditInitState: TEdit;
    LabelInitState: TLabel;
    LabelSaveState: TLabel;
    EditSaveState: TEdit;
    LabelLoadState: TLabel;
    EditLoadState: TEdit;
    CheckBoxStateMachineStore: TCheckBox;
    CheckBoxStackStore: TCheckBox;
    CheckBoxStateMachineReset: TCheckBox;
    CheckBoxInfoStructStore: TCheckBox;
    CheckBoxInfoStructReset: TCheckBox;
    ButtonInfoStruct: TButton;
    ButtonRecordStruct: TButton;
    ButtonGlobalStruct: TButton;
    LabelLoadFullState: TLabel;
    EditLoadFullState: TEdit;
    LabelStateMachineFileName: TLabel;
    procedure ButtonAIXEditorClick(Sender: TObject);
    procedure EditInitStateChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure EditSaveStateChange(Sender: TObject);
    procedure EditLoadStateChange(Sender: TObject);
    procedure CheckBoxStateMachineStoreClick(Sender: TObject);
    procedure CheckBoxStackStoreClick(Sender: TObject);
    procedure CheckBoxStateMachineResetClick(Sender: TObject);
    procedure CheckBoxInfoStructStoreClick(Sender: TObject);
    procedure CheckBoxInfoStructResetClick(Sender: TObject);
    procedure ButtonInfoStructClick(Sender: TObject);
    procedure ButtonRecordStructClick(Sender: TObject);
    procedure ButtonGlobalStructClick(Sender: TObject);
    procedure EditLoadFullStateChange(Sender: TObject);
  private
    FProject: TXProject;
    procedure DoInfoStructApply(Sender: TObject);
    procedure DoRecordStructApply(Sender: TObject);
    procedure DoGlobalStructApply(Sender: TObject);
  public
    procedure SetProject(Value: TXProject);
    property Project: TXProject read FProject write SetProject;
  end;

procedure ReleaseInitMachine;
function FormInitMachine: TFormInitMachine;

implementation

procedure TFormInitMachine.ButtonAIXEditorClick(Sender: TObject); {@006DCF78}
begin
end;

procedure TFormInitMachine.EditInitStateChange(Sender: TObject); {@006DD018}
begin
end;

procedure TFormInitMachine.FormCreate(Sender: TObject); {@006DCFE4}
begin
end;

procedure TFormInitMachine.EditSaveStateChange(Sender: TObject); {@006DD07C}
begin
end;

procedure TFormInitMachine.EditLoadStateChange(Sender: TObject); {@006DD0E0}
begin
end;

procedure TFormInitMachine.CheckBoxStateMachineStoreClick(Sender: TObject); {@006DD1A8}
begin
end;

procedure TFormInitMachine.CheckBoxStackStoreClick(Sender: TObject); {@006DD1D0}
begin
end;

procedure TFormInitMachine.CheckBoxStateMachineResetClick(Sender: TObject); {@006DD1F8}
begin
end;

procedure TFormInitMachine.CheckBoxInfoStructStoreClick(Sender: TObject); {@006DD220}
begin
end;

procedure TFormInitMachine.CheckBoxInfoStructResetClick(Sender: TObject); {@006DD24C}
begin
end;

procedure TFormInitMachine.ButtonInfoStructClick(Sender: TObject); {@006DD278}
begin
end;

procedure TFormInitMachine.ButtonRecordStructClick(Sender: TObject); {@006DD314}
begin
end;

procedure TFormInitMachine.ButtonGlobalStructClick(Sender: TObject); {@006DD3B0}
begin
end;

procedure TFormInitMachine.EditLoadFullStateChange(Sender: TObject); {@006DD144}
begin
end;

procedure TFormInitMachine.DoInfoStructApply(Sender: TObject); {@006DCC18}
begin
end;

procedure TFormInitMachine.DoRecordStructApply(Sender: TObject); {@006DCD40}
begin
end;

procedure TFormInitMachine.DoGlobalStructApply(Sender: TObject); {@006DCE68}
begin
end;

procedure TFormInitMachine.SetProject(Value: TXProject); {@006DC914}
begin
end;

procedure ReleaseInitMachine; {@006DC8D4}
begin
end;

function FormInitMachine: TFormInitMachine; {@006DC8F0}
begin
end;

end.
