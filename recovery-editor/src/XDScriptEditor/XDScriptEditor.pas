unit XDScriptEditor;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  Dialogs, OSWPersistentClasses, dsUnit, OSWVectorTypes;

type
  TExecuteForm = class;

  { InstanceSize 780 }
  TExecuteForm = class(TForm)
  public
    FNextTop: Integer; // +2F8
    FOkButton: TButton; // +2FC
    FCancelButton: TButton; // +300
    FControls: TPersistentObjectList; // +304
    FCurrent: TControl; // +308
    destructor Destroy; override; // @0079D99C
    constructor CreateNew(P0: TComponent; P1: Integer); // @0079D7EC
    procedure AddInput(const Name, Caption, Default: string); // @0079D9DC
    function GetValue(const Name: string): string; // @0079DA20
    procedure Clear; // @0079DAA0
    function Execute: Boolean; // @0079DACC
    function GetControlByName(const Name: string): TControl; // @0079DC2C
    function AddControl(const Name, Caption, Kind: string): TControl; // @0079DC70
    function AddCurrentControlValue(const Value: string): Boolean; stdcall; // @0079DFA0
    function SelectControl(const Name: string): TControl; // @0079E038
    function SetCurrentControlValue(const Value: string): Boolean; stdcall; // @0079E054
    property Value[const Name: string]: string read GetValue; // ?
    property ControlByName[const Name: string]: TControl read GetControlByName; // ?
    property CancelButton: TButton read FCancelButton write FCancelButton; // ?
    property Controls: TPersistentObjectList read FControls write FControls; // ?
    property Current: TControl read FCurrent write FCurrent; // ?
    property NextTop: Integer read FNextTop write FNextTop; // ?
    property OkButton: TButton read FOkButton write FOkButton; // ?
  end;

