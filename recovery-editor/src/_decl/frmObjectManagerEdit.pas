unit frmObjectManagerEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, XPlayer, XGameObject;

type
  TfrmObjectManager = class(TForm)
    ComboBoxPlayers: TComboBox;
    LabelPlayers: TLabel;
    ListBoxGameObjects: TListBox;
    ButtonRemove: TButton;
    ButtonProperty: TButton;
    ButtonSelect: TButton;
    ButtonClear: TButton;
    ButtonActor: TButton;
    ButtonMaterial: TButton;
    ButtonChildren: TButton;
    ButtonShow: TButton;
    ButtonMoveToPlayer: TButton;
    ComboBoxToPlayer: TComboBox;
    procedure ComboBoxPlayersChange(Sender: TObject);
    procedure ButtonSelectClick(Sender: TObject);
    procedure ButtonPropertyClick(Sender: TObject);
    procedure ButtonClearClick(Sender: TObject);
    procedure ButtonActorClick(Sender: TObject);
    procedure ButtonMaterialClick(Sender: TObject);
    procedure ButtonRemoveClick(Sender: TObject);
    procedure ButtonChildrenClick(Sender: TObject);
    procedure ButtonShowClick(Sender: TObject);
    procedure ListBoxGameObjectsClick(Sender: TObject);
    procedure ListBoxGameObjectsDblClick(Sender: TObject);
    procedure ButtonMoveToPlayerClick(Sender: TObject);
  private
    FPlayers: TXPlayers;
    procedure SetPlayers(Value: TXPlayers);
    function GetSelectedPlayer: TXPlayer;
    function GetSelectedToPlayer: TXPlayer;
    function GetSelectedFirstGameObject: TXGameObject;
    procedure GetSelectedListOfGameObjects(AList: TList);
  published
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedPlayer: TXPlayer read GetSelectedPlayer;
    property SelectedToPlayer: TXPlayer read GetSelectedToPlayer;
    property SelectedFirstGameObject: TXGameObject read GetSelectedFirstGameObject;
  end;

procedure ReleaseFrmObjectManager;
function FrmObjectManager: TfrmObjectManager;

implementation

procedure TfrmObjectManager.ComboBoxPlayersChange(Sender: TObject); {@006D2BD8}
begin
end;

procedure TfrmObjectManager.ButtonSelectClick(Sender: TObject); {@006D2C80}
begin
end;

procedure TfrmObjectManager.ButtonPropertyClick(Sender: TObject); {@006D2D18}
begin
end;

procedure TfrmObjectManager.ButtonClearClick(Sender: TObject); {@006D2DB0}
begin
end;

procedure TfrmObjectManager.ButtonActorClick(Sender: TObject); {@006D2DE8}
begin
end;

procedure TfrmObjectManager.ButtonMaterialClick(Sender: TObject); {@006D2EE0}
begin
end;

procedure TfrmObjectManager.ButtonRemoveClick(Sender: TObject); {@006D2F4C}
begin
end;

procedure TfrmObjectManager.ButtonChildrenClick(Sender: TObject); {@006D2FC0}
begin
end;

procedure TfrmObjectManager.ButtonShowClick(Sender: TObject); {@006D3020}
begin
end;

procedure TfrmObjectManager.ListBoxGameObjectsClick(Sender: TObject); {@006D3084}
begin
end;

procedure TfrmObjectManager.ListBoxGameObjectsDblClick(Sender: TObject); {@006D3170}
begin
end;

procedure TfrmObjectManager.ButtonMoveToPlayerClick(Sender: TObject); {@006D3178}
begin
end;

procedure TfrmObjectManager.SetPlayers(Value: TXPlayers); {@006D29A4}
begin
end;

function TfrmObjectManager.GetSelectedPlayer: TXPlayer; {@006D2AB4}
begin
end;

function TfrmObjectManager.GetSelectedToPlayer: TXPlayer; {@006D2AD4}
begin
end;

function TfrmObjectManager.GetSelectedFirstGameObject: TXGameObject; {@006D2AF4}
begin
end;

procedure TfrmObjectManager.GetSelectedListOfGameObjects(AList: TList); {@006D2B60}
begin
end;

procedure ReleaseFrmObjectManager; {@006D2964}
begin
end;

function FrmObjectManager: TfrmObjectManager; {@006D2980}
begin
end;

end.
