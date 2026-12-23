unit XGui;
{$I oc3.inc}

{ The game's GUI base control (native unit XGui, RTTI/IDR unit name): TXBaseControl (VMT 0x76B3D8, parent
  XGuiLayer.TXGuiLayer, InstanceSize 0x3AC), the GUI camera control TXGUICameraControl (VMT 0x76B214), the
  progress thread TXProgressControl (VMT 0x76B6F0), the shortcut record object TXShortCutInfo (0x76B194) and the
  delayed state/free records TDelayTimeExec (0x76B0C8) and TDelayTimeFree (0x76B138).
  Translated from the disassembly of decomp/game-g/cossacks.exe (the bundle bodies of this unit are partly template
  carriers of other routines; every routine was checked against the binary). Field offsets are the 32-bit ones.
  Nothing of this unit is streamed as a block: the GUI file is a parser text file, the save stream carries only the
  GUI file name (Sub_0076F7F4 / Sub_0076F784).

  Virtual slots of TXBaseControl (index: implementation / introducer):
    11 Create            12 DoProgress Sub_00890850 (0x76C0D4)   30 DeleteChildren Sub_004C9A64 (0x76C6B4)
    38 DoRender Sub_004CBF58 (0x76C5C4)   70 Sub_00869E9C (0x7706D0)   71 Sub_0086A67C mouse down (0x76BDFC)
    72 Sub_0086AA7C mouse up (0x76BF2C)    73 Sub_0086A8DC mouse move (0x76BD14)
  TXGUICameraControl: 71 0x770920, 72 0x770A44, 73 0x77092C. }

interface

uses
  Classes, Types, OSWMisc, OSWScene, OSWTexture, OSWGui, OSWPersistentClasses, Graphics, XGuiLayer, XMiniMap,
  XStateMachine;

