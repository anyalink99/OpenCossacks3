unit frmTrackPointPreset;

{ Interface of the recovered unit with empty bodies, made by tools/editor_decl.py. }

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, Menus,
  XTrackPointPreset;

type
  TFormTrackPointPreset = class(TForm)
    ListBoxMoves: TListBox;
    GroupBoxAnimations: TGroupBox;
    CBoxAnimationMoveCycle: TComboBox;
    LabelAnimationMoveCycle: TLabel;
    CBoxAnimationMoveStart: TComboBox;
    LabelAnimationMoveStart: TLabel;
    CBoxAnimationMoveStop: TComboBox;
    LabelAnimationMoveStop: TLabel;
    CBoxAnimationTurnLeft: TComboBox;
    LabelAnimationTurnLeft: TLabel;
    CBoxAnimationTurnRight: TComboBox;
    LabelAnimationTurnRight: TLabel;
    TrackPointMainMenu: TMainMenu;
    File1: TMenuItem;
    MenuItemExport: TMenuItem;
    MenuItemImport: TMenuItem;
    N1: TMenuItem;
    MenuItemClose: TMenuItem;
    OpenDialogAAF: TOpenDialog;
    TPointExportDialog: TSaveDialog;
    TPointImportDialog: TOpenDialog;
    EditPresetName: TEdit;
    StaticTextSpeedList: TStaticText;
    LabelAnimationMoveInc: TLabel;
    LabelAnimationMoveDec: TLabel;
    CBoxAnimationMoveDec: TComboBox;
    CBoxAnimationMoveInc: TComboBox;
    LabelAnimationIdleTLeft: TLabel;
    LabelAnimationIdleTRight: TLabel;
    CBoxAnimationIdleTRight: TComboBox;
    CBoxAnimationIdleTLeft: TComboBox;
    CBoxAnimationIdle: TComboBox;
    CBoxAnimationIdleStop: TComboBox;
    LabelAnimationIdle: TLabel;
    LabelAnimationStepForward: TLabel;
    CBoxAnimationStepForward: TComboBox;
    CBoxAnimationStepBackward: TComboBox;
    CBoxAnimationStepLeft: TComboBox;
    CBoxAnimationStepRight: TComboBox;
    LabelAnimationStepRight: TLabel;
    LabelAnimationStepLeft: TLabel;
    LabelAnimationStepBackward: TLabel;
    LabelMaxTurnAngle: TLabel;
    LabelAnimationMaxStrafeDist: TLabel;
    EditAnimationMaxStrafeDist: TEdit;
    EditMaxTurnAngle: TEdit;
    ButtonMoveAdd: TButton;
    ButtonMoveRemove: TButton;
    ButtonLoadAAF: TButton;
    LabelAnimationMoveStartAccel: TLabel;
    EditAnimationMoveStartAccel: TEdit;
    LabelAnimationMoveStopAccel: TLabel;
    EditAnimationMoveStopAccel: TEdit;
    LabelAnimationIntervalMin: TLabel;
    EditAnimationIntervalMin: TEdit;
    EditTurnRadius: TEdit;
    LabelTurnRadius: TLabel;
    EditMoveStep: TEdit;
    LabelMoveStep: TLabel;
    Bevel1: TBevel;
    LabelAnimationStrafeMoveStep: TLabel;
    EditAnimationStrafeMoveStep: TEdit;
    LabelAnimationIntervalMax: TLabel;
    EditAnimationIntervalMax: TEdit;
    LabelAnimationMaxTurnAngle: TLabel;
    EditAnimationMaxTurnAngle: TEdit;
    LabelAnimationMinMoveStep: TLabel;
    LabelAnimationMaxMoveStep: TLabel;
    EditAnimationMinMoveStep: TEdit;
    EditAnimationMaxMoveStep: TEdit;
    CheckBoxZeroStart: TCheckBox;
    LabelSlowSpeedDist: TLabel;
    EditSlowSpeedDist: TEdit;
    LabelAnimationIdleStop: TLabel;
    procedure MenuItemExportClick(Sender: TObject);
    procedure MenuItemImportClick(Sender: TObject);
    procedure MenuItemCloseClick(Sender: TObject);
    procedure OnControInfoChange(Sender: TObject);
    procedure ButtonLoadAAFClick(Sender: TObject);
    procedure ButtonMoveAddClick(Sender: TObject);
    procedure ButtonMoveRemoveClick(Sender: TObject);
    procedure ListBoxMovesClick(Sender: TObject);
    procedure EditFloatControInfoKeyPress(Sender: TObject; var Key: Char);
  private
    FModified: Boolean;
    FUpdateCount: Integer;
    FTrackPointPreset: TXTrackPointPreset;
    procedure SetTrackPointPreset(Value: TXTrackPointPreset);
    procedure RefreshList(AMoveInfo: TXTrackPointMoveInfo);
    procedure RefreshCurrent;
    procedure ApplyCurrent;
    function InfoToString(AMoveInfo: TXTrackPointMoveInfo): string;
    function GetSelectedMoveInfo: TXTrackPointMoveInfo;
    procedure BeginUpdateInfo;
    procedure EndUpdateInfo;
    function GetAAFFile: string;
    procedure SetAAFFile(const Value: string);
  public
    destructor Destroy; override;
    function Execute(ATrackPointPreset: TXTrackPointPreset): TFormTrackPointPreset;
    property TrackPointPreset: TXTrackPointPreset read FTrackPointPreset write SetTrackPointPreset;
    property SelectedMoveInfo: TXTrackPointMoveInfo read GetSelectedMoveInfo;
    property AAFFile: string read GetAAFFile write SetAAFFile;
  end;