function RegisterUnit(AUnit: TDSUnit): Boolean; // @0079B8BC
function SendKeys(SendKeysString: string; Wait: Boolean): Boolean; // @0079D340
function FrmExecute: TExecuteForm; // @0079E0E4
function DScriptEditorExecuteMenu(const smenu: string): Boolean; stdcall; // @0079E110
procedure DScriptEditorLoadMap(const sMap: string); stdcall; // @0079E1D4
procedure DScriptEditorSaveMap; // @0079E1EC
procedure DScriptEditorSaveMapAs(const map: string); stdcall; // @0079E200
procedure DScriptEditorPlayerImportFromFile(const cplayername, cfilename: string); stdcall; // @0079E218
procedure DScriptEditorPlayerExportToFile(const cplayername, cfilename: string); stdcall; // @0079E24C
procedure DScriptEditorPlayerArmiesImportFromFile(const cplayername, cfilename: string); stdcall; // @0079E274
procedure DScriptEditorPlayerArmiesExportToFile(const cplayername, cfilename: string); stdcall; // @0079E29C
procedure DScriptEditorRegisterMenu(const smenu, sstate, sshortcut: string); stdcall; // @0079E2C4
procedure DScriptEditorUnregisterMenu(const smenu: string); stdcall; // @0079E484
procedure DScriptEditorMouseMove(x, y: Integer); stdcall; // @0079E53C
procedure DScriptEditorMousePress(Button, State: Integer); stdcall; // @0079E610
procedure DScriptEditorKeyboardType(const S: string); stdcall; // @0079E764
procedure DScriptEditorExecuteShortCut(const S: string); stdcall; // @0079E778
procedure DScriptEditorShowMessage(const smsg: string); stdcall; // @0079E99C
procedure DScriptAddEditorFormInput(const S, S2, S3: string); stdcall; // @0079E9AC
procedure DScriptEditorFormClear(const S: string); stdcall; // @0079E9C8
procedure DScriptSetEditorFormButtonNames(const S1, S2: string); stdcall; // @0079EA14
function DScriptEditorFormExecute: Boolean; // @0079EA74
function DScriptGetEditorFormValue(const S0: string): string; // @0079EA80 ?
function DScriptSetEditorCurrentControl(const S: string): Boolean; stdcall; // @0079EA98
function DScriptAddEditorControl(const S, S2, S3: string): Boolean; stdcall; // @0079EAB4
function DScriptSetEditorControlValue(const S: string): Boolean; stdcall; // @0079EAD4
function DScriptAddEditorControlValue(const S: string): Boolean; stdcall; // @0079EAEC
procedure DScriptEditorProfManagerStart; // @0079EB04
procedure DScriptEditorProfManagerStop; // @0079EB10
procedure DScriptEditorProfManagerShowReport; // @0079EB1C
function DScriptEditorProfManagerGetProfilerHandleByName(const S: string): Integer; stdcall; // @0079EB28
function DScriptEditorProfManagerCreateProfiler(const S: string): Integer; stdcall; // @0079EB3C
procedure DScriptEditorProfManagerDestroyProfiler(const S: string); stdcall; // @0079EB50
procedure DScriptEditorProfilerBegin(Index: Integer); stdcall; // @0079EB6C
procedure DScriptEditorProfilerEnd(Index: Integer); stdcall; // @0079EB80
procedure DScriptEditorStartCapture; // @0079EB94
procedure DScriptEditorStopCapture; // @0079EBE8
function DScriptEditorGetCaptureMode: Integer; // @0079EC08
function DScriptEditorGetWorldViewerVisible: Boolean; // @0079EC2C
procedure DScriptEditorSetWorldViewerVisible(val: Boolean); stdcall; // @0079EC44
function DScriptEditorGetWorldViewerCollisionVisible: Boolean; // @0079EC68
procedure DScriptEditorSetWorldViewerCollisionVisible(val: Boolean); stdcall; // @0079EC84
function DScriptEditorGetWorldViewerTopologyVisible: Boolean; // @0079ECA8
procedure DScriptEditorSetWorldViewerTopologyVisible(val: Boolean); stdcall; // @0079ECC4
function DScriptEditorGetWorldViewerCollisionOffset: Single; // @0079ECE8
procedure DScriptEditorSetWorldViewerCollisionOffset(Value: Single); // @0079ED0C
function DScriptEditorGetWorldViewerTopologyOffset: Single; // @0079ED30
procedure DScriptEditorSetWorldViewerTopologyOffset(Value: Single); // @0079ED54
procedure DScriptEditorGetWorldViewerCollisionColor(Value, Value2, Value3, Value4: Single); // @0079ED78
procedure DScriptEditorSetWorldViewerCollisionColor(Value, Value2, Value3, Value4: Single); // @0079EDF8
procedure DScriptEditorGetWorldViewerTopologyColor(Value, Value2, Value3, Value4: Single); // @0079EE38
procedure DScriptEditorSetWorldViewerTopologyColor(Value, Value2, Value3, Value4: Single); // @0079EEB8
function DScriptEditorBrushGetVisible: Boolean; // @0079EEF8
procedure DScriptEditorBrushSetVisible(const val: Boolean); stdcall; // @0079EF0C
function DScriptEditorBrushGetMode: Integer; // @0079EF2C
procedure DScriptEditorBrushSetMode(const val: Integer); stdcall; // @0079EF44
procedure DScriptEditorBrushSetShowGroupTransform(const val: Boolean); stdcall; // @0079EF64
function DScriptEditorBrushGetShowGroupTransform: Boolean; // @0079EF84
procedure DScriptEditorBrushSetShowWorldTransform(const val: Boolean); stdcall; // @0079EF9C
function DScriptEditorBrushGetShowWorldTransform: Boolean; // @0079EFBC
procedure DScriptEditorBrushSetShowBoundingBox(const val: Boolean); stdcall; // @0079EFD4
function DScriptEditorBrushGetShowBoundingBox: Boolean; // @0079EFF4
procedure DScriptEditorBrushSetShowCustAABBinSP(const val: Boolean); stdcall; // @0079F00C
function DScriptEditorBrushGetShowCustAABBinSP: Boolean; // @0079F02C
procedure DScriptEditorBrushSetShowTerrainBrush(const val: Boolean); stdcall; // @0079F044
function DScriptEditorBrushGetShowTerrainBrush: Boolean; // @0079F064
procedure DScriptEditorBrushSetShowTrackPoints(const val: Boolean); stdcall; // @0079F07C
function DScriptEditorBrushGetShowTrackPoints: Boolean; // @0079F09C
procedure DScriptEditorBrushClearTargetObjects; // @0079F0B4
procedure DScriptEditorBrushAddTargetObject(const hnd: Integer); stdcall; // @0079F0CC
procedure DScriptEditorBrushRemoveTargetObject(const hnd: Integer); stdcall; // @0079F0EC
function DScriptEditorBrushIndexOfTargetObject(const hnd: Integer): Integer; stdcall; // @0079F10C
procedure DScriptEditorSetWindowSize(left, top, width, height: Integer); stdcall; // @0079F12C

implementation

uses
  StrUtils, OSWGeometry, OSWKeyboard, XDMScript, XViewer, WinMain, frmCapture;

