unit frmAnimationCycles;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Grids, Menus,
  Buttons, Spin, XAnimation;

type
  TFormAnimationCycles = class(TForm)
    PanelEditAnimationCycle: TPanel;
    PanelCyclesTree: TPanel;
    StaticTextCyclesList: TStaticText;
    PanelEditCyclesTree: TPanel;
    ListBoxAnimations: TListBox;
    LabelCycleAnimationsList: TLabel;
    ButtonAddNewCycle: TButton;
    ButtonCycleMoveUp: TButton;
    ButtonCycleMoveDown: TButton;
    StringGridCycles: TStringGrid;
    ButtonRemoveCellCycle: TButton;
    ButtonRemoveRowCycle: TButton;
    ButtonChangeRowNameCycle: TButton;
    OpenDialogAAF: TOpenDialog;
    MainMenu: TMainMenu;
    MenuItemFile: TMenuItem;
    MenuItemLoad: TMenuItem;
    MenuItemSave: TMenuItem;
    OpenDialogCycles: TOpenDialog;
    SaveDialogCycles: TSaveDialog;
    MenuItemEdit: TMenuItem;
    MenuCopyAnimationItem: TMenuItem;
    MenuPast: TMenuItem;
    PanelAnimationItemSetup: TPanel;
    ButtonRemoveAnimation: TButton;
    ButtonLoadAAF: TButton;
    ButtonAnimationMoveUp: TButton;
    ButtonAnimationMoveDown: TButton;
    ButtonAddAnimation: TButton;
    BevelAnimationItemPanel: TBevel;
    PageControlAnimation: TPageControl;
    TabSheetAnimationItem: TTabSheet;
    LabelAnimationName: TLabel;
    LabelAnimationTPTurnStep: TLabel;
    LabelAnimationTPMoveStep: TLabel;
    LabelAnimationTPNameStend: TLabel;
    RadioButtonAnimationPlayAnimation: TRadioButton;
    SpinEditAnimationPlayCount: TSpinEdit;
    ComboBoxAnimationName: TComboBox;
    RadioButtonAnimationSetupTrackPoint: TRadioButton;
    EditAnimationTPMoveStep: TEdit;
    EditAnimationTPTurnStep: TEdit;
    EditAnimationTPNameStend: TEdit;
    ComboBoxAnimationTPMovementMode: TComboBox;
    RadioButtonAnimationExecuteState: TRadioButton;
    EditAnimationExecuteStateName: TEdit;
    TabSheetAnimationGlobal: TTabSheet;
    LabelAnimationGlobalTPMoveStep: TLabel;
    LabelAnimationGlobalTPTurnStep: TLabel;
    LabelAnimationGlobalTPNameStend: TLabel;
    RadioButtonAnimationGlobalDisabled: TRadioButton;
    RadioButtonAnimationGlobalSetupTrackPoint: TRadioButton;
    EditAnimationGlobalTPMoveStep: TEdit;
    EditAnimationGlobalTPTurnStep: TEdit;
    EditAnimationGlobalTPNameStend: TEdit;
    ComboBoxAnimationGlobalTPMovementMode: TComboBox;
    RadioButtonAnimationGlobalExecuteState: TRadioButton;
    EditAnimationGlobalExecuteStateName: TEdit;
    MenuItemN2: TMenuItem;
    MenuCopyAnimationGlobal: TMenuItem;
    MenuCopyAnimationCycle: TMenuItem;
    MenuItemInsert: TMenuItem;
    ButtonInsertAnimation: TButton;
    MenuItemN3: TMenuItem;
    MenuItemDeleteAnimationItem: TMenuItem;
    MenuItemN4: TMenuItem;
    MenuItemSelectUpAnimation: TMenuItem;
    MenuItemSelectDownAnimation: TMenuItem;
    MenuItemN5: TMenuItem;
    MenuItemSelectItemSetup: TMenuItem;
    MenuItemSelectGlobalSetup: TMenuItem;
    CheckBoxAnimationSkipActions: TCheckBox;
    CheckBoxAnimationRandomCycle: TCheckBox;
    CheckBoxAnimationRandomFrame: TCheckBox;
    RadioButtonAnimationGlobalCyclesList: TRadioButton;
    CheckBoxAnimationSmoothAnimation: TCheckBox;
    LabelAnimationGlobalTPPPresetName: TLabel;
    ComboBoxAnimationGlobalTPPPresetName: TComboBox;
    RadioButtonAnimationGlobalSetupTrackPointPreset: TRadioButton;
    RadioButtonAnimationSetupTrackPointPreset: TRadioButton;
    LabelAnimationTPPPresetName: TLabel;
    ComboBoxAnimationTPPPresetName: TComboBox;
    LabelAnimationTPMovementMode: TLabel;
    LabelAnimationGlobalTPMovementMode: TLabel;
    SpeedButtonEditItemPresset: TSpeedButton;
    SpeedButtonEditGlobalPreset: TSpeedButton;
    procedure ButtonAddNewCycleClick(Sender: TObject);
    procedure StringGridCyclesClick(Sender: TObject);
    procedure ListBoxAnimationsClick(Sender: TObject);
    procedure ButtonRemoveAnimationClick(Sender: TObject);
    procedure ButtonAddAnimationClick(Sender: TObject);
    procedure ButtonRemoveCellCycleClick(Sender: TObject);
    procedure ButtonRemoveRowCycleClick(Sender: TObject);
    procedure ButtonChangeRowNameCycleClick(Sender: TObject);
    procedure StringGridCyclesDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure ButtonCycleMoveUpClick(Sender: TObject);
    procedure ButtonCycleMoveDownClick(Sender: TObject);
    procedure ButtonLoadAAFClick(Sender: TObject);
    procedure ListBoxAnimationsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
    procedure MenuItemLoadClick(Sender: TObject);
    procedure MenuItemSaveClick(Sender: TObject);
    procedure ButtonAnimationMoveUpClick(Sender: TObject);
    procedure ButtonAnimationMoveDownClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure MenuCopyAnimationItemClick(Sender: TObject);
    procedure MenuPastClick(Sender: TObject);
    procedure RadioButtonAnimationPlayAnimationClick(Sender: TObject);
    procedure ComboBoxAnimationNameChange(Sender: TObject);
    procedure RadioButtonAnimationSetupTrackPointClick(Sender: TObject);
    procedure EditAnimationTPMoveStepChange(Sender: TObject);
    procedure EditAnimationTPTurnStepChange(Sender: TObject);
    procedure EditAnimationTPNameStendChange(Sender: TObject);
    procedure RadioButtonAnimationExecuteStateClick(Sender: TObject);
    procedure EditAnimationExecuteStateNameChange(Sender: TObject);
    procedure ComboBoxAnimationTPMovementModeChange(Sender: TObject);
    procedure RadioButtonAnimationGlobalDisabledClick(Sender: TObject);
    procedure RadioButtonAnimationGlobalSetupTrackPointClick(Sender: TObject);
    procedure EditAnimationGlobalTPMoveStepChange(Sender: TObject);
    procedure EditAnimationGlobalTPTurnStepChange(Sender: TObject);
    procedure EditAnimationGlobalTPNameStendChange(Sender: TObject);
    procedure ComboBoxAnimationGlobalTPMovementModeChange(Sender: TObject);
    procedure RadioButtonAnimationGlobalExecuteStateClick(Sender: TObject);
    procedure EditAnimationGlobalExecuteStateNameChange(Sender: TObject);
    procedure StringGridCyclesDblClick(Sender: TObject);
    procedure EditAnimationTPMoveStepKeyPress(Sender: TObject; var Key: Char);
    procedure MenuCopyAnimationCycleClick(Sender: TObject);
    procedure MenuCopyAnimationGlobalClick(Sender: TObject);
    procedure MenuItemDeleteAnimationItemClick(Sender: TObject);
    procedure MenuItemSelectUpAnimationClick(Sender: TObject);
    procedure MenuItemSelectDownAnimationClick(Sender: TObject);
    procedure MenuItemSelectItemSetupClick(Sender: TObject);
    procedure MenuItemSelectGlobalSetupClick(Sender: TObject);
    procedure CheckBoxAnimationSkipActionsClick(Sender: TObject);
    procedure CheckBoxAnimationRandomCycleClick(Sender: TObject);
    procedure CheckBoxAnimationRandomFrameClick(Sender: TObject);
    procedure RadioButtonAnimationGlobalCyclesListClick(Sender: TObject);
    procedure CheckBoxAnimationSmoothAnimationClick(Sender: TObject);
    procedure RadioButtonAnimationGlobalSetupTrackPointPresetClick(Sender: TObject);
    procedure RadioButtonAnimationSetupTrackPointPresetClick(Sender: TObject);
    procedure ComboBoxAnimationGlobalTPPPresetNameChange(Sender: TObject);
    procedure ComboBoxAnimationTPPPresetNameChange(Sender: TObject);
    procedure SpeedButtonEditItemPressetClick(Sender: TObject);
    procedure SpeedButtonEditGlobalPresetClick(Sender: TObject);
  private
    FAnimationCyclesList: TXAnimationCyclesList;
    FModified: Boolean;
    FUpdating: Boolean;
    procedure SetAnimationCyclesList(Value: TXAnimationCyclesList);
    function GetSelectedCycles: TXAnimationCycles;
    function GetSelectedCycleItem: TXAnimationCycleItem;
    procedure RefreshCycleItem;
    procedure Refresh;
    procedure AutoResize;
    function ToString(Item: TXAnimationCycleItem): string;
    function ToColor(Item: TXAnimationCycleItem; Selected: Boolean): TColor;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property SelectedCycles: TXAnimationCycles read GetSelectedCycles;
    property SelectedCycleItem: TXAnimationCycleItem read GetSelectedCycleItem;
    property AnimationCyclesList: TXAnimationCyclesList read FAnimationCyclesList write SetAnimationCyclesList;
  end;

