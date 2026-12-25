unit frmChildEditor;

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

uses
  XAnimation, XPlayer, XRace, XObjectCollection, OSWVectorTypes, frmProperties, formActorEdit, frmMaterialLibrary,
  frmSceneObjectInfo, frmGameObjectEdit, frmPFXSourceEditor, frmBehaviours;

{$R *.dfm}

procedure TfrmChildrenEditor.FormCreate(Sender: TObject);
begin
  FChildren := TList.Create;
  GameObject := nil;
end;

procedure TfrmChildrenEditor.ListBoxChildrenClick(Sender: TObject);
begin
  if CurrentChild <> nil then
  begin
    ButtonEditActor.Enabled := True;
    ButtonEditProperty.Enabled := True;
    ButtonRemove.Enabled := True;
    ButtonChildrenEditor.Enabled := True;
    ButtonEditMaterial.Enabled := True;
  end
  else
  begin
    ButtonEditActor.Enabled := False;
    ButtonEditProperty.Enabled := False;
    ButtonRemove.Enabled := False;
    ButtonChildrenEditor.Enabled := False;
    ButtonEditMaterial.Enabled := False;
  end;
end;

procedure TfrmChildrenEditor.ComboBoxRaceNameChange(Sender: TObject);
var
  I: Integer;
begin
  ComboBoxBaseName.Clear;
  if (Project <> nil) and (FGameObject <> nil) then
    if Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex) <> nil then
      for I := 0 to Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex).ObjectCollection.Count - 1 do
        ComboBoxBaseName.Items.Add(Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex).ObjectCollection.GetObjectItems(I).BaseName);
end;

procedure TfrmChildrenEditor.ButtonAddGameObjectClick(Sender: TObject);
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  if (Project <> nil) and (FGameObject <> nil) then
    Race := Project.Races.GetRaceByName(ComboBoxRaceName.Text);
  if Race <> nil then
  begin
    Item := Race.GetObjectItemByBaseName(ComboBoxBaseName.Text);
    if Item <> nil then
    begin
      FGameObject.AddNewGameObject(Item.BaseName, Item.RaceName, nil, nil, nil, nil, nil, nil, nil);
      GameObject := FGameObject;
    end;
  end;
end;

procedure TfrmChildrenEditor.ButtonChildrenEditorClick(Sender: TObject);
var
  Editor: TfrmChildrenEditor;
begin
  if GetCurrentChild <> nil then
  begin
    Editor := TfrmChildrenEditor.Create(nil);
    Editor.GameObject := CurrentChild;
    Editor.ShowModal;
    Editor.Destroy;
  end;
end;

procedure TfrmChildrenEditor.ButtonEditPropertyClick(Sender: TObject);
begin
  if (CurrentChild <> nil) and (CurrentChild.ObjectData <> nil) then
  begin
    FormProperties.ClassProperties := CurrentChild.ObjectData;
    FormProperties.AnimationsLibrary := TXAnimationsLibrary(Project.Resource.FAnimationsLibrary);
    FormProperties.DisabledBaseFields;
    FormProperties.ShowModal;
    FormProperties.EnabledBaseFields;
    FormProperties.ClassProperties := nil;
    CurrentChild.SetRunProperties(CurrentChild.ObjectData, CurrentChild.Position.AsAffineVector, nil, nil, nil, nil,
      nil, nil, nil);
  end;
end;