var
  ExecuteForm: TExecuteForm;


function RegisterUnit(AUnit: TDSUnit): Boolean; {@0079B8BC}
begin
end;

function SendKeys(SendKeysString: string; Wait: Boolean): Boolean; {@0079D340}
begin
end;

constructor TExecuteForm.CreateNew(P0: TComponent; P1: Integer); {@0079D7EC}
begin
end;

destructor TExecuteForm.Destroy; {@0079D99C}
begin
end;

procedure TExecuteForm.AddInput(const Name, Caption, Default: string); {@0079D9DC}
begin
end;

function TExecuteForm.GetValue(const Name: string): string; {@0079DA20}
begin
end;

procedure TExecuteForm.Clear; {@0079DAA0}
begin
end;

function TExecuteForm.Execute: Boolean; {@0079DACC}
begin
end;

function TExecuteForm.GetControlByName(const Name: string): TControl; {@0079DC2C}
begin
end;

function TExecuteForm.AddControl(const Name, Caption, Kind: string): TControl; {@0079DC70}
begin
end;

function TExecuteForm.AddCurrentControlValue(const Value: string): Boolean; stdcall; {@0079DFA0}
begin
end;

function TExecuteForm.SelectControl(const Name: string): TControl; {@0079E038}
begin
end;

function TExecuteForm.SetCurrentControlValue(const Value: string): Boolean; stdcall; {@0079E054}
begin
end;

function FrmExecute: TExecuteForm;
begin
  if ExecuteForm = nil then
    ExecuteForm := TExecuteForm.CreateNew(Application.MainForm, 0);
  Result := ExecuteForm;
end;

function DScriptEditorExecuteMenu(const smenu: string): Boolean; stdcall;
var
  Start, Stop, Len: Integer;
  Item: TMenuItem;
