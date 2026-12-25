unit formActorEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ComCtrls, ExtCtrls, Buttons,
  Menus, XLODActor;

type
  TFormEditActor = class(TForm)
    CheckBoxAutoCenteringMacCenterX: TCheckBox;
    CheckBoxAutoCenteringMacCenterY: TCheckBox;
    CheckBoxAutoCenteringMacCenterZ: TCheckBox;
    CheckBoxAutoCenteringMacUseBarycenter: TCheckBox;
    EditDirection: TEdit;
    EditUp: TEdit;
    EditPosition: TEdit;
    EditScale: TEdit;
    EditRollAngle: TEdit;
    EditPitchAngle: TEdit;
    EditTurnAngle: TEdit;
    LabelDirectionXYZ: TLabel;
    LabelUp: TLabel;
    LabelPosition: TLabel;
    LabelScale: TLabel;
    LabelRollAngle: TLabel;
    LabelPitchAngle: TLabel;
    LabelTurnAngle: TLabel;
    CheckBoxShowAxes: TCheckBox;
    EditTag: TEdit;
    EditTagFloat: TEdit;
    LabelTag: TLabel;
    Label2: TLabel;
    ComboBoxVisibilityCulling: TComboBox;
    LabelVisibilityCulling: TLabel;
    CheckBoxVisible: TCheckBox;
    ComboBoxNormalsOrientation: TComboBox;
    LabelNormalsOrientation: TLabel;
    ComboBoxObjectsSorting: TComboBox;
    LabelObjectsSorting: TLabel;
    CheckBoxOptionsAoRenderOptimize: TCheckBox;
    CheckBoxOptionsAoNone: TCheckBox;
    CheckBoxObjectStyleOsDirectDraw: TCheckBox;
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding: TCheckBox;
    CheckBoxObjectStyleOsIgnoreDepthBuffer: TCheckBox;
    CheckBoxObjectStyleOsNoVisibilityCulling: TCheckBox;
    ComboBoxAnimationMode: TComboBox;
    Label1: TLabel;
    SpeedButtonDirectionEdit: TSpeedButton;
    SpeedButtonUpEdit: TSpeedButton;
    SpeedButtonPositoinEdit: TSpeedButton;
    SpeedButtonScaleEdit: TSpeedButton;
    ButtonAnimationsLoadFromFileEdit: TButton;
    Label3: TLabel;
    LabelCurrentFrame: TLabel;
    EditCurrentFrame: TEdit;
    LabelCurrentFrameDelta: TLabel;
    EditCurrentFrameDelta: TEdit;
    LabelStartFrame: TLabel;
    EditStartFrame: TEdit;
    LabelEndFrame: TLabel;
    EditEndFrame: TEdit;
    LabelFrameInterpolation: TLabel;
    ComboBoxFrameInterpolation: TComboBox;
    LabelInterval: TLabel;
    EditInterval: TEdit;
    ComboBoxReference: TComboBox;
    LabelReference: TLabel;
    LabelMaterialName: TLabel;
    EditMaterialName: TEdit;
    LabelMaterialIndex: TLabel;
    EditMaterialIndex: TEdit;
    CheckBoxUseMeshMaterials: TCheckBox;
    CheckBoxIgnoreMissingTextures: TCheckBox;
    LabelLODIndex: TLabel;
    EditLODIndex: TEdit;
    LabelActorIndex: TLabel;
    EditActorIndex: TEdit;
    ListBoxActorList: TListBox;
    ButtonActorListAdd: TButton;
    ButtonActorListRemove: TButton;
    LabelActorList: TLabel;
    ListBoxLODList: TListBox;
    LabelLODList: TLabel;
    ButtonLODListAdd: TButton;
    ButtonLODListRemove: TButton;
    ButtonEditActorName: TButton;
    EditAnimationsLoadFromFile: TEdit;
    EditDistanceMin: TEdit;
    EditDistanceMax: TEdit;
    ComboBoxLODFrameInterpolation: TComboBox;
    LabelDistanceMin: TLabel;
    LabelDistanceMax: TLabel;
    LabelLODFrameInterpolation: TLabel;
    MainMenuFrmEditActor: TMainMenu;
    MainMenuFrmEditActorFile: TMenuItem;
    MainMenuFrmEditActorOpen: TMenuItem;
    MainMenuFrmEditActorSaveAs: TMenuItem;
    OpenDialogFrmEditActor: TOpenDialog;
    SaveDialogFrmEditActor: TSaveDialog;
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest: TCheckBox;
    LabelMaxDistance: TLabel;
    EditMaxDistance: TEdit;
    LabelTransformationFrameList: TLabel;
    EditTransformationFrameList: TEdit;
    ButtonTransformationFrameList: TButton;
    OpenDialogTransformationFrameList: TOpenDialog;
    LabelScaleFrames: TLabel;
    EditScaleFrames: TEdit;
    procedure SpeedButtonDirectionEditClick(Sender: TObject);
    procedure SpeedButtonUpEditClick(Sender: TObject);
    procedure SpeedButtonPositoinEditClick(Sender: TObject);
    procedure SpeedButtonScaleEditClick(Sender: TObject);
    procedure EditRollAngleChange(Sender: TObject);
    procedure EditPitchAngleChange(Sender: TObject);
    procedure EditTurnAngleChange(Sender: TObject);
    procedure EditTagChange(Sender: TObject);
    procedure EditTagFloatChange(Sender: TObject);
    procedure EditCurrentFrameChange(Sender: TObject);
    procedure EditCurrentFrameDeltaChange(Sender: TObject);
    procedure EditStartFrameChange(Sender: TObject);
    procedure EditEndFrameChange(Sender: TObject);
    procedure EditIntervalChange(Sender: TObject);
    procedure ButtonAnimationsLoadFromFileEditClick(Sender: TObject);
    procedure ComboBoxFrameInterpolationChange(Sender: TObject);
    procedure ComboBoxReferenceChange(Sender: TObject);
    procedure ComboBoxVisibilityCullingChange(Sender: TObject);
    procedure ComboBoxNormalsOrientationChange(Sender: TObject);
    procedure ComboBoxObjectsSortingChange(Sender: TObject);
    procedure ComboBoxAnimationModeChange(Sender: TObject);
    procedure EditMaterialNameChange(Sender: TObject);
    procedure EditMaterialIndexChange(Sender: TObject);
    procedure EditLODIndexChange(Sender: TObject);
    procedure EditActorIndexChange(Sender: TObject);
    procedure CheckBoxAutoCenteringMacCenterXClick(Sender: TObject);
    procedure CheckBoxShowAxesClick(Sender: TObject);
    procedure CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick(Sender: TObject);
    procedure CheckBoxAutoCenteringMacCenterYClick(Sender: TObject);
    procedure CheckBoxAutoCenteringMacCenterZClick(Sender: TObject);
    procedure CheckBoxAutoCenteringMacUseBarycenterClick(Sender: TObject);
    procedure CheckBoxVisibleClick(Sender: TObject);
    procedure CheckBoxOptionsAoRenderOptimizeClick(Sender: TObject);
    procedure CheckBoxOptionsAoNoneClick(Sender: TObject);
    procedure CheckBoxUseMeshMaterialsClick(Sender: TObject);
    procedure CheckBoxIgnoreMissingTexturesClick(Sender: TObject);
    procedure CheckBoxObjectStyleOsDirectDrawClick(Sender: TObject);
    procedure CheckBoxObjectStyleOsIgnoreDepthBufferClick(Sender: TObject);
    procedure CheckBoxObjectStyleOsNoVisibilityCullingClick(Sender: TObject);
    procedure ButtonActorListAddClick(Sender: TObject);
    procedure ListBoxActorListClick(Sender: TObject);
    procedure ButtonEditActorNameClick(Sender: TObject);
    procedure ButtonActorListRemoveClick(Sender: TObject);
    procedure ButtonLODListAddClick(Sender: TObject);
    procedure ListBoxLODListClick(Sender: TObject);
    procedure ButtonLODListRemoveClick(Sender: TObject);
    procedure ComboBoxLODFrameInterpolationChange(Sender: TObject);
    procedure EditDistanceMinChange(Sender: TObject);
    procedure EditDistanceMaxChange(Sender: TObject);
    procedure MainMenuFrmEditActorOpenClick(Sender: TObject);
    procedure MainMenuFrmEditActorSaveAsClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure EditAnimationsLoadFromFileChange(Sender: TObject);
    procedure CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick(Sender: TObject);
    procedure EditMaxDistanceChange(Sender: TObject);
    procedure EditTransformationFrameListChange(Sender: TObject);
    procedure ButtonTransformationFrameListClick(Sender: TObject);
    procedure EditScaleFramesChange(Sender: TObject);
  private
    FFileName: string;
    FLODActor: TXLODActor;
    FChanged: Boolean;
    procedure RefreshLOD;
    procedure LODDisable;
    procedure LODEnable;
    procedure ActorDisable;
    procedure SetClassLODActor(Value: TXLODActor);
  public
    procedure SaveAs;
    procedure Save;
  published
    property FileName: string read FFileName write FFileName;
    property ClassLODActor: TXLODActor read FLODActor write SetClassLODActor;
  end;

