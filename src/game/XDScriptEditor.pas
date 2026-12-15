unit XDScriptEditor;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses Classes, Controls, Forms, StdCtrls, dsUnit, OSWPersistentClasses, XDMScript,
  XManager, XProject, XWorldViewer;

function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $5F84B8
function SendKeys(Keys: AnsiString; Wait: Boolean): Boolean; // @addr $5F9F3C

function DScriptEditorExecuteMenu(const smenu: AnsiString): Boolean; stdcall; // @addr $5FAD04
procedure DScriptEditorLoadMap(const sMap: AnsiString); stdcall; // @addr $5FAD10
procedure DScriptEditorSaveMap; stdcall; // @addr $5FAD18
procedure DScriptEditorSaveMapAs(const map: AnsiString); stdcall; // @addr $5FAD1C
procedure DScriptEditorPlayerImportFromFile(const cplayername, cfilename: AnsiString); stdcall; // @addr $5FAD24
procedure DScriptEditorPlayerExportToFile(const cplayername, cfilename: AnsiString); stdcall; // @addr $5FAD58
procedure DScriptEditorPlayerArmiesImportFromFile(const cplayername, cfilename: AnsiString); stdcall; // @addr $5FAD80
procedure DScriptEditorPlayerArmiesExportToFile(const cplayername, cfilename: AnsiString); stdcall; // @addr $5FADA8
procedure DScriptEditorRegisterMenu(const smenu: AnsiString; const sstate: AnsiString; const sshortcut: AnsiString); stdcall; // @addr $5FADD0
procedure DScriptEditorUnRegisterMenu(const smenu: AnsiString); stdcall; // @addr $5FADD8
procedure DScriptEditorMouseMove(x, y: Integer); stdcall; // @addr $5FADE0
procedure DScriptEditorMousePress(btn: Integer; press: Integer); stdcall; // @addr $5FAE00
procedure DScriptEditorKeyboardType(const avalue: AnsiString); stdcall; // @addr $5FAF54
procedure DScriptEditorExecuteShortCut(const sshortcut: AnsiString); stdcall; // @addr $5FAF68
procedure DScriptEditorShowMessage(const smsg: AnsiString); stdcall; // @addr $5FB18C
procedure DScriptAddEditorFormInput(const skey: AnsiString; const slabel: AnsiString; const sdefault: AnsiString); stdcall; // @addr $5FB194
procedure DScriptEditorFormClear(const scaption: AnsiString); stdcall; // @addr $5FB1B0
procedure DScriptSetEditorFormButtonNames(const sok, scancel: AnsiString); stdcall; // @addr $5FB1FC
function DScriptEditorFormExecute: Boolean; stdcall; // @addr $5FB25C
function DScriptGetEditorFormValue(const skey: AnsiString): AnsiString; stdcall; // @addr $5FB268 @ida "void __stdcall $name(char **a_Result, char * a_skey);"
function DScriptSetEditorCurrentControl(const skey: AnsiString): Boolean; stdcall; // @addr $5FB280
function DScriptAddEditorControl(const skey: AnsiString; const slabel: AnsiString; const sclass: AnsiString): Boolean; stdcall; // @addr $5FB29C
function DScriptSetEditorControlValue(const svalue: AnsiString): Boolean; stdcall; // @addr $5FB2BC
function DScriptAddEditorControlValue(const svalue: AnsiString): Boolean; stdcall; // @addr $5FB2D4
procedure DScriptEditorProfManagerStart; stdcall; // @addr $5FB2EC
procedure DScriptEditorProfManagerStop; stdcall; // @addr $5FB2F8
procedure DScriptEditorProfManagerShowReport; stdcall; // @addr $5FB304
function DScriptEditorProfManagerGetProfilerHandleByName(const sname: AnsiString): Integer; stdcall; // @addr $5FB310
function DScriptEditorProfManagerCreateProfiler(const sname: AnsiString): Integer; stdcall; // @addr $5FB324
procedure DScriptEditorProfManagerDestroyProfiler(const sname: AnsiString); stdcall; // @addr $5FB338
procedure DScriptEditorProfilerBegin(profhandle: Integer); stdcall; // @addr $5FB354
procedure DScriptEditorProfilerEnd(profhandle: Integer); stdcall; // @addr $5FB368
procedure DScriptEditorStartCapture; stdcall; // @addr $5FB37C
procedure DScriptEditorStopCapture; stdcall; // @addr $5FB380
function DScriptEditorGetCaptureMode: Integer; stdcall; // @addr $5FB384
function DScriptEditorGetWorldViewerVisible: Boolean; stdcall; // @addr $5FB388
procedure DScriptEditorSetWorldViewerVisible(val: Boolean); stdcall; // @addr $5FB3A0
function DScriptEditorGetWorldViewerCollisionVisible: Boolean; stdcall; // @addr $5FB3C4
procedure DScriptEditorSetWorldViewerCollisionVisible(val: Boolean); stdcall; // @addr $5FB3E0
function DScriptEditorGetWorldViewerTopologyVisible: Boolean; stdcall; // @addr $5FB404
procedure DScriptEditorSetWorldViewerTopologyVisible(val: Boolean); stdcall; // @addr $5FB420
function DScriptEditorGetWorldViewerCollisionOffset: Single; stdcall; // @addr $5FB444
procedure DScriptEditorSetWorldViewerCollisionOffset(val: Single); stdcall; // @addr $5FB468
function DScriptEditorGetWorldViewerTopologyOffset: Single; stdcall; // @addr $5FB48C
procedure DScriptEditorSetWorldViewerTopologyOffset(val: Single); stdcall; // @addr $5FB4B0
procedure DScriptEditorGetWorldViewerCollisionColor(var r, g, b, a: Single); stdcall; // @addr $5FB4D4
procedure DScriptEditorSetWorldViewerCollisionColor(r, g, b, a: Single); stdcall; // @addr $5FB554
procedure DScriptEditorGetWorldViewerTopologyColor(var r, g, b, a: Single); stdcall; // @addr $5FB594
procedure DScriptEditorSetWorldViewerTopologyColor(r, g, b, a: Single); stdcall; // @addr $5FB614
function DScriptEditorBrushGetVisible: Boolean; stdcall; // @addr $5FB654
procedure DScriptEditorBrushSetVisible(const val: Boolean); stdcall; // @addr $5FB668
function DScriptEditorBrushGetMode: Integer; stdcall; // @addr $5FB688
procedure DScriptEditorBrushSetMode(const val: Integer); stdcall; // @addr $5FB6A0
procedure DScriptEditorBrushSetShowGroupTransform(const val: Boolean); stdcall; // @addr $5FB6C0
function DScriptEditorBrushGetShowGroupTransform: Boolean; stdcall; // @addr $5FB6E0
procedure DScriptEditorBrushSetShowWorldTransform(const val: Boolean); stdcall; // @addr $5FB6F8
function DScriptEditorBrushGetShowWorldTransform: Boolean; stdcall; // @addr $5FB718
procedure DScriptEditorBrushSetShowBoundingBox(const val: Boolean); stdcall; // @addr $5FB730
function DScriptEditorBrushGetShowBoundingBox: Boolean; stdcall; // @addr $5FB750
procedure DScriptEditorBrushSetShowCustAABBinSP(const val: Boolean); stdcall; // @addr $5FB768
function DScriptEditorBrushGetShowCustAABBinSP: Boolean; stdcall; // @addr $5FB788
procedure DScriptEditorBrushSetShowTerrainBrush(const val: Boolean); stdcall; // @addr $5FB7A0
function DScriptEditorBrushGetShowTerrainBrush: Boolean; stdcall; // @addr $5FB7C0
procedure DScriptEditorBrushSetShowTrackPoints(const val: Boolean); stdcall; // @addr $5FB7D8
function DScriptEditorBrushGetShowTrackPoints: Boolean; stdcall; // @addr $5FB7F8
procedure DScriptEditorBrushClearTargetObjects; stdcall; // @addr $5FB810
procedure DScriptEditorBrushAddTargetObject(const hnd: Integer); stdcall; // @addr $5FB828
procedure DScriptEditorBrushRemoveTargetObject(const hnd: Integer); stdcall; // @addr $5FB848
function DScriptEditorBrushIndexOfTargetObject(const hnd: Integer): Integer; stdcall; // @addr $5FB868
procedure DScriptEditorSetWindowSize(left, top, width, height: Integer); stdcall; // @addr $5FB888

type
  TSendKeysShortString = string[255];
  TSendKeysSet = set of 0..255; // @size $20

implementation