procedure TfrmChildrenEditor.ButtonEditActorClick(Sender: TObject);
begin
  if (CurrentChild <> nil) and (CurrentChild.LODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := CurrentChild.LODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
  end;
end;

procedure TfrmChildrenEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GameObject := nil;
end;

procedure TfrmChildrenEditor.SetGameObject(Value: TXGameObject);
var
  I: Integer;
begin
  FGameObject := Value;
  FChildren.Clear;
  ListBoxChildren.Clear;
  ButtonEditActor.Enabled := False;
  ButtonEditProperty.Enabled := False;
  ButtonEditMaterial.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonChildrenEditor.Enabled := False;
  ButtonAddGameObject.Enabled := False;
  ComboBoxRaceName.Clear;
  ComboBoxBaseName.Clear;
  if (FGameObject <> nil) and (Project <> nil) then
  begin
    for I := 0 to FGameObject.Count - 1 do
      if FGameObject.Get(I) is TXGameObject then
      begin
        ListBoxChildren.Items.Add(FGameObject.Get(I).ToString);
        FChildren.Add(FGameObject.Get(I));
      end;
    for I := 0 to Project.Races.Count - 1 do
      ComboBoxRaceName.Items.Add(Project.Races.GetRaceByIndex(I).Name);
    ButtonAddGameObject.Enabled := True;
  end;
end;

function TfrmChildrenEditor.GetProject: TXProject;
begin
  if FGameObject <> nil then
    Result := TXProject(TXPlayer(FGameObject.OwnerPlayer).FOwner.FProject)
  else
    Result := nil;
end;

function TfrmChildrenEditor.GetCurrentChild: TXGameObject;
begin
  if ListBoxChildren.Enabled and (ListBoxChildren.ItemIndex >= 0) and (ListBoxChildren.ItemIndex < FChildren.Count) then
    Result := FChildren[ListBoxChildren.ItemIndex]
  else
    Result := nil;
end;

procedure TfrmChildrenEditor.FormDestroy(Sender: TObject);
begin
  FChildren.Destroy;
end;

procedure TfrmChildrenEditor.ButtonEditMaterialClick(Sender: TObject);
begin
  if CurrentChild <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := gProject.Resource.LODActorLibrary.GetLibItemsByName(
      CurrentChild.LODActor.FLibActorName).GetMaterialLibraryInterface;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.ItemIndex := CurrentChild.GetLibMaterial.Index;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.Selected[CurrentChild.GetLibMaterial.Index] := True;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender);
    FormMaterialLibrary.ShowModal;
    FormMaterialLibrary.ClassMaterialLibrary := nil;
  end;
end;

procedure TfrmChildrenEditor.ButtonRemoveClick(Sender: TObject);
begin
  if GetCurrentChild <> nil then
  begin
    CurrentChild.Destroy;
    GameObject := FGameObject;
  end;
end;

procedure TfrmChildrenEditor.SpeedButtonCatchChildClick(Sender: TObject);
begin
  if GetCurrentChild <> nil then
    TFormSceneObjectInfo.Execute(CurrentChild, gProject.Cadencer);
end;

procedure TfrmChildrenEditor.SpeedButtonStateMachineClick(Sender: TObject);
begin
  if GetCurrentChild <> nil then
  begin
    FrmGameObjectEditor.GameObject := CurrentChild;
    FrmGameObjectEditor.Show;
  end;
end;

procedure TfrmChildrenEditor.ButtonSelectClick(Sender: TObject);
begin
  if GetCurrentChild <> nil then
  begin
    Project.EditManager.PickedObjects.ClearPickedObjects;
    Project.EditManager.PickedObjects.PickObject(CurrentChild);
    Project.EditManager.UpdatePicked;
    Project.Viewer.Invalidate;
  end;
end;

procedure TfrmChildrenEditor.ButtonPFXSourceClick(Sender: TObject);
begin
  if GetCurrentChild <> nil then
  begin
    FormPFXSourceEditor.PFXSourceLibrary := Project.Resource.PFXSourceLibrary;
    FormPFXSourceEditor.ObjectEffects := CurrentChild.Effects;
    FormPFXSourceEditor.ShowModal;
  end;
end;

procedure TfrmChildrenEditor.ButtonBehavioursClick(Sender: TObject);
begin
  if CurrentChild <> nil then
  begin
    FormBehaviours.Behaviours := CurrentChild.Behaviours;
    FormBehaviours.ShowModal;
  end;
end;

end.
