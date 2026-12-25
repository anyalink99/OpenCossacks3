unit frmAnimationCycles;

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

uses
  Types, OSWApplicationFileIO, Math, Clipbrd, OSWSerializer, XTypes, XBaseActor, XTrackPointPreset, frmTrackPointPreset;

{$R *.dfm}

var
  _FormAnimationCycles: TFormAnimationCycles = nil;

function FormAnimationCycles: TFormAnimationCycles;
begin
  if _FormAnimationCycles = nil then
    _FormAnimationCycles := TFormAnimationCycles.Create(Application);
  Result := _FormAnimationCycles;
end;

constructor TFormAnimationCycles.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  StringGridCycles.DoubleBuffered := True;
  ListBoxAnimations.DoubleBuffered := True;
end;

destructor TFormAnimationCycles.Destroy;
begin
  if Self = _FormAnimationCycles then
    _FormAnimationCycles := nil;
  inherited Destroy;
end;

procedure TFormAnimationCycles.SetAnimationCyclesList(Value: TXAnimationCyclesList);
var
  I: Integer;
begin
  FAnimationCyclesList := Value;
  FUpdating := True;
  ComboBoxAnimationGlobalTPPPresetName.Items.Clear;
  for I := 0 to FAnimationCyclesList.FLibrary.FTrackPointLibrary.GetCount - 1 do
    ComboBoxAnimationGlobalTPPPresetName.Items.Add(FAnimationCyclesList.FLibrary.FTrackPointLibrary.GetItemByIndex(
      I).FName);
  ComboBoxAnimationTPPPresetName.Items.AddStrings(ComboBoxAnimationGlobalTPPPresetName.Items);
  FUpdating := False;
  Refresh;
  FModified := False;
  FUpdating := False;
  AutoResize;
  if Value <> nil then
    Caption := 'AnimationCyclesEditor: ' + Value.FName + '[' + Value.FFileName + ']'
  else
    Caption := 'AnimationCyclesEditor';
end;

procedure TFormAnimationCycles.RefreshCycleItem;
var
  I, TopIndex, ItemIndex: Integer;
  Cycles: TXAnimationCycles;
begin
  StaticTextCyclesList.Caption :=
    '    Cycles list: ' + StringGridCycles.Cells[StringGridCycles.Col, StringGridCycles.Row];
  TopIndex := ListBoxAnimations.TopIndex;
  ItemIndex := Max(ListBoxAnimations.ItemIndex, 0);
  ListBoxAnimations.Clear;
  Cycles := SelectedCycles;
  if Cycles <> nil then
    for I := 0 to Cycles.GetCount - 1 do
      ListBoxAnimations.AddItem(ToString(Cycles.Items[I]), Cycles.Items[I]);
  ListBoxAnimations.ItemIndex := Min(ItemIndex, ListBoxAnimations.Count);
  ListBoxAnimations.TopIndex := TopIndex;
  if not FUpdating then
    ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.Refresh;
var
  I, J: Integer;
begin
  StringGridCycles.Enabled := FAnimationCyclesList <> nil;
  ButtonAddNewCycle.Enabled := FAnimationCyclesList <> nil;
  ButtonRemoveCellCycle.Enabled := FAnimationCyclesList <> nil;
  ButtonRemoveRowCycle.Enabled := FAnimationCyclesList <> nil;
  ButtonChangeRowNameCycle.Enabled := FAnimationCyclesList <> nil;
  ButtonRemoveAnimation.Enabled := FAnimationCyclesList <> nil;
  ButtonAnimationMoveUp.Enabled := FAnimationCyclesList <> nil;
  ButtonAnimationMoveDown.Enabled := FAnimationCyclesList <> nil;
  ButtonCycleMoveUp.Enabled := FAnimationCyclesList <> nil;
  ButtonCycleMoveUp.Enabled := FAnimationCyclesList <> nil;
  ListBoxAnimations.Enabled := FAnimationCyclesList <> nil;
  StaticTextCyclesList.Enabled := FAnimationCyclesList <> nil;
  if FAnimationCyclesList <> nil then
  begin
    StringGridCycles.RowCount := Max(2, FAnimationCyclesList.Count + 1);
    StringGridCycles.ColCount := Max(2, FAnimationCyclesList.Count + 1);
    StringGridCycles.Rows[0].Clear;
    StringGridCycles.Cols[0].Clear;
    StringGridCycles.Rows[1].Clear;
    StringGridCycles.Cols[1].Clear;
    StringGridCycles.FixedCols := 1;
    StringGridCycles.FixedRows := 1;
    for I := 1 to FAnimationCyclesList.Count do
    begin
      StringGridCycles.Cells[I, 0] := FAnimationCyclesList.GetAnimationCycles(I - 1).Name;
      StringGridCycles.Cells[0, I] := FAnimationCyclesList.GetAnimationCycles(I - 1).Name;
      for J := 1 to FAnimationCyclesList.Count do
      begin
        StringGridCycles.Objects[I, J] := FAnimationCyclesList.GetAnimationSwitches(I - 1, J - 1);
        StringGridCycles.Cells[I, J] := 'from "' + FAnimationCyclesList.GetAnimationCycles(I - 1).Name + '" to "' +
          FAnimationCyclesList.GetAnimationCycles(J - 1).Name + '"';
      end;
    end;
  end
  else
  begin
    StringGridCycles.RowCount := 1;
    StringGridCycles.ColCount := 1;
    StringGridCycles.Rows[0].Clear;
    StringGridCycles.Cols[0].Clear;
  end;
  RefreshCycleItem;