function FormAnimationCycles: TFormAnimationCycles;

implementation

procedure TFormAnimationCycles.ButtonAddNewCycleClick(Sender: TObject); {@0066E3E8}
begin
end;

procedure TFormAnimationCycles.StringGridCyclesClick(Sender: TObject); {@0066EE88}
begin
end;

procedure TFormAnimationCycles.ListBoxAnimationsClick(Sender: TObject); {@0066E520}
begin
end;

procedure TFormAnimationCycles.ButtonRemoveAnimationClick(Sender: TObject); {@0066EF7C}
begin
end;

procedure TFormAnimationCycles.ButtonAddAnimationClick(Sender: TObject); {@0066EFC4}
begin
end;

procedure TFormAnimationCycles.ButtonRemoveCellCycleClick(Sender: TObject); {@0066F144}
begin
end;

procedure TFormAnimationCycles.ButtonRemoveRowCycleClick(Sender: TObject); {@0066F240}
begin
end;

procedure TFormAnimationCycles.ButtonChangeRowNameCycleClick(Sender: TObject); {@0066F338}
begin
end;

procedure TFormAnimationCycles.StringGridCyclesDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState); {@0066F45C}
begin
end;

procedure TFormAnimationCycles.ButtonCycleMoveUpClick(Sender: TObject); {@0066FBE8}
begin
end;

