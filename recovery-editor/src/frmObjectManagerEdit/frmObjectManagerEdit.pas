unit frmObjectManagerEdit;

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

uses
  OSWScene, XProject, frmProperties, frmMaterialLibrary, formActorEdit, frmChildEditor;

{$R *.dfm}

var
  vFrmObjectManager: TfrmObjectManager;

procedure ReleaseFrmObjectManager;
begin
  if vFrmObjectManager <> nil then
  begin
    vFrmObjectManager.Free;
    vFrmObjectManager := nil;
  end;
end;

function FrmObjectManager: TfrmObjectManager;
begin
  if vFrmObjectManager = nil then
    vFrmObjectManager := TfrmObjectManager.Create(nil);
  Result := vFrmObjectManager;
end;

procedure TfrmObjectManager.SetPlayers(Value: TXPlayers);
begin
  FPlayers := Value;
  ComboBoxPlayers.Clear;
  ComboBoxPlayers.Enabled := False;
  ComboBoxToPlayer.Clear;
  ComboBoxToPlayer.Enabled := False;
  ListBoxGameObjects.Clear;
  ListBoxGameObjects.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonProperty.Enabled := False;
  ButtonSelect.Enabled := False;
  ButtonClear.Enabled := False;
  ButtonActor.Enabled := False;
  ButtonMaterial.Enabled := False;
  ButtonChildren.Enabled := False;
  ButtonShow.Enabled := False;
  if FPlayers <> nil then
  begin
    FPlayers.SetPlayersToStrings(ComboBoxPlayers.Items);
    FPlayers.SetPlayersToStrings(ComboBoxToPlayer.Items);
    ComboBoxPlayers.Enabled := True;
    ComboBoxToPlayer.Enabled := True;
  end;
end;

function TfrmObjectManager.GetSelectedPlayer: TXPlayer;
begin
  Result := FPlayers.Player[ComboBoxPlayers.ItemIndex];
end;

function TfrmObjectManager.GetSelectedToPlayer: TXPlayer;
begin
  Result := FPlayers.Player[ComboBoxToPlayer.ItemIndex];
end;

function TfrmObjectManager.GetSelectedFirstGameObject: TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  if (SelectedPlayer <> nil) and (ListBoxGameObjects.SelCount > 0) then
    for I := 0 to ListBoxGameObjects.Count - 1 do
      if ListBoxGameObjects.Selected[I] then
      begin
        Result := SelectedPlayer.GameObject[I];
        Break;
      end;
end;

procedure TfrmObjectManager.GetSelectedListOfGameObjects(AList: TList);
var
  I: Integer;
  GameObject: TXGameObject;
begin
  if (AList <> nil) and (SelectedPlayer <> nil) and (ListBoxGameObjects.SelCount > 0) then
    for I := 0 to ListBoxGameObjects.Count - 1 do
      if ListBoxGameObjects.Selected[I] then
      begin
        GameObject := SelectedPlayer.GameObject[I];
        if GameObject <> nil then
          AList.Add(GameObject);
      end;
end;

procedure TfrmObjectManager.ComboBoxPlayersChange(Sender: TObject);
var
  I: Integer;
begin
  if SelectedPlayer <> nil then
  begin
    ListBoxGameObjects.Clear;
    ListBoxGameObjects.Enabled := True;
    for I := 0 to SelectedPlayer.CountOfGameObject - 1 do
      ListBoxGameObjects.Items.Add(SelectedPlayer.GameObject[I].CustomName);
  end;
end;

procedure TfrmObjectManager.ButtonSelectClick(Sender: TObject);
var
  I: Integer;
  List: TList;
begin
  if SelectedPlayer <> nil then
  begin
    List := TList.Create;
    GetSelectedListOfGameObjects(List);
    gProject.EditManager.PickedObjects.ClearPickedObjects;
    for I := 0 to List.Count - 1 do
      gProject.EditManager.PickedObjects.PickObject(List[I]);
    gProject.EditManager.UpdatePicked;
    gProject.Viewer.Invalidate;
    List.Free;
  end;
end;