end;

procedure TFormAnimationCycles.ButtonAddNewCycleClick(Sender: TObject);
var
  S: string;
  Cycles: TXAnimationCycles;
begin
  if FAnimationCyclesList <> nil then
    if InputQuery('Create new cycle', 'Cycle name', S) and (Trim(S) <> '') then
    begin
      FModified := True;
      Cycles := FAnimationCyclesList.Add;
      Cycles.Name := Trim(S);
      Refresh;
      AutoResize;
    end;
end;

function TFormAnimationCycles.GetSelectedCycles: TXAnimationCycles;
begin
  Result := TXAnimationCycles(StringGridCycles.Objects[StringGridCycles.Col, StringGridCycles.Row]);
end;

function TFormAnimationCycles.GetSelectedCycleItem: TXAnimationCycleItem;
begin
  if ListBoxAnimations.ItemIndex >= 0 then
    Result := TXAnimationCycleItem(ListBoxAnimations.Items.Objects[ListBoxAnimations.ItemIndex])
  else
    Result := nil;
end;

procedure TFormAnimationCycles.ListBoxAnimationsClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  Item := SelectedCycleItem;
  FUpdating := True;
  if Item <> nil then
  begin
    LabelAnimationName.Enabled := True;
    LabelAnimationTPTurnStep.Enabled := not SelectedCycles.IsAlias;
    LabelAnimationTPMoveStep.Enabled := not SelectedCycles.IsAlias;
    LabelAnimationTPNameStend.Enabled := not SelectedCycles.IsAlias;
    RadioButtonAnimationPlayAnimation.Font.Style := [];
    RadioButtonAnimationSetupTrackPoint.Font.Style := [];
    RadioButtonAnimationSetupTrackPointPreset.Font.Style := [];
    RadioButtonAnimationExecuteState.Font.Style := [];
    case Item.Action of
      actAnimation:
        begin
          RadioButtonAnimationPlayAnimation.Checked := True;
          RadioButtonAnimationPlayAnimation.Font.Style := [fsBold];
        end;
      actTrackPoint:
        begin
          RadioButtonAnimationSetupTrackPoint.Checked := True;
          RadioButtonAnimationSetupTrackPoint.Font.Style := [fsBold];
        end;
      actTrackPointPreset:
        begin
          RadioButtonAnimationSetupTrackPointPreset.Checked := True;
          RadioButtonAnimationSetupTrackPointPreset.Font.Style := [fsBold];
        end;
      else
      begin
        RadioButtonAnimationExecuteState.Checked := True;
        RadioButtonAnimationExecuteState.Font.Style := [fsBold];
      end;
    end;
    ComboBoxAnimationName.Enabled := True;
    SpinEditAnimationPlayCount.Enabled := not SelectedCycles.IsAlias;
    CheckBoxAnimationSkipActions.Enabled := not SelectedCycles.IsAlias;
    CheckBoxAnimationRandomCycle.Enabled := not SelectedCycles.IsAlias;
    CheckBoxAnimationRandomFrame.Enabled := not SelectedCycles.IsAlias;
    CheckBoxAnimationSmoothAnimation.Enabled := not SelectedCycles.IsAlias;
    EditAnimationTPTurnStep.Enabled := not SelectedCycles.IsAlias;
    EditAnimationTPMoveStep.Enabled := not SelectedCycles.IsAlias;
    EditAnimationTPNameStend.Enabled := not SelectedCycles.IsAlias;
    EditAnimationExecuteStateName.Enabled := not SelectedCycles.IsAlias;
    ComboBoxAnimationTPMovementMode.Enabled := not SelectedCycles.IsAlias;
    ComboBoxAnimationTPPPresetName.Enabled := not SelectedCycles.IsAlias;
    ComboBoxAnimationName.Text := Item.AnimationName;
    SpinEditAnimationPlayCount.Value := Item.NumberCycle;
    CheckBoxAnimationSkipActions.Checked := acoSkipActions in SelectedCycles.FOptions;
    CheckBoxAnimationRandomCycle.Checked := acoRandomCycle in SelectedCycles.FOptions;
    CheckBoxAnimationRandomFrame.Checked := acoRandomFrame in SelectedCycles.FOptions;
    CheckBoxAnimationSmoothAnimation.Checked := acoSmoothAnimation in SelectedCycles.FOptions;
    EditAnimationTPTurnStep.Text := FloatToStr(Item.TrackPointTurnStep);
    EditAnimationTPMoveStep.Text := FloatToStr(Item.TrackPointMoveStep);
    EditAnimationTPNameStend.Text := Item.TrackPointIdleName;
    EditAnimationExecuteStateName.Text := Item.ExecuteStateName;
    ComboBoxAnimationTPMovementMode.ItemIndex := Item.TrackPointMode;
    ComboBoxAnimationTPPPresetName.Text := Item.TrackPointPresetName;
    RadioButtonAnimationPlayAnimation.Enabled := not SelectedCycles.IsAlias;
    RadioButtonAnimationSetupTrackPoint.Enabled := not SelectedCycles.IsAlias;
    RadioButtonAnimationSetupTrackPointPreset.Enabled := not SelectedCycles.IsAlias;
    RadioButtonAnimationExecuteState.Enabled := not SelectedCycles.IsAlias;
  end
  else
  begin
    LabelAnimationName.Enabled := False;
    LabelAnimationTPTurnStep.Enabled := False;
    LabelAnimationTPMoveStep.Enabled := False;
    LabelAnimationTPNameStend.Enabled := False;
    ComboBoxAnimationName.Text := '';
    SpinEditAnimationPlayCount.Value := 1;
    CheckBoxAnimationSkipActions.Enabled := False;
    CheckBoxAnimationRandomCycle.Enabled := False;
    CheckBoxAnimationRandomFrame.Enabled := False;
    CheckBoxAnimationSmoothAnimation.Enabled := False;
    EditAnimationTPTurnStep.Text := '';
    EditAnimationTPMoveStep.Text := '';
    EditAnimationTPNameStend.Text := '';
    EditAnimationExecuteStateName.Text := '';
    ComboBoxAnimationName.Enabled := False;
    SpinEditAnimationPlayCount.Enabled := False;
    EditAnimationTPTurnStep.Enabled := False;
    EditAnimationTPMoveStep.Enabled := False;
    EditAnimationTPNameStend.Enabled := False;
    EditAnimationExecuteStateName.Enabled := False;
    ComboBoxAnimationTPMovementMode.Enabled := False;
    ComboBoxAnimationTPPPresetName.Enabled := False;
    RadioButtonAnimationPlayAnimation.Enabled := False;
    RadioButtonAnimationSetupTrackPoint.Enabled := False;
    RadioButtonAnimationSetupTrackPointPreset.Enabled := False;
    RadioButtonAnimationExecuteState.Enabled := False;
  end;
  if SelectedCycles <> nil then
  begin
    LabelAnimationGlobalTPTurnStep.Enabled := not SelectedCycles.IsAlias;
    LabelAnimationGlobalTPMoveStep.Enabled := not SelectedCycles.IsAlias;
    LabelAnimationGlobalTPNameStend.Enabled := not SelectedCycles.IsAlias;
    RadioButtonAnimationGlobalDisabled.Font.Style := [];
    RadioButtonAnimationGlobalSetupTrackPoint.Font.Style := [];
    RadioButtonAnimationGlobalSetupTrackPointPreset.Font.Style := [];
    RadioButtonAnimationGlobalExecuteState.Font.Style := [];
    RadioButtonAnimationGlobalCyclesList.Font.Style := [];
    if SelectedCycles.IsAlias then
    begin
      RadioButtonAnimationGlobalCyclesList.Checked := True;
      RadioButtonAnimationGlobalCyclesList.Font.Style := [fsBold];
    end
    else
      case SelectedCycles.Action of
        actAnimation:
          begin
            RadioButtonAnimationGlobalDisabled.Checked := True;
            RadioButtonAnimationGlobalDisabled.Font.Style := [fsBold];
          end;
        actTrackPoint:
          begin
            RadioButtonAnimationGlobalSetupTrackPoint.Checked := True;
            RadioButtonAnimationGlobalSetupTrackPoint.Font.Style := [fsBold];
          end;
        actTrackPointPreset:
          begin
            RadioButtonAnimationGlobalSetupTrackPointPreset.Checked := True;
            RadioButtonAnimationGlobalSetupTrackPointPreset.Font.Style := [fsBold];
          end;
        else
        begin
          RadioButtonAnimationGlobalExecuteState.Checked := True;
          RadioButtonAnimationGlobalExecuteState.Font.Style := [fsBold];
        end;
      end;
    EditAnimationGlobalTPTurnStep.Enabled := not SelectedCycles.IsAlias;
    EditAnimationGlobalTPMoveStep.Enabled := not SelectedCycles.IsAlias;
    EditAnimationGlobalTPNameStend.Enabled := not SelectedCycles.IsAlias;
    EditAnimationGlobalExecuteStateName.Enabled := not SelectedCycles.IsAlias;
    ComboBoxAnimationGlobalTPMovementMode.Enabled := not SelectedCycles.IsAlias;
    ComboBoxAnimationGlobalTPPPresetName.Enabled := not SelectedCycles.IsAlias;
    EditAnimationGlobalTPTurnStep.Text := FloatToStr(SelectedCycles.TrackPointTurnStep);
    EditAnimationGlobalTPMoveStep.Text := FloatToStr(SelectedCycles.TrackPointMoveStep);
    EditAnimationGlobalTPNameStend.Text := SelectedCycles.TrackPointIdleName;
    EditAnimationGlobalExecuteStateName.Text := SelectedCycles.ExecuteStateName;
    ComboBoxAnimationGlobalTPMovementMode.ItemIndex := SelectedCycles.TrackPointMode;
    ComboBoxAnimationGlobalTPPPresetName.Text := SelectedCycles.TrackPointPresetName;
    RadioButtonAnimationGlobalDisabled.Enabled := True;
    RadioButtonAnimationGlobalSetupTrackPoint.Enabled := True;
    RadioButtonAnimationGlobalSetupTrackPointPreset.Enabled := True;
    RadioButtonAnimationGlobalExecuteState.Enabled := True;
    RadioButtonAnimationGlobalCyclesList.Enabled := True;
  end
  else
  begin
    LabelAnimationGlobalTPTurnStep.Enabled := False;
    LabelAnimationGlobalTPMoveStep.Enabled := False;
    LabelAnimationGlobalTPNameStend.Enabled := False;
    EditAnimationGlobalTPTurnStep.Enabled := False;
    EditAnimationGlobalTPMoveStep.Enabled := False;
    EditAnimationGlobalTPNameStend.Enabled := False;
    EditAnimationGlobalExecuteStateName.Enabled := False;
    ComboBoxAnimationGlobalTPMovementMode.Enabled := False;
    ComboBoxAnimationGlobalTPPPresetName.Enabled := False;
    RadioButtonAnimationGlobalDisabled.Enabled := False;
    RadioButtonAnimationGlobalSetupTrackPoint.Enabled := False;
    RadioButtonAnimationGlobalSetupTrackPointPreset.Enabled := False;
    RadioButtonAnimationGlobalExecuteState.Enabled := False;
    RadioButtonAnimationGlobalCyclesList.Enabled := False;
  end;
  StringGridCycles.Invalidate;
  FUpdating := False;