type
  TXBaseControl = class;

  { 0x76B714..: press types of a shortcut (names at 0x8FA55C) }
  TXShortcutPressType = (spiNone, spiDown, spiUp, spiRepeat);

  { native VMT 0x76B214, InstanceSize $188 }
  TXGUICameraControl = class(TOSWBaseGuiControl)
  public
    function Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; override;                                                 { 0x770920 }
    function Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; override;                                                 { 0x770A44 }
    function Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; override; { 0x77092C }
  end;

  { native VMT 0x76B0C8, InstanceSize $0C: a state executed after a delay }
  TDelayTimeExec = class(TObject)
  public
    FTime: Single;                               { 04 }
    FState: AnsiString;                          { 08 }
  end;
  TXGuiDelayTimeExec = TDelayTimeExec;

  { native VMT 0x76B138, InstanceSize $0C: an object freed after a delay }
  TDelayTimeFree = class(TObject)
  public
    FTime: Single;                               { 04 }
    FObject: TObject;                            { 08 }
  end;

  { native VMT 0x76B194, InstanceSize $30: a keyboard shortcut }
  TXShortCutInfo = class(TObject)
  public
    FKey: Byte;                                  { 04 virtual key }
    FShortcut: AnsiString;                       { 08 shortcut text }
    FOptions: TShiftState;                       { 0C required shift keys (Byte in the original) }
    FState: AnsiString;                          { 10 state to execute }
    FTag: Integer;                               { 14 }
    FPressType: TXShortcutPressType;             { 18 }
    FName: AnsiString;                           { 1C }
    FPressed: Boolean;                           { 20 }
    FIgnoreFocus: Boolean;                       { 21 }
    FIgnoreOptions: TShiftState;                 { 22 shift keys that must be up (Byte in the original) }
  end;
  TXShortcutItem = TXShortCutInfo;

  { native VMT 0x76B6F0, InstanceSize $44 }
  TXProgressControl = class(TThread)
  public
    FOwner: TXBaseControl;                       { 40 }
    FInCall: Boolean;                            { PORT: the main thread runs a synchronized call of this thread }
    constructor Create(AOwner: TXBaseControl);                                           { 0x771524 }
    destructor Destroy; override;                                                        { 0x77156C }
    procedure Execute; override;                                                         { 0x7714A0 }
    procedure Sub_00771310;                                                              { synchronized: progress state }
    procedure Sub_007713DC;                                                              { synchronized: shortcut keys }
    function IsTerminated: Boolean;                                                      { TThread +0D }
  end;

  { native VMT 0x76B3D8, InstanceSize $3AC }
  TXBaseControl = class(TXGuiLayer)
  public
    FShortcuts: TPersistentObjectList;           { 280 TXShortCutInfo items }
    FLastKey: Word;                              { 284 }
    FLastShift: TShiftState;                     { 286 (Byte in the original) }
    FKeyRepeatDelay: Single;                     { 288 }
    FKeyDoubleDelay: Single;                     { 28C }
    FHintWaitDelay: Single;                      { 290 }
    FKeyRepeatTime: Single;                      { 294 }
    FDoubleTime: Single;                         { 298 }
    FHintTime: Single;                           { 29C }
    FLastObject: TObject;                        { 2A0 last pressed object (double click) }
    FClickCount: Integer;                        { 2A4 }
    FHintElement: TComponent;                    { 2A8 }
    FCameraControl: TOSWBaseGuiControl;          { 2AC }
    FLayer2B0: TXGuiLayer;                       { 2B0 }
    FLayer2B4: TXGuiLayer;                       { 2B4 }
    FLayer2B8: TXGuiLayer;                       { 2B8 }
    FMiniMap: TXMiniMap;                         { 2BC }
    FStateMachine: TXStateMachine;               { 2C0 }
    FStateOnCreateGUI: AnsiString;               { 2C4 }
    FStateOnDestroyGUI: AnsiString;              { 2C8 }
    FStateOnUpdateGUI: AnsiString;               { 2CC }
    FStateOnPressGUI: AnsiString;                { 2D0 }
    FStateOnUnPressGUI: AnsiString;              { 2D4 }
    FStateOnClickGUI: AnsiString;                { 2D8 }
    FStateOnProgressGUI: AnsiString;             { 2DC }
    FStateOnPressMiniMap: AnsiString;            { 2E0 }
    FStateOnResizeGUI: AnsiString;               { 2E4 }
    FStateOnMouseEnterGUI: AnsiString;           { 2E8 }
    FStateOnMouseLeaveGUI: AnsiString;           { 2EC }
    FStateOnMouseMove: AnsiString;               { 2F0 }
    FStateOnMouseDown: AnsiString;               { 2F4 }
    FStateOnMouseUp: AnsiString;                 { 2F8 }
    FStateOnHintGUI: AnsiString;                 { 2FC }
    FStateOnClearSelection: AnsiString;          { 300 }
    FStateOnProcessSelection: AnsiString;        { 304 }
    FStateOnBeginSelection: AnsiString;          { 308 }
    FStateOnEndSelection: AnsiString;            { 30C }
    FStateOnCameraRotate: AnsiString;            { 310 }
    FStateOnCameraDistance: AnsiString;          { 314 }
    FStateOnCmdExecute: AnsiString;              { 318 }
    FStateOnBeforeCmdExecute: AnsiString;        { 31C }
    FStateOnBeforeSWallProcess: AnsiString;      { 320 }
    FStateOnKeyDown: AnsiString;                 { 324 }
    FStateOnChange: AnsiString;                  { 328 }
    FStateOnLanChange: AnsiString;               { 32C }
    FStateOnGUIHookEvent: AnsiString;            { 330 }
    FStateOnBeforeLoadMap: AnsiString;           { 334 }
    FStateOnAfterLoadMap: AnsiString;            { 338 }
    FStateOnAfterFullLoadMap: AnsiString;        { 33C }
    FStateOnBeforeSaveMap: AnsiString;           { 340 }
    FStateOnAfterSaveMap: AnsiString;            { 344 }
    FProgressInterval: Integer;                  { 348 }
    FProgressTime: Double;                       { 350 }
    FProgressEnabled: Boolean;                   { 358 }
    FUpdateRequest: Boolean;                     { 359 }
    FProject: TObject;                           { 35C TXProject }
    FPrevMouseX: Integer;                        { 360 }
    FPrevMouseY: Integer;                        { 364 }
    FMouseX: Integer;                            { 368 }
    FMouseY: Integer;                            { 36C }
    FMouseButton: TOSWGuiMouseButton;            { 370 }
    FGuiFileName: AnsiString;                    { 374 }
    FMouseDownPos: TPoint;                       { 378 }
    FNeedRecreate: Boolean;                      { 380 }
    FFreeList: TPersistentObjectList;            { 384 controls freed by the next progress }
    FStateQueue: TStringList;                    { 388 queued state names }
    FDelayFreeList: TPersistentObjectList;       { 38C TDelayTimeFree items }
    FEventInfo: Byte;                            { 390 }
    FEventList: TPersistentObjectList;           { 394 }
    FEventSender: TObject;                       { 398 }
    FDelayExecList: TPersistentObjectList;       { 39C TDelayTimeExec items }
    FStateOnMouseWheel: AnsiString;              { 3A0 }
    FMouseWheelDelta: Integer;                   { 3A4 }
    FProgressControl: TXProgressControl;         { 3A8 }
  private
    procedure ExecState(const State: AnsiString);
    procedure SetLayerSizes;
  public
    constructor Create(AOwner: TComponent); override;                                    { 0x76B8CC }
    destructor Destroy; override;                                                        { 0x76BC54 }
    procedure Sub_00890850(const progressTime: TProgressTimes); override;                  { slot 12, 0x76C0D4 }
    procedure Sub_004C9A64; override;                                                    { slot 30, 0x76C6B4 }
    procedure Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean); override; { slot 38, 0x76C5C4 }
    procedure Sub_00869E9C(Sender: TObject; A: Integer); override;                       { slot 70, 0x7706D0 }
    function Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; override;                                                 { slot 71, 0x76BDFC }
    function Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
      X, Y: Integer): Boolean; override;                                                 { slot 72, 0x76BF2C }
    function Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean; override; { slot 73, 0x76BD14 }
    { non-virtual }
    procedure Sub_0076B7B4(Value: TXMiniMap);                                            { set the mini map }
    function Sub_0076B7CC: AnsiString;                                                   { state machine file name }
    procedure Sub_0076B7F4(const FileName: AnsiString);                                  { load the state machine }
    function Sub_0076B808: TXProgressControl;                                            { start the progress thread }
    procedure Sub_0076B830;                                                              { stop the progress thread }
    procedure Sub_0076B884(Value: Boolean);                                              { progress thread on/off }
    function Sub_0076B894: Boolean;                                                      { progress thread running }
    function Sub_0076B8A0: Byte;                                                         { thread priority }
    procedure Sub_0076B8B8(Value: Byte);                                                 { set thread priority }
    function Sub_0076BF8C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
      const MousePos: TPoint): Boolean;                                                  { mouse wheel }
    function Sub_0076BFE4(AObj: TOSWBaseSceneObject; Target: TObject): Boolean;           { Target is a descendant }
    function Sub_0076C044(Target: TObject): Boolean;                                     { Target is being freed }
    procedure Sub_0076C710;                                                              { request a re-creation }
    procedure Sub_0076C728(AObj: TOSWBaseSceneObject); overload;                          { assign the fonts }
    procedure Sub_0076C728(Dummy: Boolean); overload;                                    { PORT: script call form, = nil }
    function Sub_0076C7F0(X, Y: Integer): Boolean;                                       { point on the mini map }
    procedure Sub_0076C95C;                                                              { run the state machine }
    procedure Sub_0076C98C(Index: Integer);                                              { run a state by index }
    procedure Sub_0076C9C0;                                                              { create GUI }
    procedure Sub_0076CAC4;                                                              { destroy GUI }
    procedure Sub_0076CAF4;                                                              { update GUI }
    procedure Sub_0076CB24;                                                              { press GUI }
    procedure Sub_0076CB54;                                                              { GUI hook event }
    procedure Sub_0076CB84;                                                              { before load map }
    procedure Sub_0076CBB4;                                                              { after load map }
    procedure Sub_0076CBE4;                                                              { after full load map }
    procedure Sub_0076CC14;                                                              { before save map }
    procedure Sub_0076CC44;                                                              { after save map }
    procedure Sub_0076CC74;                                                              { unpress GUI }
    procedure Sub_0076CCA4;                                                              { click GUI }
    procedure Sub_0076CCD4;                                                              { progress GUI }
    procedure Sub_0076CD04(Press: Integer; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer); { press mini map }
    procedure Sub_0076CF48;                                                              { resize GUI }
    procedure Sub_0076D02C;                                                              { mouse enter GUI }
    procedure Sub_0076D05C;                                                              { mouse leave GUI }
    procedure Sub_0076D08C;                                                              { mouse move }
    procedure Sub_0076D0BC;                                                              { hint }
    procedure Sub_0076D1A0;                                                              { change }
    { LAN events }
    procedure Sub_0076D1D0(Sender: TObject);
    procedure Sub_0076D208(Sender, Client: TObject);
    procedure Sub_0076D28C(Sender, Client: TObject);
    procedure Sub_0076D310(Sender, Client: TObject);
    procedure Sub_0076D394(Sender, Client: TObject);
    procedure Sub_0076D418(Sender, Client: TObject);
    procedure Sub_0076D49C(Sender: TObject; Id: Integer);
    procedure Sub_0076D534(Sender: TObject);
    procedure Sub_0076D56C(Sender: TObject; Info: Byte);
    procedure Sub_0076D5A8(Sender: TObject; Id: Integer);
    procedure Sub_0076D5EC(Sender: TObject);
    procedure Sub_0076D624(Sender, Client: TObject);
    { element events }
    procedure Sub_0076D678(Item: TXShortCutInfo);                                        { execute a shortcut }
    procedure Sub_0076D868(Sender: TObject);                                             { button up }
    procedure Sub_0076DACC(Sender: TObject);                                             { button down }
    procedure Sub_0076DD38(Sender: TObject);                                             { button click }
    procedure Sub_0076DF9C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0076DFA8(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Sub_0076DFB4(Sender: TObject);                                             { mouse enter }
    procedure Sub_0076E0CC(Sender: TObject);                                             { mouse leave }
    procedure Sub_0076E1E0(Sender: TObject);                                             { select (list/combo/page) }
    procedure Sub_0076E318(Sender: TObject);                                             { fade in end }
    procedure Sub_0076E470(Sender: TObject);                                             { fade out end }
    procedure Sub_0076E5C8(Sender: TObject);                                             { freeze end }
    procedure Sub_0076E724(Sender: TObject);                                             { scroll }
    procedure Sub_0076E864(var Key: Word; Shift: TShiftState);                           { key down }
    procedure Sub_0076E990(var Key: Word; Shift: TShiftState);                           { key repeat }
    procedure Sub_0076EABC(var Key: Word; Shift: TShiftState);                           { key up }
    procedure Sub_0076EBE8(const FileName: AnsiString);                                  { load the GUI file }
    procedure Sub_0076EC94(Stream: TStream);                                             { load the GUI setup }
    procedure Sub_0076F784(Stream: TStream);                                             { load (map stream) }
    procedure Sub_0076F7F4(Stream: TStream);                                             { save (map stream) }
    procedure Sub_0076F828(Button: TOSWBaseGuiControl; Cmd: TObject);                    { set up a command button }
    function Sub_0076F8FC(const StyleName, ElementName: AnsiString; Tag: Integer): TOSWBaseSceneObject;
    function Sub_0076F918(const StyleName, ElementName: AnsiString; Tag: Integer;
      Owner: TOSWBaseSceneObject): TOSWBaseSceneObject;                                  { new button }
    function Sub_0076F9FC(const ElementName, ClassName: AnsiString; Tag: Integer): TOSWBaseSceneObject;
    function Sub_0076FA18(const ElementName, ClassName: AnsiString; Tag: Integer;
      Owner: TOSWBaseSceneObject): TOSWBaseSceneObject;                                  { new element }
    function Sub_0076FC88(Parent: TOSWBaseSceneObject; const StyleName: AnsiString): TOSWBaseSceneObject; { sub button }
    procedure Sub_0076FD10;                                                              { clear all layers }
    procedure Sub_0076FD50;                                                              { free all elements later }
    function Sub_0076FE78: TObject;                                                      { hovered element }
    function Sub_0076FEA0: TObject;                                                      { element under the mouse }
    function Sub_0076FEB4: TObject;                                                      { update the hovered element }
    procedure Sub_0076FECC;                                                              { clear selection }
    procedure Sub_0076FEFC;                                                              { begin selection }
    procedure Sub_0076FF2C;                                                              { end selection }
    procedure Sub_0076FF5C(Item: TCollectionItem);                                       { command execute }
    function Sub_0076FFF0(Item: TCollectionItem): Boolean;                               { before command execute }
    procedure Sub_007700A0;                                                              { before stretch wall }
    procedure Sub_007700D0(Dot: Boolean);                                                { process selection }
    procedure Sub_00770160;                                                              { camera rotate }
    procedure Sub_00770190;                                                              { camera distance }
    procedure Sub_007701C0;                                                              { key event state }
    procedure Sub_007701F0(const Shortcut, IgnoreShift: AnsiString; PressType: TXShortcutPressType;
      const Name, State: AnsiString; Tag: Integer; IgnoreFocus: Boolean);                { add a shortcut }
    procedure Sub_00770330(const Name: AnsiString);                                      { delete a shortcut }
    procedure Sub_007703D4;                                                              { clear the shortcuts }
    procedure Sub_007703E8(const Name: AnsiString);                                      { execute a shortcut by name }
    function Sub_00770440(const Name: AnsiString): TXShortCutInfo;                       { shortcut by name }
    procedure Sub_007704C8;                                                              { shortcut keys }
    procedure Sub_00770690(Obj: TObject);                                                { count clicks }
    function Sub_007706BC(Obj: TObject): Boolean;                                        { double click }
    procedure Sub_007707C8(AProject: TObject);                                           { set the project }
    procedure Sub_007707D0(Obj: TOSWBaseSceneObject; const FileName: AnsiString);        { save an element }
    procedure Sub_00770834(Obj: TOSWBaseGuiControl; const FileName: AnsiString);         { load an element }
    procedure Sub_007708B8(Obj: TOSWBaseGuiControl; const StateName: AnsiString);         { element state }
    function Sub_007708E8(Obj: TOSWBaseGuiControl): AnsiString;                          { element state name }
    function Sub_00770A50(const Material: AnsiString; G: TGraphic): Boolean;             { load a GUI texture }
    function Sub_00770AF0(const Material: AnsiString): Boolean;                          { mini map texture }
    procedure Sub_00770BB8(Obj: TOSWBaseSceneObject);                                    { free an element later }
    function Sub_00770C04(Obj: TObject; Time: Single): TObject;                          { free after a delay }
    procedure Sub_00770C4C(const progressTime: TProgressTimes);                            { delayed frees }
    function Sub_00770CB4(Obj: TObject): Boolean;                                        { delayed free pending }
    procedure Sub_00770D00(Obj: TObject);                                                { cancel a delayed free }
    procedure Sub_00770D44(const S: AnsiString; Unique, First: Boolean);                 { queue a state }
    procedure Sub_00770D94(const S: AnsiString);                                         { unqueue a state }
    procedure Sub_00770DD0;                                                              { clear the queue }
    function Sub_00770DDC: Integer;                                                      { queue count }
    function Sub_00770DE8(const S: AnsiString): Integer;                                 { queue index }
    procedure Sub_00770DF4;                                                              { run the queue }
    procedure Sub_00770E7C(Info: Byte; Sender: TObject);                                 { set the event info }
    procedure Sub_00770E8C(Obj: TObject);                                                { add an event object }
    procedure Sub_00770EB4;                                                              { clear the event info }
    function Sub_00770ED4(Obj: TOSWBaseSceneObject): Boolean;                            { parent tab-order state }
    function Sub_00770F4C(Obj: TOSWBaseSceneObject): Boolean;                            { ancestor tab-order state }
    function Sub_00770FD4(Obj: TObject): Boolean;                                        { event object listed }
    procedure Sub_00770FF0(Obj: TObject);
    function Sub_00770FF8(const State: AnsiString; Uniq: Boolean; Time: Single): Integer; { delay a state }
    procedure Sub_00771064(Index: Integer; Evaluate: Boolean);                           { delete a delayed state }
    procedure Sub_00771098(Evaluate: Boolean);                                           { clear delayed states }
    function Sub_007710B4: Integer;                                                      { delayed state count }
    function Sub_007710C0(const State: AnsiString): Integer;                             { delayed state index }
    procedure Sub_0077110C(Index: Integer);                                              { run a delayed state }
    procedure Sub_00771184;                                                              { run all delayed states }
    procedure Sub_007711AC(const progressTime: TProgressTimes);                            { delayed states }
    function Sub_0077120C: TDelayTimeExec;                                               { next delayed state }
    function Sub_00771258: Integer;                                                      { next delayed index }
    function Sub_007712AC: AnsiString;                                                   { next delayed state name }
    function Sub_007712D4: Single;                                                       { next delayed time }
    function Sub_007712F0(Index: Integer): TDelayTimeExec;                               { delayed state by index }
  end;

{ 0x76B750: press type of a name (spiNone..spiRepeat, SameText) }
function Sub_0076B750(S: AnsiString): TXShortcutPressType;

implementation

uses
  D7Compare, SysUtils, Windows, debug, OSWApplicationFileIO, OSWSerializer, ValueReader, XButton, XFont, XWideFont, XGuiScroll,
  XGuiComboBox, XGuiPageControl, XGuiBackground, XMaterialLibraryInterface, XCmd, XLan, XProject, GameUnit214,
  XDScriptLan, XDScriptMisc, OC3Diag;

const
  { 0x8FA55C }
  PressTypeNames: array[TXShortcutPressType] of AnsiString = ('spiNone', 'spiDown', 'spiUp', 'spiRepeat');

type
  { access to the protected members of other GUI objects }
  TGuiAccess = class(TOSWBaseGuiControl);
  TImageAccess = class(TOSWImageGuiControl);

{ the 32-bit script handle of an object (the original formats the object address) }
function HandleStr(Obj: TObject): AnsiString;
begin
  Result := IntToStr(Integer(PtrInt(Obj)));   { PORT: 32-bit handle as in the original }
end;

function ProjectRunning(P: TObject): Boolean; inline;
begin
  Result := (P <> nil) and (TXProject(P).FMode = pmRun);
end;

{ ---- 0x76B750 ---- }

function Sub_0076B750(S: AnsiString): TXShortcutPressType;
var
  T: TXShortcutPressType;
begin
  for T := Low(TXShortcutPressType) to High(TXShortcutPressType) do
    if SameText(S, PressTypeNames[T]) then
      Exit(T);
  Result := spiNone;
end;

{ ---- TXGUICameraControl ---- }

{ 0x770920 }
function TXGUICameraControl.Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
begin
  Result := False;
end;

{ 0x770A44 }
function TXGUICameraControl.Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
begin
  Result := False;
end;

{ 0x77092C }
function TXGUICameraControl.Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean;
var
  I: Integer;
  C: TOSWBaseSceneObject;
begin
  Result := FVisible;
  if not Result then
    Exit;
  for I := Sub_004C9D90 - 1 downto 0 do
    if Sub_004C9D70(I) is TOSWBaseGuiControl then
    begin
      C := Sub_004C9D70(I);
      if TOSWBaseGuiControl(C).Sub_0086A8DC(Sender, Shift, X, Y) then
        Exit;
    end;
  Result := (ceMouse in FEvents) and (FScreenRect.Left <= X) and (FScreenRect.Right > X) and
    (FScreenRect.Top <= Y) and (FScreenRect.Bottom > Y);
  if Result then
  begin
    if Sub_00867F2C <> Self then
      Sub_00869F6C(Shift, X, Y);
    Sub_00869FE8(Shift, X, Y);
  end
  else if Sub_00867F2C = Self then
    Sub_00869FBC(Shift, X, Y);
end;

{ ---- TXProgressControl ---- }

{ 0x771524 }
constructor TXProgressControl.Create(AOwner: TXBaseControl);
begin
  FOwner := AOwner;
  FreeOnTerminate := False;
  inherited Create(False);
  Priority := tpHigher;
end;

{ 0x77156C }
destructor TXProgressControl.Destroy;
begin
  FOwner := nil;
  inherited Destroy;
end;

function TXProgressControl.IsTerminated: Boolean;
begin
  Result := Terminated;
end;

{ 0x7714A0 }
procedure TXProgressControl.Execute;
var
  O: TXBaseControl;
begin
  while not Terminated do
  begin
    O := FOwner;
    if (O <> nil) and ProjectRunning(O.FProject) then
    begin
      Synchronize(Sub_007713DC);
      O := FOwner;
      if O = nil then
        Exit;                                    { PORT: let go in the call, see Sub_0076B830 }
      if O.FProgressEnabled and (O.FProgressInterval > 0) and O.FVisible and (O.FProgressTime > 1.0) then
        Synchronize(Sub_00771310);
      Sleep(10);
    end
    else
      Sleep(100);
  end;
end;

{ 0x771310 }
procedure TXProgressControl.Sub_00771310;
begin
  FInCall := True;                               { PORT: see Sub_0076B830; FOwner is nil after it let go }
  try
    FOwner.Sub_0076CCD4;
    if FOwner <> nil then
      FOwner.FProgressTime := Frac(FOwner.FProgressTime);
  except
    debug.Sub_008CECB0('OnException: ProgressGUI');
    OC3Diag.DiagHandled('OnException: ProgressGUI');   { PORT: details to the session log }
    if (FOwner <> nil) and (FOwner.FScene <> nil) then
      FOwner.FScene.Sub_004CFF0C;
  end;
  FInCall := False;
end;

{ 0x7713DC }
procedure TXProgressControl.Sub_007713DC;
begin
  FInCall := True;                               { PORT: as above }
  try
    if TOSWKeyboard.Sub_005A23CC then
      FOwner.Sub_007704C8;
  except
    debug.Sub_008CECB0('OnException: ProgressKey');
    OC3Diag.DiagHandled('OnException: ProgressKey');   { PORT: details to the session log }
    if (FOwner <> nil) and (FOwner.FScene <> nil) then
      FOwner.FScene.Sub_004CFF0C;
  end;
  FInCall := False;
end;

{ ---- TXBaseControl ---- }

procedure TXBaseControl.ExecState(const State: AnsiString);
begin
  if (State <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.Sub_00863A38(State);
    Sub_0076C95C;
  end;
end;

{ the size block shared by 0x76C0D4, 0x76C5C4, 0x76C9C0, 0x76CF48 }
procedure TXBaseControl.SetLayerSizes;
begin
  if (FScene <> nil) and (FScene.FCurrentBuffer <> nil) then
  begin
    Sub_008687C0(FScene.FCurrentBuffer.Sub_004D1860);
    Sub_008687C8(FScene.FCurrentBuffer.Sub_004D1868);
  end;
  FLayer2B0.Sub_008687C0(FLogicWidth);
  FLayer2B0.Sub_008687C8(FLogicHeight);
  FLayer2B4.Sub_008687C0(FLogicWidth);
  FLayer2B4.Sub_008687C8(FLogicHeight);
  FLayer2B8.Sub_008687C0(FLogicWidth);
  FLayer2B8.Sub_008687C8(FLogicHeight);
end;

{ 0x76B7B4 }
procedure TXBaseControl.Sub_0076B7B4(Value: TXMiniMap);
begin
  FMiniMap := Value;
  Sub_004CBBA0(0, FMiniMap);
end;

{ 0x76B7CC }
function TXBaseControl.Sub_0076B7CC: AnsiString;
begin
  if FStateMachine <> nil then
    Result := FStateMachine.FFileScript
  else
    Result := '';
end;

{ 0x76B7F4 }
procedure TXBaseControl.Sub_0076B7F4(const FileName: AnsiString);
begin
  if FStateMachine <> nil then
    FStateMachine.Sub_00862854(FileName);
end;

{ 0x76B808 }
function TXBaseControl.Sub_0076B808: TXProgressControl;
begin
  if FProgressControl = nil then
    FProgressControl := TXProgressControl.Create(Self);
  Result := FProgressControl;
end;

{ 0x76B830 }
procedure TXBaseControl.Sub_0076B830;
begin
  if FProgressControl <> nil then
  begin
    { PORT: a script that the thread itself started (the progress state, a shortcut key) stops the thread when it
      saves. It runs on the main thread, inside the thread's Synchronize; the original waits here for the end of the
      thread, which waits for the end of the call: the game hangs for good. The thread does nothing but wait then, so
      it is let go: it ends and frees itself after the call. }
    if FProgressControl.FInCall and (GetCurrentThreadId = MainThreadID) then
    begin
      FProgressTime := Frac(FProgressTime);
      FProgressControl.FOwner := nil;
      FProgressControl.FreeOnTerminate := True;
      FProgressControl.Terminate;
      FProgressControl := nil;
      Exit;
    end;
    if not FProgressControl.IsTerminated then
    begin
      FProgressControl.Terminate;
      if GetCurrentThreadId <> FProgressControl.ThreadID then
      begin
        if FProgressControl.Suspended then
          FProgressControl.Resume;
        FProgressControl.WaitFor;
      end;
    end;
    FreeAndNil(FProgressControl);
  end;
end;

{ 0x76B884 }
procedure TXBaseControl.Sub_0076B884(Value: Boolean);
begin
  if Value then
    Sub_0076B808
  else
    Sub_0076B830;
end;

{ 0x76B894 }
function TXBaseControl.Sub_0076B894: Boolean;
begin
  Result := FProgressControl <> nil;
end;

{ 0x76B8A0 }
function TXBaseControl.Sub_0076B8A0: Byte;
begin
  if FProgressControl <> nil then
    Result := Byte(Ord(FProgressControl.Priority))
  else
    Result := Byte(Ord(tpHigher));
end;

{ 0x76B8B8 }
procedure TXBaseControl.Sub_0076B8B8(Value: Byte);
begin
  if FProgressControl <> nil then
    FProgressControl.Priority := TThreadPriority(Value);
end;

{ 0x76B8CC }
constructor TXBaseControl.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDelayFreeList := TPersistentObjectList.Create;
  FFreeList := TPersistentObjectList.Create;
  FStateQueue := TStringList.Create;
  FStateQueue.CaseSensitive := False;
  FLayer2B4 := TXGuiLayer(Sub_004C9EE4(TXGuiLayer));
  FLayer2B8 := TXGuiLayer(Sub_004C9EE4(TXGuiLayer));
  FLayer2B0 := TXGuiLayer(Sub_004C9EE4(TXGuiLayer));
  FLayer2B4.Events := [ceMouse];
  FLayer2B0.Events := [];
  FLayer2B8.Events := [];
  FLayer2B4.OnMouseEnter := Sub_0076DFB4;
  FLayer2B4.OnMouseLeave := Sub_0076E0CC;
  FMiniMap := nil;
  FStateMachine := nil;
  FStateOnCreateGUI := '';
  FStateOnDestroyGUI := '';
  FStateOnUpdateGUI := '';
  FStateOnPressGUI := '';
  FStateOnUnPressGUI := '';
  FStateOnClickGUI := '';
  FStateOnProgressGUI := '';
  FStateOnPressMiniMap := '';
  FStateOnResizeGUI := '';
  FStateOnMouseEnterGUI := '';
  FStateOnMouseLeaveGUI := '';
  FStateOnMouseMove := '';
  FStateOnMouseDown := '';
  FStateOnMouseUp := '';
  FStateOnClearSelection := '';
  FStateOnProcessSelection := '';
  FStateOnBeginSelection := '';
  FStateOnEndSelection := '';
  FStateOnCameraRotate := '';
  FStateOnCameraDistance := '';
  FStateOnCmdExecute := '';
  FStateOnBeforeCmdExecute := '';
  FStateOnBeforeSWallProcess := '';
  FStateOnKeyDown := '';
  FStateOnHintGUI := '';
  FStateOnChange := '';
  FStateOnLanChange := '';
  FStateOnGUIHookEvent := '';
  FStateOnBeforeLoadMap := '';
  FStateOnAfterLoadMap := '';
  FStateOnAfterFullLoadMap := '';
  FStateOnBeforeSaveMap := '';
  FStateOnAfterSaveMap := '';
  FProgressInterval := 1000;
  FProgressTime := 0;
  FProgressEnabled := False;
  FUpdateRequest := False;
  FShortcuts := TPersistentObjectList.Create;
  FLastKey := 0;
  FLastShift := [];
  FKeyRepeatDelay := 0.2;
  FKeyDoubleDelay := 0.5;
  FHintWaitDelay := 1.0;
  FKeyRepeatTime := 0;
  FDoubleTime := 0;
  FHintTime := 0;
  FHintElement := nil;
  FLastObject := nil;
  FClickCount := 0;
  FCameraControl := nil;
  FEventInfo := 0;
  FEventList := TPersistentObjectList.Create;
  FEventSender := nil;
  FDelayExecList := TPersistentObjectList.Create;
  FStateOnMouseWheel := '';
  FMouseWheelDelta := 0;
  FProgressControl := nil;
end;

{ 0x76BC54 }
destructor TXBaseControl.Destroy;
begin
  Sub_0076B830;
  Sub_0076FD10;
  Sub_007703D4;
  FreeAndNil(FShortcuts);
  FreeAndNil(FMiniMap);
  FreeAndNil(FLayer2B0);
  FreeAndNil(FLayer2B4);
  FreeAndNil(FLayer2B8);
  FFreeList.Sub_0089E1B4;
  FFreeList := nil;
  FDelayFreeList.Sub_0089E1B4;
  FDelayFreeList := nil;
  FreeAndNil(FStateQueue);
  FreeAndNil(FEventList);
  FDelayExecList.Sub_0089E1B4;
  FDelayExecList := nil;
  inherited Destroy;
end;

{ 0x76BD14: slot 73 }
function TXBaseControl.Sub_0086A8DC(Sender: TObject; Shift: TShiftState; X, Y: Integer): Boolean;
begin
  FPrevMouseX := FMouseX;
  FPrevMouseY := FMouseY;
  FMouseX := X;
  FMouseY := Y;
  if XGuiComboBox.Sub_005F486C <> nil then
  begin
    Result := XGuiComboBox.Sub_005F486C.Sub_0086A8DC(Sender, Shift, X, Y);
    if not Result then
      Result := inherited Sub_0086A8DC(Sender, Shift, X, Y);
  end
  else
    Result := inherited Sub_0086A8DC(Sender, Shift, X, Y);
  if Shift - [ssShift, ssAlt, ssCtrl] <> [] then
    FHintElement := nil;
  if (X <> FPrevMouseX) or (FPrevMouseY <> Y) then
    FHintTime := FHintWaitDelay;
  Sub_0076D08C;
end;

{ 0x76BDFC: slot 71 }
function TXBaseControl.Sub_0086A67C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
var
  O: TObject;
  HadCombo: Boolean;
begin
  FMouseButton := Button;
  O := FLastObject;
  if O is TXShortCutInfo then
    if TXShortCutInfo(O).FOptions * [ssLeft, ssRight, ssMiddle] <> [] then
    begin
      if Abs(FMouseDownPos.X - X) > 2 then
        FLastObject := nil;
      if Abs(FMouseDownPos.Y - Y) > 2 then
        FLastObject := nil;
    end;
  FMouseDownPos := Types.Point(X, Y);
  if XGuiComboBox.Sub_005F486C <> nil then
  begin
    HadCombo := True;
    Result := XGuiComboBox.Sub_005F486C.Sub_0086A67C(Sender, Button, Shift, X, Y);
    if Result then
      Exit;
  end
  else
    HadCombo := False;
  Result := inherited Sub_0086A67C(Sender, Button, Shift, X, Y);
  if HadCombo and (XGuiComboBox.Sub_005F486C <> nil) then
    if not Sub_00867F2C.Sub_00869704(XGuiComboBox.Sub_005F486C) then
      XGuiComboBox.Sub_005F486C.Sub_005F629C;
end;

{ 0x76BF2C: slot 72 }
function TXBaseControl.Sub_0086AA7C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState;
  X, Y: Integer): Boolean;
begin
  FMouseButton := Button;
  if XGuiComboBox.Sub_005F486C <> nil then
  begin
    Result := XGuiComboBox.Sub_005F486C.Sub_0086AA7C(Sender, Button, Shift, X, Y);
    if Result then
      Exit;
  end;
  Result := inherited Sub_0086AA7C(Sender, Button, Shift, X, Y);
end;

{ 0x76BF8C }
function TXBaseControl.Sub_0076BF8C(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
  const MousePos: TPoint): Boolean;
begin
  FMouseWheelDelta := WheelDelta;
  if (FStateOnMouseWheel <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.Sub_00863A38(FStateOnMouseWheel);
    Sub_0076C95C;
    Result := True;
  end
  else
    Result := False;
end;

{ 0x76BFE4 }
function TXBaseControl.Sub_0076BFE4(AObj: TOSWBaseSceneObject; Target: TObject): Boolean;
var
  I, N: Integer;
begin
  Result := False;
  N := AObj.Sub_004C9D90;
  for I := 0 to N - 1 do
  begin
    if AObj.Sub_004C9D70(I) = Target then
      Result := True
    else
      Result := Sub_0076BFE4(AObj.Sub_004C9D70(I), Target);
    if Result then
      Break;
  end;
end;

{ 0x76C044 }
function TXBaseControl.Sub_0076C044(Target: TObject): Boolean;
var
  I: Integer;
  O: TObject;
begin
  Result := False;
  for I := 0 to FFreeList.Count - 1 do
  begin
    if Target = FFreeList.List^[I] then
      Result := True
    else
      Result := Sub_0076BFE4(TOSWBaseSceneObject(FFreeList.List^[I]), Target);
    if Result then
      Break;
  end;
  if Result then
    Exit;
  for I := 0 to FDelayFreeList.Count - 1 do
  begin
    O := TDelayTimeFree(FDelayFreeList.List^[I]).FObject;
    if Target = O then
      Result := True
    else
      Result := Sub_0076BFE4(TOSWBaseSceneObject(O), Target);
    if Result then
      Break;
  end;
end;

{ 0x76C0D4: slot 12 DoProgress }
procedure TXBaseControl.Sub_00890850(const progressTime: TProgressTimes);
var
  RepeatKey, Changed: Boolean;
  Key, K2: Word;
  Ch: Char;
  I: Integer;
  It: TXShortCutInfo;
  Tmp: Single;
begin
  FScene.Sub_004CFEDC;
  if Sub_0076C044(FLastObject) then
    FLastObject := nil;
  FFreeList.Clean;
  Sub_00770C4C(progressTime);
  FScene.Sub_004CFEE0;
  Sub_00770DF4;
  if not ProjectRunning(FProject) then
    Exit;
  SetLayerSizes;
  if FNeedRecreate then
  begin
    Sub_0076CAC4;
    Sub_0076C9C0;
    Sub_0076CAF4;
    FNeedRecreate := False;
  end;
  RepeatKey := FKeyRepeatTime <= 0;
  if RepeatKey then
    FKeyRepeatTime := FKeyRepeatDelay;
  if (Sub_00867F24 <> nil) and (ceKeyPress in Sub_00867F24.Events) then
  begin
    Key := Word(TOSWKeyboard.Sub_005A2374(0));
    if Key > 0 then
    begin
      if Key < $20 then
      begin
        K2 := Word(TOSWKeyboard.Sub_005A2374($20));
        if K2 > 0 then
          Key := K2;
      end;
      Changed := False;
      if FLastKey <> Key then
      begin
        if FLastKey <> 0 then
          Sub_00867F24.Sub_0086A0D0(Self, FLastKey, FLastShift);
        Sub_00867F24.Sub_0086A04C(Self, Key, TOSWKeyboard.Sub_005A23AC);
        FKeyRepeatTime := FKeyRepeatDelay * 10;
        Changed := True;
      end;
      if Changed or RepeatKey then
      begin
        Sub_00867F24.Sub_0086A07C(Self, Key, TOSWKeyboard.Sub_005A23AC);
        Ch := TOSWKeyboard.Sub_005A2204(Key);
        if Ch <> #0 then
          Sub_00867F24.Sub_0086A0AC(Self, Ch);
      end;
      FLastKey := Key;
      FLastShift := TOSWKeyboard.Sub_005A23AC;
    end
    else if FLastKey <> 0 then
    begin
      Sub_00867F24.Sub_0086A0D0(Self, FLastKey, FLastShift);
      FLastKey := 0;
    end;
    if RepeatKey then
      for I := FShortcuts.Count - 1 downto 0 do
      begin
        It := TXShortCutInfo(FShortcuts.List^[I]);
        if (It.FPressType = spiRepeat) and It.FPressed and It.FIgnoreFocus then
          Sub_0076D678(It);
      end;
  end
  else if RepeatKey then
  begin
    if FStateOnKeyDown <> '' then
    begin
      Key := 1;
      repeat
        if TOSWKeyboard.Sub_005A22A4(Key) then
        begin
          K2 := Key;
          Sub_0076E990(K2, TOSWKeyboard.Sub_005A23AC);
        end;
        Inc(Key);
      until Key = $100;
    end;
    for I := FShortcuts.Count - 1 downto 0 do
    begin
      It := TXShortCutInfo(FShortcuts.List^[I]);
      if (It.FPressType = spiRepeat) and It.FPressed then
        Sub_0076D678(It);
    end;
  end;
  FKeyRepeatTime := FKeyRepeatTime - progressTime.deltaTime;
  FDoubleTime := FDoubleTime - progressTime.deltaTime;
  if FDoubleTime < 0 then
  begin
    FDoubleTime := 0;
    FLastObject := nil;
    FClickCount := 0;
  end;
  FHintTime := FHintTime - progressTime.deltaTime;
  if FHintTime < 0 then
  begin
    FHintTime := 0;
    Sub_0076D0BC;
  end;
  if FUpdateRequest then
    Sub_0076C95C;
  Sub_007711AC(progressTime);
  if FProgressEnabled and (FProgressInterval > 0) and FVisible then
  begin
    FProgressTime := progressTime.deltaTime * 1000 / FProgressInterval + FProgressTime;
    if FProgressTime > 1 then
      if not Sub_0076B894 then
      begin
        Tmp := Frac(FProgressTime);
        Sub_0076CCD4;
        FProgressTime := Tmp;
      end;
  end;
  inherited Sub_00890850(progressTime);
  FPrevMouseX := FMouseX;
  FPrevMouseY := FMouseY;
end;

{ 0x76C5C4: slot 38 DoRender }
procedure TXBaseControl.Sub_004CBF58(var rci: TRenderContextInfo; ARenderSelf, ARenderChildren: Boolean);
begin
  SetLayerSizes;
  inherited Sub_004CBF58(rci, ARenderSelf, ARenderChildren);
  if XGuiComboBox.Sub_005F486C <> nil then
    XGuiComboBox.Sub_005F486C.Sub_005F639C(rci);
end;

{ 0x76C6B4: slot 30 DeleteChildren (keeps the three layers and the mini map) }
procedure TXBaseControl.Sub_004C9A64;
var
  I: Integer;
  C: TOSWBaseSceneObject;
begin
  FLastObject := nil;
  FCameraControl := nil;
  for I := Sub_004C9D90 - 1 downto 0 do
  begin
    C := Sub_004C9D70(I);
    if (C <> FLayer2B0) and (C <> FLayer2B4) and (C <> FLayer2B8) and (C <> FMiniMap) then
      C.Free;
  end;
end;

{ 0x76C710 }
procedure TXBaseControl.Sub_0076C710;
begin
  if ProjectRunning(FProject) then
    FNeedRecreate := True;
end;

{ 0x76C728 }
procedure TXBaseControl.Sub_0076C728(AObj: TOSWBaseSceneObject);
var
  I: Integer;
  C: TOSWBaseSceneObject;
  FI: TXFontItem;
  WI: TXWideFontItem;
begin
  if AObj = nil then
    AObj := Self;
  for I := AObj.Sub_004C9D90 - 1 downto 0 do
  begin
    C := AObj.Sub_004C9D70(I);
    if C is TOSWBaseGuiTextControl then
    begin
      FI := Fonts.Sub_005A4734(TOSWBaseGuiTextControl(C).FontName);
      if FI <> nil then
        TOSWBaseGuiTextControl(C).Sub_0086BF38(FI.Font)
      else
      begin
        TOSWBaseGuiTextControl(C).Sub_0086BF38(nil);
        WI := WideFonts.Sub_005A566C(TOSWBaseGuiTextControl(C).FontName);
        if WI <> nil then
          TOSWBaseGuiTextControl(C).Sub_0086BF40(WI.GetFont)
        else
          TOSWBaseGuiTextControl(C).Sub_0086BF40(nil);
      end;
    end;
    Sub_0076C728(C);
  end;
end;

procedure TXBaseControl.Sub_0076C728(Dummy: Boolean);
begin
  Sub_0076C728(TOSWBaseSceneObject(nil));
end;

{ 0x76C7F0 }
function TXBaseControl.Sub_0076C7F0(X, Y: Integer): Boolean;
var
  MM: TXMiniMap;
  A: Single;
begin
  Result := False;
  MM := FMiniMap;
  if (MM = nil) or not MM.FVisible then
    Exit;
  A := MM.GetAlignX;
  if X < A - Round(MM.Width / 2) then
    Exit;
  A := FMiniMap.GetAlignX;
  if X > A - Round(FMiniMap.Width / 2) + FMiniMap.Width then
    Exit;
  A := FMiniMap.GetAlignY;
  if Y < A - Round(FMiniMap.Height / 2) then
    Exit;
  A := FMiniMap.GetAlignY;
  if Y > A - Round(FMiniMap.Height / 2) + FMiniMap.Height then
    Exit;
  Result := True;
end;

{ 0x76C95C }
procedure TXBaseControl.Sub_0076C95C;
begin
  FScene.Sub_004CFEDC;
  if FStateMachine <> nil then
  begin
    FStateMachine.FField0842 := Self;
    FStateMachine.Sub_00863984;
  end;
  FUpdateRequest := False;
  FScene.Sub_004CFEE0;
end;

{ 0x76C98C }
procedure TXBaseControl.Sub_0076C98C(Index: Integer);
var
  Old: Integer;
begin
  if FStateMachine = nil then
    Exit;
  Old := FStateMachine.FField0198;
  FStateMachine.Sub_00863A54(Index);
  FStateMachine.FField0842 := Self;
  FStateMachine.Sub_00863984;
  FStateMachine.Sub_00863AF4(Old);
end;

{ 0x76C9C0 }
procedure TXBaseControl.Sub_0076C9C0;
begin
  SetLayerSizes;
  FHintElement := nil;
  FLastObject := nil;
  FClickCount := 0;
  FCameraControl := nil;
  ExecState(FStateOnCreateGUI);
end;

procedure TXBaseControl.Sub_0076CAC4; begin ExecState(FStateOnDestroyGUI); end;        { 0x76CAC4 }
procedure TXBaseControl.Sub_0076CAF4; begin ExecState(FStateOnUpdateGUI); end;         { 0x76CAF4 }
procedure TXBaseControl.Sub_0076CB24; begin ExecState(FStateOnPressGUI); end;          { 0x76CB24 }
procedure TXBaseControl.Sub_0076CB54; begin ExecState(FStateOnGUIHookEvent); end;      { 0x76CB54 }
procedure TXBaseControl.Sub_0076CB84; begin ExecState(FStateOnBeforeLoadMap); end;     { 0x76CB84 }
procedure TXBaseControl.Sub_0076CBB4; begin ExecState(FStateOnAfterLoadMap); end;      { 0x76CBB4 }
procedure TXBaseControl.Sub_0076CBE4; begin ExecState(FStateOnAfterFullLoadMap); end;  { 0x76CBE4 }
procedure TXBaseControl.Sub_0076CC14; begin ExecState(FStateOnBeforeSaveMap); end;     { 0x76CC14 }
procedure TXBaseControl.Sub_0076CC44; begin ExecState(FStateOnAfterSaveMap); end;      { 0x76CC44 }
procedure TXBaseControl.Sub_0076CC74; begin ExecState(FStateOnUnPressGUI); end;        { 0x76CC74 }
procedure TXBaseControl.Sub_0076CCA4; begin ExecState(FStateOnClickGUI); end;          { 0x76CCA4 }
procedure TXBaseControl.Sub_0076CCD4; begin ExecState(FStateOnProgressGUI); end;       { 0x76CCD4 }
procedure TXBaseControl.Sub_0076D02C; begin ExecState(FStateOnMouseEnterGUI); end;     { 0x76D02C }
procedure TXBaseControl.Sub_0076D05C; begin ExecState(FStateOnMouseLeaveGUI); end;     { 0x76D05C }
procedure TXBaseControl.Sub_0076D08C; begin ExecState(FStateOnMouseMove); end;         { 0x76D08C }
procedure TXBaseControl.Sub_0076D1A0; begin ExecState(FStateOnChange); end;            { 0x76D1A0 }
procedure TXBaseControl.Sub_0076FECC; begin ExecState(FStateOnClearSelection); end;    { 0x76FECC }
procedure TXBaseControl.Sub_0076FEFC; begin ExecState(FStateOnBeginSelection); end;    { 0x76FEFC }
procedure TXBaseControl.Sub_0076FF2C; begin ExecState(FStateOnEndSelection); end;      { 0x76FF2C }
procedure TXBaseControl.Sub_007700A0; begin ExecState(FStateOnBeforeSWallProcess); end; { 0x7700A0 }
procedure TXBaseControl.Sub_00770160; begin ExecState(FStateOnCameraRotate); end;      { 0x770160 }
procedure TXBaseControl.Sub_00770190; begin ExecState(FStateOnCameraDistance); end;    { 0x770190 }
procedure TXBaseControl.Sub_007701C0; begin ExecState(FStateOnKeyDown); end;           { 0x7701C0 }

{ 0x76CD04 }
procedure TXBaseControl.Sub_0076CD04(Press: Integer; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FStateOnPressMiniMap = '') or (FStateMachine = nil) then
    Exit;
  FLastObject := nil;
  FClickCount := 0;
  FStateMachine.Sub_00863FD0('x', IntToStr(X));
  FStateMachine.Sub_00863FD0('y', IntToStr(Y));
  if ssDouble in Shift then
    FStateMachine.Sub_00863FD0('Double', '1')
  else
    FStateMachine.Sub_00863FD0('Double', '0');
  if Press < 0 then
    FStateMachine.Sub_00863FD0('Press', 'd')
  else if Press > 0 then
    FStateMachine.Sub_00863FD0('Press', 'u')
  else
    FStateMachine.Sub_00863FD0('Press', 'r');
  case Button of
    gmbLeft: FStateMachine.Sub_00863FD0('key', 'LButton');
    gmbRight: FStateMachine.Sub_00863FD0('key', 'RButton');
    gmbMiddle: FStateMachine.Sub_00863FD0('key', 'MButton');
  end;
  FStateMachine.Sub_00863A38(FStateOnPressMiniMap);
  Sub_0076C95C;
end;

{ 0x76CF48 }
procedure TXBaseControl.Sub_0076CF48;
begin
  SetLayerSizes;
  ExecState(FStateOnResizeGUI);
end;

{ 0x76D0BC }
procedure TXBaseControl.Sub_0076D0BC;
begin
  if FHintElement = nil then
    Exit;
  if (FStateOnHintGUI <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(FHintElement));
    FStateMachine.Sub_00863FD0('tag', IntToStr(FHintElement.Tag));
    FStateMachine.Sub_00863A38(FStateOnHintGUI);
    Sub_0076C95C;
  end;
  FHintElement := nil;
end;

{ ---- LAN events (0x76D1D0..0x76D624): XDScriptLan.Var_009048F0 = the LAN event, Var_009048F4 = its id ---- }

{ 0x76D1D0 }
procedure TXBaseControl.Sub_0076D1D0(Sender: TObject);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F0 := 9;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ the client form 0x76D208 / 0x76D28C / 0x76D310 / 0x76D394 / 0x76D418 }
procedure LanClientEvent(B: TXBaseControl; Client: TObject; Info: Byte);
begin
  if (B.FStateOnLanChange = '') or (B.FStateMachine = nil) then
    Exit;
  if Client = nil then
    B.FStateMachine.Sub_00863FD0('tag', '0')
  else
    B.FStateMachine.Sub_008640F4('tag', TXLanClientInfoBase(Client).FID);
  XDScriptLan.Var_009048F0 := Info;
  B.FStateMachine.Sub_00863A38(B.FStateOnLanChange);
  B.Sub_0076C95C;
end;

procedure TXBaseControl.Sub_0076D208(Sender, Client: TObject); begin LanClientEvent(Self, Client, 7); end;
procedure TXBaseControl.Sub_0076D28C(Sender, Client: TObject); begin LanClientEvent(Self, Client, 6); end;
procedure TXBaseControl.Sub_0076D310(Sender, Client: TObject); begin LanClientEvent(Self, Client, 5); end;
procedure TXBaseControl.Sub_0076D394(Sender, Client: TObject); begin LanClientEvent(Self, Client, 4); end;
procedure TXBaseControl.Sub_0076D418(Sender, Client: TObject); begin LanClientEvent(Self, Client, 3); end;

{ 0x76D49C }
procedure TXBaseControl.Sub_0076D49C(Sender: TObject; Id: Integer);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F0 := 2;
  FStateMachine.Sub_00863FD0('tag', IntToStr(Id));
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ 0x76D534 }
procedure TXBaseControl.Sub_0076D534(Sender: TObject);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F0 := 1;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ 0x76D56C }
procedure TXBaseControl.Sub_0076D56C(Sender: TObject; Info: Byte);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F0 := Info;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ 0x76D5A8 }
procedure TXBaseControl.Sub_0076D5A8(Sender: TObject; Id: Integer);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F4 := Id;
  XDScriptLan.Var_009048F0 := $27;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ 0x76D5EC }