function FormTrackPointPreset: TFormTrackPointPreset;

implementation

procedure TFormTrackPointPreset.MenuItemExportClick(Sender: TObject); {@0066B424}
begin
end;

procedure TFormTrackPointPreset.MenuItemImportClick(Sender: TObject); {@0066B4C8}
begin
end;

procedure TFormTrackPointPreset.MenuItemCloseClick(Sender: TObject); {@0066B570}
begin
end;

procedure TFormTrackPointPreset.OnControInfoChange(Sender: TObject); {@0066C2D4}
begin
end;

procedure TFormTrackPointPreset.ButtonLoadAAFClick(Sender: TObject); {@0066C2DC}
begin
end;

procedure TFormTrackPointPreset.ButtonMoveAddClick(Sender: TObject); {@0066C748}
begin
end;

procedure TFormTrackPointPreset.ButtonMoveRemoveClick(Sender: TObject); {@0066C76C}
begin
end;

procedure TFormTrackPointPreset.ListBoxMovesClick(Sender: TObject); {@0066C7B0}
begin
end;

procedure TFormTrackPointPreset.EditFloatControInfoKeyPress(Sender: TObject; var Key: Char); {@0066C7C8}
begin
end;

procedure TFormTrackPointPreset.SetTrackPointPreset(Value: TXTrackPointPreset); {@0066B574}
begin
end;

procedure TFormTrackPointPreset.RefreshList(AMoveInfo: TXTrackPointMoveInfo); {@0066B594}
begin
end;

procedure TFormTrackPointPreset.RefreshCurrent; {@0066B6E0}
begin
end;

procedure TFormTrackPointPreset.ApplyCurrent; {@0066BB9C}
begin
end;

function TFormTrackPointPreset.InfoToString(AMoveInfo: TXTrackPointMoveInfo): string; {@0066C178}
begin
end;

function TFormTrackPointPreset.GetSelectedMoveInfo: TXTrackPointMoveInfo; {@0066C250}
begin
end;

procedure TFormTrackPointPreset.BeginUpdateInfo; {@0066C2B0}
begin
end;

procedure TFormTrackPointPreset.EndUpdateInfo; {@0066C2B8}
begin
end;

function TFormTrackPointPreset.GetAAFFile: string; {@-8E23DA0}
begin
end;

procedure TFormTrackPointPreset.SetAAFFile(const Value: string); {@0066C33C}
begin
end;

destructor TFormTrackPointPreset.Destroy; {@0066B3F0}
begin
end;

function TFormTrackPointPreset.Execute(ATrackPointPreset: TXTrackPointPreset): TFormTrackPointPreset; {@0066C7B8}
begin
end;

function FormTrackPointPreset: TFormTrackPointPreset; {@0066B3CC}
begin
end;

end.