end;

procedure TFormAnimationCycles.StringGridCyclesClick(Sender: TObject);
var
  I: Integer;
  P: TPoint;
  R: TRect;
begin
  RefreshCycleItem;
  if SelectedCycles <> nil then
  begin
    P := StringGridCycles.ScreenToClient(Mouse.CursorPos);
    R := StringGridCycles.CellRect(StringGridCycles.Col, StringGridCycles.Row);
    if SelectedCycles.FAction <> actAnimation then
      Inc(R.Top, 2);
    I := (P.Y - R.Top) div Abs(StringGridCycles.Font.Height - 2);
    if I < 0 then
      I := 0;
    if SelectedCycles.FAction <> actAnimation then
    begin
      if I = 0 then
        Exit;
      Dec(I);
    end;
    ListBoxAnimations.ItemIndex := Min(I, ListBoxAnimations.Count - 1);
    if not FUpdating then
      ListBoxAnimationsClick(ListBoxAnimations);
  end;
end;

procedure TFormAnimationCycles.ButtonRemoveAnimationClick(Sender: TObject);
begin
  if SelectedCycleItem <> nil then
  begin
    FModified := True;
    SelectedCycles.Remove(SelectedCycleItem);
    RefreshCycleItem;
    StringGridCycles.Invalidate;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.ButtonAddAnimationClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
  Cycles: TXAnimationCycles;
