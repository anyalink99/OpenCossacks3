unit frmChildEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XGameObject, XProject;

type
  TfrmChildrenEditor = class(TForm)
    ListBoxChildren: TListBox;
    ButtonEditActor: TButton;
    ButtonEditProperty: TButton;
    ButtonRemove: TButton;
    ComboBoxRaceName: TComboBox;
    LabelRaceName: TLabel;
    LabelBaseName: TLabel;
    ComboBoxBaseName: TComboBox;
    ButtonChildrenEditor: TButton;
    ButtonAddGameObject: TButton;
    ButtonEditMaterial: TButton;
    SpeedButtonCatchChild: TSpeedButton;
    SpeedButtonStateMachine: TSpeedButton;
    ButtonSelect: TButton;
    ButtonPFXSource: TButton;
    ButtonBehaviours: TButton;
    procedure FormCreate(Sender: TObject);
    procedure ListBoxChildrenClick(Sender: TObject);
    procedure ComboBoxRaceNameChange(Sender: TObject);
    procedure ButtonAddGameObjectClick(Sender: TObject);
    procedure ButtonChildrenEditorClick(Sender: TObject);
    procedure ButtonEditPropertyClick(Sender: TObject);
    procedure ButtonEditActorClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormDestroy(Sender: TObject);
    procedure ButtonEditMaterialClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure SpeedButtonCatchChildClick(Sender: TObject);
    procedure SpeedButtonStateMachineClick(Sender: TObject);
    procedure ButtonSelectClick(Sender: TObject);
    procedure ButtonPFXSourceClick(Sender: TObject);
    procedure ButtonBehavioursClick(Sender: TObject);
  private
    FGameObject: TXGameObject;
    FChildren: TList;
    procedure SetGameObject(Value: TXGameObject);
    function GetProject: TXProject;
    function GetCurrentChild: TXGameObject;
  public
    property Project: TXProject read GetProject;
    property CurrentChild: TXGameObject read GetCurrentChild;
    property GameObject: TXGameObject read FGameObject write SetGameObject;
  end;

implementation

procedure TfrmChildrenEditor.FormCreate(Sender: TObject); {@006D1BF4}
begin
end;

procedure TfrmChildrenEditor.ListBoxChildrenClick(Sender: TObject); {@006D1C14}
begin
end;

procedure TfrmChildrenEditor.ComboBoxRaceNameChange(Sender: TObject); {@006D1CA8}
begin
end;

procedure TfrmChildrenEditor.ButtonAddGameObjectClick(Sender: TObject); {@006D1DB0}
begin
end;

procedure TfrmChildrenEditor.ButtonChildrenEditorClick(Sender: TObject); {@006D1EA0}
begin
end;

procedure TfrmChildrenEditor.ButtonEditPropertyClick(Sender: TObject); {@006D1EE8}
begin
end;

procedure TfrmChildrenEditor.ButtonEditActorClick(Sender: TObject); {@006D1FBC}
begin
end;

procedure TfrmChildrenEditor.FormClose(Sender: TObject; var Action: TCloseAction); {@006D2010}
begin
end;

procedure TfrmChildrenEditor.FormDestroy(Sender: TObject); {@006D224C}
begin
end;

procedure TfrmChildrenEditor.ButtonEditMaterialClick(Sender: TObject); {@006D225C}
begin
end;

procedure TfrmChildrenEditor.ButtonRemoveClick(Sender: TObject); {@006D231C}
begin
end;

procedure TfrmChildrenEditor.SpeedButtonCatchChildClick(Sender: TObject); {@006D2348}
begin
end;

procedure TfrmChildrenEditor.SpeedButtonStateMachineClick(Sender: TObject); {@006D2378}
begin
end;

procedure TfrmChildrenEditor.ButtonSelectClick(Sender: TObject); {@006D23A8}
begin
end;

procedure TfrmChildrenEditor.ButtonPFXSourceClick(Sender: TObject); {@006D240C}
begin
end;

procedure TfrmChildrenEditor.ButtonBehavioursClick(Sender: TObject); {@006D2460}
begin
end;

procedure TfrmChildrenEditor.SetGameObject(Value: TXGameObject); {@006D2018}
begin
end;

function TfrmChildrenEditor.GetProject: TXProject; {@006D21D0}
begin
end;

function TfrmChildrenEditor.GetCurrentChild: TXGameObject; {@006D21EC}
begin
end;

end.