procedure TFormAnimationCycles.ButtonCycleMoveDownClick(Sender: TObject); {@0066FC44}
begin
end;

procedure TFormAnimationCycles.ButtonLoadAAFClick(Sender: TObject); {@0066FCA8}
begin
end;

procedure TFormAnimationCycles.ListBoxAnimationsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); {@0066FDBC}
begin
end;

procedure TFormAnimationCycles.MenuItemLoadClick(Sender: TObject); {@0066FE84}
begin
end;

procedure TFormAnimationCycles.MenuItemSaveClick(Sender: TObject); {@0066FF7C}
begin
end;

procedure TFormAnimationCycles.ButtonAnimationMoveUpClick(Sender: TObject); {@0067002C}
begin
end;

procedure TFormAnimationCycles.ButtonAnimationMoveDownClick(Sender: TObject); {@006700E4}
begin
end;

procedure TFormAnimationCycles.FormCloseQuery(Sender: TObject; var CanClose: Boolean); {@006701AC}
begin
end;

procedure TFormAnimationCycles.MenuCopyAnimationItemClick(Sender: TObject); {@00670230}
begin
end;

procedure TFormAnimationCycles.MenuPastClick(Sender: TObject); {@00670500}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationPlayAnimationClick(Sender: TObject); {@00670830}
begin
end;

procedure TFormAnimationCycles.ComboBoxAnimationNameChange(Sender: TObject); {@0067086C}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointClick(Sender: TObject); {@00670934}
begin
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepChange(Sender: TObject); {@006709AC}
begin
end;

procedure TFormAnimationCycles.EditAnimationTPTurnStepChange(Sender: TObject); {@00670A50}
begin
end;