begin
  if (FAnimationCyclesList <> nil) and (FAnimationCyclesList.Count <> 0) then
  begin
    if SelectedCycles = nil then
    begin
      FModified := True;
      Cycles := FAnimationCyclesList.GetOrCreateSwitcher(StringGridCycles.Cells[StringGridCycles.Col, 0],
        StringGridCycles.Cells[0, StringGridCycles.Row]);
      StringGridCycles.Objects[StringGridCycles.Col, StringGridCycles.Row] := Cycles;
    end;
    if SelectedCycles <> nil then
    begin
      FModified := True;
      PageControlAnimation.ActivePage := TabSheetAnimationItem;
      if Sender = ButtonAddAnimation then
        Item := SelectedCycles.Add(-1)
      else
        Item := SelectedCycles.Add(ListBoxAnimations.ItemIndex);
      RefreshCycleItem;
      ListBoxAnimations.ItemIndex := ListBoxAnimations.Items.IndexOfObject(Item);
      ListBoxAnimationsClick(ListBoxAnimations);
      StringGridCycles.Invalidate;
      AutoResize;
    end;
  end;
end;

procedure TFormAnimationCycles.ButtonRemoveCellCycleClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if MessageDlg('Remove animation cell: from "' + SelectedCycles.FromName + '" to "' + SelectedCycles.Name + '"',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes then
    begin
      FModified := True;
      FAnimationCyclesList.Delete(SelectedCycles);
      Refresh;
      AutoResize;
    end;
end;

procedure TFormAnimationCycles.ButtonRemoveRowCycleClick(Sender: TObject);
begin
  if (FAnimationCyclesList <> nil) and (FAnimationCyclesList.Count > 0) then
    if (FAnimationCyclesList.Count > 0) and (MessageDlg('Remove animation cycles: ' +
      FAnimationCyclesList.GetAnimationCycles(StringGridCycles.Row - 1).Name, mtConfirmation, [mbYes, mbNo],
        0) = mrYes) then
    begin
      FModified := True;
      FAnimationCyclesList.Delete(StringGridCycles.Row - 1);
      Refresh;
      AutoResize;
    end;
end;

procedure TFormAnimationCycles.ButtonChangeRowNameCycleClick(Sender: TObject);
var
  S: string;
begin
  if FAnimationCyclesList <> nil then
    if FAnimationCyclesList.Count <> 0 then
    begin
      S := FAnimationCyclesList.GetAnimationCycles(StringGridCycles.Row - 1).Name;
      if InputQuery('Change row cycle name', 'New cycle name', S) and (Trim(S) <> '') then
      begin
        FModified := True;
        FAnimationCyclesList.GetAnimationCycles(StringGridCycles.Row - 1).Name := Trim(S);
        Refresh;
        AutoResize;
      end;
    end;
end;

procedure TFormAnimationCycles.StringGridCyclesDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
  State: TGridDrawState);
var
  Cycles: TXAnimationCycles;
  Y: Integer;
  S: string;
  TextColor: TColor;
  I: Integer;
