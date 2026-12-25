unit frmAIRegion;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, Buttons, XAIRegion;

type
  TFormAIRegion = class(TForm)
    ListBoxAIRegionList: TListBox;
    LabelAIRegionList: TLabel;
    LabelAIRegionName: TLabel;
    EditAIRegionName: TEdit;
    CheckBoxAIRegionEnabled: TCheckBox;
    LabelAIRegionMinX: TLabel;
    LabelAIRegionMinY: TLabel;
    LabelAIRegionMaxX: TLabel;
    EditAIRegionMinX: TEdit;
    EditAIRegionMinY: TEdit;
    EditAIRegionMaxX: TEdit;
    CheckBoxAIRegionScanObjects: TCheckBox;
    LabelAIRegionOnProgress: TLabel;
    LabelAIRegionInterval: TLabel;
    EditAIRegionInterval: TEdit;
    EditAIRegionDeltaTime: TEdit;
    LabelAIRegionDeltaTime: TLabel;
    EditAIRegionMaxY: TEdit;
    LabelAIRegionMaxY: TLabel;
    ButtonAIRegionStateMachine: TButton;
    ComboBoxAIRegionStateOnProgress: TComboBox;
    ButtonAIRegionAdd: TButton;
    ButtonAIRegionRemove: TButton;
    CheckBoxAIRegionManagerEnable: TCheckBox;
    LabelAIRegionScanPlayerName: TLabel;
    EditAIRegionScanPlayerName: TEdit;
    LabelAIRegionScanMode: TLabel;
    ComboBoxAIRegionScanMode: TComboBox;
    LabelOnInclude: TLabel;
    LabelOnDeclude: TLabel;
    ComboBoxAIRegionStateOnInclude: TComboBox;
    ComboBoxAIRegionStateOnDeclude: TComboBox;
    SpeedButtonGetAreaFromTerrain: TSpeedButton;
    LabelOnNotify: TLabel;
    EditOnNotify: TEdit;
    ButtonSave: TButton;
    ButtonLoad: TButton;
    CheckBoxAIRegionExecuteAsFunc: TCheckBox;
    procedure ButtonAIRegionAddClick(Sender: TObject);
    procedure ListBoxAIRegionListClick(Sender: TObject);
    procedure ButtonAIRegionRemoveClick(Sender: TObject);
    procedure EditAIRegionNameChange(Sender: TObject);
    procedure ButtonAIRegionStateMachineClick(Sender: TObject);
    procedure ComboBoxAIRegionStateOnProgressChange(Sender: TObject);
    procedure CheckBoxAIRegionEnabledClick(Sender: TObject);
    procedure CheckBoxAIRegionScanObjectsClick(Sender: TObject);
    procedure EditAIRegionMinXChange(Sender: TObject);
    procedure EditAIRegionMinYChange(Sender: TObject);
    procedure EditAIRegionMaxXChange(Sender: TObject);
    procedure EditAIRegionMaxYChange(Sender: TObject);
    procedure EditAIRegionIntervalChange(Sender: TObject);
    procedure EditAIRegionDeltaTimeChange(Sender: TObject);
    procedure CheckBoxAIRegionManagerEnableClick(Sender: TObject);
    procedure EditAIRegionScanPlayerNameChange(Sender: TObject);
    procedure ComboBoxAIRegionScanModeChange(Sender: TObject);
    procedure ComboBoxAIRegionStateOnIncludeChange(Sender: TObject);
    procedure ComboBoxAIRegionStateOnDecludeChange(Sender: TObject);
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
    procedure EditOnNotifyChange(Sender: TObject);
    procedure ButtonSaveClick(Sender: TObject);
    procedure ButtonLoadClick(Sender: TObject);
    procedure CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject);
  private
    FAIRegionManager: TXAIRegionManager;
    procedure SetAIRegionManager(Value: TXAIRegionManager);
    procedure OnGetArea(Sender: TObject);
  public
    procedure RegionListRefresh;
    procedure ExecuteStateListRefresh;
    procedure RegionEnable;
    procedure RegionDisable;
  published
    property AIRegionManager: TXAIRegionManager read FAIRegionManager write SetAIRegionManager;
  end;