procedure TfrmObjectManager.ButtonPropertyClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  GameObject := SelectedFirstGameObject;
  if (GameObject <> nil) and (GameObject.ObjectData <> nil) then
  begin
    FormProperties.ClassProperties := GameObject.ObjectData;
    FormProperties.DisabledBaseFields;
    FormProperties.ShowModal;
    FormProperties.EnabledBaseFields;
    FormProperties.ClassProperties := nil;
    GameObject.SetRunProperties(GameObject.ObjectData, GameObject.Position.AsAffineVector, nil, nil, nil, nil, nil, nil, nil);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonClearClick(Sender: TObject);
begin
  if SelectedPlayer <> nil then
  begin
    SelectedPlayer.DestroyGameObjects;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonActorClick(Sender: TObject);
var
  I: Integer;
  GameObject: TXGameObject;
begin
  GameObject := SelectedFirstGameObject;
  if (GameObject <> nil) and (GameObject.LODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := GameObject.LODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
    for I := gProject.SpacePartition.Count - 1 to 0 do
      if (gProject.SpacePartition.Get(I) is TXGameObject) and
        (TXGameObject(gProject.SpacePartition.Get(I)).LODActor = GameObject.LODActor) then
        GameObject.SetRunProperties(GameObject.ObjectData, GameObject.Position.AsAffineVector, nil, nil, nil, nil, nil, nil, nil);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonMaterialClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  GameObject := SelectedFirstGameObject;
  if GameObject <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary :=
      gProject.Resource.LODActorLibrary.GetLibItemsByName(GameObject.LODActor.LibActorName).GetMaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
    FormMaterialLibrary.ClassMaterialLibrary := nil;
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonRemoveClick(Sender: TObject);
var
  I: Integer;
  List: TList;
begin
  if SelectedPlayer <> nil then
  begin
    List := TList.Create;
    GetSelectedListOfGameObjects(List);
    for I := List.Count - 1 downto 0 do
      SelectedPlayer.DestroyGameObject(List[I]);
    List.Free;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonChildrenClick(Sender: TObject);
var
  GameObject: TXGameObject;
  Editor: TfrmChildrenEditor;
begin
  GameObject := SelectedFirstGameObject;
  Editor := TfrmChildrenEditor.Create(nil);
  if (Editor <> nil) and (GameObject <> nil) then
  begin
    Editor := TfrmChildrenEditor.Create(nil);
    Editor.GameObject := GameObject;
    Editor.ShowModal;
    Editor.Destroy;
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonShowClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  GameObject := SelectedFirstGameObject;
  if GameObject <> nil then
  begin
    gProject.RenderTree.CameraList.MainCamera.TargetX := GameObject.Position.X;
    gProject.RenderTree.CameraList.MainCamera.TargetY := GameObject.Position.Z;
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ListBoxGameObjectsClick(Sender: TObject);
begin
  if ListBoxGameObjects.SelCount > 0 then
  begin
    ButtonRemove.Enabled := True;
    ButtonProperty.Enabled := True;
    ButtonSelect.Enabled := True;
    ButtonClear.Enabled := True;
    ButtonActor.Enabled := True;
    ButtonMaterial.Enabled := True;
    ButtonChildren.Enabled := True;
    ButtonShow.Enabled := True;
  end
  else
  begin
    ButtonRemove.Enabled := False;
    ButtonProperty.Enabled := False;
    ButtonSelect.Enabled := False;
    ButtonClear.Enabled := False;
    ButtonActor.Enabled := False;
    ButtonMaterial.Enabled := False;
    ButtonChildren.Enabled := False;
    ButtonShow.Enabled := False;
  end;
end;

procedure TfrmObjectManager.ListBoxGameObjectsDblClick(Sender: TObject);
begin
  ButtonShowClick(Sender);
end;

procedure TfrmObjectManager.ButtonMoveToPlayerClick(Sender: TObject);
var
  I: Integer;
  List: TList;
begin
  if (SelectedPlayer <> nil) and (SelectedToPlayer <> nil) then
  begin
    List := TList.Create;
    GetSelectedListOfGameObjects(List);
    for I := List.Count - 1 downto 0 do
      SelectedPlayer.MoveGameObject(List[I], SelectedToPlayer);
    List.Free;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

initialization

finalization
  ReleaseFrmObjectManager;

end.