uses OSWScene, XEditorBrushes, {$IFDEF LINUX}LCLType, LCLIntf, MouseAndKeyInput{$ELSE}Windows{$ENDIF}, ExtCtrls, SysUtils, OSWGeometry, OSWKeyboard, XPlayer,
  {$IFDEF EDITOR}WinMain, Menus, StrUtils, Dialogs, frmCapture,{$ENDIF} XProfiler{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable{$ENDIF}{$ENDIF};

type
  TKeyName = packed record // @size $101
    Name: string[255]; // @offset $00
    Key: Byte; // @offset $100
  end;
  TKeyCodeBytes = packed array[0..1] of Byte;
  {$IFDEF LINUX}
  TAsyncSendKeys = class
    procedure Send(Key: PtrInt);
    procedure Queue(Key: PtrInt);
  end;
  {$ENDIF}

const
  {$IFDEF LINUX}
  KEYEVENTF_EXTENDEDKEY = 1;
  KEYEVENTF_KEYUP = 2;
  {$ENDIF}
  FirstKeyboardMessage = $100;
  LastKeyboardMessage = $108;
  KeyLeftBracket = $DB;
  KeyRightBracket = $DD;
  SendKeysNames: array[1..41] of TKeyName = (
    (Name: 'BKSP'; Key: VK_BACK), (Name: 'BS'; Key: VK_BACK),
    (Name: 'BACKSPACE'; Key: VK_BACK), (Name: 'BREAK'; Key: VK_CANCEL),
    (Name: 'CAPSLOCK'; Key: VK_CAPITAL), (Name: 'CLEAR'; Key: VK_CLEAR),
    (Name: 'DEL'; Key: VK_DELETE), (Name: 'DELETE'; Key: VK_DELETE),
    (Name: 'DOWN'; Key: VK_DOWN), (Name: 'END'; Key: VK_END),
    (Name: 'ENTER'; Key: VK_RETURN), (Name: 'ESC'; Key: VK_ESCAPE),
    (Name: 'ESCAPE'; Key: VK_ESCAPE), (Name: 'F1'; Key: VK_F1),
    (Name: 'F10'; Key: VK_F10), (Name: 'F11'; Key: VK_F11),
    (Name: 'F12'; Key: VK_F12), (Name: 'F13'; Key: VK_F13),
    (Name: 'F14'; Key: VK_F14), (Name: 'F15'; Key: VK_F15),
    (Name: 'F16'; Key: VK_F16), (Name: 'F2'; Key: VK_F2),
    (Name: 'F3'; Key: VK_F3), (Name: 'F4'; Key: VK_F4),
    (Name: 'F5'; Key: VK_F5), (Name: 'F6'; Key: VK_F6),
    (Name: 'F7'; Key: VK_F7), (Name: 'F8'; Key: VK_F8),
    (Name: 'F9'; Key: VK_F9), (Name: 'HELP'; Key: VK_HELP),
    (Name: 'HOME'; Key: VK_HOME), (Name: 'INS'; Key: VK_INSERT),
    (Name: 'LEFT'; Key: VK_LEFT), (Name: 'NUMLOCK'; Key: VK_NUMLOCK),
    (Name: 'PGDN'; Key: VK_NEXT), (Name: 'PGUP'; Key: VK_PRIOR),
    (Name: 'PRTSC'; Key: VK_PRINT), (Name: 'RIGHT'; Key: VK_RIGHT),
    (Name: 'SCROLLLOCK'; Key: VK_SCROLL), (Name: 'TAB'; Key: VK_TAB),
    (Name: 'UP'; Key: VK_UP)); // @addr $8F796C
  SendKeysExtended: TSendKeysSet = [VK_PRIOR, VK_NEXT, VK_END, VK_HOME,
    VK_LEFT, VK_UP, VK_RIGHT, VK_DOWN, VK_INSERT, VK_DELETE]; // @addr $8FA298

{ @routine $5F84B8 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function EditorExecuteMenu(const smenu: String):Boolean', @DScriptEditorExecuteMenu);
  ScriptUnit.CreateFunction('procedure EditorLoadMap(const sMap: String)', @DScriptEditorLoadMap);
  ScriptUnit.CreateFunction('procedure EditorSaveMap', @DScriptEditorSaveMap);
  ScriptUnit.CreateFunction('procedure EditorSaveMapAs(const map : String)', @DScriptEditorSaveMapAs);
  ScriptUnit.CreateFunction('procedure EditorPlayerImportFromFile(const cplayername, cfilename : String)', @DScriptEditorPlayerImportFromFile);
  ScriptUnit.CreateFunction('procedure EditorPlayerExportToFile(const cplayername, cfilename : String)', @DScriptEditorPlayerExportToFile);
  ScriptUnit.CreateFunction('procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String)', @DScriptEditorPlayerArmiesImportFromFile);
  ScriptUnit.CreateFunction('procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String)', @DScriptEditorPlayerArmiesExportToFile);
  ScriptUnit.CreateFunction('procedure EditorRegisterMenu(const smenu: String; const sstate: String; const sshortcut: String)', @DScriptEditorRegisterMenu);
  ScriptUnit.CreateFunction('procedure EditorUnRegisterMenu(const smenu: String)', @DScriptEditorUnRegisterMenu);
  ScriptUnit.CreateFunction('procedure EditorMouseMove(x, y: Integer)', @DScriptEditorMouseMove);
  ScriptUnit.CreateFunction('procedure EditorMousePress(btn: Integer; press: Integer)', @DScriptEditorMousePress);
  ScriptUnit.CreateFunction('procedure EditorKeyboardType(const avalue: String)', @DScriptEditorKeyboardType);
  ScriptUnit.CreateFunction('procedure EditorExecuteShortCut(const sshortcut: String)', @DScriptEditorExecuteShortCut);
  ScriptUnit.CreateFunction('procedure EditorShowMessage(const smsg: String)', @DScriptEditorShowMessage);
  ScriptUnit.CreateFunction('procedure AddEditorFormInput(const skey: String; const slabel: String; const sdefault: String)', @DScriptAddEditorFormInput);
  ScriptUnit.CreateFunction('procedure EditorFormClear(const scaption: String)', @DScriptEditorFormClear);
  ScriptUnit.CreateFunction('procedure SetEditorFormButtonNames(const sok, scancel: String)', @DScriptSetEditorFormButtonNames);
  ScriptUnit.CreateFunction(' function EditorFormExecute: Boolean', @DScriptEditorFormExecute);
  ScriptUnit.CreateFunction(' function GetEditorFormValue(const skey: String): String', @DScriptGetEditorFormValue);
  ScriptUnit.CreateFunction(' function SetEditorCurrentControl(const skey: String): Boolean', @DScriptSetEditorCurrentControl);
  ScriptUnit.CreateFunction(' function AddEditorControl(const skey: String; const slabel: String; const sclass: String): Boolean', @DScriptAddEditorControl);
  ScriptUnit.CreateFunction(' function SetEditorControlValue(const svalue: String): Boolean', @DScriptSetEditorControlValue);
  ScriptUnit.CreateFunction(' function AddEditorControlValue(const svalue: String): Boolean', @DScriptAddEditorControlValue);
  ScriptUnit.CreateFunction('procedure EditorProfManagerStart', @DScriptEditorProfManagerStart);
  ScriptUnit.CreateFunction('procedure EditorProfManagerStop', @DScriptEditorProfManagerStop);
  ScriptUnit.CreateFunction('procedure EditorProfManagerShowReport', @DScriptEditorProfManagerShowReport);
  ScriptUnit.CreateFunction(' function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer', @DScriptEditorProfManagerGetProfilerHandleByName);
  ScriptUnit.CreateFunction(' function EditorProfManagerCreateProfiler(const sname: String): Integer', @DScriptEditorProfManagerCreateProfiler);
  ScriptUnit.CreateFunction('procedure EditorProfManagerDestroyProfiler(const sname: String)', @DScriptEditorProfManagerDestroyProfiler);
  ScriptUnit.CreateFunction('procedure EditorProfilerBegin(profhandle: Integer)', @DScriptEditorProfilerBegin);
  ScriptUnit.CreateFunction('procedure EditorProfilerEnd(profhandle: Integer)', @DScriptEditorProfilerEnd);
  ScriptUnit.CreateFunction('procedure EditorStartCapture', @DScriptEditorStartCapture);
  ScriptUnit.CreateFunction('procedure EditorStopCapture', @DScriptEditorStopCapture);
  ScriptUnit.CreateFunction(' function EditorGetCaptureMode : Integer', @DScriptEditorGetCaptureMode);
  ScriptUnit.CreateFunction(' function EditorGetWorldViewerVisible: Boolean', @DScriptEditorGetWorldViewerVisible);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerVisible(val: Boolean)', @DScriptEditorSetWorldViewerVisible);
  ScriptUnit.CreateFunction(' function EditorGetWorldViewerCollisionVisible: Boolean', @DScriptEditorGetWorldViewerCollisionVisible);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerCollisionVisible(val: Boolean)', @DScriptEditorSetWorldViewerCollisionVisible);
  ScriptUnit.CreateFunction(' function EditorGetWorldViewerTopologyVisible: Boolean', @DScriptEditorGetWorldViewerTopologyVisible);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerTopologyVisible(val: Boolean)', @DScriptEditorSetWorldViewerTopologyVisible);
  ScriptUnit.CreateFunction(' function EditorGetWorldViewerCollisionOffset: Float', @DScriptEditorGetWorldViewerCollisionOffset);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerCollisionOffset(val: Float)', @DScriptEditorSetWorldViewerCollisionOffset);
  ScriptUnit.CreateFunction(' function EditorGetWorldViewerTopologyOffset: Float', @DScriptEditorGetWorldViewerTopologyOffset);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerTopologyOffset(val: Float)', @DScriptEditorSetWorldViewerTopologyOffset);
  ScriptUnit.CreateFunction('procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float)', @DScriptEditorGetWorldViewerCollisionColor);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float)', @DScriptEditorSetWorldViewerCollisionColor);
  ScriptUnit.CreateFunction('procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float)', @DScriptEditorGetWorldViewerTopologyColor);
  ScriptUnit.CreateFunction('procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float)', @DScriptEditorSetWorldViewerTopologyColor);
  ScriptUnit.CreateFunction(' function EditorBrushGetVisible: Boolean', @DScriptEditorBrushGetVisible);
  ScriptUnit.CreateFunction('procedure EditorBrushSetVisible(const val: Boolean)', @DScriptEditorBrushSetVisible);
  ScriptUnit.CreateFunction(' function EditorBrushGetMode: Integer', @DScriptEditorBrushGetMode);
  ScriptUnit.CreateFunction('procedure EditorBrushSetMode(const val: Integer)', @DScriptEditorBrushSetMode);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowGroupTransform(const val: Boolean)', @DScriptEditorBrushSetShowGroupTransform);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowGroupTransform: Boolean', @DScriptEditorBrushGetShowGroupTransform);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowWorldTransform(const val: Boolean)', @DScriptEditorBrushSetShowWorldTransform);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowWorldTransform: Boolean', @DScriptEditorBrushGetShowWorldTransform);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowBoundingBox(const val: Boolean)', @DScriptEditorBrushSetShowBoundingBox);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowBoundingBox: Boolean', @DScriptEditorBrushGetShowBoundingBox);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowCustAABBinSP(const val: Boolean)', @DScriptEditorBrushSetShowCustAABBinSP);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowCustAABBinSP: Boolean', @DScriptEditorBrushGetShowCustAABBinSP);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowTerrainBrush(const val: Boolean)', @DScriptEditorBrushSetShowTerrainBrush);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowTerrainBrush: Boolean', @DScriptEditorBrushGetShowTerrainBrush);
  ScriptUnit.CreateFunction('procedure EditorBrushSetShowTrackPoints(const val: Boolean)', @DScriptEditorBrushSetShowTrackPoints);
  ScriptUnit.CreateFunction(' function EditorBrushGetShowTrackPoints: Boolean', @DScriptEditorBrushGetShowTrackPoints);
  ScriptUnit.CreateFunction('procedure EditorBrushClearTargetObjects', @DScriptEditorBrushClearTargetObjects);
  ScriptUnit.CreateFunction('procedure EditorBrushAddTargetObject(const hnd: Integer)', @DScriptEditorBrushAddTargetObject);
  ScriptUnit.CreateFunction('procedure EditorBrushRemoveTargetObject(const hnd: Integer)', @DScriptEditorBrushRemoveTargetObject);
  ScriptUnit.CreateFunction(' function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer', @DScriptEditorBrushIndexOfTargetObject);
  ScriptUnit.CreateFunction('procedure EditorSetWindowSize(left, top, width, height: Integer)', @DScriptEditorSetWindowSize);
  Result := False;
