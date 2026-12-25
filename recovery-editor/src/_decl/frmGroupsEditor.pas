unit frmGroupsEditor;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Buttons,
    Menus,
  XPlayer, XGroup;

type
  TFormGroups = class(TForm)
    LabelPlayer: TLabel;
    ComboBoxPlayers: TComboBox;
    LabelGroups: TLabel;
    ListBoxGroups: TListBox;
    ButtonAddGroup: TButton;
    ButtonRemoveGroup: TButton;
    LabelGameObjectOfGroup: TLabel;
    ListBoxGameObjectsOfGroup: TListBox;
    ButtonSelectObjectsOfGroup: TButton;
    ButtonShowObjectsOfGroup: TButton;
    LabelGameObjectsOfPlayer: TLabel;
    ListBoxGameObjectsOfPlayer: TListBox;
    ButtonExclude: TButton;
    ButtonInclude: TButton;
    LabelName: TLabel;
    EditName: TEdit;
    ButtonStateMachine: TButton;
    LabelPriority: TLabel;
    EditPriority: TEdit;
    DeltaTime: TLabel;
    EditDeltaTime: TEdit;
    CheckBoxEnabled: TCheckBox;
    EditStateTargetObject: TEdit;
    LabelStateTargetObject: TLabel;
    SpeedButtonStateTargetObject: TSpeedButton;
    LabelStateTargetPosition: TLabel;
    EditStateTargetPosition: TEdit;
    SpeedButtonStateTargetPosition: TSpeedButton;
    CheckBoxStateTemporary: TCheckBox;
    SelectObjectsOfPlayer: TButton;
    ButtonShowObjectsOfPlayer: TButton;
    ComboBoxCurrentState: TComboBox;
    LabelInterval: TLabel;
    EditInterval: TEdit;
    EditOffsetX: TEdit;
    EditOffsetY: TEdit;
    EditAngle: TEdit;
    LabelMinX: TLabel;
    LabelMinY: TLabel;
    LabelOffsetX: TLabel;
    LabelOffsetY: TLabel;
    LabelAngle: TLabel;
    EditMinX: TEdit;
    EditMinY: TEdit;
    ButtonApply: TButton;
    CheckBoxDesignTime: TCheckBox;
    LabelObjectsDirection: TLabel;
    EditObjectsDirection: TEdit;
    ButtonObjectsDirection: TButton;
    LabelPosition: TLabel;
    EditPosition: TEdit;
    ButtonPosition: TButton;
    LabelDirection: TLabel;
    EditDirection: TEdit;
    ButtonDirection: TButton;
    CheckBoxRandomOffset: TCheckBox;
    ComboBoxMovementMode: TComboBox;
    GameObjectsGrid: TButton;
    CheckBoxNearestPoint: TCheckBox;
    CheckBoxPermitWidthReflection: TCheckBox;
    CheckBoxPermitHeightReflection: TCheckBox;
    CheckBoxNeedDefragmentation: TCheckBox;
    EditCollisionPriority: TEdit;
    UpDownCollisionPriority: TUpDown;
    Label1: TLabel;
    CheckBoxUseArrowAngle: TCheckBox;
    CheckBoxMakeCollectingPoints: TCheckBox;
    CheckBoxSmoothPointsStart: TCheckBox;
    CheckBoxSmoothPointsEnd: TCheckBox;
    EditStretchFactor: TEdit;
    LabelStretchFactor: TLabel;
    LabelGroupTag: TLabel;
    EditGroupTag: TEdit;
    CheckBoxCircular: TCheckBox;
    LabelGroupStringTag: TLabel;
    EditGroupStringTag: TEdit;
    ButtonStateRun: TButton;
    CheckBoxGroupShowTrackPoint: TCheckBox;
    LabelTagControl: TLabel;
    EditTagControl: TEdit;
    ButtonCollisionMask: TButton;
    procedure ButtonExcludeClick(Sender: TObject);
    procedure ComboBoxPlayersChange(Sender: TObject);
    procedure ListBoxGroupsClick(Sender: TObject);
    procedure ButtonAddGroupClick(Sender: TObject);
    procedure ButtonRemoveGroupClick(Sender: TObject);
    procedure ButtonSelectObjectsOfGroupClick(Sender: TObject);
    procedure ButtonShowObjectsOfGroupClick(Sender: TObject);
    procedure ButtonIncludeClick(Sender: TObject);
    procedure SelectObjectsOfPlayerClick(Sender: TObject);
    procedure ButtonShowObjectsOfPlayerClick(Sender: TObject);
    procedure EditNameChange(Sender: TObject);
    procedure ButtonStateMachineClick(Sender: TObject);
    procedure CheckBoxEnabledClick(Sender: TObject);
    procedure EditPriorityChange(Sender: TObject);
    procedure EditDeltaTimeChange(Sender: TObject);
    procedure SpeedButtonStateTargetObjectClick(Sender: TObject);
    procedure SpeedButtonStateTargetPositionClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ComboBoxCurrentStateChange(Sender: TObject);
    procedure EditIntervalChange(Sender: TObject);
    procedure EditAngleChange(Sender: TObject);
    procedure EditMinXChange(Sender: TObject);
    procedure EditMinYChange(Sender: TObject);
    procedure EditOffsetXChange(Sender: TObject);
    procedure EditOffsetYChange(Sender: TObject);
    procedure ButtonApplyClick(Sender: TObject);
    procedure CheckBoxDesignTimeClick(Sender: TObject);
    procedure ButtonObjectsDirectionClick(Sender: TObject);
    procedure ButtonPositionClick(Sender: TObject);
    procedure ButtonDirectionClick(Sender: TObject);
    procedure CheckBoxRandomOffsetClick(Sender: TObject);
    procedure ComboBoxMovementModeChange(Sender: TObject);
    procedure GameObjectsGridClick(Sender: TObject);
    procedure CheckBoxNearestPointClick(Sender: TObject);
    procedure CheckBoxPermitWidthReflectionClick(Sender: TObject);
    procedure CheckBoxPermitHeightReflectionClick(Sender: TObject);
    procedure CheckBoxNeedDefragmentationClick(Sender: TObject);
    procedure EditCollisionPriorityChange(Sender: TObject);
    procedure CheckBoxSmoothPointsStartClick(Sender: TObject);
    procedure CheckBoxUseArrowAngleClick(Sender: TObject);
    procedure CheckBoxMakeCollectingPointsClick(Sender: TObject);
    procedure CheckBoxSmoothPointsEndClick(Sender: TObject);
    procedure EditStretchFactorChange(Sender: TObject);
    procedure EditGroupTagChange(Sender: TObject);
    procedure CheckBoxCircularClick(Sender: TObject);
    procedure EditGroupStringTagChange(Sender: TObject);
    procedure ButtonStateRunClick(Sender: TObject);
    procedure ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CheckBoxGroupShowTrackPointClick(Sender: TObject);
    procedure EditTagControlChange(Sender: TObject);
    procedure ButtonCollisionMaskClick(Sender: TObject);
  private
    FPlayers: TXPlayers;
    FSelectedObjectsOfGroup: TList;
    FSelectedObjectsOfPlayer: TList;
    FObjectsOfPlayer: TList;
    procedure SetPlayers(Value: TXPlayers);
    function GetSelectedPlayer: TXPlayer;
    function GetSelectedGroup: TXGroup;
    procedure SetSelectedGroup(Value: TXGroup);
    function GetSelectedObjectsOfGroup: TList;
    function GetSelectedObjectsOfPlayer: TList;
    procedure PlayerDisable;
    procedure PlayerEnable;
  public
    constructor Create(AOwner: TComponent); override;
  published
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedPlayer: TXPlayer read GetSelectedPlayer;
    property SelectedGroup: TXGroup read GetSelectedGroup write SetSelectedGroup;
    property SelectedObjectsOfGroup: TList read GetSelectedObjectsOfGroup;
    property SelectedObjectsOfPlayer: TList read GetSelectedObjectsOfPlayer;
  end;

