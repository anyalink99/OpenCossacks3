unit frmRestartProperties;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, XProject;

type
  TFormRestartProperties = class(TForm)
    CheckBoxMainProperty: TCheckBox;
    CheckBoxDebugProperty: TCheckBox;
    CheckBoxDesignProperty: TCheckBox;
    CheckBoxStringProperty: TCheckBox;
    CheckBoxCollisionMaskProperty: TCheckBox;
    CheckBoxCollisionMeshProperty: TCheckBox;
    CheckBoxActorProperty: TCheckBox;
    CheckBoxMaterialProperty: TCheckBox;
    CheckBoxStateMachineProperty: TCheckBox;
    CheckBoxMiniMapProperty: TCheckBox;
    CheckBoxInterfaceIconProperty: TCheckBox;
    CheckBoxMoveProperty: TCheckBox;
    CheckBoxRotateProperty: TCheckBox;
    CheckBoxSoundProperty: TCheckBox;
    CheckBoxPFXProperty: TCheckBox;
    CheckBoxFrameAnimationProperty: TCheckBox;
    CheckBoxScaleProperty: TCheckBox;
    CheckBoxDirectionUpProperty: TCheckBox;
    CheckBoxDispersitionProperty: TCheckBox;
    CheckBoxOffsetProperty: TCheckBox;
    CheckBoxAutoChildrenProperty: TCheckBox;
    CheckBoxSelectionProperty: TCheckBox;
    CheckBoxDecalProperty: TCheckBox;
    CheckBoxCmdsProperty: TCheckBox;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Bevel3: TBevel;
    Bevel4: TBevel;
    Bevel5: TBevel;
    ButtonRestartSelected: TButton;
    ButtonSetRunProperties: TButton;
    EditVariation: TEdit;
    ButtonMaterialVariationIndex: TButton;
    ButtonActorVariationIndex: TButton;
    procedure ButtonRestartSelectedClick(Sender: TObject);
    procedure ButtonSetRunPropertiesClick(Sender: TObject);
    procedure ButtonMaterialVariationIndexClick(Sender: TObject);
    procedure ButtonActorVariationIndexClick(Sender: TObject);
  private
    FProject: TXProject;
  public
    destructor Destroy; override;
    property Project: TXProject read FProject write FProject;
  end;

function FormRestartProperties: TFormRestartProperties;

implementation

uses
  XGameObject, XPlayer;

{$R *.dfm}

var
  gTheFormrestartproperties: TFormRestartProperties;

function FormRestartProperties: TFormRestartProperties;
begin
  if gTheFormrestartproperties = nil then
    gTheFormrestartproperties := TFormRestartProperties.Create(nil);
  Result := gTheFormrestartproperties;
end;

destructor TFormRestartProperties.Destroy;
begin
  if Self = gTheFormrestartproperties then
    gTheFormrestartproperties := nil;
  inherited;
end;

procedure TFormRestartProperties.ButtonRestartSelectedClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if FProject <> nil then
    for I := 0 to FProject.Players.Count - 1 do
      for J := 0 to FProject.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := FProject.Players.GetPlayer(I).GetGameObject(J);
        if Obj.Picked then
        begin
          if CheckBoxMainProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.MainProperty);
          if CheckBoxDebugProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.DebugProperty);
          if CheckBoxDesignProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.DesignProperty);
          if CheckBoxStringProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.StringProperty);
          if CheckBoxCollisionMaskProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.CollisionMaskProperty);
          if CheckBoxCollisionMeshProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.CollisionMeshProperty);
          if CheckBoxActorProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.ActorProperty);
          if CheckBoxMaterialProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.MaterialProperty);
          if CheckBoxStateMachineProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.StateMachineProperty);
          if CheckBoxMoveProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.MoveProperty);
          if CheckBoxRotateProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.RotateProperty);
          if CheckBoxSoundProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.SoundProperty);
          if CheckBoxPFXProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.PFXProperty);
          if CheckBoxFrameAnimationProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.FrameAnimationProperty);
          if CheckBoxScaleProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.ScaleProperty);
          if CheckBoxDirectionUpProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.DirectionUpProperty);
          if CheckBoxDispersitionProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.DispersitionProperty);
          if CheckBoxOffsetProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.OffsetProperty);
          if CheckBoxAutoChildrenProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.AutoChildrenProperty);
          if CheckBoxSelectionProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.SelectionProperty);
          if CheckBoxDecalProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.DecalProperty);
          if CheckBoxCmdsProperty.Checked then
            Obj.SetProperty(Obj.ObjectData.Owner.CmdsProperty);
        end;
      end;
  Close;
end;

procedure TFormRestartProperties.ButtonSetRunPropertiesClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if FProject <> nil then
    for I := 0 to FProject.Players.Count - 1 do
      for J := 0 to FProject.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := FProject.Players.GetPlayer(I).GetGameObject(J);
        if Obj.Picked then
          Obj.SetRunProperties(Obj.ObjectData, Obj.Position.AsAffineVector, nil, nil, nil, nil, nil, nil, nil);
      end;
  Close;
end;

procedure TFormRestartProperties.ButtonMaterialVariationIndexClick(Sender: TObject);
var
  I, J, VariationIndex: Integer;
  Obj: TXGameObject;
begin
  VariationIndex := StrToIntDef(EditVariation.Text, 0);
  if FProject <> nil then
    for I := 0 to FProject.Players.Count - 1 do
      for J := 0 to FProject.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := FProject.Players.GetPlayer(I).GetGameObject(J);
        if Obj.Picked then
          Obj.SetMaterialVariationIndex(VariationIndex);
      end;
  Close;
end;

procedure TFormRestartProperties.ButtonActorVariationIndexClick(Sender: TObject);
var
  I, J, VariationIndex: Integer;
  Obj: TXGameObject;
begin
  VariationIndex := StrToIntDef(EditVariation.Text, 0);
  if FProject <> nil then
    for I := 0 to FProject.Players.Count - 1 do
      for J := 0 to FProject.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := FProject.Players.GetPlayer(I).GetGameObject(J);
        if Obj.Picked then
          Obj.SetActorIndex(VariationIndex);
      end;
  Close;
end;

end.