end;
{ @end $5F84B8 }

{$IFDEF LINUX}
procedure TAsyncSendKeys.Send(Key: PtrInt);
begin
  KeyInput.Press(Key);
end;

procedure TAsyncSendKeys.Queue(Key: PtrInt);
begin
  Application.QueueAsyncCall(Send, Key);
end;
{$ENDIF}

{ @routine $5F9F3C SendKeys }
function SendKeys(Keys: AnsiString; Wait: Boolean): Boolean;
var
  GroupOpen, ShiftDown, CtrlDown, AltDown, NameClosed: Boolean;
  Separator: Byte;
  Index, Count: Integer;
  RepeatCount, Code: Word;
  KeyName: string[20];
  {$IFDEF LINUX}
  // The queued method carries this receiver. Send only uses the key argument.
  AsyncKeys: TAsyncSendKeys;
  {$ENDIF}

  // @nested $5F9B6C DisplayMessage
  procedure DisplayMessage(Msg: PChar); // @addr $5F9B6C
  begin
    {$IFDEF LINUX}LCLIntf{$ELSE}Windows{$ENDIF}.MessageBox(0, Msg, 'SendKeys', 0);
  end;

  // @nested $5F9B88 BitSet
  function BitSet(Value, Mask: Byte): Boolean; // @addr $5F9B88
  begin
    Result := ByteBool(Value and Mask);
  end;

  // @nested $5F9B90 SetBit
  procedure SetBit(var Value: Byte; Mask: Byte); // @addr $5F9B90
  begin
    Value := Value or Mask;
  end;

  // @nested $5F9B94 KeyboardEvent
  procedure KeyboardEvent(Key, Scan: Byte; Flags: {$IFDEF LINUX}LongInt{$ELSE}DWORD{$ENDIF}); // @addr $5F9B94
  var
    Msg: TMsg;
  begin
    {$IFDEF LINUX}
    if Wait then KeyInput.Press(Key)
    else AsyncKeys.Queue(Key);
    {$ELSE}
    keybd_event(Key, Scan, Flags, 0);
    if Wait then
      while PeekMessage(Msg, 0, FirstKeyboardMessage, LastKeyboardMessage, PM_REMOVE) do
      begin
        TranslateMessage(Msg);
        DispatchMessage(Msg);
      end;
  {$ENDIF}
  end;

  // @nested $5F9BE0 SendKeyDown
  procedure SendKeyDown(Key: Byte; Repetitions: Word; Release: Boolean); // @addr $5F9BE0
  var
    Index: Word;
    Scan: Byte;
    NumLockOn: Boolean;
    State: TKeyboardState;
  begin
    if Key = VK_NUMLOCK then
    begin
      {$IFDEF LINUX}
      KeyInput.Press(Key);
      {$ELSE}
      NumLockOn := ByteBool(GetKeyState(VK_NUMLOCK) and 1);
      OSWKeyboard.GetKeyboardState(State);
      if NumLockOn then
        State[VK_NUMLOCK] := State[VK_NUMLOCK] and $FE
      else
        State[VK_NUMLOCK] := State[VK_NUMLOCK] or 1;
      SetKeyboardState(State);
      {$ENDIF}
      Exit;
    end;
    {$IFDEF LINUX}
    Scan := Key and $F;
    {$ELSE}
    Scan := Lo(MapVirtualKey(Key, 0));
    {$ENDIF}
    for Index := 1 to Repetitions do
    begin
      if Key in SendKeysExtended then
      begin
        KeyboardEvent(Key, Scan, KEYEVENTF_EXTENDEDKEY);
        if Release then
          KeyboardEvent(Key, Scan, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP);
      end
      else
      begin
        KeyboardEvent(Key, Scan, 0);
        if Release then
          KeyboardEvent(Key, Scan, KEYEVENTF_KEYUP);
      end;
    end;
  end;

  // @nested $5F9CC0 SendKeyUp
  procedure SendKeyUp(Key: Byte); // @addr $5F9CC0
  var
    Scan: Byte;
  begin
    {$IFDEF LINUX}
    Scan := Key and $F;
    {$ELSE}
    Scan := Lo(MapVirtualKey(Key, 0));
    {$ENDIF}
    if Key in SendKeysExtended then
      KeyboardEvent(Key, Scan, 0)
    else
      KeyboardEvent(Key, Scan, KEYEVENTF_KEYUP);
  end;

  // @nested $5F9D10 SendKey
  procedure SendKey(KeyCode, Repetitions: Word; Release: Boolean); // @addr $5F9D10
  begin
    if BitSet(Hi(KeyCode), 1) then
      SendKeyDown(VK_SHIFT, 1, False);
    if BitSet(Hi(KeyCode), 2) then
      SendKeyDown(VK_CONTROL, 1, False);
    if BitSet(Hi(KeyCode), 4) then
      SendKeyDown(VK_MENU, 1, False);
    SendKeyDown(Lo(KeyCode), Repetitions, Release);
    if BitSet(Hi(KeyCode), 1) then
      SendKeyUp(VK_SHIFT);
    if BitSet(Hi(KeyCode), 2) then
      SendKeyUp(VK_CONTROL);
    if BitSet(Hi(KeyCode), 4) then
      SendKeyUp(VK_MENU);
  end;

  // @nested $5F9DE8 StringToVKey
  function StringToVKey(Name: TSendKeysShortString): Word; // @addr $5F9DE8
  var
    Found, AtEnd: Boolean;
    LowIndex, HighIndex, Middle: Byte;
  begin
    Result := $FFFF;
    LowIndex := Low(SendKeysNames);
    HighIndex := High(SendKeysNames);
    Found := False;
    Middle := (LowIndex + HighIndex) div 2;
    repeat
      AtEnd := (LowIndex = Middle) or (HighIndex = Middle);
      if Name = SendKeysNames[Middle].Name then
      begin
        Found := True;
        Result := SendKeysNames[Middle].Key;
      end
      else
      begin
        if Name > SendKeysNames[Middle].Name then
          LowIndex := Middle
        else
          HighIndex := Middle;
        Middle := Succ(LowIndex + HighIndex) div 2;
      end;
    until Found or AtEnd;
    if Result = $FFFF then
      DisplayMessage('Invalid Key Name');
  end;

  // @nested $5F9ED8 PopUpShiftKeys
  procedure PopUpShiftKeys; // @addr $5F9ED8
  begin
    if not GroupOpen then
    begin
      if ShiftDown then
        SendKeyUp(VK_SHIFT);
      if CtrlDown then
        SendKeyUp(VK_CONTROL);
      if AltDown then
        SendKeyUp(VK_MENU);
      ShiftDown := False;
      CtrlDown := False;
      AltDown := False;
    end;
  end;

  {$IFDEF LINUX}
  function VkKeyScan(Key: Char): Word;
  begin
    Result := Ord(UpperCase(Key)[1]);
  end;
  {$ENDIF}