begin
  Result := False;
  Start := 1;
  Len := Length(smenu);
  Item := MainForm.MainMenu.Items;
  repeat
    Stop := PosEx('\', smenu, Start);
    if Stop = 0 then
      Stop := Len + 1;
    Item := Item.Find(Copy(smenu, Start, Stop - Start));
    if Item = nil then
      Exit;
    Start := Stop + 1;
  until Start >= Len;
  Item.Click;
  Result := True;
end;

procedure DScriptEditorLoadMap(const sMap: string); stdcall;
begin
  MainForm.LoadFromFileGameMap(sMap);
end;

procedure DScriptEditorSaveMap;
begin
  MainForm.FileSaveItem.Click;
end;

procedure DScriptEditorSaveMapAs(const map: string); stdcall;
begin
  MainForm.SaveToFileGameMap(map);
end;

procedure DScriptEditorPlayerImportFromFile(const cplayername, cfilename: string); stdcall; {@0079E218}
begin
end;

procedure DScriptEditorPlayerExportToFile(const cplayername, cfilename: string); stdcall; {@0079E24C}
begin
end;

procedure DScriptEditorPlayerArmiesImportFromFile(const cplayername, cfilename: string); stdcall; {@0079E274}
begin
end;

procedure DScriptEditorPlayerArmiesExportToFile(const cplayername, cfilename: string); stdcall; {@0079E29C}
begin
end;

procedure DScriptEditorRegisterMenu(const smenu, sstate, sshortcut: string); stdcall;
var
  Parent, Item, OldItem: TMenuItem;
  Start, Stop, Len: Integer;
  Key: Char;
  Shift: TShiftState;
  MenuShortCut: Integer;
begin
  if TOSWKeyboard.KeyNameToShortcut(sshortcut, Shift, Key) then
    MenuShortCut := ShortCut(Ord(Key), Shift)
  else
    MenuShortCut := 0;
  Start := 1;
  Len := Length(smenu);
  Parent := MainForm.MainMenu.Items;
  if MenuShortCut <> 0 then
    OldItem := MainForm.MainMenu.FindItem(MenuShortCut, fkShortCut)
  else
    OldItem := nil;
  repeat
    Stop := PosEx('\', smenu, Start);
    if Stop = 0 then
      Stop := Len + 1;
    Item := Parent.Find(Copy(smenu, Start, Stop - Start));
    if Item = nil then
    begin
      Item := TMenuItem.Create(MainForm);
      Item.Caption := Copy(smenu, Start, Stop - Start);
      Parent.Add(Item);
    end;
    Parent := Item;
    Start := Stop + 1;
  until Start >= Len;
  if Item <> nil then
  begin
    Item.Hint := sstate;
    if TOSWKeyboard.KeyNameToShortcut(sshortcut, Shift, Key) then
      Item.ShortCut := MenuShortCut;
    Item.OnClick := MainForm.ScriptMenuExecuteClick;
    if OldItem <> nil then
      OldItem.ShortCut := 0;
    MainForm.MainMenu.Items.RethinkHotkeys;
  end;
end;

procedure DScriptEditorUnregisterMenu(const smenu: string); stdcall;
var
  Start, Stop, Len: Integer;
  Item: TMenuItem;
begin
  Start := 1;
  Len := Length(smenu);
  Item := MainForm.MainMenu.Items;
  repeat
    Stop := PosEx('\', smenu, Start);
    if Stop = 0 then
      Stop := Len + 1;
    Item := Item.Find(Copy(smenu, Start, Stop - Start));
    if Item = nil then
      Exit;
    Start := Stop + 1;
  until Start >= Len;
  Item.Free;
end;

procedure DScriptEditorMouseMove(x, y: Integer); stdcall;
begin
  x := Round(MainForm.ClientToScreen(Point(x, y)).X * 65535 / Screen.Width);
  y := Round(MainForm.ClientToScreen(Point(x, y)).Y * 65535 / Screen.Height);
  mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_MOVE, x, y, 0, 0);
end;

procedure DScriptEditorMousePress(Button, State: Integer); stdcall; {@0079E610}
begin
end;

procedure DScriptEditorKeyboardType(const S: string); stdcall; {@0079E764}
begin
end;

procedure DScriptEditorExecuteShortCut(const S: string); stdcall; {@0079E778}
begin
end;

procedure DScriptEditorShowMessage(const smsg: string); stdcall;
begin
  ShowMessage(smsg);
end;

procedure DScriptAddEditorFormInput(const S, S2, S3: string); stdcall; {@0079E9AC}
begin
end;

procedure DScriptEditorFormClear(const S: string); stdcall; {@0079E9C8}
begin
end;

procedure DScriptSetEditorFormButtonNames(const S1, S2: string); stdcall; {@0079EA14}
begin
end;

function DScriptEditorFormExecute: Boolean; {@0079EA74}
begin
end;

function DScriptGetEditorFormValue(const S0: string): string; {@0079EA80}
begin
end;

function DScriptSetEditorCurrentControl(const S: string): Boolean; stdcall; {@0079EA98}
begin
end;

function DScriptAddEditorControl(const S, S2, S3: string): Boolean; stdcall; {@0079EAB4}
begin
end;

function DScriptSetEditorControlValue(const S: string): Boolean; stdcall; {@0079EAD4}
begin
end;

function DScriptAddEditorControlValue(const S: string): Boolean; stdcall; {@0079EAEC}
begin
end;

procedure DScriptEditorProfManagerStart; {@0079EB04}
begin
end;

procedure DScriptEditorProfManagerStop; {@0079EB10}
begin
end;

procedure DScriptEditorProfManagerShowReport; {@0079EB1C}
begin
end;

function DScriptEditorProfManagerGetProfilerHandleByName(const S: string): Integer; stdcall; {@0079EB28}
begin
end;

function DScriptEditorProfManagerCreateProfiler(const S: string): Integer; stdcall; {@0079EB3C}
begin
end;

procedure DScriptEditorProfManagerDestroyProfiler(const S: string); stdcall; {@0079EB50}
begin
end;

procedure DScriptEditorProfilerBegin(Index: Integer); stdcall; {@0079EB6C}
begin
end;

procedure DScriptEditorProfilerEnd(Index: Integer); stdcall; {@0079EB80}
begin
end;

procedure DScriptEditorStartCapture;
begin
  if MainForm.CaptureForm = nil then
    MainForm.CaptureForm := TFormCapture.Create(MainForm, MainForm.Project);
  MainForm.CaptureForm.StartCapture;
end;

procedure DScriptEditorStopCapture;
begin
  if MainForm.CaptureForm <> nil then
    MainForm.CaptureForm.StopCapture;
end;

function DScriptEditorGetCaptureMode: Integer;
begin
  if MainForm.CaptureForm <> nil then
    Result := Ord(MainForm.CaptureForm.Mode)
  else
    Result := 0;
end;

function DScriptEditorGetWorldViewerVisible: Boolean; {@0079EC2C}
begin
end;

procedure DScriptEditorSetWorldViewerVisible(val: Boolean); stdcall; {@0079EC44}
begin
end;

function DScriptEditorGetWorldViewerCollisionVisible: Boolean; {@0079EC68}
begin
end;

procedure DScriptEditorSetWorldViewerCollisionVisible(val: Boolean); stdcall; {@0079EC84}
begin
end;

function DScriptEditorGetWorldViewerTopologyVisible: Boolean; {@0079ECA8}
begin
end;

procedure DScriptEditorSetWorldViewerTopologyVisible(val: Boolean); stdcall; {@0079ECC4}
begin
end;

function DScriptEditorGetWorldViewerCollisionOffset: Single; {@0079ECE8}
begin
end;

procedure DScriptEditorSetWorldViewerCollisionOffset(Value: Single); {@0079ED0C}
begin
end;

function DScriptEditorGetWorldViewerTopologyOffset: Single; {@0079ED30}
begin
end;

procedure DScriptEditorSetWorldViewerTopologyOffset(Value: Single); {@0079ED54}
begin
end;

procedure DScriptEditorGetWorldViewerCollisionColor(Value, Value2, Value3, Value4: Single); {@0079ED78}
begin
end;

procedure DScriptEditorSetWorldViewerCollisionColor(Value, Value2, Value3, Value4: Single); {@0079EDF8}
begin
end;

procedure DScriptEditorGetWorldViewerTopologyColor(Value, Value2, Value3, Value4: Single); {@0079EE38}
begin
end;

procedure DScriptEditorSetWorldViewerTopologyColor(Value, Value2, Value3, Value4: Single); {@0079EEB8}
begin
end;

function DScriptEditorBrushGetVisible: Boolean; {@0079EEF8}
begin
end;

procedure DScriptEditorBrushSetVisible(const val: Boolean); stdcall; {@0079EF0C}
begin
end;

function DScriptEditorBrushGetMode: Integer; {@0079EF2C}
begin
end;

procedure DScriptEditorBrushSetMode(const val: Integer); stdcall; {@0079EF44}
begin
end;

procedure DScriptEditorBrushSetShowGroupTransform(const val: Boolean); stdcall; {@0079EF64}
begin
end;

function DScriptEditorBrushGetShowGroupTransform: Boolean; {@0079EF84}
begin
end;

procedure DScriptEditorBrushSetShowWorldTransform(const val: Boolean); stdcall; {@0079EF9C}
begin
end;

function DScriptEditorBrushGetShowWorldTransform: Boolean; {@0079EFBC}
begin
end;

procedure DScriptEditorBrushSetShowBoundingBox(const val: Boolean); stdcall; {@0079EFD4}
begin
end;

function DScriptEditorBrushGetShowBoundingBox: Boolean; {@0079EFF4}
begin
end;

procedure DScriptEditorBrushSetShowCustAABBinSP(const val: Boolean); stdcall; {@0079F00C}
begin
end;

function DScriptEditorBrushGetShowCustAABBinSP: Boolean; {@0079F02C}
begin
end;

procedure DScriptEditorBrushSetShowTerrainBrush(const val: Boolean); stdcall; {@0079F044}
begin
end;

function DScriptEditorBrushGetShowTerrainBrush: Boolean; {@0079F064}
begin
end;

procedure DScriptEditorBrushSetShowTrackPoints(const val: Boolean); stdcall; {@0079F07C}
begin
end;

function DScriptEditorBrushGetShowTrackPoints: Boolean; {@0079F09C}
begin
end;

procedure DScriptEditorBrushClearTargetObjects; {@0079F0B4}
begin
end;

procedure DScriptEditorBrushAddTargetObject(const hnd: Integer); stdcall; {@0079F0CC}
begin
end;

procedure DScriptEditorBrushRemoveTargetObject(const hnd: Integer); stdcall; {@0079F0EC}
begin
end;

function DScriptEditorBrushIndexOfTargetObject(const hnd: Integer): Integer; stdcall; {@0079F10C}
begin
end;

procedure DScriptEditorSetWindowSize(left, top, width, height: Integer); stdcall;
var
  FrameWidth, FrameHeight: Integer;
begin
  Application.MainForm.WindowState := wsNormal;
  FrameWidth := Application.MainForm.ClientWidth - DMScript.Project.Viewer.Width;
  FrameHeight := Application.MainForm.ClientHeight - DMScript.Project.Viewer.Height;
  Application.MainForm.ClientWidth := width + FrameWidth;
  Application.MainForm.ClientHeight := height + FrameHeight;
  Application.MainForm.Left := left;
  Application.MainForm.Top := top;
end;

end.