procedure ReleaseFormGroups;
function FormGroups: TFormGroups;

implementation

procedure TFormGroups.ButtonExcludeClick(Sender: TObject); {@006D508C}
begin
end;

procedure TFormGroups.ComboBoxPlayersChange(Sender: TObject); {@006D51B4}
begin
end;

procedure TFormGroups.ListBoxGroupsClick(Sender: TObject); {@006D5E18}
begin
end;

procedure TFormGroups.ButtonAddGroupClick(Sender: TObject); {@006D6394}
begin
end;

procedure TFormGroups.ButtonRemoveGroupClick(Sender: TObject); {@006D6480}
begin
end;

procedure TFormGroups.ButtonSelectObjectsOfGroupClick(Sender: TObject); {@006D64E4}
begin
end;

procedure TFormGroups.ButtonShowObjectsOfGroupClick(Sender: TObject); {@006D6558}
begin
end;

procedure TFormGroups.ButtonIncludeClick(Sender: TObject); {@006D65B4}
begin
end;

procedure TFormGroups.SelectObjectsOfPlayerClick(Sender: TObject); {@006D65EC}
begin
end;

procedure TFormGroups.ButtonShowObjectsOfPlayerClick(Sender: TObject); {@006D6660}
begin
end;

procedure TFormGroups.EditNameChange(Sender: TObject); {@006D66BC}
begin
end;

procedure TFormGroups.ButtonStateMachineClick(Sender: TObject); {@006D675C}
begin
end;

procedure TFormGroups.CheckBoxEnabledClick(Sender: TObject); {@006D67B0}
begin
end;

procedure TFormGroups.EditPriorityChange(Sender: TObject); {@006D67DC}
begin
end;

procedure TFormGroups.EditDeltaTimeChange(Sender: TObject); {@006D68AC}
begin
end;

procedure TFormGroups.SpeedButtonStateTargetObjectClick(Sender: TObject); {@006D6920}
begin
end;

procedure TFormGroups.SpeedButtonStateTargetPositionClick(Sender: TObject); {@006D69D4}
begin
end;