begin
  with StringGridCycles.Canvas do
  begin
    Brush.Style := bsSolid;
    Font := StringGridCycles.Font;
    if gdSelected in State then
    begin
      Brush.Color := clHighlight;
      Font.Color := clHighlightText;
    end
    else if (ACol = 0) or (ARow = 0) then
      Brush.Color := StringGridCycles.FixedColor
    else if (StringGridCycles.Objects[ACol, ARow] <> nil) and
      TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]).FIsAlias then
      Brush.Color := $FFDDDD
    else if ACol = ARow then
      Brush.Color := $CAFFFF
    else if (ACol = StringGridCycles.Col) or (StringGridCycles.Row = ARow) then
      Brush.Color := $E8E8E8
    else
      Brush.Color := StringGridCycles.Color;
    FillRect(Rect);
    if (gdSelected in State) and (ListBoxAnimations.ItemIndex >= 0) and
      (StringGridCycles.Objects[ACol, ARow] <> nil) then
    begin
      Brush.Style := bsSolid;
      Brush.Color := $CAFFFF;
      Pen.Color := clBlack;
      if TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]).FAction = actAnimation then
        Rectangle(Types.Rect(Rect.Left, Rect.Top + Abs(ListBoxAnimations.ItemIndex * (Font.Height - 2)), Rect.Right,
          Rect.Top + 3 + Abs((ListBoxAnimations.ItemIndex + 1) * (Font.Height - 2))))
      else
        Rectangle(Types.Rect(Rect.Left, Rect.Top + 2 + Abs((ListBoxAnimations.ItemIndex + 1) * (Font.Height - 2)),
          Rect.Right, Rect.Top + 3 + Abs((ListBoxAnimations.ItemIndex + 2) * (Font.Height - 2))));
      Brush.Style := bsClear;
    end;
    TextColor := Font.Color;
    Brush.Style := bsClear;
    Y := Rect.Top;
    if (ACol = 0) or (ARow = 0) then
    begin
      S := StringGridCycles.Cells[ACol, ARow];
      Font.Color := TextColor;
      TextRect(Rect, Rect.Left + 2, Y + 2, S);
    end
    else
    begin
      Cycles := TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]);
      if Cycles <> nil then
      begin
        if Cycles.FAction <> actAnimation then
        begin
          S := ToString(Cycles);
          Font.Color := ToColor(Cycles, False);
          Brush.Style := bsClear;
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left, Rect.Top, Rect.Right, Rect.Top - (Font.Height - 2) + 3));
          Brush.Style := bsSolid;
          Brush.Color := clBtnFace;
          TextRect(Types.Rect(Rect.Left + 1, Rect.Top + 1, Rect.Right - 1, Rect.Top - (Font.Height - 2) + 2),
            Rect.Left + 2, Y, S);
          Y := Y - (Font.Height - 2) + 2;
          Brush.Style := bsClear;
        end;
        for I := 0 to Cycles.GetCount - 1 do
        begin
          S := ToString(Cycles[I]);
          if (gdSelected in State) and (I = ListBoxAnimations.ItemIndex) then
            Font.Color := ToColor(Cycles[I], False)
          else
            Font.Color := ToColor(Cycles[I], gdSelected in State);
          TextRect(Rect, Rect.Left + 2, Y, S);
          Y := Y - (Font.Height - 2);
        end;
      end;
    end;
  end;
end;

procedure TFormAnimationCycles.AutoResize;
var
  Col, Row, Size: Integer;
  Cycles: TXAnimationCycles;
  I, W, ItemWidth: Integer;
begin
  StringGridCycles.RowHeights[0] := 20;
  StringGridCycles.Canvas.Font := StringGridCycles.Font;
  for Col := 0 to StringGridCycles.ColCount - 1 do
  begin
    Size := 0;
    for Row := 0 to StringGridCycles.RowCount - 1 do
    begin
      if StringGridCycles.Objects[Col, Row] = nil then
        W := StringGridCycles.Canvas.TextWidth(StringGridCycles.Cells[Col, Row])
      else
      begin
        W := 0;
        Cycles := TXAnimationCycles(StringGridCycles.Objects[Col, Row]);
        if Cycles.FAction <> actAnimation then
        begin
          ItemWidth := StringGridCycles.Canvas.TextWidth(ToString(Cycles));
          if ItemWidth > W then
            W := ItemWidth;
        end;
        for I := Cycles.GetCount - 1 downto 0 do
        begin
          ItemWidth := StringGridCycles.Canvas.TextWidth(ToString(Cycles[I]));
          if ItemWidth > W then
            W := ItemWidth;
        end;
      end;
      if Size < W then
        Size := W;
    end;
    Inc(Size, 8);
    StringGridCycles.ColWidths[Col] := Size;
  end;
  for Row := 0 to StringGridCycles.RowCount - 1 do
  begin
    Size := 0;
    for Col := 0 to StringGridCycles.ColCount - 1 do
    begin
      if StringGridCycles.Objects[Col, Row] = nil then
        W := 1
      else if TXAnimationCycles(StringGridCycles.Objects[Col, Row]).FAction <> actAnimation then
        W := TXAnimationCycles(StringGridCycles.Objects[Col, Row]).GetCount + 1
      else
        W := TXAnimationCycles(StringGridCycles.Objects[Col, Row]).GetCount;
      if Size < W then
        Size := W;
    end;
    Size := Abs(StringGridCycles.Font.Height - 2) * Size + 8;
    StringGridCycles.RowHeights[Row] := Size;
  end;
end;