procedure TXBaseControl.Sub_0076D5EC(Sender: TObject);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  XDScriptLan.Var_009048F0 := $28;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ 0x76D624 }
procedure TXBaseControl.Sub_0076D624(Sender, Client: TObject);
begin
  if (FStateOnLanChange = '') or (FStateMachine = nil) then
    Exit;
  if Client = nil then
    XDScriptLan.Var_009048F4 := 0
  else
    XDScriptLan.Var_009048F4 := TXLanClientInfoBase(Client).FID;
  XDScriptLan.Var_009048F0 := $29;
  FStateMachine.Sub_00863A38(FStateOnLanChange);
  Sub_0076C95C;
end;

{ ---- element events ---- }

{ 0x76D678 }
procedure TXBaseControl.Sub_0076D678(Item: TXShortCutInfo);
begin
  if FStateMachine = nil then
    Exit;
  case Item.FPressType of
    spiDown:
      begin
        Sub_00770690(Item);
        FStateMachine.Sub_00863FD0('Press', 'd');
      end;
    spiRepeat: FStateMachine.Sub_00863FD0('Press', 'r');
  else
    FStateMachine.Sub_00863FD0('Press', 'u');
  end;
  if Sub_007706BC(Item) and (FClickCount > 0) then
    FStateMachine.Sub_00863FD0('Double', '1')
  else
    FStateMachine.Sub_00863FD0('Double', '0');
  FStateMachine.Sub_00863FD0('tag', IntToStr(Item.FTag));
  FStateMachine.Sub_00863FD0('Status', 'shortcut');
  FStateMachine.Sub_00863FD0('name', Item.FName);
  FStateMachine.Sub_00863FD0('key', Item.FShortcut);
  FStateMachine.Sub_00863A38(Item.FState);
  Sub_0076C95C;