procedure TFormGroups.FormCreate(Sender: TObject); {@006D6ACC}
begin
end;

procedure TFormGroups.FormDestroy(Sender: TObject); {@006D6B24}
begin
end;

procedure TFormGroups.ComboBoxCurrentStateChange(Sender: TObject); {@006D6B4C}
begin
end;

procedure TFormGroups.EditIntervalChange(Sender: TObject); {@006D6844}
begin
end;

procedure TFormGroups.EditAngleChange(Sender: TObject); {@006D6BB0}
begin
end;

procedure TFormGroups.EditMinXChange(Sender: TObject); {@006D6C24}
begin
end;

procedure TFormGroups.EditMinYChange(Sender: TObject); {@006D6C9C}
begin
end;

procedure TFormGroups.EditOffsetXChange(Sender: TObject); {@006D6D14}
begin
end;

procedure TFormGroups.EditOffsetYChange(Sender: TObject); {@006D6D8C}
begin
end;

procedure TFormGroups.ButtonApplyClick(Sender: TObject); {@006D6E6C}
begin
end;

procedure TFormGroups.CheckBoxDesignTimeClick(Sender: TObject); {@006D6E88}
begin
end;

procedure TFormGroups.ButtonObjectsDirectionClick(Sender: TObject); {@006D6EB4}
begin
end;

procedure TFormGroups.ButtonPositionClick(Sender: TObject); {@006D6F4C}
begin
end;

procedure TFormGroups.ButtonDirectionClick(Sender: TObject); {@006D6FF0}
begin
end;

procedure TFormGroups.CheckBoxRandomOffsetClick(Sender: TObject); {@006D709C}
begin
end;

procedure TFormGroups.ComboBoxMovementModeChange(Sender: TObject); {@006D70C8}
begin
end;

procedure TFormGroups.GameObjectsGridClick(Sender: TObject); {@006D70F4}
begin
end;

procedure TFormGroups.CheckBoxNearestPointClick(Sender: TObject); {@006D7124}
begin
end;

procedure TFormGroups.CheckBoxPermitWidthReflectionClick(Sender: TObject); {@006D7150}
begin
end;

procedure TFormGroups.CheckBoxPermitHeightReflectionClick(Sender: TObject); {@006D7180}
begin
end;

procedure TFormGroups.CheckBoxNeedDefragmentationClick(Sender: TObject); {@006D71B0}
begin
end;

procedure TFormGroups.EditCollisionPriorityChange(Sender: TObject); {@006D71E0}
begin
end;

procedure TFormGroups.CheckBoxSmoothPointsStartClick(Sender: TObject); {@006D7210}
begin
end;

procedure TFormGroups.CheckBoxUseArrowAngleClick(Sender: TObject); {@006D7240}
begin
end;

procedure TFormGroups.CheckBoxMakeCollectingPointsClick(Sender: TObject); {@006D7270}
begin
end;

procedure TFormGroups.CheckBoxSmoothPointsEndClick(Sender: TObject); {@006D72A0}
begin
end;

procedure TFormGroups.EditStretchFactorChange(Sender: TObject); {@006D72D0}
begin
end;

procedure TFormGroups.EditGroupTagChange(Sender: TObject); {@006D7348}
begin
end;

procedure TFormGroups.CheckBoxCircularClick(Sender: TObject); {@006D73B4}
begin
end;

procedure TFormGroups.EditGroupStringTagChange(Sender: TObject); {@006D73E4}
begin
end;

procedure TFormGroups.ButtonStateRunClick(Sender: TObject); {@006D744C}
begin
end;

procedure TFormGroups.ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); {@006D74F4}
begin
end;

procedure TFormGroups.CheckBoxGroupShowTrackPointClick(Sender: TObject); {@006D75CC}
begin
end;

procedure TFormGroups.EditTagControlChange(Sender: TObject); {@006D6E04}
begin
end;

procedure TFormGroups.ButtonCollisionMaskClick(Sender: TObject); {@006D76A0}
begin
end;

procedure TFormGroups.SetPlayers(Value: TXPlayers); {@006D4C54}
begin
end;

function TFormGroups.GetSelectedPlayer: TXPlayer; {@006D4EC0}
begin
end;

function TFormGroups.GetSelectedGroup: TXGroup; {@006D4EE0}
begin
end;

procedure TFormGroups.SetSelectedGroup(Value: TXGroup); {@006D4F50}
begin
end;

function TFormGroups.GetSelectedObjectsOfGroup: TList; {@006D4FA4}
begin
end;

function TFormGroups.GetSelectedObjectsOfPlayer: TList; {@006D5014}
begin
end;

procedure TFormGroups.PlayerDisable; {@006D5430}
begin
end;

procedure TFormGroups.PlayerEnable; {@006D58D8}
begin
end;

constructor TFormGroups.Create(AOwner: TComponent); {@006D7624}
begin
end;

procedure ReleaseFormGroups; {@006D4C14}
begin
end;

function FormGroups: TFormGroups; {@006D4C30}
begin
end;

end.