procedure TFormAnimationCycles.ButtonCycleMoveUpClick(Sender: TObject);
begin
  if FAnimationCyclesList <> nil then
    if StringGridCycles.Row > 1 then
    begin
      FModified := True;
      FAnimationCyclesList.SwapIndices(StringGridCycles.Row - 1, StringGridCycles.Row - 2);
      StringGridCycles.Row := StringGridCycles.Row - 1;
      Refresh;
    end;
end;

procedure TFormAnimationCycles.ButtonCycleMoveDownClick(Sender: TObject);
begin
  if FAnimationCyclesList <> nil then
    if StringGridCycles.Row < StringGridCycles.RowCount - 1 then
    begin
      FModified := True;
      FAnimationCyclesList.SwapIndices(StringGridCycles.Row - 1, StringGridCycles.Row);
      StringGridCycles.Row := StringGridCycles.Row + 1;
      Refresh;
    end;
end;

procedure TFormAnimationCycles.ButtonLoadAAFClick(Sender: TObject);
var
  Animations: TXAnimations;
  I: Integer;
begin
  if OpenDialogAAF.Execute then
  begin
    Animations := TXAnimations.Create;
    ComboBoxAnimationName.Clear;
    try
      Animations.LoadFromFile(OpenDialogAAF.FileName);
      for I := 0 to Animations.Count - 1 do
        ComboBoxAnimationName.AddItem(Animations[I].Name, nil);
    finally
      RefreshCycleItem;
      StringGridCycles.Invalidate;
      AutoResize;
      Animations.Free;
    end;
  end;
end;

procedure TFormAnimationCycles.ListBoxAnimationsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect;
  State: TOwnerDrawState);
var
  Item: TXAnimationCycleItem;
  S: string;
begin
  with ListBoxAnimations.Canvas do
  begin
    Item := TXAnimationCycleItem(ListBoxAnimations.Items.Objects[Index]);
    if Item <> nil then
    begin
      S := ToString(Item);
      Font.Color := ToColor(Item, [odSelected, odFocused] * State <> []);
      TextRect(Rect, Rect.Left + 2, Rect.Top, S);
    end;
  end;
end;

procedure TFormAnimationCycles.MenuItemLoadClick(Sender: TObject);
begin
  if FAnimationCyclesList <> nil then
    if OpenDialogCycles.Execute then
    begin
      FAnimationCyclesList.LoadFromFile(OpenDialogCycles.FileName);
      Caption := 'AnimationCyclesEditor: ' + FAnimationCyclesList.Name + '[' + FAnimationCyclesList.FileName + ']';
      Refresh;
      AutoResize;
      FModified := False;
    end;
end;

procedure TFormAnimationCycles.MenuItemSaveClick(Sender: TObject);
begin
  if FAnimationCyclesList <> nil then
  begin
    if FileStreamExists(FAnimationCyclesList.FileName) then
      SaveDialogCycles.FileName := ExpandFileName(FAnimationCyclesList.FileName);
    if SaveDialogCycles.Execute then
      FAnimationCyclesList.SaveToFile(SaveDialogCycles.FileName);
    FModified := False;
  end;
end;

procedure TFormAnimationCycles.ButtonAnimationMoveUpClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  if SelectedCycleItem <> nil then
    if SelectedCycles.IndexOf(SelectedCycleItem) > 0 then
    begin
      FModified := True;
      Item := SelectedCycleItem;
      SelectedCycles.Swap(SelectedCycles.IndexOf(Item), SelectedCycles.IndexOf(Item) - 1);
      RefreshCycleItem;
      ListBoxAnimations.ItemIndex := SelectedCycles.IndexOf(Item);
      ListBoxAnimationsClick(ListBoxAnimations);
      ListBoxAnimations.Invalidate;
      StringGridCycles.Invalidate;
    end;
end;

procedure TFormAnimationCycles.ButtonAnimationMoveDownClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  if SelectedCycleItem <> nil then
    if SelectedCycles.IndexOf(SelectedCycleItem) < SelectedCycles.GetCount - 1 then
    begin
      FModified := True;
      Item := SelectedCycleItem;
      SelectedCycles.Swap(SelectedCycles.IndexOf(Item), SelectedCycles.IndexOf(Item) + 1);
      RefreshCycleItem;
      ListBoxAnimations.ItemIndex := SelectedCycles.IndexOf(Item);
      ListBoxAnimationsClick(ListBoxAnimations);
      ListBoxAnimations.Invalidate;
      StringGridCycles.Invalidate;
    end;
end;