procedure TFormAnimationCycles.EditAnimationTPNameStendChange(Sender: TObject); {@00670AF4}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationExecuteStateClick(Sender: TObject); {@00670B9C}
begin
end;

procedure TFormAnimationCycles.EditAnimationExecuteStateNameChange(Sender: TObject); {@00670BD8}
begin
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPMovementModeChange(Sender: TObject); {@00670E9C}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalDisabledClick(Sender: TObject); {@00670FA8}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointClick(Sender: TObject); {@00670FF4}
begin
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPMoveStepChange(Sender: TObject); {@0067108C}
begin
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPTurnStepChange(Sender: TObject); {@00671130}
begin
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPNameStendChange(Sender: TObject); {@006711D4}
begin
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPMovementModeChange(Sender: TObject); {@0067127C}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalExecuteStateClick(Sender: TObject); {@00671388}
begin
end;

procedure TFormAnimationCycles.EditAnimationGlobalExecuteStateNameChange(Sender: TObject); {@006713D4}
begin
end;

procedure TFormAnimationCycles.StringGridCyclesDblClick(Sender: TObject); {@0067147C}
begin
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepKeyPress(Sender: TObject; var Key: Char); {@00671520}
begin
end;

procedure TFormAnimationCycles.MenuCopyAnimationCycleClick(Sender: TObject); {@00670410}
begin
end;

procedure TFormAnimationCycles.MenuCopyAnimationGlobalClick(Sender: TObject); {@00670320}
begin
end;

procedure TFormAnimationCycles.MenuItemDeleteAnimationItemClick(Sender: TObject); {@0067081C}
begin
end;

procedure TFormAnimationCycles.MenuItemSelectUpAnimationClick(Sender: TObject); {@00671560}
begin
end;

procedure TFormAnimationCycles.MenuItemSelectDownAnimationClick(Sender: TObject); {@006715C4}
begin
end;

procedure TFormAnimationCycles.MenuItemSelectItemSetupClick(Sender: TObject); {@00671640}
begin
end;

procedure TFormAnimationCycles.MenuItemSelectGlobalSetupClick(Sender: TObject); {@00671654}
begin
end;

procedure TFormAnimationCycles.CheckBoxAnimationSkipActionsClick(Sender: TObject); {@00671668}
begin
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomCycleClick(Sender: TObject); {@006716DC}
begin
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomFrameClick(Sender: TObject); {@00671750}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalCyclesListClick(Sender: TObject); {@006717C4}
begin
end;

procedure TFormAnimationCycles.CheckBoxAnimationSmoothAnimationClick(Sender: TObject); {@00671800}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointPresetClick(Sender: TObject); {@00671040}
begin
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointPresetClick(Sender: TObject); {@00670970}
begin
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPPPresetNameChange(Sender: TObject); {@006712E4}
begin
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPPPresetNameChange(Sender: TObject); {@00670F04}
begin
end;

procedure TFormAnimationCycles.SpeedButtonEditItemPressetClick(Sender: TObject); {@00671874}
begin
end;

procedure TFormAnimationCycles.SpeedButtonEditGlobalPresetClick(Sender: TObject); {@006718EC}
begin
end;

procedure TFormAnimationCycles.SetAnimationCyclesList(Value: TXAnimationCyclesList); {@0066DD64}
begin
end;

function TFormAnimationCycles.GetSelectedCycles: TXAnimationCycles; {@0066E4C4}
begin
end;

function TFormAnimationCycles.GetSelectedCycleItem: TXAnimationCycleItem; {@0066E4E4}
begin
end;

procedure TFormAnimationCycles.RefreshCycleItem; {@0066DEF0}
begin
end;

procedure TFormAnimationCycles.Refresh; {@0066E074}
begin
end;

procedure TFormAnimationCycles.AutoResize; {@0066F934}
begin
end;

function TFormAnimationCycles.ToString(Item: TXAnimationCycleItem): string; {@00670C80}
begin
end;

function TFormAnimationCycles.ToColor(Item: TXAnimationCycleItem; Selected: Boolean): TColor; {@00670DFC}
begin
end;

constructor TFormAnimationCycles.Create(AOwner: TComponent); {@0066DCE0}
begin
end;

destructor TFormAnimationCycles.Destroy; {@0066DD30}
begin
end;

function FormAnimationCycles: TFormAnimationCycles; {@0066DCB8}
begin
end;

end.