begin
  Result := False;
  GroupOpen := False;
  ShiftDown := False;
  CtrlDown := False;
  AltDown := False;
  Index := 1;
  Count := Length(Keys);
  if Count = 0 then
    Exit;
  while Index <= Count do
  begin
    case Keys[Index] of
      '(':
        begin
          GroupOpen := True;
          Inc(Index);
        end;
      ')':
        begin
          GroupOpen := False;
          PopUpShiftKeys;
          Inc(Index);
        end;
      '%':
        begin
          AltDown := True;
          SendKeyDown(VK_MENU, 1, False);
          Inc(Index);
        end;
      '+':
        begin
          ShiftDown := True;
          SendKeyDown(VK_SHIFT, 1, False);
          Inc(Index);
        end;
      '^':
        begin
          CtrlDown := True;
          SendKeyDown(VK_CONTROL, 1, False);
          Inc(Index);
        end;
      '{':
        begin
          RepeatCount := 1;
          if Keys[Index + 1] = '{' then
          begin
            Code := KeyLeftBracket;
            SetBit(TKeyCodeBytes(Code)[1], 1);
            SendKey(Code, 1, True);
            PopUpShiftKeys;
            Inc(Index, 3);
            Continue;
          end;
          KeyName := '';
          NameClosed := False;
          while Index <= Count do
          begin
            Inc(Index);
            if Keys[Index] = '}' then
            begin
              NameClosed := True;
              Inc(Index);
              Break;
            end;
            KeyName := KeyName + UpCase(Keys[Index]);
          end;
          if not NameClosed then
          begin
            DisplayMessage('No Close');
            Exit;
          end;
          if Keys[Index] = '}' then
          begin
            Code := KeyRightBracket;
            SetBit(TKeyCodeBytes(Code)[1], 1);
            SendKey(Code, 1, True);
            PopUpShiftKeys;
            Inc(Index);
            Continue;
          end;
          Separator := Pos(' ', KeyName);
          if Separator <> 0 then
          begin
            RepeatCount := StrToInt(Copy(KeyName, Succ(Separator),
              Length(KeyName) - Separator));
            KeyName := Copy(KeyName, 1, Pred(Separator));
          end;
          if Length(KeyName) = 1 then
            Code := VkKeyScan(KeyName[1])
          else
            Code := StringToVKey(KeyName);
          if Code <> $FFFF then
          begin
            SendKey(Code, RepeatCount, True);
            PopUpShiftKeys;
            Continue;
          end;
        end;
      '~':
        begin
          SendKeyDown(VK_RETURN, 1, True);
          PopUpShiftKeys;
          Inc(Index);
        end;
    else
      Code := VkKeyScan(Keys[Index]);
      if Code <> $FFFF then
      begin
        SendKey(Code, 1, True);
        PopUpShiftKeys;
      end
      else
        DisplayMessage('Invalid KeyName');
      Inc(Index);
    end;
  end;
  Result := True;
  PopUpShiftKeys;
end;
{ @end $5F9F3C }

type
  TExecuteForm = class(TForm) // @size $30C
  public
    FLastControlBottom: Integer; // @offset $2F8
    FOKButton: TButton; // @offset $2FC
    FCancelButton: TButton; // @offset $300
    FControls: TPersistentObjectList; // @offset $304
    FCurrentControl: TControl; // @offset $308
    constructor CreateNew(AOwner: TComponent; Dummy: Integer = 0); reintroduce; // @addr $5FA3E8
    destructor Destroy; override; // @addr $5FA598
    procedure AddInput(const Key, LabelText, DefaultValue: AnsiString); // @addr $5FA5D8
    function GetValue(const Key: AnsiString): AnsiString; // @addr $5FA61C
    procedure Clear; // @addr $5FA69C
    function Execute: Boolean; // @addr $5FA6C8
    function GetControlByName(const Key: AnsiString): TControl; // @addr $5FA828
    function AddControl(const Key, LabelText, ControlKind: AnsiString): TControl; // @addr $5FA86C
    function AddCurrentControlValue(const Value: AnsiString): Boolean; stdcall; // @addr $5FAB9C
    function SelectControl(const Key: AnsiString): TControl; // @addr $5FAC34
    function SetCurrentControlValue(const Value: AnsiString): Boolean; stdcall; // @addr $5FAC50
  end;

var
  ExecuteFormInstance: TExecuteForm; // @addr $9043E4

{ @routine $5FA3E8 TExecuteForm_CreateNew }
constructor TExecuteForm.CreateNew(AOwner: TComponent; Dummy: Integer);
begin
  inherited CreateNew(AOwner, Dummy);
  FControls := TPersistentObjectList.Create;
  BorderStyle := bsToolWindow;
  ClientHeight := 40;
  FLastControlBottom := 0;
  FOKButton := TButton.Create(Self);
  FOKButton.ParentWindow := Handle;
  FOKButton.Parent := Self;
  FOKButton.Caption := 'Ok';
  FOKButton.Left := 53;
  FOKButton.Top := 7;
  FOKButton.Default := True;
  FOKButton.ModalResult := mrOk;
  FCancelButton := TButton.Create(Self);
  FCancelButton.ParentWindow := Handle;
  FCancelButton.Parent := Self;
  FCancelButton.Caption := 'Cancel';
  FCancelButton.Left := 187;
  FCancelButton.Top := 7;
  FCancelButton.Anchors := [akRight, akBottom];
  FCancelButton.Cancel := True;
  FCancelButton.ModalResult := mrCancel;
  Position := poMainFormCenter;
  Visible := False;
end;
{ @end $5FA3E8 }

{ @routine $5FA598 TExecuteForm_Destroy }
destructor TExecuteForm.Destroy;
begin
  if ExecuteFormInstance = Self then
    ExecuteFormInstance := nil;
  FControls.Free;
  inherited Destroy;
end;
{ @end $5FA598 }

{ @routine $5FA5D8 TExecuteForm_AddInput }
procedure TExecuteForm.AddInput(const Key, LabelText, DefaultValue: AnsiString);
begin
  if AddControl(Key, LabelText, 'edit') <> nil then
    SetCurrentControlValue(DefaultValue);
end;
{ @end $5FA5D8 }

{ @routine $5FA61C TExecuteForm_GetValue }
function TExecuteForm.GetValue(const Key: AnsiString): AnsiString;
var
  Control: TControl;
begin
  Control := GetControlByName(Key);
  if (Control <> nil) and (Control is TLabeledEdit) then
    Result := TLabeledEdit(Control).Text
  else if (Control <> nil) and (Control is TComboBox) then
    Result := TComboBox(Control).Text
  else if (Control <> nil) and (Control is TCheckBox) then
    Result := BoolToStr(TCheckBox(Control).Checked, True)
  else
    Result := '';
end;
{ @end $5FA61C }

{ @routine $5FA69C TExecuteForm_Clear }
procedure TExecuteForm.Clear;
begin
  FControls.Clean;
  FCurrentControl := nil;
  FLastControlBottom := 0;
  ClientHeight := 40;
end;
{ @end $5FA69C }

{ @routine $5FA6C8 TExecuteForm_Execute }
function TExecuteForm.Execute: Boolean;
begin
  if FOKButton.Visible and FCancelButton.Visible then
  begin
    FOKButton.Left := 53;
    FOKButton.Top := ClientHeight - 33;
    FCancelButton.Left := 187;
    FCancelButton.Top := ClientHeight - 33;
  end
  else if FOKButton.Visible then
  begin
    FOKButton.Left := (ClientWidth - FOKButton.Width) div 2;
    FOKButton.Top := ClientHeight - 33;
  end
  else
  begin
    if not FCancelButton.Visible then FCancelButton.Caption := 'Close';
    FCancelButton.Visible := True;
    FCancelButton.Left := (ClientWidth - FCancelButton.Width) div 2;
    FCancelButton.Top := ClientHeight - 33;
  end;
  FCancelButton.Enabled := True;
  FOKButton.Enabled := True;
  Result := ShowModal = mrOk;
  FCancelButton.Enabled := False;
  FOKButton.Enabled := False;
