unit formActorEdit;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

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

procedure TFormEditActor.SpeedButtonDirectionEditClick(Sender: TObject); {@0068B634}
begin
end;

procedure TFormEditActor.SpeedButtonUpEditClick(Sender: TObject); {@0068B7AC}
begin
end;

procedure TFormEditActor.SpeedButtonPositoinEditClick(Sender: TObject); {@0068B924}
begin
end;

procedure TFormEditActor.SpeedButtonScaleEditClick(Sender: TObject); {@0068BA9C}
begin
end;

procedure TFormEditActor.EditRollAngleChange(Sender: TObject); {@0068BC14}
begin
end;

procedure TFormEditActor.EditPitchAngleChange(Sender: TObject); {@0068BC88}
begin
end;

procedure TFormEditActor.EditTurnAngleChange(Sender: TObject); {@0068BCFC}
begin
end;

procedure TFormEditActor.EditTagChange(Sender: TObject); {@0068BD70}
begin
end;

procedure TFormEditActor.EditTagFloatChange(Sender: TObject); {@0068BDD8}
begin
end;

procedure TFormEditActor.EditCurrentFrameChange(Sender: TObject); {@0068BE48}
begin
end;

procedure TFormEditActor.EditCurrentFrameDeltaChange(Sender: TObject); {@0068BEB4}
begin
end;

procedure TFormEditActor.EditStartFrameChange(Sender: TObject); {@0068BF24}
begin
end;

procedure TFormEditActor.EditEndFrameChange(Sender: TObject); {@0068BF90}
begin
end;

procedure TFormEditActor.EditIntervalChange(Sender: TObject); {@0068BFFC}
begin
end;

procedure TFormEditActor.ButtonAnimationsLoadFromFileEditClick(Sender: TObject); {@0068C068}
begin
end;

procedure TFormEditActor.ComboBoxFrameInterpolationChange(Sender: TObject); {@0068C098}
begin
end;

procedure TFormEditActor.ComboBoxReferenceChange(Sender: TObject); {@0068C104}
begin
end;

procedure TFormEditActor.ComboBoxVisibilityCullingChange(Sender: TObject); {@0068C160}
begin
end;

procedure TFormEditActor.ComboBoxNormalsOrientationChange(Sender: TObject); {@0068C1CC}
begin
end;

procedure TFormEditActor.ComboBoxObjectsSortingChange(Sender: TObject); {@0068C214}
begin
end;

procedure TFormEditActor.ComboBoxAnimationModeChange(Sender: TObject); {@0068C2A0}
begin
end;

procedure TFormEditActor.EditMaterialNameChange(Sender: TObject); {@0068C344}
begin
end;

procedure TFormEditActor.EditMaterialIndexChange(Sender: TObject); {@0068C3A8}
begin
end;

procedure TFormEditActor.EditLODIndexChange(Sender: TObject); {@0068C43C}
begin
end;

procedure TFormEditActor.EditActorIndexChange(Sender: TObject); {@0068C4A8}
begin
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterXClick(Sender: TObject); {@0068C514}
begin
end;

procedure TFormEditActor.CheckBoxShowAxesClick(Sender: TObject); {@0068C634}
begin
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick(Sender: TObject); {@0068C664}
begin
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterYClick(Sender: TObject); {@0068C574}
begin
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterZClick(Sender: TObject); {@0068C5D4}
begin
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacUseBarycenterClick(Sender: TObject); {@0068C6B8}
begin
end;

procedure TFormEditActor.CheckBoxVisibleClick(Sender: TObject); {@0068C718}
begin
end;

procedure TFormEditActor.CheckBoxOptionsAoRenderOptimizeClick(Sender: TObject); {@0068C748}
begin
end;

procedure TFormEditActor.CheckBoxOptionsAoNoneClick(Sender: TObject); {@0068C7AC}
begin
end;

procedure TFormEditActor.CheckBoxUseMeshMaterialsClick(Sender: TObject); {@0068C810}
begin
end;

procedure TFormEditActor.CheckBoxIgnoreMissingTexturesClick(Sender: TObject); {@0068C840}
begin
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDirectDrawClick(Sender: TObject); {@0068C870}
begin
end;

procedure TFormEditActor.CheckBoxObjectStyleOsIgnoreDepthBufferClick(Sender: TObject); {@0068C8C4}
begin
end;

procedure TFormEditActor.CheckBoxObjectStyleOsNoVisibilityCullingClick(Sender: TObject); {@0068C918}
begin
end;

procedure TFormEditActor.ButtonActorListAddClick(Sender: TObject); {@0068C96C}
begin
end;

procedure TFormEditActor.ListBoxActorListClick(Sender: TObject); {@0068CA58}
begin
end;

procedure TFormEditActor.ButtonEditActorNameClick(Sender: TObject); {@0068CD18}
begin
end;

procedure TFormEditActor.ButtonActorListRemoveClick(Sender: TObject); {@0068CE08}
begin
end;

procedure TFormEditActor.ButtonLODListAddClick(Sender: TObject); {@0068CEE8}
begin
end;

procedure TFormEditActor.ListBoxLODListClick(Sender: TObject); {@0068CF8C}
begin
end;

procedure TFormEditActor.ButtonLODListRemoveClick(Sender: TObject); {@0068D23C}
begin
end;

procedure TFormEditActor.ComboBoxLODFrameInterpolationChange(Sender: TObject); {@0068D2A8}
begin
end;

procedure TFormEditActor.EditDistanceMinChange(Sender: TObject); {@0068D3FC}
begin
end;

procedure TFormEditActor.EditDistanceMaxChange(Sender: TObject); {@0068D4C8}
begin
end;

procedure TFormEditActor.MainMenuFrmEditActorOpenClick(Sender: TObject); {@0068D594}
begin
end;

procedure TFormEditActor.MainMenuFrmEditActorSaveAsClick(Sender: TObject); {@0068D6A8}
begin
end;

procedure TFormEditActor.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@0068D7AC}
begin
end;

procedure TFormEditActor.EditAnimationsLoadFromFileChange(Sender: TObject); {@0068D81C}
begin
end;

procedure TFormEditActor.CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick(Sender: TObject); {@0068D888}
begin
end;

procedure TFormEditActor.EditMaxDistanceChange(Sender: TObject); {@0068D8EC}
begin
end;

procedure TFormEditActor.EditTransformationFrameListChange(Sender: TObject); {@0068D968}
begin
end;

procedure TFormEditActor.ButtonTransformationFrameListClick(Sender: TObject); {@0068D96C}
begin
end;

procedure TFormEditActor.EditScaleFramesChange(Sender: TObject); {@0068DA64}
begin
end;

procedure TFormEditActor.RefreshLOD; {@0068A458}
begin
end;

procedure TFormEditActor.LODDisable; {@0068A504}
begin
end;

procedure TFormEditActor.LODEnable; {@0068A5AC}
begin
end;

procedure TFormEditActor.ActorDisable; {@0068A650}
begin
end;

procedure TFormEditActor.SetClassLODActor(Value: TXLODActor); {@0068A670}
begin
end;

procedure TFormEditActor.SaveAs; {@0068A338}
begin
end;

procedure TFormEditActor.Save; {@0068A43C}
begin
end;

function FormEditActor: TFormEditActor; {@0068A2F8}
begin
end;

procedure ReleaseFormEditActor; {@0068A31C}
begin
end;

end.