function FormEditActor: TFormEditActor;
procedure ReleaseFormEditActor;

implementation

uses
  OSWVectorFileObjects, OSWScene, OSWMisc, XBaseActor, FVectorEditor, frmAnimationEditor;

{$R *.dfm}

var
  _FormEditActor: TFormEditActor = nil;

function FormEditActor: TFormEditActor;
begin
  if _FormEditActor = nil then
    _FormEditActor := TFormEditActor.Create(nil);
  Result := _FormEditActor;
end;

procedure ReleaseFormEditActor;
begin
  if _FormEditActor <> nil then
  begin
    _FormEditActor.Free;
    _FormEditActor := nil;
  end;
end;

procedure TFormEditActor.SaveAs;
var
  Path: string;
begin
  if FLODActor <> nil then
    if SaveDialogFrmEditActor.Execute then
    begin
      FFileName := SaveDialogFrmEditActor.FileName;
      Path := ExtractFilePath(Application.ExeName);
      if Pos(FFileName, Path) >= 0 then
        Delete(FFileName, 1, Length(Path));
      FFileName := '.\' + FFileName;
      FLODActor.SaveToFile(FFileName);
    end;
end;

procedure TFormEditActor.Save;
begin
  if FLODActor <> nil then
    FLODActor.SaveToFile(FFileName);
end;

procedure TFormEditActor.RefreshLOD;
var
  I: Integer;