end;
{ @end $5FA6C8 }

{ @routine $5FA828 TExecuteForm_GetControlByName }
function TExecuteForm.GetControlByName(const Key: AnsiString): TControl;
var
  Index: Integer;
begin
  for Index := FControls.Count - 1 downto 0 do
  begin
    Result := TControl(FControls.Get(Index));
    if SameText(Result.Name, Key) then
      Exit;
  end;
  Result := nil;
end;
{ @end $5FA828 }

{ @routine $5FA86C TExecuteForm_AddControl }
function TExecuteForm.AddControl(const Key, LabelText, ControlKind: AnsiString): TControl;
var
  Edit: TLabeledEdit;
  List: TComboBox;
  Check: TCheckBox;
  FieldLabel: TLabel;
begin
  if (Key = '') or (GetControlByName(Key) <> nil) then
    Result := nil
  else
  begin
    if SameText(ControlKind, 'edit') then
    begin
      Edit := TLabeledEdit.Create(Self);
      FControls.Add(Edit);
      Edit.Name := Key;
      Edit.ParentWindow := Handle;
      Edit.Parent := Self;
      Edit.Left := 16;
      Edit.Width := ClientWidth - 32;
      if LabelText = '' then Edit.EditLabel.Caption := Key
      else Edit.EditLabel.Caption := LabelText;
      Edit.Text := '';
      Edit.Top := (FLastControlBottom + 5) + Edit.EditLabel.Height + 5;
      FLastControlBottom := Edit.Top + Edit.Height + 1;
      ClientHeight := FLastControlBottom + 40;
      Result := Edit;
    end
    else if SameText(ControlKind, 'list') then
    begin
      List := TComboBox.Create(Self);
      FControls.Add(List);
      List.Name := Key;
      List.ParentWindow := Handle;
      List.Parent := Self;
      List.Left := 16;
      List.Width := ClientWidth - 32;
      FieldLabel := TLabel.Create(Self);
      FControls.Add(FieldLabel);
      FieldLabel.Parent := Self;
      FieldLabel.Left := 16;
      FieldLabel.Width := ClientWidth - 32;
      if LabelText = '' then FieldLabel.Caption := Key
      else FieldLabel.Caption := LabelText;
      List.Text := '';
      FieldLabel.Top := FLastControlBottom + 5;
      List.Top := FieldLabel.Top + FieldLabel.Height + 5;
      FLastControlBottom := List.Top + List.Height + 1;
      ClientHeight := FLastControlBottom + 40;
      Result := List;
    end
    else if SameText(ControlKind, 'check') then
    begin
      Check := TCheckBox.Create(Self);
      FControls.Add(Check);
      Check.Name := Key;
      Check.ParentWindow := Handle;
      Check.Parent := Self;
      Check.Left := 16;
      Check.Width := ClientWidth - 32;
      if LabelText = '' then Check.Caption := Key
      else Check.Caption := LabelText;
      Check.Top := FLastControlBottom + 5;
      FLastControlBottom := Check.Top + Check.Height + 1;
      ClientHeight := FLastControlBottom + 40;
      Result := Check;
    end
    else Result := nil;
  end;
  FCurrentControl := Result;
end;
{ @end $5FA86C }

{ @routine $5FAB9C TExecuteForm_AddCurrentControlValue }
function TExecuteForm.AddCurrentControlValue(const Value: AnsiString): Boolean; stdcall;
begin
  if (FCurrentControl <> nil) and (FCurrentControl is TLabeledEdit) then
    TLabeledEdit(FCurrentControl).Text := Value
  else if (FCurrentControl <> nil) and (FCurrentControl is TComboBox) then
    TComboBox(FCurrentControl).Items.Add(Value)
  else if (FCurrentControl <> nil) and (FCurrentControl is TCheckBox) then
    TCheckBox(FCurrentControl).Checked := StrToBool(Value)
  else
    Result := False;
end;
{ @end $5FAB9C }

{ @routine $5FAC34 TExecuteForm_SelectControl }
function TExecuteForm.SelectControl(const Key: AnsiString): TControl;
begin
  FCurrentControl := GetControlByName(Key);
  { The Windows method only assigns the selected control field. }
end;
{ @end $5FAC34 }

{ @routine $5FAC50 TExecuteForm_SetCurrentControlValue }
function TExecuteForm.SetCurrentControlValue(const Value: AnsiString): Boolean; stdcall;
begin
  if (FCurrentControl <> nil) and (FCurrentControl is TLabeledEdit) then
    TLabeledEdit(FCurrentControl).Text := Value
  else if (FCurrentControl <> nil) and (FCurrentControl is TComboBox) then
    TComboBox(FCurrentControl).Text := Value
  else if (FCurrentControl <> nil) and (FCurrentControl is TCheckBox) then
    TCheckBox(FCurrentControl).Checked := StrToBool(Value);
end;
{ @end $5FAC50 }

{ @routine $5FACE0 FrmExecute }
function FrmExecute: TExecuteForm; // @addr $5FACE0
begin
  if ExecuteFormInstance = nil then
    {$IFDEF EDITOR}
    ExecuteFormInstance := TExecuteForm.CreateNew(Application.MainForm);
    {$ELSE}
    ExecuteFormInstance := TExecuteForm.CreateNew(nil);
    {$ENDIF}
  Result := ExecuteFormInstance;
end;
{ @end $5FACE0 }

