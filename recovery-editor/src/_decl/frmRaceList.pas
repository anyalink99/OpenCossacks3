unit frmRaceList;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Menus, XRace;

type
  TFormRaceList = class(TForm)
    ListBoxRaceList: TListBox;
    LabelRaceName: TLabel;
    ButtonRaceAdd: TButton;
    ButtonRaceNameEdit: TButton;
    ButtonRaceRemove: TButton;
    MemoRaceListDescription: TMemo;
    MainMenuRaceList: TMainMenu;
    OpenDialogRaceList: TOpenDialog;
    SaveDialogRaceList: TSaveDialog;
    RaceListFile: TMenuItem;
    RaceListOpen: TMenuItem;
    RaceListSaveAs: TMenuItem;
    LabelRaceListDescription: TLabel;
    EditRaceListPriority: TEdit;
    LabelRaceListPriority: TLabel;
    CheckBoxRaceEnabled: TCheckBox;
    CheckBoxRaceListGlobalStateMachineEnabled: TCheckBox;
    CheckBoxRaceListGroupsStateMachineEnabled: TCheckBox;
    LabelRaceListGlobalStateMachine: TLabel;
    EditRaceListGlobalStateMachine: TEdit;
    LabelRaceListGroupsStateMachine: TLabel;
    EditRaceListGroupsStateMachine: TEdit;
    LabelRaceListGlobalStateMachineInterval: TLabel;
    EditRaceListGlobalStateMachineInterval: TEdit;
    EditRaceListGroupsStateMachineInterval: TEdit;
    LabelRaceListGroupsStateMachineInterval: TLabel;
    ButtonRaceListGlobalStateMachineEdit: TButton;
    ButtonRaceListGroupsStateMachineEdit: TButton;
    LabelRaceListObjectCollection: TLabel;
    EditRaceListObjectCollection: TEdit;
    ButtonRaceListObjectCollectionEdit: TButton;
    LabelTag: TLabel;
    EditTag: TEdit;
    procedure RaceListOpenClick(Sender: TObject);
    procedure ListBoxRaceListClick(Sender: TObject);
    procedure RaceListSaveAsClick(Sender: TObject);
    procedure EditRaceListPriorityChange(Sender: TObject);
    procedure CheckBoxRaceEnabledClick(Sender: TObject);
    procedure MemoRaceListDescriptionChange(Sender: TObject);
    procedure CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject);
    procedure EditRaceListGlobalStateMachineIntervalChange(Sender: TObject);
    procedure CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject);
    procedure EditRaceListGroupsStateMachineIntervalChange(Sender: TObject);
    procedure ButtonRaceAddClick(Sender: TObject);
    procedure ButtonRaceNameEditClick(Sender: TObject);
    procedure ButtonRaceRemoveClick(Sender: TObject);
    procedure ButtonRaceListObjectCollectionEditClick(Sender: TObject);
    procedure ButtonRaceListGlobalStateMachineEditClick(Sender: TObject);
    procedure ButtonRaceListGroupsStateMachineEditClick(Sender: TObject);
    procedure EditRaceListObjectCollectionChange(Sender: TObject);
    procedure EditRaceListGlobalStateMachineChange(Sender: TObject);
    procedure EditRaceListGroupsStateMachineChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditTagChange(Sender: TObject);
  private
    FFilename: string;
    FModified: Boolean;
    FSelectedRace: TXRace;
    FClassRaces: TXRaces;
    FSelectedIndex: Integer;
    procedure SetClassRaces(Value: TXRaces);
    procedure SaveAs;
    procedure Save;
    procedure RefreshRacesList;
    procedure RaceDisable;
    procedure DATanILL;
    procedure DataNonILL;
    procedure RaceEnable;
  published
    property ClassRaces: TXRaces read FClassRaces write SetClassRaces;
    property Filename: string read FFilename write FFilename;
  end;

var
  vFormRaceList: TFormRaceList;

function FormRaceList: TFormRaceList;
procedure ReleaseFormRaceList;

implementation

procedure TFormRaceList.RaceListOpenClick(Sender: TObject); {@006E0674}
begin
end;

procedure TFormRaceList.ListBoxRaceListClick(Sender: TObject); {@006E0790}
begin
end;

procedure TFormRaceList.RaceListSaveAsClick(Sender: TObject); {@006E07DC}
begin
end;

procedure TFormRaceList.EditRaceListPriorityChange(Sender: TObject); {@006E07E4}
begin
end;

procedure TFormRaceList.CheckBoxRaceEnabledClick(Sender: TObject); {@006E089C}
begin
end;

procedure TFormRaceList.MemoRaceListDescriptionChange(Sender: TObject); {@006E0918}
begin
end;

procedure TFormRaceList.CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject); {@006E09CC}
begin
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineIntervalChange(Sender: TObject); {@006E0A48}
begin
end;

procedure TFormRaceList.CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject); {@006E0B00}
begin
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineIntervalChange(Sender: TObject); {@006E0B7C}
begin
end;

procedure TFormRaceList.ButtonRaceAddClick(Sender: TObject); {@006E0C34}
begin
end;

procedure TFormRaceList.ButtonRaceNameEditClick(Sender: TObject); {@006E0D20}
begin
end;

procedure TFormRaceList.ButtonRaceRemoveClick(Sender: TObject); {@006E0E10}
begin
end;

procedure TFormRaceList.ButtonRaceListObjectCollectionEditClick(Sender: TObject); {@006E0E70}
begin
end;

procedure TFormRaceList.ButtonRaceListGlobalStateMachineEditClick(Sender: TObject); {@006E0F0C}
begin
end;

procedure TFormRaceList.ButtonRaceListGroupsStateMachineEditClick(Sender: TObject); {@006E0F68}
begin
end;

procedure TFormRaceList.EditRaceListObjectCollectionChange(Sender: TObject); {@006E0FC4}
begin
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineChange(Sender: TObject); {@006E1094}
begin
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineChange(Sender: TObject); {@006E1164}
begin
end;

procedure TFormRaceList.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@006E1234}
begin
end;

procedure TFormRaceList.EditTagChange(Sender: TObject); {@006E12A4}
begin
end;

procedure TFormRaceList.SetClassRaces(Value: TXRaces); {@006DFD64}
begin
end;

procedure TFormRaceList.SaveAs; {@006DFDB8}
begin
end;

procedure TFormRaceList.Save; {@006DFEC8}
begin
end;

procedure TFormRaceList.RefreshRacesList; {@006DFEE0}
begin
end;

procedure TFormRaceList.RaceDisable; {@006DFF34}
begin
end;

procedure TFormRaceList.DATanILL; {@006E0118}
begin
end;

procedure TFormRaceList.DataNonILL; {@006E01F8}
begin
end;

procedure TFormRaceList.RaceEnable; {@006E02EC}
begin
end;

function FormRaceList: TFormRaceList; {@006DFD24}
begin
end;

procedure ReleaseFormRaceList; {@006DFD48}
begin
end;

end.