begin
  if FLODActor <> nil then
  begin
    ListBoxLODList.Clear;
    for I := 0 to FLODActor.GetActor(ListBoxActorList.ItemIndex).Count - 1 do
      ListBoxLODList.Items.Add(IntToStr(I));
    ButtonLODListAdd.Enabled := True;
  end;
end;

procedure TFormEditActor.LODDisable;
begin
  LabelLODFrameInterpolation.Enabled := False;
  LabelDistanceMin.Enabled := False;
  LabelDistanceMax.Enabled := False;
  ComboBoxLODFrameInterpolation.ItemIndex := -1;
  ComboBoxLODFrameInterpolation.Enabled := False;
  EditDistanceMin.Text := '';
  EditDistanceMax.Text := '';
  EditScaleFrames.Text := '';
  EditDistanceMin.Enabled := False;
  EditDistanceMax.Enabled := False;
  EditScaleFrames.Enabled := False;
  ButtonLODListRemove.Enabled := False;
end;

procedure TFormEditActor.LODEnable;
begin
  ButtonLODListRemove.Enabled := True;
  LabelLODFrameInterpolation.Enabled := True;
  LabelDistanceMin.Enabled := True;
  LabelDistanceMax.Enabled := True;
  ComboBoxLODFrameInterpolation.Enabled := True;
  ButtonLODListRemove.Enabled := True;
  LabelLODFrameInterpolation.Enabled := True;
  LabelDistanceMin.Enabled := True;
  LabelDistanceMax.Enabled := True;
  EditDistanceMin.Enabled := True;
  EditDistanceMax.Enabled := True;
  EditScaleFrames.Enabled := True;
end;

procedure TFormEditActor.ActorDisable;
begin
  ButtonEditActorName.Enabled := False;
  ButtonActorListRemove.Enabled := False;
end;

procedure TFormEditActor.SetClassLODActor(Value: TXLODActor);
var
  I: Integer;