end;

procedure SetMouseKey(B: TXBaseControl);
begin
  case B.FMouseButton of
    gmbLeft: B.FStateMachine.Sub_00863FD0('key', 'LButton');
    gmbRight: B.FStateMachine.Sub_00863FD0('key', 'RButton');
    gmbMiddle: B.FStateMachine.Sub_00863FD0('key', 'MButton');
  end;
end;

{ runs the state of the element's tab order (TOSWBaseGuiControl +180) if it is set }
function RunTabOrderState(B: TXBaseControl; C: TOSWBaseGuiControl): Boolean;
begin
  Result := C.TabOrder >= 0;
  if Result then
  begin
    B.FStateMachine.Sub_00863A54(C.TabOrder);
    B.Sub_0076C95C;
  end;
end;

{ 0x76D868: button up }
procedure TXBaseControl.Sub_0076D868(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(2, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'button');
  FStateMachine.Sub_00863FD0('Press', 'u');
  if Sub_007706BC(Sender) and (FClickCount > 1) then
    FStateMachine.Sub_00863FD0('Double', '1')
  else
    FStateMachine.Sub_00863FD0('Double', '0');
  SetMouseKey(Self);
  if not RunTabOrderState(Self, C) then
    Sub_0076CC74;
  Sub_00770EB4;
end;

{ 0x76DACC: button down }
procedure TXBaseControl.Sub_0076DACC(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(1, C);
  Sub_00770690(Sender);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'button');
  FStateMachine.Sub_00863FD0('Press', 'd');
  if Sub_007706BC(Sender) and (FClickCount > 0) then
    FStateMachine.Sub_00863FD0('Double', '1')
  else
    FStateMachine.Sub_00863FD0('Double', '0');
  SetMouseKey(Self);
  if not RunTabOrderState(Self, C) then
    Sub_0076CB24;
  Sub_00770EB4;
end;

{ 0x76DD38: button click }
procedure TXBaseControl.Sub_0076DD38(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(3, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'button');
  FStateMachine.Sub_00863FD0('Press', 'c');
  if Sub_007706BC(Sender) and (FClickCount > 0) then
    FStateMachine.Sub_00863FD0('Double', '1')
  else
    FStateMachine.Sub_00863FD0('Double', '0');
  SetMouseKey(Self);
  if not RunTabOrderState(Self, C) then
    Sub_0076CCA4;
  Sub_00770EB4;
end;

{ 0x76DF9C: mouse down of a plain element }
procedure TXBaseControl.Sub_0076DF9C(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0076DACC(Sender);
end;

{ 0x76DFA8: mouse up of a plain element }
procedure TXBaseControl.Sub_0076DFA8(Sender: TObject; Button: TOSWGuiMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  Sub_0076D868(Sender);
end;

{ 0x76DFB4 }
procedure TXBaseControl.Sub_0076DFB4(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(4, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'mouseenter');
  Sub_0076D02C;
  FHintElement := C;
  Sub_00770EB4;
end;

{ 0x76E0CC }
procedure TXBaseControl.Sub_0076E0CC(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(5, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'mouseleave');
  Sub_0076D05C;
  Sub_00770EB4;
end;

{ 0x76E1E0 }
procedure TXBaseControl.Sub_0076E1E0(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(10, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'select');
  if not RunTabOrderState(Self, C) then
    Sub_0076D1A0;
  Sub_00770EB4;
end;

{ the fade form 0x76E318 / 0x76E470 / 0x76E5C8 (no event info) }
procedure FadeEvent(B: TXBaseControl; Sender: TObject; const Press: AnsiString);
var
  C: TOSWBaseGuiControl;
begin
  if not (Sender is TOSWBaseGuiControl) or (B.FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  B.FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  B.FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  B.FStateMachine.Sub_00863FD0('Status', 'fade');
  B.FStateMachine.Sub_00863FD0('Press', Press);
  if not RunTabOrderState(B, C) then
    B.Sub_0076D1A0;
end;

procedure TXBaseControl.Sub_0076E318(Sender: TObject); begin FadeEvent(Self, Sender, 'in'); end;
procedure TXBaseControl.Sub_0076E470(Sender: TObject); begin FadeEvent(Self, Sender, 'out'); end;
procedure TXBaseControl.Sub_0076E5C8(Sender: TObject); begin FadeEvent(Self, Sender, 'freeze'); end;

{ 0x76E724 }
procedure TXBaseControl.Sub_0076E724(Sender: TObject);
var
  C: TOSWBaseGuiControl;
begin
  { the game checks the scroll bar class here (class reference 0x5A7CC0), not the plain control class }
  if not (Sender is TXGuiScroll) or (FStateMachine = nil) then
    Exit;
  C := TOSWBaseGuiControl(Sender);
  Sub_00770E7C(11, C);
  FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
  FStateMachine.Sub_00863FD0('tag', IntToStr(C.Tag));
  FStateMachine.Sub_00863FD0('Status', 'scroll');
  Sub_00770690(nil);
  if not RunTabOrderState(Self, C) then
    Sub_0076D1A0;
  Sub_00770EB4;
end;

{ the key form 0x76E864 / 0x76E990 / 0x76EABC }
procedure KeyEvent(B: TXBaseControl; Key: Word; Info: Byte; const Press: AnsiString);
begin
  if (B.FStateOnKeyDown = '') or (B.FStateMachine = nil) then
    Exit;
  B.Sub_00770E7C(Info, nil);
  B.FStateMachine.Sub_00863FD0('ElementHandle', '0');
  B.FStateMachine.Sub_00863FD0('tag', IntToStr(Key));
  B.FStateMachine.Sub_00863FD0('Status', 'key');
  B.FStateMachine.Sub_00863FD0('Press', Press);
  B.Sub_007701C0;
  B.Sub_00770EB4;
end;

procedure TXBaseControl.Sub_0076E864(var Key: Word; Shift: TShiftState); begin KeyEvent(Self, Key, 7, 'd'); end;
procedure TXBaseControl.Sub_0076E990(var Key: Word; Shift: TShiftState); begin KeyEvent(Self, Key, 9, 'r'); end;
procedure TXBaseControl.Sub_0076EABC(var Key: Word; Shift: TShiftState); begin KeyEvent(Self, Key, 8, 'u'); end;

{ ---- GUI file ---- }

{ 0x76EBE8 }
procedure TXBaseControl.Sub_0076EBE8(const FileName: AnsiString);
var
  S: TStream;
  T: AnsiString;
begin
  if not OSWApplicationFileIO.Sub_004C3618(FileName) then
    Exit;
  S := OSWApplicationFileIO.Sub_004C32FC(FileName, $20, False);
  try
    Sub_0076EC94(S);
    ValueReader.Sub_00846924(FileName, T);
    FGuiFileName := T;
  finally
    S.Free;
  end;
end;

{ 0x76EC94 }
procedure TXBaseControl.Sub_0076EC94(Stream: TStream);
var
  P: TOSWParserEx;
  N: TOSWParserStruct;
begin
  if Stream = nil then
    Exit;
  P := TOSWParserEx.Create;
  if P.Sub_0089917C(Stream) then
  begin
    N := P.Sub_008990A4(0);
    if N <> nil then
    begin
      Sub_0076B7F4(N.Sub_00896BAC('StateMachineFileName', Sub_0076B7CC));
      FStateOnCreateGUI := N.Sub_00896BAC('StateCreateGUI', FStateOnCreateGUI);
      FStateOnDestroyGUI := N.Sub_00896BAC('StateDestroyGUI', FStateOnDestroyGUI);
      FStateOnUpdateGUI := N.Sub_00896BAC('StateUpdateGUI', FStateOnUpdateGUI);
      FStateOnPressGUI := N.Sub_00896BAC('StateOnPressGUI', FStateOnPressGUI);
      FStateOnUnPressGUI := N.Sub_00896BAC('StateOnUnPressGUI', FStateOnUnPressGUI);
      FStateOnClickGUI := N.Sub_00896BAC('StateOnClickGUI', FStateOnClickGUI);
      FStateOnMouseEnterGUI := N.Sub_00896BAC('StateOnMouseEnterGUI', FStateOnMouseEnterGUI);
      FStateOnMouseLeaveGUI := N.Sub_00896BAC('StateOnMouseLeaveGUI', FStateOnMouseLeaveGUI);
      FStateOnMouseMove := N.Sub_00896BAC('StateOnMouseMove', FStateOnMouseMove);
      FStateOnMouseDown := N.Sub_00896BAC('StateOnMouseDown', FStateOnMouseDown);
      FStateOnMouseUp := N.Sub_00896BAC('StateOnMouseUp', FStateOnMouseUp);
      FStateOnClearSelection := N.Sub_00896BAC('StateOnClearSelection', FStateOnClearSelection);
      FStateOnProcessSelection := N.Sub_00896BAC('StateOnProcessSelection', FStateOnProcessSelection);
      FStateOnBeginSelection := N.Sub_00896BAC('StateOnBeginSelection', FStateOnBeginSelection);
      FStateOnEndSelection := N.Sub_00896BAC('StateOnEndSelection', FStateOnEndSelection);
      FStateOnCameraRotate := N.Sub_00896BAC('StateOnCameraRotate', FStateOnCameraRotate);
      FStateOnCameraDistance := N.Sub_00896BAC('StateOnCameraDistance', FStateOnCameraDistance);
      FStateOnCmdExecute := N.Sub_00896BAC('StateOnCmdExecute', FStateOnCmdExecute);
      FStateOnBeforeCmdExecute := N.Sub_00896BAC('StateOnBeforeCmdExecute', FStateOnBeforeCmdExecute);
      FStateOnBeforeSWallProcess := N.Sub_00896BAC('StateOnBeforeSWallProcess', FStateOnBeforeSWallProcess);
      FStateOnProgressGUI := N.Sub_00896BAC('StateProgressGUI', FStateOnProgressGUI);
      FStateOnPressMiniMap := N.Sub_00896BAC('StateOnPressMiniMap', FStateOnPressMiniMap);
      FStateOnResizeGUI := N.Sub_00896BAC('StateResizeGUI', FStateOnResizeGUI);
      FStateOnKeyDown := N.Sub_00896BAC('StateOnKeyDown', FStateOnKeyDown);
      FStateOnHintGUI := N.Sub_00896BAC('StateOnHintGUI', FStateOnHintGUI);
      FStateOnChange := N.Sub_00896BAC('StateOnChange', FStateOnChange);
      FStateOnLanChange := N.Sub_00896BAC('StateOnLanChange', FStateOnLanChange);
      FStateOnGUIHookEvent := N.Sub_00896BAC('StateOnGUIHookEvent', FStateOnGUIHookEvent);
      FStateOnBeforeLoadMap := N.Sub_00896BAC('StateOnBeforeLoadMap', FStateOnBeforeLoadMap);
      FStateOnAfterLoadMap := N.Sub_00896BAC('StateOnAfterLoadMap', FStateOnAfterLoadMap);
      FStateOnAfterFullLoadMap := N.Sub_00896BAC('StateOnAfterFullLoadMap', FStateOnAfterFullLoadMap);
      FStateOnBeforeSaveMap := N.Sub_00896BAC('StateOnBeforeSaveMap', FStateOnBeforeSaveMap);
      FStateOnAfterSaveMap := N.Sub_00896BAC('StateOnAfterSaveMap', FStateOnAfterSaveMap);
      FProgressInterval := N.Sub_00896A8C('ProgressInterval', 1000);
      FProgressTime := N.Sub_00896A8C('ProgressDeltaTime', 0);
      FProgressEnabled := N.Sub_008967B4('ProgressEnabled', FProgressEnabled);
      FCursor := 0;
      DefaultCursorIndex := N.Sub_00896A8C('DefaultCursorIndex', 0);
      FKeyRepeatDelay := N.Sub_00896B1C('KeyRepeatDelay', FKeyRepeatDelay);
      FKeyDoubleDelay := N.Sub_00896B1C('KeyDoubleDelay', FKeyDoubleDelay);
      FHintWaitDelay := N.Sub_00896B1C('HintWaitDelay', FHintWaitDelay);
      FStateOnMouseWheel := N.Sub_00896BAC('StateOnMouseWheel', FStateOnMouseWheel);
    end;
  end;
  P.Free;
end;

{ 0x76F784: load from the map stream (the GUI file name, 8 reserved bytes) }
procedure TXBaseControl.Sub_0076F784(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  Sub_0076CB84;
  Sub_0076EBE8(ValueReader.Sub_00846A44(Stream));
  Stream.Seek(Int64(8), soCurrent);
  Sub_0076CBB4;
end;

{ 0x76F7F4: save to the map stream }
procedure TXBaseControl.Sub_0076F7F4(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  Sub_0076CC14;
  ValueReader.Sub_00846A88(Stream, FGuiFileName);
  OSWApplicationFileIO.Sub_004C31D4(Stream, 8);
  Sub_0076CC44;
end;

{ ---- elements ---- }

{ 0x76F828: a command button (Cmd is the TXCmd of the game manager) }
procedure TXBaseControl.Sub_0076F828(Button: TOSWBaseGuiControl; Cmd: TObject);
var
  B: TXButton;
begin
  if (Button = nil) or (Cmd = nil) then
    Exit;
  Buttons.Sub_0057E844(Button, TXCmd(Cmd).FButtonName);
  B := TXButton(Button);
  B.FOnButtonUp := nil;
  B.FOnButtonDown := nil;
  B.FOnButtonClick := nil;
  B.OnMouseEnter := Sub_0076DFB4;
  B.OnMouseLeave := Sub_0076E0CC;
  B.OnMouseMove := nil;
  B.OnMouseDown := nil;
  B.OnMouseUp := nil;
  B.GuiName := TXCmd(Cmd).FButtonName;
  B.Tag := 0;
  B.TabOrder := -1;
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  if TGuiAccess(B).FCursor < 1 then
    TGuiAccess(B).FCursor := DefaultCursorIndex;
  {$POP}
end;

{ 0x76F8FC }
function TXBaseControl.Sub_0076F8FC(const StyleName, ElementName: AnsiString; Tag: Integer): TOSWBaseSceneObject;
begin
  Result := Sub_0076F918(StyleName, ElementName, Tag, FLayer2B0);
end;

{ 0x76F918 }
function TXBaseControl.Sub_0076F918(const StyleName, ElementName: AnsiString; Tag: Integer;
  Owner: TOSWBaseSceneObject): TOSWBaseSceneObject;
var
  B: TXButton;
begin
  if (Buttons = nil) or (Owner = nil) then
    Exit(nil);
  B := TXButton(Buttons.Sub_0057E75C(Owner, StyleName));
  B.FOnButtonUp := Sub_0076D868;
  B.FOnButtonDown := Sub_0076DACC;
  B.FOnButtonClick := Sub_0076DD38;
  B.OnMouseEnter := Sub_0076DFB4;
  B.OnMouseLeave := Sub_0076E0CC;
  B.GuiName := ElementName;
  B.OnFadeInEnd := Sub_0076E318;
  B.OnFadeOutEnd := Sub_0076E470;
  B.OnFreezeEnd := Sub_0076E5C8;
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  if TGuiAccess(B).FCursor < 1 then
    TGuiAccess(B).FCursor := DefaultCursorIndex;
  {$POP}
  B.Tag := Tag;
  Result := B;
end;

{ 0x76F9FC }
function TXBaseControl.Sub_0076F9FC(const ElementName, ClassName: AnsiString; Tag: Integer): TOSWBaseSceneObject;
begin
  Result := Sub_0076FA18(ElementName, ClassName, Tag, FLayer2B0);
end;

{ 0x76FA18 }
function TXBaseControl.Sub_0076FA18(const ElementName, ClassName: AnsiString; Tag: Integer;
  Owner: TOSWBaseSceneObject): TOSWBaseSceneObject;
var
  C: TClass;
  O: TOSWBaseSceneObject;
  G: TOSWBaseGuiControl;
begin
  Result := nil;
  if Owner = nil then
    Exit;
  C := OSWGui.Sub_00867F78(ClassName);
  if C = nil then
    Exit;
  FScene.Sub_004CFEDC;
  O := Owner.Sub_004C9EE4(TOSWSceneObjectClass(C));
  G := TOSWBaseGuiControl(O);
  if O is TXButton then
  begin
    TXButton(O).FOnButtonUp := Sub_0076D868;
    TXButton(O).FOnButtonDown := Sub_0076DACC;
    TXButton(O).FOnButtonClick := Sub_0076DD38;
  end
  else if O is TXGuiLayer then
  begin
    TXGuiLayer(O).Buttons := Buttons;
    TXGuiLayer(O).Fonts := Fonts;
    TXGuiLayer(O).WideFonts := WideFonts;
    G.OnMouseUp := Sub_0076DFA8;
    G.OnMouseDown := Sub_0076DF9C;
  end
  else if O is TXGuiScroll then
    TXGuiScroll(O).FOnChange := Sub_0076E724
  else if O is TXGuiListBox then
    TXGuiListBox(O).FOnChange := Sub_0076E1E0
  else if O is TXGuiComboBox then
    TXGuiComboBox(O).FOnChange := Sub_0076E1E0
  else if O is TXGuiPageControl then
    TXGuiPageControl(O).OnChangePage := Sub_0076E1E0
  else
  begin
    G.OnMouseUp := Sub_0076DFA8;
    G.OnMouseDown := Sub_0076DF9C;
  end;
  if O is TOSWImageGuiControl then
  begin
    TOSWImageGuiControl(O).Sub_0086C830(Buttons.Material.MaterialLibrary);
    TOSWImageGuiControl(O).OnFadeInEnd := Sub_0076E318;
    TOSWImageGuiControl(O).OnFadeOutEnd := Sub_0076E470;
    TOSWImageGuiControl(O).OnFreezeEnd := Sub_0076E5C8;
  end
  else if O is TXGuiBackground then
    TXGuiBackground(O).Sub_005F7478(Buttons.Material.MaterialLibrary);
  G.OnMouseEnter := Sub_0076DFB4;
  G.OnMouseLeave := Sub_0076E0CC;
  G.GuiName := ElementName;
  {$PUSH}{$OBJECTCHECKS OFF} { access class: unchecked cast as in the original (-CR) }
  if TGuiAccess(G).FCursor < 1 then
    TGuiAccess(G).FCursor := DefaultCursorIndex;
  {$POP}
  G.Tag := Tag;
  FScene.Sub_004CFEE0;
  Result := O;
end;

{ 0x76FC88 }
function TXBaseControl.Sub_0076FC88(Parent: TOSWBaseSceneObject; const StyleName: AnsiString): TOSWBaseSceneObject;
begin
  Result := nil;
  if (Buttons = nil) or (Parent = nil) then
    Exit;
  FScene.Sub_004CFEDC;
  Result := Buttons.Sub_0057E75C(Parent, StyleName);
  TXButton(Parent).Sub_0057EF34(TXButton(Result));
  FScene.Sub_004CFEE0;
end;

{ 0x76FD10 }
procedure TXBaseControl.Sub_0076FD10;
begin
  FScene.Sub_004CFEDC;
  FLayer2B0.Sub_004C9A64;
  FLayer2B4.Sub_004C9A64;
  FLayer2B8.Sub_004C9A64;
  Sub_004C9A64;
  FScene.Sub_004CFEE0;
end;

{ 0x76FD50 }
procedure TXBaseControl.Sub_0076FD50;

  procedure FreeChildren(L: TOSWBaseSceneObject);
  var
    I: Integer;
  begin
    for I := L.Sub_004C9D90 - 1 downto 0 do
      if L.Sub_004C9D70(I) is TOSWBaseGuiControl then
        Sub_00770BB8(L.Sub_004C9D70(I));
  end;

begin
  FreeChildren(FLayer2B0);
  FreeChildren(FLayer2B4);
  FreeChildren(FLayer2B8);
  FreeChildren(Self);
end;

{ 0x76FE78 }
function TXBaseControl.Sub_0076FE78: TObject;
begin
  Result := OSWGui.Sub_00867F2C;
  if (Result = Self) or (Result = FLayer2B0) or (Result = FLayer2B4) or (Result = FLayer2B8) then
    Result := nil;
end;

{ 0x76FEA0 }
function TXBaseControl.Sub_0076FEA0: TObject;
begin
  Result := Sub_0086A5FC(FMouseX, FMouseY);
end;

{ 0x76FEB4 }
function TXBaseControl.Sub_0076FEB4: TObject;
begin
  OSWGui.Sub_00867F34(TOSWBaseGuiControl(Sub_0076FEA0));
  Result := OSWGui.Sub_00867F2C;
end;

{ 0x76FF5C }
procedure TXBaseControl.Sub_0076FF5C(Item: TCollectionItem);
begin
  if (FStateOnCmdExecute = '') or (FStateMachine = nil) then
    Exit;
  FStateMachine.Sub_00863FD0('tag', IntToStr(Item.Index));
  FStateMachine.Sub_00863A38(FStateOnCmdExecute);
  Sub_0076C95C;
end;

{ 0x76FFF0: the script may clear XDScriptMisc.Var_009044CC to cancel the command }
function TXBaseControl.Sub_0076FFF0(Item: TCollectionItem): Boolean;
begin
  if (FStateOnBeforeCmdExecute = '') or (FStateMachine = nil) then
    Exit(True);
  XDScriptMisc.Var_009044CC := 1;
  FStateMachine.Sub_00863FD0('tag', IntToStr(Item.Index));
  FStateMachine.Sub_00863A38(FStateOnBeforeCmdExecute);
  Sub_0076C95C;
  Result := XDScriptMisc.Var_009044CC <> 0;
end;

{ 0x7700D0 }
procedure TXBaseControl.Sub_007700D0(Dot: Boolean);
begin
  if (FStateOnProcessSelection = '') or (FStateMachine = nil) then
    Exit;
  if Dot then
    FStateMachine.Sub_00863FD0('Status', 'dot')
  else
    FStateMachine.Sub_00863FD0('Status', 'rect');
  FStateMachine.Sub_00863A38(FStateOnProcessSelection);
  Sub_0076C95C;
end;

{ ---- shortcuts ---- }

{ 0x7701F0 }
procedure TXBaseControl.Sub_007701F0(const Shortcut, IgnoreShift: AnsiString; PressType: TXShortcutPressType;
  const Name, State: AnsiString; Tag: Integer; IgnoreFocus: Boolean);
var
  St: AnsiString;
  Key: Byte;
  Opts, IgnOpts: TShiftState;
  It: TXShortCutInfo;
begin
  St := Trim(State);
  if (St = '') or (PressType = spiNone) or (Name = '') then
    Exit;
  if not TOSWKeyboard.Sub_005A261C(IgnoreShift, IgnOpts, Key) then
    Exit;
  if not TOSWKeyboard.Sub_005A261C(Shortcut, Opts, Key) then
    Exit;
  It := Sub_00770440(Name);
  if It = nil then
  begin
    It := TXShortCutInfo.Create;
    It.FName := Name;
    FShortcuts.Sub_0089DD90(It);
  end;
  It.FIgnoreFocus := IgnoreFocus;
  It.FShortcut := Shortcut;
  It.FKey := Key;
  It.FOptions := Opts;
  It.FTag := Tag;
  It.FPressType := PressType;
  It.FState := St;
  It.FIgnoreOptions := IgnOpts - Opts;
end;

{ 0x770330 }
procedure TXBaseControl.Sub_00770330(const Name: AnsiString);
var
  I: Integer;
begin
  for I := 0 to FShortcuts.Count - 1 do
    if SameText(TXShortCutInfo(FShortcuts.Sub_0089DF30(I)).FName, Name) then
    begin
      FShortcuts.Sub_0089E128(I);
      { the game compares the item that moved into the freed slot }
      if FShortcuts.Sub_0089DF30(I) = FLastObject then
        FLastObject := nil;
      Break;
    end;
end;

{ 0x7703D4 }
procedure TXBaseControl.Sub_007703D4;
begin
  FLastObject := nil;
  FShortcuts.Clean;
end;

{ 0x7703E8 }
procedure TXBaseControl.Sub_007703E8(const Name: AnsiString);
var
  It: TXShortCutInfo;
begin
  It := Sub_00770440(Name);
  if It <> nil then
    Sub_0076D678(It);
end;

{ 0x770440 }
function TXBaseControl.Sub_00770440(const Name: AnsiString): TXShortCutInfo;
var
  I: Integer;
begin
  for I := 0 to FShortcuts.Count - 1 do
  begin
    Result := TXShortCutInfo(FShortcuts.Sub_0089DF30(I));
    if SameText(Result.FName, Name) then
      Exit;
  end;
  Result := nil;
end;

{ 0x7704C8 }
procedure TXBaseControl.Sub_007704C8;
var
  Sh: TShiftState;
  I: Integer;
  It: TXShortCutInfo;

  function Matches(It: TXShortCutInfo): Boolean;
  begin
    Result := TOSWKeyboard.Sub_005A22A4(It.FKey) and (It.FOptions * Sh = It.FOptions) and
      (It.FIgnoreOptions * Sh = []);
  end;

  procedure Press(It: TXShortCutInfo);
  begin
    if not It.FPressed and (It.FPressType <> spiUp) then
    begin
      if It.FPressType = spiRepeat then
        FKeyRepeatTime := FKeyRepeatDelay * 10;
      It.FPressed := True;
      Sub_0076D678(It);
    end
    else
      It.FPressed := True;
  end;

begin
  Sh := TOSWKeyboard.Sub_005A23AC;
  for I := FShortcuts.Count - 1 downto 0 do
  begin
    It := TXShortCutInfo(FShortcuts.List^[I]);
    if not Matches(It) then
      if It.FPressed and (It.FPressType = spiUp) then
      begin
        It.FPressed := False;
        Sub_0076D678(It);
      end
      else
        It.FPressed := False;
  end;
  if (OSWGui.Sub_00867F24 = nil) or not (ceKeyPress in OSWGui.Sub_00867F24.Events) then
  begin
    for I := FShortcuts.Count - 1 downto 0 do
    begin
      It := TXShortCutInfo(FShortcuts.List^[I]);
      if Matches(It) then
        Press(It);
    end;
  end
  else
    for I := FShortcuts.Count - 1 downto 0 do
    begin
      It := TXShortCutInfo(FShortcuts.List^[I]);
      if It.FIgnoreFocus and Matches(It) then
        Press(It);
    end;
end;

{ 0x770690 }
procedure TXBaseControl.Sub_00770690(Obj: TObject);
begin
  if Obj = FLastObject then
    Inc(FClickCount)
  else
    FClickCount := 0;
  FLastObject := Obj;
  FDoubleTime := FKeyDoubleDelay;
end;

{ 0x7706BC }
function TXBaseControl.Sub_007706BC(Obj: TObject): Boolean;
begin
  if Obj = nil then
    Result := False
  else
    Result := Obj = FLastObject;
end;

{ 0x7706D0: slot 70 }
procedure TXBaseControl.Sub_00869E9C(Sender: TObject; A: Integer);
begin
  if (FStateOnGUIHookEvent <> '') and (FStateMachine <> nil) then
  begin
    FStateMachine.Sub_00863FD0('ElementHandle', HandleStr(Sender));
    FStateMachine.Sub_00863FD0('tag', IntToStr(TComponent(Sender).Tag));
    FStateMachine.Sub_00863FD0('Status', OSWGui.cOSWGuiEventNames[Byte(A)]);
    Sub_0076CB54;
  end;
  inherited Sub_00869E9C(Sender, A);
end;

{ 0x7707C8 }
procedure TXBaseControl.Sub_007707C8(AProject: TObject);
begin
  FProject := AProject;
end;

{ 0x7707D0 }
procedure TXBaseControl.Sub_007707D0(Obj: TOSWBaseSceneObject; const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  Sub_005A9588(P.Sub_00899DBC(nil, '', '', '').Sub_00895430('Setup'), Obj);
  P.Sub_0089940C(FileName);
  P.Free;
end;

{ 0x770834 }
procedure TXBaseControl.Sub_00770834(Obj: TOSWBaseGuiControl; const FileName: AnsiString);
var
  P: TOSWParserEx;
begin
  P := TOSWParserEx.Create;
  if P.Sub_008990CC(FileName) and (P.Sub_0089909C > 0) then
  begin
    Obj.Sub_008689D0(P.Sub_008990A4(0), False);
    Sub_005A91C4(P.Sub_008990A4(0).Sub_008959F8('Setup'), Obj);
  end;
  P.Free;
end;

{ 0x7708B8 }
procedure TXBaseControl.Sub_007708B8(Obj: TOSWBaseGuiControl; const StateName: AnsiString);
begin
  if (Obj <> nil) and (FStateMachine <> nil) then
    Obj.TabOrder := FStateMachine.Sub_00863C3C(StateName);
end;

{ 0x7708E8 }
function TXBaseControl.Sub_007708E8(Obj: TOSWBaseGuiControl): AnsiString;
begin
  if (Obj = nil) or (FStateMachine = nil) then
    Result := ''
  else
    Result := FStateMachine.Sub_00863E74(Obj.TabOrder);
end;

{ 0x770A50 }
function TXBaseControl.Sub_00770A50(const Material: AnsiString; G: TGraphic): Boolean;
var
  M: TOSWLibMaterial;
begin
  Result := False;
  M := Buttons.Material.Sub_00870B20(Material);
  if M = nil then
    Exit;
  if not (M.FMaterial.Texture.Image is TOSWPersistentImage) then
    M.FMaterial.Texture.ImageClassName := 'TOSWPersistentImage';
  M.FMaterial.Texture.Sub_004ED22C;
  TOSWPersistentImage(M.FMaterial.Texture.Image).Picture.Graphic := G;
  M.FMaterial.Texture.Disabled := False;
  Result := True;
end;

{ 0x770AF0 }
function TXBaseControl.Sub_00770AF0(const Material: AnsiString): Boolean;
var
  M: TOSWLibMaterial;
  Img: TOSWTextureImage;
begin
  Result := False;
  M := Buttons.Material.Sub_00870B20(Material);
  if M = nil then
    Exit;
  if not (M.FMaterial.Texture.Image is TOSWRefTextureImage) then
    M.FMaterial.Texture.ImageClassName := 'TOSWRefTextureImage';
  if FMiniMap.FUseCustomMaterial then
    Img := FMiniMap.FCustomMaterial.Texture.Image
  else
    Img := FMiniMap.Material.Texture.Image;
  TOSWRefTextureImage(M.FMaterial.Texture.Image).FRefImage := Img;
  M.FMaterial.Texture.Disabled := False;
  Result := True;
end;

{ ---- deferred frees ---- }

{ 0x770BB8 }
procedure TXBaseControl.Sub_00770BB8(Obj: TOSWBaseSceneObject);
begin
  if (Obj = nil) or Sub_0076C044(Obj) then
    Exit;
  FFreeList.Sub_0089E558(Obj);
  FScene.Sub_004CFEDC;
  Obj.SetVisible(False);
  Obj.Sub_004CB720(nil);
  FScene.Sub_004CFEE0;
end;

{ 0x770C04. PORT: the game returns an undefined register when nothing is queued; nil here }
function TXBaseControl.Sub_00770C04(Obj: TObject; Time: Single): TObject;
var
  D: TDelayTimeFree;
begin
  Result := nil;
  if (Obj = nil) or Sub_0076C044(Obj) then
    Exit;
  D := TDelayTimeFree.Create;
  D.FObject := Obj;
  D.FTime := Time;
  FDelayFreeList.Sub_0089E558(D);
  Result := D;
end;

{ 0x770C4C }
procedure TXBaseControl.Sub_00770C4C(const progressTime: TProgressTimes);
var
  I: Integer;
  D: TDelayTimeFree;
begin
  for I := FDelayFreeList.Count - 1 downto 0 do
  begin
    D := TDelayTimeFree(FDelayFreeList.List^[I]);
    D.FTime := D.FTime - progressTime.deltaTime;
    if NotTrue(D.FTime > 0) then
    begin
      D.FObject.Free;
      D.Free;
      FDelayFreeList.Sub_0089DE54(I);
    end;
  end;
end;

{ 0x770CB4 }
function TXBaseControl.Sub_00770CB4(Obj: TObject): Boolean;
var
  I: Integer;
  O: TObject;
begin
  Result := False;
  for I := 0 to FDelayFreeList.Count - 1 do
  begin
    O := TDelayTimeFree(FDelayFreeList.List^[I]).FObject;
    if Obj = O then
      Result := True
    else
      Result := Sub_0076BFE4(TOSWBaseSceneObject(O), Obj);
    if Result then
      Break;
  end;
end;

{ 0x770D00 }
procedure TXBaseControl.Sub_00770D00(Obj: TObject);
var
  I: Integer;
begin
  for I := FDelayFreeList.Count - 1 downto 0 do
    if Obj = TDelayTimeFree(FDelayFreeList.List^[I]).FObject then
    begin
      TObject(FDelayFreeList.List^[I]).Free;
      FDelayFreeList.Sub_0089DE54(I);
      Exit;
    end;
end;

{ ---- state queue ---- }

{ 0x770D44 }
procedure TXBaseControl.Sub_00770D44(const S: AnsiString; Unique, First: Boolean);
begin
  if not Unique or (FStateQueue.IndexOf(S) < 0) then
    if First then
      FStateQueue.Insert(0, S)
    else
      FStateQueue.Add(S);
end;

{ 0x770D94 }
procedure TXBaseControl.Sub_00770D94(const S: AnsiString);
begin
  while FStateQueue.IndexOf(S) >= 0 do
    FStateQueue.Delete(FStateQueue.IndexOf(S));
end;

{ 0x770DD0 }
procedure TXBaseControl.Sub_00770DD0;
begin
  FStateQueue.Clear;
end;

{ 0x770DDC }
function TXBaseControl.Sub_00770DDC: Integer;
begin
  Result := FStateQueue.Count;
end;

{ 0x770DE8 }
function TXBaseControl.Sub_00770DE8(const S: AnsiString): Integer;
begin
  Result := FStateQueue.IndexOf(S);
end;

{ 0x770DF4 }
procedure TXBaseControl.Sub_00770DF4;
var
  S: AnsiString;
begin
  if FStateMachine = nil then
    Exit;
  while FStateQueue.Count > 0 do
  begin
    S := FStateQueue[0];
    FStateMachine.Sub_00863A38(S);
    Sub_0076C95C;
    FStateQueue.Delete(0);
  end;
end;

{ ---- event info ---- }

{ 0x770E7C }
procedure TXBaseControl.Sub_00770E7C(Info: Byte; Sender: TObject);
begin
  FEventInfo := Info;
  FEventSender := Sender;
end;

{ 0x770E8C }
procedure TXBaseControl.Sub_00770E8C(Obj: TObject);
begin
  if FEventList.Sub_0089DF38(Obj) = -1 then
    FEventList.Sub_0089DD90(Obj);
end;

{ 0x770EB4 }
procedure TXBaseControl.Sub_00770EB4;
begin
  FEventInfo := 0;
  FEventList.Clear;
  FEventSender := nil;
end;

{ 0x770ED4 }
function TXBaseControl.Sub_00770ED4(Obj: TOSWBaseSceneObject): Boolean;
var
  M: TXStateMachine;
  N: Integer;
begin
  Result := False;
  M := FStateMachine;
  if (M = nil) or (FEventInfo = 0) or (Obj = nil) then
    Exit;
  if not (Obj.FParent is TOSWBaseGuiControl) or (TOSWBaseGuiControl(Obj.FParent).TabOrder < 0) then
    Exit;
  N := FEventList.Count;
  M.Sub_00863A54(TOSWBaseGuiControl(Obj.FParent).TabOrder);
  Sub_0076C95C;
  Result := N < FEventList.Count;
end;

{ 0x770F4C }
function TXBaseControl.Sub_00770F4C(Obj: TOSWBaseSceneObject): Boolean;
var
  M: TXStateMachine;
  P: TOSWBaseSceneObject;
  N, T: Integer;
begin
  Result := False;
  M := FStateMachine;
  if (M = nil) or (FEventInfo = 0) or (Obj = nil) then
    Exit;
  if not (Obj.FParent is TOSWBaseGuiControl) then
    Exit;
  P := Obj.FParent;
  T := TOSWBaseGuiControl(P).TabOrder;
  if T >= 0 then
  begin
    N := FEventList.Count;
    M.Sub_00863A54(T);
    Sub_0076C95C;
    if N < FEventList.Count then
      Result := True
    else
      Result := Sub_00770F4C(Obj.FParent);
  end
  else
    Result := Sub_00770F4C(P);
end;

{ 0x770FD4 }
function TXBaseControl.Sub_00770FD4(Obj: TObject): Boolean;
begin
  Result := FEventList.Sub_0089DF38(Obj) >= 0;
end;

{ 0x770FF0 }
procedure TXBaseControl.Sub_00770FF0(Obj: TObject);
begin
  Sub_00770E8C(Obj);
end;

{ ---- delayed states ---- }

{ 0x770FF8 }
function TXBaseControl.Sub_00770FF8(const State: AnsiString; Uniq: Boolean; Time: Single): Integer;
var
  D: TDelayTimeExec;
begin
  if Uniq then
  begin
    Result := Sub_007710C0(State);
    D := Sub_007712F0(Result);
  end
  else
  begin
    Result := -1;
    D := nil;
  end;
  if D = nil then
  begin
    D := TDelayTimeExec.Create;
    Result := FDelayExecList.Sub_0089DD90(D);
  end;
  D.FState := State;
  D.FTime := Time;
end;

{ 0x771064 }
procedure TXBaseControl.Sub_00771064(Index: Integer; Evaluate: Boolean);
begin
  if (Index >= 0) and (Index < FDelayExecList.Count) then
  begin
    if Evaluate then
      Sub_0077110C(Index);
    FDelayExecList.Sub_0089E128(Index);
  end;
end;

{ 0x771098 }
procedure TXBaseControl.Sub_00771098(Evaluate: Boolean);
begin
  if Evaluate then
    Sub_00771184;
  FDelayExecList.Clean;
end;

{ 0x7710B4 }
function TXBaseControl.Sub_007710B4: Integer;
begin
  Result := FDelayExecList.Count;
end;

{ 0x7710C0 }
function TXBaseControl.Sub_007710C0(const State: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FDelayExecList.Count - 1 do
    if SameText(State, Sub_007712F0(I).FState) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x77110C }
procedure TXBaseControl.Sub_0077110C(Index: Integer);
begin
  try
    if (FStateMachine <> nil) and (Index >= 0) and (Index < FDelayExecList.Count) and
      (Sub_007712F0(Index).FState <> '') then
    begin
      FStateMachine.Sub_00863A38(Sub_007712F0(Index).FState);
      Sub_0076C95C;
    end;
  except
  end;
end;

{ 0x771184 }
procedure TXBaseControl.Sub_00771184;
var
  I: Integer;
begin
  for I := 0 to FDelayExecList.Count - 1 do
    Sub_0077110C(I);
end;

{ 0x7711AC }
procedure TXBaseControl.Sub_007711AC(const progressTime: TProgressTimes);
var
  I: Integer;
  D: TDelayTimeExec;
begin
  for I := FDelayExecList.Count - 1 downto 0 do
  begin
    D := TDelayTimeExec(FDelayExecList.List^[I]);
    D.FTime := D.FTime - progressTime.deltaTime;
    if NotTrue(D.FTime > 0) then
    begin
      Sub_0077110C(I);
      FDelayExecList.Sub_0089E128(I);
    end;
  end;
end;

{ 0x77120C }
function TXBaseControl.Sub_0077120C: TDelayTimeExec;
var
  I: Integer;
  D: TDelayTimeExec;
begin
  if FDelayExecList.Count <= 0 then
    Exit(nil);
  Result := TDelayTimeExec(FDelayExecList.List^[0]);
  for I := 1 to FDelayExecList.Count - 1 do
  begin
    D := TDelayTimeExec(FDelayExecList.List^[I]);
    if D.FTime < Result.FTime then
      Result := D;
  end;
end;

{ 0x771258 }
function TXBaseControl.Sub_00771258: Integer;
var
  I: Integer;
begin
  if FDelayExecList.Count <= 0 then
    Exit(-1);
  Result := 0;
  for I := 1 to FDelayExecList.Count - 1 do
    if TDelayTimeExec(FDelayExecList.List^[I]).FTime < TDelayTimeExec(FDelayExecList.List^[Result]).FTime then
      Result := I;
end;

{ 0x7712AC }
function TXBaseControl.Sub_007712AC: AnsiString;
var
  D: TDelayTimeExec;
begin
  D := Sub_0077120C;
  if D = nil then
    Result := ''
  else
    Result := D.FState;
end;

{ 0x7712D4 }
function TXBaseControl.Sub_007712D4: Single;
var
  D: TDelayTimeExec;
begin
  D := Sub_0077120C;
  if D = nil then
    Result := 0
  else
    Result := D.FTime;
end;

{ 0x7712F0 }
function TXBaseControl.Sub_007712F0(Index: Integer): TDelayTimeExec;
begin
  if (Index >= 0) and (Index < FDelayExecList.Count) then
    Result := TDelayTimeExec(FDelayExecList.List^[Index])
  else
    Result := nil;
end;

initialization
  { 0x7715E0 }
  OSWGui.Sub_00867F3C(TXGUICameraControl);

end.