{ @routine $5FAD04 DScriptEditorExecuteMenu }
function DScriptEditorExecuteMenu(const smenu: AnsiString): Boolean; stdcall;
{$IFDEF EDITOR}
var
  First, Last, N: Integer;
  Item: TMenuItem;
{$ENDIF}
begin
  Result := False;
  {$IFDEF EDITOR}
  First := 1;
  N := Length(smenu);
  Item := MainForm.MainMenu.Items;
  repeat
    Last := PosEx('\', smenu, First);
    if Last = 0 then Last := N + 1;
    Item := Item.Find(Copy(smenu, First, Last - First));
    if Item = nil then Exit;
    First := Last + 1;
  until First >= N;
  Item.Click;
  Result := True;
  {$ENDIF}
end;
{ @end $5FAD04 }

{ @routine $5FAD10 DScriptEditorLoadMap }
procedure DScriptEditorLoadMap(const sMap: AnsiString); stdcall;
begin
  {$IFDEF EDITOR}
  MainForm.LoadFromFileGameMap(sMap);
  {$ENDIF}
end;
{ @end $5FAD10 }

{ @routine $5FAD18 DScriptEditorSaveMap }
procedure DScriptEditorSaveMap; stdcall;
begin
  {$IFDEF EDITOR}
  MainForm.FileSaveItem.Click;
  {$ENDIF}
end;
{ @end $5FAD18 }

{ @routine $5FAD1C DScriptEditorSaveMapAs }
procedure DScriptEditorSaveMapAs(const map: AnsiString); stdcall;
begin
  {$IFDEF EDITOR}
  MainForm.SaveToFileGameMap(map);
  {$ENDIF}
end;
{ @end $5FAD1C }

{ @routine $5FAD24 DScriptEditorPlayerImportFromFile }
procedure DScriptEditorPlayerImportFromFile(const cplayername, cfilename: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(cplayername));
  if Player <> nil then
  begin
    Player.DestroyGameObjects;
    Player.LoadFromBinFile(cfilename);
  end;
end;
{ @end $5FAD24 }

{ @routine $5FAD58 DScriptEditorPlayerExportToFile }
procedure DScriptEditorPlayerExportToFile(const cplayername, cfilename: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(cplayername));
  if Player <> nil then
    Player.SaveToBinFile(cfilename);
end;
{ @end $5FAD58 }

{ @routine $5FAD80 DScriptEditorPlayerArmiesImportFromFile }
procedure DScriptEditorPlayerArmiesImportFromFile(const cplayername, cfilename: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(cplayername));
  if Player <> nil then
    Player.Armies.LoadFromBinFile(cfilename);
end;
{ @end $5FAD80 }

{ @routine $5FADA8 DScriptEditorPlayerArmiesExportToFile }
procedure DScriptEditorPlayerArmiesExportToFile(const cplayername, cfilename: AnsiString); stdcall;
var
  Player: TXPlayer;
begin
  Player := TXPlayer(DMScript.GetPlayers.GetPlayerByName(cplayername));
  if Player <> nil then
    Player.Armies.SaveToBinFile(cfilename);
end;
{ @end $5FADA8 }

{ @routine $5FADD0 DScriptEditorRegisterMenu }
procedure DScriptEditorRegisterMenu(const smenu: AnsiString; const sstate: AnsiString; const sshortcut: AnsiString); stdcall;
{$IFDEF EDITOR}
var
  Parent, Item, Previous: TMenuItem;
  First, Last, N: Integer;
  Key: Char;
  Shift: TShiftState;
  Code: Integer;
{$ENDIF}
begin
  {$IFDEF EDITOR}
  if TOSWKeyboard.KeyNameToShortcut(sshortcut, Shift, Key) then Code := ShortCut(Ord(Key), Shift)
  else Code := 0;
  First := 1;
  N := Length(smenu);
  Parent := MainForm.MainMenu.Items;
  if Code <> 0 then Previous := MainForm.MainMenu.FindItem(Code, fkShortCut)
  else Previous := nil;
  repeat
    Last := PosEx('\', smenu, First);
    if Last = 0 then Last := N + 1;
    Item := Parent.Find(Copy(smenu, First, Last - First));
    if Item = nil then
    begin
      Item := TMenuItem.Create(MainForm);
      Item.Caption := Copy(smenu, First, Last - First);
      Parent.Add(Item);
    end;
    Parent := Item;
    First := Last + 1;
  until First >= N;
  if Item <> nil then
  begin
    Item.Hint := sstate;
    if TOSWKeyboard.KeyNameToShortcut(sshortcut, Shift, Key) then Item.ShortCut := Code;
    Item.OnClick := MainForm.ScriptMenuExecuteClick;
    if Previous <> nil then Previous.ShortCut := 0;
    MainForm.MainMenu.Items.RethinkHotkeys;
  end;
  {$ENDIF}
end;
{ @end $5FADD0 }

{ @routine $5FADD8 DScriptEditorUnRegisterMenu }
procedure DScriptEditorUnRegisterMenu(const smenu: AnsiString); stdcall;
{$IFDEF EDITOR}
var
  First, Last, N: Integer;
  Item: TMenuItem;
{$ENDIF}
begin
  {$IFDEF EDITOR}
  First := 1;
  N := Length(smenu);
  Item := MainForm.MainMenu.Items;
  repeat
    Last := PosEx('\', smenu, First);
    if Last = 0 then Last := N + 1;
    Item := Item.Find(Copy(smenu, First, Last - First));
    if Item = nil then Exit;
    First := Last + 1;
  until First >= N;
  Item.Free;
  {$ENDIF}
end;
{ @end $5FADD8 }

{ @routine $5FADE0 DScriptEditorMouseMove }
procedure DScriptEditorMouseMove(x, y: Integer); stdcall;
begin
  {$IFDEF LINUX}
  MouseInput.Move([], x, y);
  {$ELSE}
  {$IFDEF EDITOR}
  x := OSWGeometry.Round(MainForm.ClientToScreen(Classes.Point(x, y)).X * $FFFF / Screen.Width);
  y := OSWGeometry.Round(MainForm.ClientToScreen(Classes.Point(x, y)).Y * $FFFF / Screen.Height);
  {$ENDIF}
  mouse_event(MOUSEEVENTF_MOVE or MOUSEEVENTF_ABSOLUTE, x, y, 0, 0);
  {$ENDIF}
end;
{ @end $5FADE0 }

{ @routine $5FAE00 DScriptEditorMousePress }
procedure DScriptEditorMousePress(btn: Integer; press: Integer); stdcall;
var
  X, Y: Integer;
begin
  {$IFDEF LINUX}
  X := System.Round(Mouse.CursorPos.X * $FFFF / Screen.Width);
  Y := System.Round(Mouse.CursorPos.Y * $FFFF / Screen.Height);
  case btn of
    0:
      begin
        if (press = 0) or (press = 1) then MouseInput.Down(mbLeft, []);
        if (press = 0) or (press = 2) then MouseInput.Up(mbLeft, []);
      end;
    1:
      begin
        if (press = 0) or (press = 1) then MouseInput.Down(mbRight, []);
        if (press = 0) or (press = 2) then MouseInput.Up(mbRight, []);
      end;
    2:
      begin
        if (press = 0) or (press = 1) then MouseInput.Down(mbMiddle, []);
        if (press = 0) or (press = 2) then MouseInput.Up(mbMiddle, []);
      end;
  end;
  {$ELSE}
  X := OSWGeometry.Round(Mouse.CursorPos.X * $FFFF / Screen.Width);
  Y := OSWGeometry.Round(Mouse.CursorPos.Y * $FFFF / Screen.Height);
  case btn of
    0:
      begin
        if (press = 0) or (press = 1) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_LEFTDOWN, X, Y, 0, 0);
        if (press = 0) or (press = 2) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_LEFTUP, X, Y, 0, 0);
      end;
    1:
      begin
        if (press = 0) or (press = 1) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_RIGHTDOWN, X, Y, 0, 0);
        if (press = 0) or (press = 2) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_RIGHTUP, X, Y, 0, 0);
      end;
    2:
      begin
        if (press = 0) or (press = 1) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_MIDDLEDOWN, X, Y, 0, 0);
        if (press = 0) or (press = 2) then
          mouse_event(MOUSEEVENTF_ABSOLUTE or MOUSEEVENTF_MIDDLEUP, X, Y, 0, 0);
      end;
  end;
  {$ENDIF}
end;
{ @end $5FAE00 }

{ @routine $5FAF54 DScriptEditorKeyboardType }
procedure DScriptEditorKeyboardType(const avalue: AnsiString); stdcall;
begin
  SendKeys(avalue, False);
end;
{ @end $5FAF54 }

{ @routine $5FAF68 DScriptEditorExecuteShortCut }
procedure DScriptEditorExecuteShortCut(const sshortcut: AnsiString); stdcall;
var
  Key: Char;
  Shift: Classes.TShiftState;
  Code: Integer;