function FormAIRegion: TFormAIRegion;
procedure ReleaseFormAIRegion;

implementation

procedure TFormAIRegion.ButtonAIRegionAddClick(Sender: TObject); {@0065D360}
begin
end;

procedure TFormAIRegion.ListBoxAIRegionListClick(Sender: TObject); {@0065D454}
begin
end;

procedure TFormAIRegion.ButtonAIRegionRemoveClick(Sender: TObject); {@0065D4A0}
begin
end;

procedure TFormAIRegion.EditAIRegionNameChange(Sender: TObject); {@0065D4D8}
begin
end;

procedure TFormAIRegion.ButtonAIRegionStateMachineClick(Sender: TObject); {@0065D58C}
begin
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnProgressChange(Sender: TObject); {@0065D5F8}
begin
end;

procedure TFormAIRegion.CheckBoxAIRegionEnabledClick(Sender: TObject); {@0065D684}
begin
end;

procedure TFormAIRegion.CheckBoxAIRegionScanObjectsClick(Sender: TObject); {@0065D6C4}
begin
end;

procedure TFormAIRegion.EditAIRegionMinXChange(Sender: TObject); {@0065D704}
begin
end;

procedure TFormAIRegion.EditAIRegionMinYChange(Sender: TObject); {@0065D790}
begin
end;

procedure TFormAIRegion.EditAIRegionMaxXChange(Sender: TObject); {@0065D81C}
begin
end;

procedure TFormAIRegion.EditAIRegionMaxYChange(Sender: TObject); {@0065D8A8}
begin
end;

procedure TFormAIRegion.EditAIRegionIntervalChange(Sender: TObject); {@0065D934}
begin
end;

procedure TFormAIRegion.EditAIRegionDeltaTimeChange(Sender: TObject); {@0065D9B4}
begin
end;

procedure TFormAIRegion.CheckBoxAIRegionManagerEnableClick(Sender: TObject); {@0065DA38}
begin
end;

procedure TFormAIRegion.EditAIRegionScanPlayerNameChange(Sender: TObject); {@0065DA60}
begin
end;

procedure TFormAIRegion.ComboBoxAIRegionScanModeChange(Sender: TObject); {@0065DAD4}
begin
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnIncludeChange(Sender: TObject); {@0065DB14}
begin
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnDecludeChange(Sender: TObject); {@0065DB88}
begin
end;

procedure TFormAIRegion.SpeedButtonGetAreaFromTerrainClick(Sender: TObject); {@0065DBFC}
begin
end;

procedure TFormAIRegion.EditOnNotifyChange(Sender: TObject); {@0065DCC8}
begin
end;

procedure TFormAIRegion.ButtonSaveClick(Sender: TObject); {@0065DD58}
begin
end;

procedure TFormAIRegion.ButtonLoadClick(Sender: TObject); {@0065DDB4}
begin
end;

procedure TFormAIRegion.CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject); {@0065DE20}
begin
end;

procedure TFormAIRegion.SetAIRegionManager(Value: TXAIRegionManager); {@0065C488}
begin
end;

procedure TFormAIRegion.OnGetArea(Sender: TObject); {@0065DC18}
begin
end;

procedure TFormAIRegion.RegionListRefresh; {@0065C4C0}
begin
end;

procedure TFormAIRegion.ExecuteStateListRefresh; {@0065C520}
begin
end;

procedure TFormAIRegion.RegionEnable; {@0065C68C}
begin
end;

procedure TFormAIRegion.RegionDisable; {@0065CEC8}
begin
end;

function FormAIRegion: TFormAIRegion; {@0065C448}
begin
end;

procedure ReleaseFormAIRegion; {@0065C46C}
begin
end;

end.