procedure TFormAnimationCycles.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FModified then
    case MessageDlg('Animation cycles changed, save it?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrCancel:
        begin
          CanClose := False;
          Exit;
        end;
      mrNo:
        CanClose := True;
      mrYes:
        begin
          MenuItemSave.Click;
          CanClose := True;
        end;
    end
  else
    CanClose := True;
end;

procedure TFormAnimationCycles.MenuCopyAnimationItemClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (SelectedCycleItem <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    SelectedCycleItem.SaveItemToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'item');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuCopyAnimationGlobalClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (SelectedCycles <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    SelectedCycles.SaveItemToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'global');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuCopyAnimationCycleClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (SelectedCycles <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    SelectedCycles.SaveToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'cycle');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuPastClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (FAnimationCyclesList <> nil) and (Clipboard.AsText <> '') and
    ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    FModified := True;
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Stream.WriteString(Clipboard.AsText);
    Stream.Position := 0;
    if Parser.LoadFromStream(Stream) and (Parser.GetCount > 0) and
      (Parser.GetSection(0).ReadAsString('class', '') <> '') then
    begin
      if Parser.GetSection(0).ReadAsString('class', '') = 'item' then
      begin
        if Sender = MenuPast then
          ButtonAddAnimation.Click
        else
          ButtonInsertAnimation.Click;
        if SelectedCycleItem <> nil then
          SelectedCycleItem.LoadItemFromStruct(Parser.GetSection(0));
      end
      else if Parser.GetSection(0).ReadAsString('class', '') = 'global' then
      begin
        if SelectedCycles <> nil then
          SelectedCycles.LoadItemFromStruct(Parser.GetSection(0));
      end
      else if Parser.GetSection(0).ReadAsString('class', '') = 'cycle' then
      begin
        if SelectedCycles = nil then
          ButtonAddAnimation.Click;
        if SelectedCycles <> nil then
          SelectedCycles.LoadFromStruct(Parser.GetSection(0));
      end;
      RefreshCycleItem;
      StringGridCycles.Invalidate;
      AutoResize;
    end
    else
    begin
      if Sender = MenuPast then
        ButtonAddAnimation.Click
      else
        ButtonInsertAnimation.Click;
      if SelectedCycleItem <> nil then
        SelectedCycleItem.SetAnimationName(Clipboard.AsText);
    end;
    Parser.Free;
    Stream.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_PASTE, 0, 0);
end;

procedure TFormAnimationCycles.MenuItemDeleteAnimationItemClick(Sender: TObject);
begin
  ButtonRemoveAnimation.Click;
end;