begin
  if TOSWKeyboard.KeyNameToShortcut(sshortcut, Shift, Key) then
  begin
    {$IFDEF LINUX}
    MouseInput.Up(mbLeft, []);
    MouseInput.Up(mbRight, []);
    MouseInput.Up(mbMiddle, []);
    KeyInput.Unapply([ssShift, ssAlt, ssCtrl]);
    if ssLeft in Shift then MouseInput.Down(mbLeft, []);
    if ssRight in Shift then MouseInput.Down(mbRight, []);
    if ssMiddle in Shift then MouseInput.Down(mbMiddle, []);
    KeyInput.Apply(Shift);
    Code := TOSWKeyboard.KeyNameToVirtualKeyCode(Key);
    KeyInput.Press(Code);
    if ssLeft in Shift then MouseInput.Up(mbLeft, []);
    if ssRight in Shift then MouseInput.Up(mbRight, []);
    if ssMiddle in Shift then MouseInput.Up(mbMiddle, []);
    KeyInput.Unapply(Shift);
    {$ELSE}
    keybd_event(VK_LBUTTON, MapVirtualKey(VK_LBUTTON, 0), KEYEVENTF_KEYUP, 0);
    keybd_event(VK_RBUTTON, MapVirtualKey(VK_RBUTTON, 0), KEYEVENTF_KEYUP, 0);
    keybd_event(VK_MBUTTON, MapVirtualKey(VK_MBUTTON, 0), KEYEVENTF_KEYUP, 0);
    keybd_event(VK_SHIFT, MapVirtualKey(VK_SHIFT, 0), KEYEVENTF_KEYUP, 0);
    keybd_event(VK_CONTROL, MapVirtualKey(VK_CONTROL, 0), KEYEVENTF_KEYUP, 0);
    keybd_event(VK_MENU, MapVirtualKey(VK_MENU, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssLeft in Shift then
      keybd_event(VK_LBUTTON, 0, 0, 0);
    if Classes.ssRight in Shift then
      keybd_event(VK_RBUTTON, 0, 0, 0);
    if Classes.ssMiddle in Shift then
      keybd_event(VK_MBUTTON, 0, 0, 0);
    if Classes.ssShift in Shift then
      keybd_event(VK_SHIFT, 0, 0, 0);
    if Classes.ssCtrl in Shift then
      keybd_event(VK_CONTROL, 0, 0, 0);
    if Classes.ssAlt in Shift then
      keybd_event(VK_MENU, 0, 0, 0);
    Code := TOSWKeyboard.KeyNameToVirtualKeyCode(Key);
    keybd_event(Code, $20, 0, 0);
    keybd_event(Code, $20, KEYEVENTF_KEYUP, 0);
    if Classes.ssLeft in Shift then
      keybd_event(VK_LBUTTON, MapVirtualKey(VK_LBUTTON, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssRight in Shift then
      keybd_event(VK_RBUTTON, MapVirtualKey(VK_RBUTTON, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssMiddle in Shift then
      keybd_event(VK_MBUTTON, MapVirtualKey(VK_MBUTTON, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssShift in Shift then
      keybd_event(VK_SHIFT, MapVirtualKey(VK_SHIFT, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssCtrl in Shift then
      keybd_event(VK_CONTROL, MapVirtualKey(VK_CONTROL, 0), KEYEVENTF_KEYUP, 0);
    if Classes.ssAlt in Shift then
      keybd_event(VK_MENU, MapVirtualKey(VK_MENU, 0), KEYEVENTF_KEYUP, 0);
    {$ENDIF}
  end;
end;
{ @end $5FAF68 }

{ @routine $5FB18C DScriptEditorShowMessage }
procedure DScriptEditorShowMessage(const smsg: AnsiString); stdcall;
begin
  {$IFDEF EDITOR}
  ShowMessage(smsg);
  {$ENDIF}
end;
{ @end $5FB18C }

{ @routine $5FB194 DScriptAddEditorFormInput }
procedure DScriptAddEditorFormInput(const skey, slabel, sdefault: AnsiString); stdcall;
begin
  FrmExecute.AddInput(skey, slabel, sdefault);
end;
{ @end $5FB194 }

{ @routine $5FB1B0 DScriptEditorFormClear }
procedure DScriptEditorFormClear(const scaption: AnsiString); stdcall;
begin
  FrmExecute.Clear;
  FrmExecute.Caption := scaption;
  DScriptSetEditorFormButtonNames('Ok', 'Cancel');
end;
{ @end $5FB1B0 }

{ @routine $5FB1FC DScriptSetEditorFormButtonNames }
procedure DScriptSetEditorFormButtonNames(const sok, scancel: AnsiString); stdcall;
begin
  FrmExecute.FOKButton.Caption := sok;
  FrmExecute.FOKButton.Visible := sok <> '';
  FrmExecute.FCancelButton.Caption := scancel;
  FrmExecute.FCancelButton.Visible := sok <> '';
end;
{ @end $5FB1FC }

{ @routine $5FB25C DScriptEditorFormExecute }
function DScriptEditorFormExecute: Boolean; stdcall;
begin
  Result := FrmExecute.Execute;
end;
{ @end $5FB25C }

{ @routine $5FB268 DScriptGetEditorFormValue }
function DScriptGetEditorFormValue(const skey: AnsiString): AnsiString; stdcall;
begin
  Result := FrmExecute.GetValue(skey);
end;
{ @end $5FB268 }

{ @routine $5FB280 DScriptSetEditorCurrentControl }
function DScriptSetEditorCurrentControl(const skey: AnsiString): Boolean; stdcall;
begin
  Result := FrmExecute.SelectControl(skey) <> nil;
end;
{ @end $5FB280 }

{ @routine $5FB29C DScriptAddEditorControl }
function DScriptAddEditorControl(const skey, slabel, sclass: AnsiString): Boolean; stdcall;
begin
  Result := FrmExecute.AddControl(skey, slabel, sclass) <> nil;
end;
{ @end $5FB29C }

{ @routine $5FB2BC DScriptSetEditorControlValue }
function DScriptSetEditorControlValue(const svalue: AnsiString): Boolean; stdcall;
begin
  FrmExecute.SetCurrentControlValue(svalue);
  Result := True;
end;
{ @end $5FB2BC }

{ @routine $5FB2D4 DScriptAddEditorControlValue }
function DScriptAddEditorControlValue(const svalue: AnsiString): Boolean; stdcall;
begin
  FrmExecute.AddCurrentControlValue(svalue);
  Result := True;
end;
{ @end $5FB2D4 }

{ @routine $5FB2EC DScriptEditorProfManagerStart }
procedure DScriptEditorProfManagerStart; stdcall;
begin
  ProfilerManager.StartProfiler;
end;
{ @end $5FB2EC }

{ @routine $5FB2F8 DScriptEditorProfManagerStop }
procedure DScriptEditorProfManagerStop; stdcall;
begin
  ProfilerManager.StopProfiler;
end;
{ @end $5FB2F8 }

{ @routine $5FB304 DScriptEditorProfManagerShowReport }
procedure DScriptEditorProfManagerShowReport; stdcall;
begin
  ProfilerManager.ShowReport;
end;
{ @end $5FB304 }

{ @routine $5FB310 DScriptEditorProfManagerGetProfilerHandleByName }
function DScriptEditorProfManagerGetProfilerHandleByName(const sname: AnsiString): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(ProfilerManager.GetProfilerByName(sname));
  {$ELSE}
  Result := PtrInt(ProfilerManager.GetProfilerByName(sname));
  {$ENDIF}{$ELSE}
  Result := PtrInt(ProfilerManager.GetProfilerByName(sname));
  {$ENDIF}
end;
{ @end $5FB310 }

{ @routine $5FB324 DScriptEditorProfManagerCreateProfiler }
function DScriptEditorProfManagerCreateProfiler(const sname: AnsiString): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := ScriptObjToHandle(ProfilerManager.CreateProfiler(sname));
  {$ELSE}
  Result := PtrInt(ProfilerManager.CreateProfiler(sname));
  {$ENDIF}{$ELSE}
  Result := PtrInt(ProfilerManager.CreateProfiler(sname));
  {$ENDIF}
end;
{ @end $5FB324 }

{ @routine $5FB338 DScriptEditorProfManagerDestroyProfiler }
procedure DScriptEditorProfManagerDestroyProfiler(const sname: AnsiString); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Item: TProfilerItem;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Item := ProfilerManager.GetProfilerByName(sname);
  if Item <> nil then
  begin
    ScriptUnregisterObj(Item);
    Item.Free;
  end;
  {$ELSE}
  ProfilerManager.GetProfilerByName(sname).Free;
  {$ENDIF}{$ELSE}
  ProfilerManager.GetProfilerByName(sname).Free;
  {$ENDIF}
end;
{ @end $5FB338 }

{ @routine $5FB354 DScriptEditorProfilerBegin }
procedure DScriptEditorProfilerBegin(profhandle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Item: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Item := ScriptHandleToObj(profhandle, TProfilerItem);
  if Item <> nil then TProfilerItem(Item).BeginProfiler;
  {$ELSE}
  if profhandle <> 0 then TProfilerItem(PtrInt(profhandle)).BeginProfiler;
  {$ENDIF}{$ELSE}
  if profhandle <> 0 then TProfilerItem(PtrInt(profhandle)).BeginProfiler;
  {$ENDIF}
end;
{ @end $5FB354 }

{ @routine $5FB368 DScriptEditorProfilerEnd }
procedure DScriptEditorProfilerEnd(profhandle: Integer); stdcall;
{$IFDEF CPUX86_64}{$IFDEF FPC}
var
  Item: TObject;
{$ENDIF}{$ENDIF}
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Item := ScriptHandleToObj(profhandle, TProfilerItem);
  if Item <> nil then TProfilerItem(Item).EndProfiler;
  {$ELSE}
  if profhandle <> 0 then TProfilerItem(PtrInt(profhandle)).EndProfiler;
  {$ENDIF}{$ELSE}
  if profhandle <> 0 then TProfilerItem(PtrInt(profhandle)).EndProfiler;
  {$ENDIF}
end;
{ @end $5FB368 }

{ @routine $5FB37C DScriptEditorStartCapture }
procedure DScriptEditorStartCapture; stdcall;
begin
  {$IFDEF EDITOR}
  if not Assigned(MainForm.CaptureForm) then
    MainForm.CaptureForm := TFormCapture.Create(MainForm, MainForm.Project);
  MainForm.CaptureForm.StartCapture;
  {$ENDIF}
end;
{ @end $5FB37C }

{ @routine $5FB380 DScriptEditorStopCapture }
procedure DScriptEditorStopCapture; stdcall;
begin
  {$IFDEF EDITOR}
  if Assigned(MainForm.CaptureForm) then MainForm.CaptureForm.StopCapture;
  {$ENDIF}
end;
{ @end $5FB380 }

{ @routine $5FB384 DScriptEditorGetCaptureMode }
function DScriptEditorGetCaptureMode: Integer; stdcall;
begin
  {$IFDEF EDITOR}
  if Assigned(MainForm.CaptureForm) then Result := Ord(MainForm.CaptureForm.Mode)
  else Result := 0;
  {$ELSE}
  { The native callback returns without setting EAX. }
  {$ENDIF}
end;
{ @end $5FB384 }

{ @routine $5FB388 DScriptEditorGetWorldViewerVisible }
function DScriptEditorGetWorldViewerVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FWorldViewer.FVisible;
end;
{ @end $5FB388 }

{ @routine $5FB3A0 DScriptEditorSetWorldViewerVisible }
procedure DScriptEditorSetWorldViewerVisible(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.SetVisible(val);
end;
{ @end $5FB3A0 }

{ @routine $5FB3C4 DScriptEditorGetWorldViewerCollisionVisible }
function DScriptEditorGetWorldViewerCollisionVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionVisible;
end;
{ @end $5FB3C4 }

{ @routine $5FB3E0 DScriptEditorSetWorldViewerCollisionVisible }
procedure DScriptEditorSetWorldViewerCollisionVisible(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionVisible := val;
end;
{ @end $5FB3E0 }

{ @routine $5FB404 DScriptEditorGetWorldViewerTopologyVisible }
function DScriptEditorGetWorldViewerTopologyVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyVisible;
end;
{ @end $5FB404 }

{ @routine $5FB420 DScriptEditorSetWorldViewerTopologyVisible }
procedure DScriptEditorSetWorldViewerTopologyVisible(val: Boolean); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyVisible := val;
end;
{ @end $5FB420 }

{ @routine $5FB444 DScriptEditorGetWorldViewerCollisionOffset }
function DScriptEditorGetWorldViewerCollisionOffset: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionOffset;
end;
{ @end $5FB444 }

{ @routine $5FB468 DScriptEditorSetWorldViewerCollisionOffset }
procedure DScriptEditorSetWorldViewerCollisionOffset(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.SetOffset(val);
end;
{ @end $5FB468 }

{ @routine $5FB48C DScriptEditorGetWorldViewerTopologyOffset }
function DScriptEditorGetWorldViewerTopologyOffset: Single; stdcall;
begin
  Result := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyOffset;
end;
{ @end $5FB48C }

{ @routine $5FB4B0 DScriptEditorSetWorldViewerTopologyOffset }
procedure DScriptEditorSetWorldViewerTopologyOffset(val: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.SetTopOffset(val);
end;
{ @end $5FB4B0 }

{ @routine $5FB4D4 DScriptEditorGetWorldViewerCollisionColor }
procedure DScriptEditorGetWorldViewerCollisionColor(var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
begin
  r := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionColor[0];
  g := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionColor[1];
  b := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionColor[2];
  a := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerCollisionColor[3];
end;
{ @end $5FB4D4 }

{ @routine $5FB554 DScriptEditorSetWorldViewerCollisionColor }
procedure DScriptEditorSetWorldViewerCollisionColor(r, g, b, a: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.SetColor(
    VectorMake(r, g, b, a));
end;
{ @end $5FB554 }

{ @routine $5FB594 DScriptEditorGetWorldViewerTopologyColor }
procedure DScriptEditorGetWorldViewerTopologyColor(var r: Single; var g: Single; var b: Single; var a: Single); stdcall;
begin
  r := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyColor[0];
  g := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyColor[1];
  b := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyColor[2];
  a := DMScript.FProject.RenderTree.FWorldViewer.FWorldViewerTopologyColor[3];
end;
{ @end $5FB594 }

{ @routine $5FB614 DScriptEditorSetWorldViewerTopologyColor }
procedure DScriptEditorSetWorldViewerTopologyColor(r, g, b, a: Single); stdcall;
begin
  DMScript.FProject.RenderTree.FWorldViewer.SetTopColor(
    VectorMake(r, g, b, a));
end;
{ @end $5FB614 }

{ @routine $5FB654 DScriptEditorBrushGetVisible }
function DScriptEditorBrushGetVisible: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FVisible;
end;
{ @end $5FB654 }

{ @routine $5FB668 DScriptEditorBrushSetVisible }
procedure DScriptEditorBrushSetVisible(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.SetVisible(val);
end;
{ @end $5FB668 }

{ @routine $5FB688 DScriptEditorBrushGetMode }
function DScriptEditorBrushGetMode: Integer; stdcall;
begin
  Result := Ord(DMScript.FProject.FEditManager.EditorBrush.FMode);
end;
{ @end $5FB688 }

{ @routine $5FB6A0 DScriptEditorBrushSetMode }
procedure DScriptEditorBrushSetMode(const val: Integer); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FMode := TXEditorBrushMode(val);
end;
{ @end $5FB6A0 }

{ @routine $5FB6C0 DScriptEditorBrushSetShowGroupTransform }
procedure DScriptEditorBrushSetShowGroupTransform(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowGroupTransform := val;
end;
{ @end $5FB6C0 }

{ @routine $5FB6E0 DScriptEditorBrushGetShowGroupTransform }
function DScriptEditorBrushGetShowGroupTransform: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowGroupTransform;
end;
{ @end $5FB6E0 }

{ @routine $5FB6F8 DScriptEditorBrushSetShowWorldTransform }
procedure DScriptEditorBrushSetShowWorldTransform(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowWorldTransform := val;
end;
{ @end $5FB6F8 }

{ @routine $5FB718 DScriptEditorBrushGetShowWorldTransform }
function DScriptEditorBrushGetShowWorldTransform: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowWorldTransform;
end;
{ @end $5FB718 }

{ @routine $5FB730 DScriptEditorBrushSetShowBoundingBox }
procedure DScriptEditorBrushSetShowBoundingBox(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowBoundingBox := val;
end;
{ @end $5FB730 }

{ @routine $5FB750 DScriptEditorBrushGetShowBoundingBox }
function DScriptEditorBrushGetShowBoundingBox: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowBoundingBox;
end;
{ @end $5FB750 }

{ @routine $5FB768 DScriptEditorBrushSetShowCustAABBinSP }
procedure DScriptEditorBrushSetShowCustAABBinSP(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowCustAABBinSP := val;
end;
{ @end $5FB768 }

{ @routine $5FB788 DScriptEditorBrushGetShowCustAABBinSP }
function DScriptEditorBrushGetShowCustAABBinSP: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowCustAABBinSP;
end;
{ @end $5FB788 }

{ @routine $5FB7A0 DScriptEditorBrushSetShowTerrainBrush }
procedure DScriptEditorBrushSetShowTerrainBrush(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowTerrainBrush := val;
end;
{ @end $5FB7A0 }

{ @routine $5FB7C0 DScriptEditorBrushGetShowTerrainBrush }
function DScriptEditorBrushGetShowTerrainBrush: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowTerrainBrush;
end;
{ @end $5FB7C0 }

{ @routine $5FB7D8 DScriptEditorBrushSetShowTrackPoints }
procedure DScriptEditorBrushSetShowTrackPoints(const val: Boolean); stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.FShowTrackPoints := val;
end;
{ @end $5FB7D8 }

{ @routine $5FB7F8 DScriptEditorBrushGetShowTrackPoints }
function DScriptEditorBrushGetShowTrackPoints: Boolean; stdcall;
begin
  Result := DMScript.FProject.FEditManager.EditorBrush.FShowTrackPoints;
end;
{ @end $5FB7F8 }

{ @routine $5FB810 DScriptEditorBrushClearTargetObjects }
procedure DScriptEditorBrushClearTargetObjects; stdcall;
begin
  DMScript.FProject.FEditManager.EditorBrush.ClearTargetObjects;
end;
{ @end $5FB810 }

{ @routine $5FB828 DScriptEditorBrushAddTargetObject }
procedure DScriptEditorBrushAddTargetObject(const hnd: Integer); stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  DMScript.FProject.FEditManager.EditorBrush.AddTargetObject(TOSWBaseSceneObject(ScriptHandleToObj(hnd, TOSWBaseSceneObject)));
  {$ELSE}
  DMScript.FProject.FEditManager.EditorBrush.AddTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  DMScript.FProject.FEditManager.EditorBrush.AddTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $5FB828 }

{ @routine $5FB848 DScriptEditorBrushRemoveTargetObject }
procedure DScriptEditorBrushRemoveTargetObject(const hnd: Integer); stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  DMScript.FProject.FEditManager.EditorBrush.RemoveTargetObject(TOSWBaseSceneObject(ScriptHandleToObj(hnd, TOSWBaseSceneObject)));
  {$ELSE}
  DMScript.FProject.FEditManager.EditorBrush.RemoveTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  DMScript.FProject.FEditManager.EditorBrush.RemoveTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $5FB848 }

{ @routine $5FB868 DScriptEditorBrushIndexOfTargetObject }
function DScriptEditorBrushIndexOfTargetObject(const hnd: Integer): Integer; stdcall;
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  Result := DMScript.FProject.FEditManager.EditorBrush.IndexOfTargetObject(TOSWBaseSceneObject(ScriptHandleToObj(hnd, TOSWBaseSceneObject)));
  {$ELSE}
  Result := DMScript.FProject.FEditManager.EditorBrush.IndexOfTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}{$ELSE}
  Result := DMScript.FProject.FEditManager.EditorBrush.IndexOfTargetObject(TOSWBaseSceneObject(PtrInt(hnd)));
  {$ENDIF}
end;
{ @end $5FB868 }

{ @routine $5FB888 DScriptEditorSetWindowSize }
procedure DScriptEditorSetWindowSize(left, top, width, height: Integer); stdcall;
{$IFDEF EDITOR}
var
  DX, DY: Integer;
{$ENDIF}
begin
  {$IFDEF EDITOR}
  Application.MainForm.WindowState := wsNormal;
  DX := Application.MainForm.ClientWidth - DMScript.FProject.Viewer.Width;
  DY := Application.MainForm.ClientHeight - DMScript.FProject.Viewer.Height;
  Application.MainForm.ClientWidth := width + DX;
  Application.MainForm.ClientHeight := height + DY;
  Application.MainForm.Left := left;
  Application.MainForm.Top := top;
  {$ENDIF}
end;
{ @end $5FB888 }

// @unit-initialization $5FB8C0
// @unit-finalization $5FB890
initialization
end.