begin
  FLODActor := Value;
  if FLODActor <> nil then
  begin
    FChanged := False;
    EditDirection.Text := FloatToStr(FLODActor.Direction.X) + '    ' + FloatToStr(FLODActor.Direction.Y) + '    ' +
      FloatToStr(FLODActor.Direction.Z);
    EditUp.Text :=
      FloatToStr(FLODActor.Up.X) + '    ' + FloatToStr(FLODActor.Up.Y) + '    ' + FloatToStr(FLODActor.Up.Z);
    EditPosition.Text := FloatToStr(FLODActor.Position.X) + '    ' + FloatToStr(FLODActor.Position.Y) + '    ' +
      FloatToStr(FLODActor.Position.Z);
    EditScale.Text :=
      FloatToStr(FLODActor.Scale.X) + '    ' + FloatToStr(FLODActor.Scale.Y) + '    ' + FloatToStr(FLODActor.Scale.Z);
    EditMaxDistance.OnChange := nil;
    EditMaxDistance.Text := FloatToStr(FLODActor.DistanceMax);
    EditMaxDistance.OnChange := EditMaxDistanceChange;
    EditRollAngle.OnChange := nil;
    EditRollAngle.Text := FloatToStr(FLODActor.RollAngle);
    EditRollAngle.OnChange := EditRollAngleChange;
    EditPitchAngle.OnChange := nil;
    EditPitchAngle.Text := FloatToStr(FLODActor.PitchAngle);
    EditPitchAngle.OnChange := EditPitchAngleChange;
    EditTurnAngle.OnChange := nil;
    EditTurnAngle.Text := FloatToStr(FLODActor.TurnAngle);
    EditTurnAngle.OnChange := EditTurnAngleChange;
    EditTag.OnChange := nil;
    EditTag.Text := IntToStr(FLODActor.Tag);
    EditTag.OnChange := EditTagChange;
    EditTagFloat.OnChange := nil;
    EditTagFloat.Text := FloatToStr(FLODActor.TagFloat);
    EditTagFloat.OnChange := EditTagFloatChange;
    EditCurrentFrame.OnChange := nil;
    EditCurrentFrame.Text := IntToStr(FLODActor.DirectCurrentFrame);
    EditCurrentFrame.OnChange := EditCurrentFrameChange;
    EditCurrentFrameDelta.OnChange := nil;
    EditCurrentFrameDelta.Text := FloatToStr(FLODActor.CurrentFrameDelta);
    EditCurrentFrameDelta.OnChange := EditCurrentFrameDeltaChange;
    EditStartFrame.OnChange := nil;
    EditStartFrame.Text := IntToStr(FLODActor.DirectStartFrame);
    EditStartFrame.OnChange := EditStartFrameChange;
    EditEndFrame.OnChange := nil;
    EditEndFrame.Text := IntToStr(FLODActor.DirectEndFrame);
    EditEndFrame.OnChange := EditEndFrameChange;
    EditInterval.OnChange := nil;
    EditInterval.Text := IntToStr(FLODActor.Interval);
    EditInterval.OnChange := EditIntervalChange;
    EditAnimationsLoadFromFile.OnChange := nil;
    EditAnimationsLoadFromFile.Text := FLODActor.Animations.FileName;
    EditAnimationsLoadFromFile.OnChange := EditAnimationsLoadFromFileChange;
    ComboBoxFrameInterpolation.OnChange := nil;
    case FLODActor.FrameInterpolation of
      afpNone:
        ComboBoxFrameInterpolation.ItemIndex := 0;
      afpLinear:
        ComboBoxFrameInterpolation.ItemIndex := 1;
      afpSkin:
        ComboBoxFrameInterpolation.ItemIndex := 2;
      afpLSkin:
        ComboBoxFrameInterpolation.ItemIndex := 3;
    end;
    ComboBoxFrameInterpolation.OnChange := ComboBoxFrameInterpolationChange;
    ComboBoxReference.OnChange := nil;
    case FLODActor.Reference of
      aarMorph:
        ComboBoxReference.ItemIndex := 0;
      aarNone:
        ComboBoxReference.ItemIndex := 1;
      aarTransform:
        ComboBoxReference.ItemIndex := 2;
    end;
    ComboBoxReference.OnChange := ComboBoxReferenceChange;
    ComboBoxVisibilityCulling.OnChange := nil;
    case FLODActor.VisibilityCulling of
      vcInherited:
        ComboBoxVisibilityCulling.ItemIndex := 0;
      vcNone:
        ComboBoxVisibilityCulling.ItemIndex := 1;
      vcObjectBased:
        ComboBoxVisibilityCulling.ItemIndex := 2;
      vcHierarchical:
        ComboBoxVisibilityCulling.ItemIndex := 3;
    end;
    ComboBoxVisibilityCulling.OnChange := ComboBoxVisibilityCullingChange;
    ComboBoxNormalsOrientation.OnChange := nil;
    case FLODActor.NormalsOrientation of
      mnoDefault:
        ComboBoxNormalsOrientation.ItemIndex := 0;
      mnoInvert:
        ComboBoxNormalsOrientation.ItemIndex := 1;
    end;
    ComboBoxNormalsOrientation.OnChange := ComboBoxNormalsOrientationChange;
    ComboBoxObjectsSorting.OnChange := nil;
    case FLODActor.ObjectsSorting of
      osInherited:
        ComboBoxObjectsSorting.ItemIndex := 0;
      osNone:
        ComboBoxObjectsSorting.ItemIndex := 1;
      osRenderFarthestFirst:
        ComboBoxObjectsSorting.ItemIndex := 2;
      osRenderBlendedLast:
        ComboBoxObjectsSorting.ItemIndex := 3;
      osRenderNearestFirst:
        ComboBoxObjectsSorting.ItemIndex := 4;
    end;
    ComboBoxObjectsSorting.OnChange := ComboBoxObjectsSortingChange;
    ComboBoxAnimationMode.OnChange := nil;
    case FLODActor.AnimationMode of
      aamLoop:
        ComboBoxAnimationMode.ItemIndex := 0;
      aamPlayOnce:
        ComboBoxAnimationMode.ItemIndex := 1;
      aamNone:
        ComboBoxAnimationMode.ItemIndex := 2;
      aamBounceForward:
        ComboBoxAnimationMode.ItemIndex := 3;
      aamBounceBackward:
        ComboBoxAnimationMode.ItemIndex := 4;
      aamLoopBackward:
        ComboBoxAnimationMode.ItemIndex := 5;
    end;
    ComboBoxAnimationMode.OnChange := ComboBoxAnimationModeChange;
    EditMaterialName.OnChange := nil;
    EditMaterialName.Text := FLODActor.MaterialName;
    EditMaterialName.OnChange := EditMaterialNameChange;
    EditMaterialIndex.OnChange := nil;
    EditMaterialIndex.Text := IntToStr(FLODActor.MaterialIndex);
    EditMaterialIndex.OnChange := EditMaterialIndexChange;
    EditLODIndex.OnChange := nil;
    EditLODIndex.Text := IntToStr(FLODActor.DirectLODIndex);
    EditLODIndex.OnChange := EditLODIndexChange;
    EditActorIndex.OnChange := nil;
    EditActorIndex.Text := IntToStr(FLODActor.DirectActorIndex);
    EditActorIndex.OnChange := EditActorIndexChange;
    CheckBoxAutoCenteringMacCenterX.OnClick := nil;
    if macCenterX in FLODActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterX.Checked := True
    else
      CheckBoxAutoCenteringMacCenterX.Checked := False;
    CheckBoxAutoCenteringMacCenterX.OnClick := CheckBoxAutoCenteringMacCenterXClick;
    CheckBoxAutoCenteringMacCenterY.OnClick := nil;
    if macCenterY in FLODActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterY.Checked := True
    else
      CheckBoxAutoCenteringMacCenterY.Checked := False;
    CheckBoxAutoCenteringMacCenterY.OnClick := CheckBoxAutoCenteringMacCenterYClick;
    CheckBoxAutoCenteringMacCenterZ.OnClick := nil;
    if macCenterZ in FLODActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterZ.Checked := True
    else
      CheckBoxAutoCenteringMacCenterZ.Checked := False;
    CheckBoxAutoCenteringMacCenterZ.OnClick := CheckBoxAutoCenteringMacCenterZClick;
    CheckBoxAutoCenteringMacUseBarycenter.OnClick := nil;
    if macUseBarycenter in FLODActor.AutoCentering then
      CheckBoxAutoCenteringMacUseBarycenter.Checked := True
    else
      CheckBoxAutoCenteringMacUseBarycenter.Checked := False;
    CheckBoxAutoCenteringMacUseBarycenter.OnClick := CheckBoxAutoCenteringMacUseBarycenterClick;
    CheckBoxShowAxes.OnClick := nil;
    CheckBoxShowAxes.Checked := FLODActor.ShowAxes;
    CheckBoxShowAxes.OnClick := CheckBoxShowAxesClick;
    CheckBoxVisible.OnClick := nil;
    CheckBoxVisible.Checked := FLODActor.Visible;
    CheckBoxVisible.OnClick := CheckBoxVisibleClick;
    CheckBoxOptionsAoRenderOptimize.OnClick := nil;
    if aoRenderOptimize in FLODActor.Options then
      CheckBoxOptionsAoRenderOptimize.Checked := True
    else
      CheckBoxOptionsAoRenderOptimize.Checked := False;
    CheckBoxOptionsAoRenderOptimize.OnClick := CheckBoxOptionsAoRenderOptimizeClick;
    CheckBoxOptionsAoNone.OnClick := nil;
    if aoNone in FLODActor.Options then
      CheckBoxOptionsAoNone.Checked := True
    else
      CheckBoxOptionsAoNone.Checked := False;
    CheckBoxOptionsAoNone.OnClick := CheckBoxOptionsAoNoneClick;
    CheckBoxUseMeshMaterials.OnClick := nil;
    CheckBoxUseMeshMaterials.Checked := FLODActor.UseMeshMaterials;
    CheckBoxUseMeshMaterials.OnClick := CheckBoxUseMeshMaterialsClick;
    CheckBoxIgnoreMissingTextures.OnClick := nil;
    CheckBoxIgnoreMissingTextures.Checked := FLODActor.IgnoreMissingTextures;
    CheckBoxIgnoreMissingTextures.OnClick := CheckBoxIgnoreMissingTexturesClick;
    CheckBoxObjectStyleOsDirectDraw.OnClick := nil;
    if osDirectDraw in FLODActor.ObjectStyle then
      CheckBoxObjectStyleOsDirectDraw.Checked := True
    else
      CheckBoxObjectStyleOsDirectDraw.Checked := False;
    CheckBoxObjectStyleOsDirectDraw.OnClick := CheckBoxObjectStyleOsDirectDrawClick;
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.OnClick := nil;
    if osDoesTemperWithColorsOrFaceWinding in FLODActor.ObjectStyle then
      CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked := True
    else
      CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked := False;
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.OnClick :=
      CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick;
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.OnClick := nil;
    if baroCompileFrameOnRequest in FLODActor.RenderOptimizeOptions then
      CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked := True
    else
      CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked := False;
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.OnClick :=
      CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick;
    CheckBoxObjectStyleOsIgnoreDepthBuffer.OnClick := nil;
    if osIgnoreDepthBuffer in FLODActor.ObjectStyle then
      CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked := True
    else
      CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked := False;
    CheckBoxObjectStyleOsIgnoreDepthBuffer.OnClick := CheckBoxObjectStyleOsIgnoreDepthBufferClick;
    CheckBoxObjectStyleOsNoVisibilityCulling.OnClick := nil;
    if osNoVisibilityCulling in FLODActor.ObjectStyle then
      CheckBoxObjectStyleOsNoVisibilityCulling.Checked := True
    else
      CheckBoxObjectStyleOsNoVisibilityCulling.Checked := False;
    CheckBoxObjectStyleOsNoVisibilityCulling.OnClick := CheckBoxObjectStyleOsNoVisibilityCullingClick;
    ListBoxActorList.Clear;
    for I := 0 to FLODActor.ActorCount - 1 do
      ListBoxActorList.Items.Add(FLODActor.GetActor(I).Name);
    ActorDisable;
    LabelLODList.Enabled := False;
    ListBoxLODList.Clear;
    ListBoxLODList.Enabled := False;
    ButtonLODListAdd.Enabled := False;
    LODDisable;
    EditTransformationFrameList.Text := FLODActor.FileNameTransformationFrameList;
  end;