procedure TFormAnimationCycles.RadioButtonAnimationPlayAnimationClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.Action := actAnimation;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationNameChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.NumberCycle := StrToIntDef(SpinEditAnimationPlayCount.Text, SelectedCycleItem.NumberCycle);
    SelectedCycleItem.AnimationName := ComboBoxAnimationName.Text;
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.Action := actTrackPoint;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointPresetClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.Action := actTrackPointPreset;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.TrackPointMoveStep :=
      StrToFloatDef(EditAnimationTPMoveStep.Text, SelectedCycleItem.TrackPointMoveStep);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPTurnStepChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.TrackPointTurnStep :=
      StrToFloatDef(EditAnimationTPTurnStep.Text, SelectedCycleItem.TrackPointTurnStep);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPNameStendChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.TrackPointIdleName := Trim(EditAnimationTPNameStend.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationExecuteStateClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.Action := actExecuteState;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.EditAnimationExecuteStateNameChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.ExecuteStateName := Trim(EditAnimationExecuteStateName.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

function TFormAnimationCycles.ToString(Item: TXAnimationCycleItem): string;
begin
  if Item.FAction = actAnimation then
    Result := IntToStr(Item.FNumberCycle) + ': ' + Item.FAnimationName
  else if Item.FAction = actTrackPoint then
    Result := Format('TP: [%0.3f/%0.3f - %s]: %s', [Item.FTrackPointMoveStep, Item.FTrackPointTurnStep,
      cMovementMode[TXMovementMode(Item.FTrackPointMode)], Item.FTrackPointIdleName])
  else if Item.FAction = actTrackPointPreset then
    Result := Format('TPP: [%0.3f - %s]: %s', [Item.FTrackPointMoveStep, Item.FTrackPointPresetName,
      Item.FTrackPointIdleName])
  else
    Result := 'Execute: ' + Item.FExecuteStateName;
end;

function TFormAnimationCycles.ToColor(Item: TXAnimationCycleItem; Selected: Boolean): TColor;
begin
  if Item.FAction = actAnimation then
  begin
    if Selected then
      Result := clWhite
    else
      Result := clBlack;
    if (ComboBoxAnimationName.Items.Count > 0) and ((Item.FOwner = nil) or not Item.FOwner.FIsAlias) and
      (ComboBoxAnimationName.Items.IndexOf(Item.FAnimationName) < 0) then
      Result := clRed;
  end
  else if Item.FAction = actTrackPoint then
  begin
    if Selected then
      Result := clLime
    else
      Result := clGreen;
  end
  else if Item.FAction = actTrackPointPreset then
  begin
    if Selected then
      Result := clLime
    else
      Result := clGreen;
  end
  else if Selected then
    Result := clSilver
  else
    Result := clGray;
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPMovementModeChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) and (ComboBoxAnimationTPMovementMode.ItemIndex >= 0) then
  begin
    SelectedCycleItem.TrackPointMode := ComboBoxAnimationTPMovementMode.ItemIndex;
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPPPresetNameChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycleItem <> nil) then
  begin
    SelectedCycleItem.TrackPointPresetName := Trim(ComboBoxAnimationTPPPresetName.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalDisabledClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.SetIsCyclesList(False);
    SelectedCycles.Action := actAnimation;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.SetIsCyclesList(False);
    SelectedCycles.Action := actTrackPoint;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointPresetClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.SetIsCyclesList(False);
    SelectedCycles.Action := actTrackPointPreset;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPMoveStepChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.TrackPointMoveStep :=
      StrToFloatDef(EditAnimationGlobalTPMoveStep.Text, SelectedCycles.TrackPointMoveStep);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPTurnStepChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.TrackPointTurnStep :=
      StrToFloatDef(EditAnimationGlobalTPTurnStep.Text, SelectedCycles.TrackPointTurnStep);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPNameStendChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.TrackPointIdleName := Trim(EditAnimationGlobalTPNameStend.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPMovementModeChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) and (ComboBoxAnimationGlobalTPMovementMode.ItemIndex >= 0) then
  begin
    SelectedCycles.TrackPointMode := ComboBoxAnimationGlobalTPMovementMode.ItemIndex;
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPPPresetNameChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.TrackPointPresetName := Trim(ComboBoxAnimationGlobalTPPPresetName.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalExecuteStateClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.SetIsCyclesList(False);
    SelectedCycles.Action := actExecuteState;
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalExecuteStateNameChange(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.ExecuteStateName := Trim(EditAnimationGlobalExecuteStateName.Text);
    FModified := True;
    FUpdating := True;
    RefreshCycleItem;
    AutoResize;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.StringGridCyclesDblClick(Sender: TObject);
var
  P: TPoint;
  ACol, ARow: Integer;
begin
  P := StringGridCycles.ScreenToClient(Mouse.CursorPos);
  StringGridCycles.MouseToCell(P.X, P.Y, ACol, ARow);
  if (ACol = 0) and (ARow <> 0) then
  begin
    StringGridCycles.Col := ARow;
    StringGridCycles.Row := ARow;
  end
  else if (ACol <> 0) and (ARow = 0) then
  begin
    StringGridCycles.Col := ACol;
    StringGridCycles.Row := ACol;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepKeyPress(Sender: TObject; var Key: Char);
begin
  if GetAsyncKeyState(VK_CONTROL) >= 0 then
    case Key of
      ',', '.':
        Key := DecimalSeparator;
    else
      if (Key in [#8, '0'..'9']) = False then
        Key := #0;
    end;
end;

procedure TFormAnimationCycles.MenuItemSelectUpAnimationClick(Sender: TObject);
begin
  if ListBoxAnimations.ItemIndex <= 0 then
    ListBoxAnimations.ItemIndex := ListBoxAnimations.Count - 1
  else
    ListBoxAnimations.ItemIndex := ListBoxAnimations.ItemIndex - 1;
  ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.MenuItemSelectDownAnimationClick(Sender: TObject);
begin
  if ListBoxAnimations.ItemIndex >= ListBoxAnimations.Count - 1 then
    ListBoxAnimations.ItemIndex := Min(0, ListBoxAnimations.Count - 1)
  else
    ListBoxAnimations.ItemIndex := ListBoxAnimations.ItemIndex + 1;
  ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.MenuItemSelectItemSetupClick(Sender: TObject);
begin
  PageControlAnimation.ActivePage := TabSheetAnimationItem;
end;

procedure TFormAnimationCycles.MenuItemSelectGlobalSetupClick(Sender: TObject);
begin
  PageControlAnimation.ActivePage := TabSheetAnimationGlobal;
end;

procedure TFormAnimationCycles.CheckBoxAnimationSkipActionsClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if not FUpdating then
    begin
      if CheckBoxAnimationSkipActions.Checked then
        SelectedCycles.FOptions := SelectedCycles.FOptions + [acoSkipActions]
      else
        SelectedCycles.FOptions := SelectedCycles.FOptions - [acoSkipActions];
      FModified := True;
    end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomCycleClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if not FUpdating then
    begin
      if CheckBoxAnimationRandomCycle.Checked then
        SelectedCycles.FOptions := SelectedCycles.FOptions + [acoRandomCycle]
      else
        SelectedCycles.FOptions := SelectedCycles.FOptions - [acoRandomCycle];
      FModified := True;
    end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomFrameClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if not FUpdating then
    begin
      if CheckBoxAnimationRandomFrame.Checked then
        SelectedCycles.FOptions := SelectedCycles.FOptions + [acoRandomFrame]
      else
        SelectedCycles.FOptions := SelectedCycles.FOptions - [acoRandomFrame];
      FModified := True;
    end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalCyclesListClick(Sender: TObject);
begin
  if not FUpdating and (SelectedCycles <> nil) then
  begin
    SelectedCycles.SetIsCyclesList(True);
    FModified := True;
    RefreshCycleItem;
    AutoResize;
  end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationSmoothAnimationClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if not FUpdating then
    begin
      if CheckBoxAnimationSmoothAnimation.Checked then
        SelectedCycles.FOptions := SelectedCycles.FOptions + [acoSmoothAnimation]
      else
        SelectedCycles.FOptions := SelectedCycles.FOptions - [acoSmoothAnimation];
      FModified := True;
    end;
end;

procedure TFormAnimationCycles.SpeedButtonEditItemPressetClick(Sender: TObject);
begin
  if SelectedCycleItem <> nil then
    if SelectedCycleItem.TrackPointPreset <> nil then
    begin
      FormTrackPointPreset.Execute(SelectedCycleItem.TrackPointPreset).ShowModal;
      SelectedCycleItem.TrackPointPreset.ReSort;
      SelectedCycleItem.TrackPointPresetName := SelectedCycleItem.TrackPointPreset.Name;
      RefreshCycleItem;
    end;
end;

procedure TFormAnimationCycles.SpeedButtonEditGlobalPresetClick(Sender: TObject);
begin
  if SelectedCycles <> nil then
    if SelectedCycles.TrackPointPreset <> nil then
    begin
      FormTrackPointPreset.Execute(SelectedCycles.TrackPointPreset).ShowModal;
      SelectedCycles.TrackPointPreset.ReSort;
      SelectedCycles.TrackPointPresetName := SelectedCycles.TrackPointPreset.Name;
      Refresh;
    end;
end;

end.