end;

procedure TFormEditActor.SpeedButtonDirectionEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLODActor <> nil then
  begin
    X := FLODActor.Direction.X;
    Y := FLODActor.Direction.Y;
    Z := FLODActor.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLODActor.Direction.X := X;
      FLODActor.Direction.Y := Y;
      FLODActor.Direction.Z := Z;
      EditDirection.Text := FloatToStr(FLODActor.Direction.X) + '    ' + FloatToStr(FLODActor.Direction.Y) + '    ' +
        FloatToStr(FLODActor.Direction.Z);
      if VectorEditorForm.Modified = True then
        FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonUpEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLODActor <> nil then
  begin
    X := FLODActor.Up.X;
    Y := FLODActor.Up.Y;
    Z := FLODActor.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLODActor.Up.X := X;
      FLODActor.Up.Y := Y;
      FLODActor.Up.Z := Z;
      EditUp.Text :=
        FloatToStr(FLODActor.Up.X) + '    ' + FloatToStr(FLODActor.Up.Y) + '    ' + FloatToStr(FLODActor.Up.Z);
      if VectorEditorForm.Modified = True then
        FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonPositoinEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLODActor <> nil then
  begin
    X := FLODActor.Position.X;
    Y := FLODActor.Position.Y;
    Z := FLODActor.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLODActor.Position.X := X;
      FLODActor.Position.Y := Y;
      FLODActor.Position.Z := Z;
      EditPosition.Text := FloatToStr(FLODActor.Position.X) + '    ' + FloatToStr(FLODActor.Position.Y) + '    ' +
        FloatToStr(FLODActor.Position.Z);
      if VectorEditorForm.Modified = True then
        FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonScaleEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLODActor <> nil then
  begin
    X := FLODActor.Scale.X;
    Y := FLODActor.Scale.Y;
    Z := FLODActor.Scale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLODActor.Scale.X := X;
      FLODActor.Scale.Y := Y;
      FLODActor.Scale.Z := Z;
      EditScale.Text :=
        FloatToStr(FLODActor.Scale.X) + '    ' + FloatToStr(FLODActor.Scale.Y) + '    ' + FloatToStr(FLODActor.Scale.Z);
      if VectorEditorForm.Modified = True then
        FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.EditRollAngleChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.RollAngle := StrToFloatDef(EditRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditPitchAngleChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.PitchAngle := StrToFloatDef(EditPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTurnAngleChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.TurnAngle := StrToFloatDef(EditTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTagChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.Tag := StrToIntDef(EditTag.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTagFloatChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.TagFloat := StrToFloatDef(EditTagFloat.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditCurrentFrameChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.CurrentFrame := StrToIntDef(EditCurrentFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditCurrentFrameDeltaChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.CurrentFrameDelta := StrToFloatDef(EditCurrentFrameDelta.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditStartFrameChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.StartFrame := StrToIntDef(EditStartFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditEndFrameChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.EndFrame := StrToIntDef(EditEndFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditIntervalChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.Interval := StrToIntDef(EditInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.ButtonAnimationsLoadFromFileEditClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FrmAnimationsEditor.Animations := FLODActor.Animations;
    FrmAnimations.Show;
  end;
end;

procedure TFormEditActor.ComboBoxFrameInterpolationChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxFrameInterpolation.ItemIndex of
      0:
        FLODActor.FrameInterpolation := afpNone;
      1:
        FLODActor.FrameInterpolation := afpLinear;
      2:
        FLODActor.FrameInterpolation := afpSkin;
      3:
        FLODActor.FrameInterpolation := afpLSkin;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxReferenceChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxReference.ItemIndex of
      0:
        FLODActor.Reference := aarMorph;
      1:
        FLODActor.Reference := aarNone;
      2:
        FLODActor.Reference := aarTransform;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxVisibilityCullingChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxVisibilityCulling.ItemIndex of
      0:
        FLODActor.VisibilityCulling := vcInherited;
      1:
        FLODActor.VisibilityCulling := vcNone;
      2:
        FLODActor.VisibilityCulling := vcObjectBased;
      3:
        FLODActor.VisibilityCulling := vcHierarchical;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxNormalsOrientationChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxNormalsOrientation.ItemIndex of
      0:
        FLODActor.NormalsOrientation := mnoDefault;
      1:
        FLODActor.NormalsOrientation := mnoInvert;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxObjectsSortingChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxObjectsSorting.ItemIndex of
      0:
        FLODActor.ObjectsSorting := osInherited;
      1:
        FLODActor.ObjectsSorting := osNone;
      2:
        FLODActor.ObjectsSorting := osRenderFarthestFirst;
      3:
        FLODActor.ObjectsSorting := osRenderBlendedLast;
      4:
        FLODActor.ObjectsSorting := osRenderNearestFirst;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxAnimationModeChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    case ComboBoxAnimationMode.ItemIndex of
      0:
        FLODActor.AnimationMode := aamLoop;
      1:
        FLODActor.AnimationMode := aamPlayOnce;
      2:
        FLODActor.AnimationMode := aamNone;
      3:
        FLODActor.AnimationMode := aamBounceForward;
      4:
        FLODActor.AnimationMode := aamBounceBackward;
      5:
        FLODActor.AnimationMode := aamLoopBackward;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaterialNameChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.MaterialName := EditMaterialName.Text;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaterialIndexChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.MaterialIndex := StrToIntDef(EditMaterialIndex.Text, 0);
    EditMaterialName.Text := FLODActor.MaterialName;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditLODIndexChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.LODIndex := StrToIntDef(EditLODIndex.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditActorIndexChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.ActorIndex := StrToIntDef(EditActorIndex.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterXClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterX.Checked then
      FLODActor.AutoCentering := FLODActor.AutoCentering + [macCenterX]
    else
      FLODActor.AutoCentering := FLODActor.AutoCentering - [macCenterX];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterYClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterY.Checked then
      FLODActor.AutoCentering := FLODActor.AutoCentering + [macCenterY]
    else
      FLODActor.AutoCentering := FLODActor.AutoCentering - [macCenterY];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterZClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterZ.Checked then
      FLODActor.AutoCentering := FLODActor.AutoCentering + [macCenterZ]
    else
      FLODActor.AutoCentering := FLODActor.AutoCentering - [macCenterZ];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxShowAxesClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.ShowAxes := CheckBoxShowAxes.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked then
      FLODActor.ObjectStyle := FLODActor.ObjectStyle + [osDoesTemperWithColorsOrFaceWinding]
    else
      FLODActor.ObjectStyle := FLODActor.ObjectStyle - [osDoesTemperWithColorsOrFaceWinding];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacUseBarycenterClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxAutoCenteringMacUseBarycenter.Checked then
      FLODActor.AutoCentering := FLODActor.AutoCentering + [macUseBarycenter]
    else
      FLODActor.AutoCentering := FLODActor.AutoCentering - [macUseBarycenter];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxVisibleClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.Visible := CheckBoxVisible.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxOptionsAoRenderOptimizeClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxOptionsAoRenderOptimize.Checked then
      FLODActor.Options := FLODActor.Options + [aoRenderOptimize]
    else
      FLODActor.Options := FLODActor.Options - [aoRenderOptimize];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxOptionsAoNoneClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxOptionsAoNone.Checked then
      FLODActor.Options := FLODActor.Options + [aoNone]
    else
      FLODActor.Options := FLODActor.Options - [aoNone];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxUseMeshMaterialsClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.UseMeshMaterials := CheckBoxUseMeshMaterials.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxIgnoreMissingTexturesClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.IgnoreMissingTextures := CheckBoxIgnoreMissingTextures.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDirectDrawClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxObjectStyleOsDirectDraw.Checked then
      FLODActor.ObjectStyle := FLODActor.ObjectStyle + [osDirectDraw]
    else
      FLODActor.ObjectStyle := FLODActor.ObjectStyle - [osDirectDraw];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsIgnoreDepthBufferClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked then
      FLODActor.ObjectStyle := FLODActor.ObjectStyle + [osIgnoreDepthBuffer]
    else
      FLODActor.ObjectStyle := FLODActor.ObjectStyle - [osIgnoreDepthBuffer];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsNoVisibilityCullingClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxObjectStyleOsNoVisibilityCulling.Checked then
      FLODActor.ObjectStyle := FLODActor.ObjectStyle + [osNoVisibilityCulling]
    else
      FLODActor.ObjectStyle := FLODActor.ObjectStyle - [osNoVisibilityCulling];
    FChanged := True;
  end;
end;

procedure TFormEditActor.ButtonActorListAddClick(Sender: TObject);
var
  S: string;
begin
  if FLODActor <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FLODActor.AddActor;
      FLODActor.GetActor(FLODActor.ActorCount - 1).Name := S;
      ListBoxActorList.Items.Add(S);
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ListBoxActorListClick(Sender: TObject);
begin
  if FLODActor <> nil then
    if (ListBoxActorList.ItemIndex >= 0) and (ListBoxActorList.ItemIndex < ListBoxActorList.Count) then
    begin
      ButtonEditActorName.Enabled := True;
      ButtonLODListRemove.Enabled := False;
      ButtonActorListRemove.Enabled := True;
      if FLODActor.GetActor(ListBoxActorList.ItemIndex).Count >= 0 then
      begin
        LabelLODList.Enabled := True;
        ListBoxLODList.Enabled := True;
        RefreshLOD;
      end;
      if (ListBoxLODList.ItemIndex >= 0) and (ListBoxLODList.ItemIndex < ListBoxLODList.Count) then
      begin
        ButtonLODListRemove.Enabled := True;
        LabelLODFrameInterpolation.Enabled := True;
        ComboBoxLODFrameInterpolation.Enabled := True;
        EditDistanceMin.OnChange := nil;
        EditDistanceMin.Text :=
          FloatToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMin);
        EditDistanceMin.OnChange := EditDistanceMinChange;
        EditDistanceMax.OnChange := nil;
        EditDistanceMax.Text :=
          FloatToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMax);
        EditDistanceMax.OnChange := EditDistanceMaxChange;
        EditScaleFrames.OnChange := nil;
        EditScaleFrames.Text :=
          IntToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameScale);
        EditScaleFrames.OnChange := EditScaleFramesChange;
      end
      else
        LODDisable;
    end;
end;

procedure TFormEditActor.ButtonEditActorNameClick(Sender: TObject);
var
  S: string;
begin
  if FLODActor <> nil then
  begin
    S := ListBoxActorList.Items[ListBoxActorList.ItemIndex];
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FLODActor.GetActor(ListBoxActorList.ItemIndex).Name := S;
      ListBoxActorList.Items[ListBoxActorList.ItemIndex] := S;
      FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.ButtonActorListRemoveClick(Sender: TObject);
begin
  if FLODActor <> nil then
    if (ListBoxActorList.ItemIndex >= 0) and (ListBoxActorList.ItemIndex < ListBoxActorList.Count) then
    begin
      FLODActor.RemoveActor(ListBoxActorList.ItemIndex);
      ListBoxActorList.Items.Delete(ListBoxActorList.ItemIndex);
      ActorDisable;
      LODDisable;
      LabelLODList.Enabled := False;
      ListBoxLODList.Clear;
      ListBoxLODList.Enabled := False;
      ButtonLODListAdd.Enabled := False;
      ButtonLODListRemove.Enabled := False;
      FChanged := True;
    end;
end;

procedure TFormEditActor.ButtonLODListAddClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.GetActor(ListBoxActorList.ItemIndex).AddLOD;
    ListBoxLODList.Items.Add(IntToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).Count - 1));
    FChanged := True;
  end;
end;

procedure TFormEditActor.ListBoxLODListClick(Sender: TObject);
begin
  if FLODActor <> nil then
    if (ListBoxLODList.ItemIndex >= 0) and (ListBoxLODList.ItemIndex < ListBoxLODList.Count) then
    begin
      LODEnable;
      EditDistanceMin.OnChange := nil;
      EditDistanceMin.Text :=
        FloatToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMin);
      EditDistanceMin.OnChange := EditDistanceMinChange;
      EditDistanceMax.OnChange := nil;
      EditDistanceMax.Text :=
        FloatToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMax);
      EditDistanceMax.OnChange := EditDistanceMaxChange;
      EditScaleFrames.OnChange := nil;
      EditScaleFrames.Text :=
        IntToStr(FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameScale);
      EditScaleFrames.OnChange := EditScaleFramesChange;
      ComboBoxLODFrameInterpolation.OnChange := nil;
      case FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation of
        afpNone:
          ComboBoxLODFrameInterpolation.ItemIndex := 0;
        afpLinear:
          ComboBoxLODFrameInterpolation.ItemIndex := 1;
        afpSkin:
          ComboBoxLODFrameInterpolation.ItemIndex := 2;
        afpLSkin:
          ComboBoxLODFrameInterpolation.ItemIndex := 3;
      end;
      ComboBoxLODFrameInterpolation.OnChange := ComboBoxLODFrameInterpolationChange;
    end;
end;

procedure TFormEditActor.ButtonLODListRemoveClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.RemoveLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex);
    ListBoxLODList.Items.Delete(ListBoxLODList.ItemIndex);
    RefreshLOD;
    LODDisable;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxLODFrameInterpolationChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    ComboBoxLODFrameInterpolation.OnChange := nil;
    case ComboBoxLODFrameInterpolation.ItemIndex of
      0:
        FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpNone;
      1:
        FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpLinear;
      2:
        FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpSkin;
      3:
        FLODActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpLSkin;
    end;
    ComboBoxLODFrameInterpolation.OnChange := ComboBoxLODFrameInterpolation.OnChange;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditDistanceMinChange(Sender: TObject);
begin
  if FLODActor <> nil then
    if FLODActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
    begin
      FLODActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).DistanceMin :=
        StrToFloatDef(EditDistanceMin.Text, 0);
      FChanged := True;
    end;
end;

procedure TFormEditActor.EditDistanceMaxChange(Sender: TObject);
begin
  if FLODActor <> nil then
    if FLODActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
    begin
      FLODActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).DistanceMax :=
        StrToFloatDef(EditDistanceMax.Text, 0);
      FChanged := True;
    end;
end;

procedure TFormEditActor.MainMenuFrmEditActorOpenClick(Sender: TObject);
var
  Path: string;
begin
  if FLODActor <> nil then
    if OpenDialogFrmEditActor.Execute then
    begin
      FFileName := OpenDialogFrmEditActor.FileName;
      Path := ExtractFilePath(Application.ExeName);
      if Pos(FFileName, Path) >= 0 then
        Delete(FFileName, 1, Length(Path));
      FFileName := '.\' + FFileName;
      FLODActor.LoadFromFile(FFileName);
      ClassLODActor := FLODActor;
    end;
end;

procedure TFormEditActor.MainMenuFrmEditActorSaveAsClick(Sender: TObject);
var
  Path: string;
begin
  if FLODActor <> nil then
    if SaveDialogFrmEditActor.Execute then
    begin
      FFileName := SaveDialogFrmEditActor.FileName;
      Path := ExtractFilePath(Application.ExeName);
      if Pos(FFileName, Path) >= 0 then
        Delete(FFileName, 1, Length(Path));
      FFileName := '.\' + FFileName;
      FLODActor.SaveToFile(FFileName);
    end;
end;

procedure TFormEditActor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FLODActor <> nil then
    if (FChanged = True) and (Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES) then
      if FFileName = '' then
        SaveAs
      else
        Save;
end;

procedure TFormEditActor.EditAnimationsLoadFromFileChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.Animations.FileName := EditAnimationsLoadFromFile.Text;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    if CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked then
      FLODActor.RenderOptimizeOptions := FLODActor.RenderOptimizeOptions + [baroCompileFrameOnRequest]
    else
      FLODActor.RenderOptimizeOptions := FLODActor.RenderOptimizeOptions - [baroCompileFrameOnRequest];
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaxDistanceChange(Sender: TObject);
begin
  if FLODActor <> nil then
  begin
    FLODActor.DistanceMax := StrToFloatDef(EditMaxDistance.Text, 50);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTransformationFrameListChange(Sender: TObject);
begin
end;

procedure TFormEditActor.ButtonTransformationFrameListClick(Sender: TObject);
var
  Path, Name: string;
begin
  if FLODActor <> nil then
    if OpenDialogTransformationFrameList.Execute then
    begin
      Name := OpenDialogTransformationFrameList.FileName;
      Path := ExtractFilePath(Application.ExeName);
      if Pos(Name, Path) >= 0 then
        Delete(Name, 1, Length(Path));
      Name := '.\' + Name;
      FLODActor.LoadTransformationFrameListFromFile(Name);
      EditTransformationFrameList.Text := FLODActor.FileNameTransformationFrameList;
      FChanged := True;
    end;
end;

procedure TFormEditActor.EditScaleFramesChange(Sender: TObject);
begin
  if FLODActor <> nil then
    if FLODActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
    begin
      FLODActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).FrameScale :=
        StrToIntDef(EditScaleFrames.Text, 1);
      FChanged := True;
    end;
end;

initialization

finalization
  ReleaseFormEditActor;

end.
