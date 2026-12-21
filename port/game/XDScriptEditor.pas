unit XDScriptEditor;
{$I oc3.inc}

{ Script API of the editor: player/army import and export, simulated mouse and keyboard input (a SendKeys
  routine that parses SendKeys strings with shift prefixes, parentheses and braced key names into keybd_event calls), a runtime-built input form (TExecuteForm:
  labeled edits, combo boxes and check boxes with Ok/Cancel), the profiler manager, the world viewer collision and
  topology overlays and the editor brush flags: the native unit XDScriptEditor (code 0x005F9B6C..0x005FB8C7).
  RegisterUnit (0x005F84B8) registers 70 native functions with the script unit through TDSUnit slot $30
  (Sub_0051A78C) with the original declaration strings in the original order and returns False like the original;
  the script engine calls each DScript* function (stdcall). Translated from this repository's decomp/ recovery and
  the disassembly of the game binary; the form uses the LCL instead of the VCL.
  PORT: script handles are object references kept in a script Integer, exactly as in the 32-bit original. }

interface

uses Windows, Messages, Classes, SysUtils, Controls, StdCtrls, ExtCtrls, Forms, dsUnit, OSWPersistentClasses;

type
  { native class 0x5FA2B4 }
  TExecuteForm = class(TForm)
  public
    FNextTop: Integer;                         { 2F8 bottom of the last control }
    FOkButton: TButton;                        { 2FC }
    FCancelButton: TButton;                    { 300 }
    FControls: TPersistentObjectList;          { 304 the created controls (and combo labels) }
    FCurrent: TControl;                        { 308 the current control }
    constructor CreateNew(AOwner: TComponent; Num: Integer = 0); override;     { 0x005FA3E8 }
    destructor Destroy; override;                                               { 0x005FA598 }
    procedure Sub_005FA5D8(const Name, Caption, Default: AnsiString);           { add an edit with a value }
    function Sub_005FA61C(const Name: AnsiString): AnsiString;                  { value of a control }
    procedure Sub_005FA69C;                                                     { clear }
    function Sub_005FA6C8: Boolean;                                             { execute (ShowModal = mrOk) }
    function Sub_005FA828(const Name: AnsiString): TControl;                    { control by name }
    function Sub_005FA86C(const Name, Caption, Kind: AnsiString): TControl;     { add a control }
    procedure Sub_005FAB9C(const Value: AnsiString);                            { add a value to the current }
    function Sub_005FAC34(const Name: AnsiString): Boolean;                     { select the current control }
    procedure Sub_005FAC50(const Value: AnsiString);                            { set the current control value }
  end;

var
  G_009043E4: TExecuteForm = nil;             { 0x9043E4 the input form of the editor scripts }

function Sub_005F9F3C(const SendKeysString: AnsiString; Wait: Boolean): Boolean;   { SendKeys }
function Sub_005FACE0: TExecuteForm;                                               { the input form (created on demand) }

function RegisterUnit(AUnit: TDSUnit): Boolean;
function Sub_005F84B8(AUnit: TDSUnit): Boolean; inline;

implementation

uses
  D7StrFloat, OSWVectorTypes, OSWGeometry, OSWScene, GameUnit214, XDMScript, XProject, XPlayer, XManager, XProfiler, XWorldViewer,
  XEditorBrushes;

type
  { 0x8F786B: 257-byte records (ShortString name + virtual key), sorted by name for the binary search }
  TSendKeyRec = packed record
    Name: ShortString;
    VKey: Byte;
  end;

const
  MaxSendKeyRecs = 41;
  SendKeyRecs: array[1..MaxSendKeyRecs] of TSendKeyRec = (
    (Name: 'BKSP'; VKey: $08), (Name: 'BS'; VKey: $08), (Name: 'BACKSPACE'; VKey: $08), (Name: 'BREAK'; VKey: $03),
    (Name: 'CAPSLOCK'; VKey: $14), (Name: 'CLEAR'; VKey: $0C), (Name: 'DEL'; VKey: $2E), (Name: 'DELETE'; VKey: $2E),
    (Name: 'DOWN'; VKey: $28), (Name: 'END'; VKey: $23), (Name: 'ENTER'; VKey: $0D), (Name: 'ESC'; VKey: $1B),
    (Name: 'ESCAPE'; VKey: $1B), (Name: 'F1'; VKey: $70), (Name: 'F10'; VKey: $79), (Name: 'F11'; VKey: $7A),
    (Name: 'F12'; VKey: $7B), (Name: 'F13'; VKey: $7C), (Name: 'F14'; VKey: $7D), (Name: 'F15'; VKey: $7E),
    (Name: 'F16'; VKey: $7F), (Name: 'F2'; VKey: $71), (Name: 'F3'; VKey: $72), (Name: 'F4'; VKey: $73),
    (Name: 'F5'; VKey: $74), (Name: 'F6'; VKey: $75), (Name: 'F7'; VKey: $76), (Name: 'F8'; VKey: $77),
    (Name: 'F9'; VKey: $78), (Name: 'HELP'; VKey: $2F), (Name: 'HOME'; VKey: $24), (Name: 'INS'; VKey: $2D),
    (Name: 'LEFT'; VKey: $25), (Name: 'NUMLOCK'; VKey: $90), (Name: 'PGDN'; VKey: $22), (Name: 'PGUP'; VKey: $21),
    (Name: 'PRTSC'; VKey: $2A), (Name: 'RIGHT'; VKey: $27), (Name: 'SCROLLLOCK'; VKey: $91), (Name: 'TAB'; VKey: $09),
    (Name: 'UP'; VKey: $26));

  { 0x8FA298 }
  ExtendedVKeys: set of Byte = [$21..$28, $2D, $2E];

{ 0x5F9B6C }
procedure DisplayMessage(Msg: PAnsiChar);
begin
  MessageBoxA(0, Msg, 'SendKeys', 0);
end;

{ 0x5F9B88 }
function BitSet(BitTable, Mask: Byte): Boolean;
begin
  Result := (BitTable and Mask) <> 0;
end;

{ 0x5F9B90 }
procedure SetBit(var BitTable: Byte; Mask: Byte);
begin
  BitTable := BitTable or Mask;
end;

{ 0x5F9DE8: binary search of the key name table; $FFFF (and a message) if not found }
function StringToVKey(KeyString: ShortString): Word;
var
  Found, Finished: Boolean;
  Bottom, Top, Middle: Byte;
begin
  Result := $FFFF;
  Bottom := 1;
  Top := MaxSendKeyRecs;
  Found := False;
  Middle := Byte((Integer(Bottom) + Integer(Top)) shr 1);
  repeat
    Finished := (Middle = Bottom) or (Middle = Top);
    if KeyString = SendKeyRecs[Middle].Name then
    begin
      Found := True;
      Result := SendKeyRecs[Middle].VKey;
    end
    else
    begin
      if KeyString > SendKeyRecs[Middle].Name then
        Bottom := Middle
      else
        Top := Middle;
      Middle := Byte((Integer(Bottom) + Integer(Top) + 1) div 2);
    end;
  until Found or Finished;
  if Result = $FFFF then
    DisplayMessage('Invalid Key Name');
end;

{ 0x5F9F3C }
function Sub_005F9F3C(const SendKeysString: AnsiString; Wait: Boolean): Boolean;
var
  UsingParens, ShiftDown, ControlDown, AltDown, FoundClose: Boolean;
  PosSpace: Byte;
  I, L: Integer;
  NumTimes, MKey: Word;
  KeyString: string[20];
  S: AnsiString;

  { 0x5F9B94 }
  procedure KeyboardEvent(VKey, ScanCode: Byte; Flags: Cardinal);
  var
    KeyboardMsg: TMsg;
  begin
    keybd_event(VKey, ScanCode, Flags, 0);
    if Wait then
      while PeekMessageA(KeyboardMsg, 0, WM_KEYFIRST, WM_KEYLAST, PM_REMOVE) do
      begin
        TranslateMessage(KeyboardMsg);
        DispatchMessageA(KeyboardMsg);
      end;
  end;

  { 0x5F9BE0 }
  procedure SendKeyDown(VKey: Byte; NumTimes: Word; GenUpMsg: Boolean);
  var
    Cnt: Word;
    ScanCode: Byte;
    NumState: Boolean;
    KeyboardState: array[0..255] of Byte;
  begin
    if VKey = VK_NUMLOCK then
    begin
      NumState := (GetKeyState(VK_NUMLOCK) and 1) <> 0;
      GameUnit214.Sub_005A27D0(@KeyboardState);
      if NumState then
        KeyboardState[VK_NUMLOCK] := KeyboardState[VK_NUMLOCK] and not 1
      else
        KeyboardState[VK_NUMLOCK] := KeyboardState[VK_NUMLOCK] or 1;
      SetKeyboardState(@KeyboardState);
      Exit;
    end;
    ScanCode := Lo(MapVirtualKeyA(VKey, 0));
    Cnt := NumTimes;
    while Cnt > 0 do
    begin
      if VKey in ExtendedVKeys then
      begin
        KeyboardEvent(VKey, ScanCode, KEYEVENTF_EXTENDEDKEY);
        if GenUpMsg then
          KeyboardEvent(VKey, ScanCode, KEYEVENTF_EXTENDEDKEY or KEYEVENTF_KEYUP);
      end
      else
      begin
        KeyboardEvent(VKey, ScanCode, 0);
        if GenUpMsg then
          KeyboardEvent(VKey, ScanCode, KEYEVENTF_KEYUP);
      end;
      Dec(Cnt);
    end;
  end;

  { 0x5F9CC0: an extended key is released with flags 0 (as in the original) }
  procedure SendKeyUp(VKey: Byte);
  var
    ScanCode: Byte;
  begin
    ScanCode := Lo(MapVirtualKeyA(VKey, 0));
    if VKey in ExtendedVKeys then
      KeyboardEvent(VKey, ScanCode, 0)
    else
      KeyboardEvent(VKey, ScanCode, KEYEVENTF_KEYUP);
  end;

  { 0x5F9D10 }
  procedure SendKey(MKey: Word; NumTimes: Word; GenDownMsg: Boolean);
  var
    Shift: Byte;
  begin
    Shift := Byte(MKey shr 8);
    if BitSet(Shift, 1) then SendKeyDown(VK_SHIFT, 1, False);
    if BitSet(Shift, 2) then SendKeyDown(VK_CONTROL, 1, False);
    if BitSet(Shift, 4) then SendKeyDown(VK_MENU, 1, False);
    SendKeyDown(Byte(MKey), NumTimes, GenDownMsg);
    if BitSet(Shift, 1) then SendKeyUp(VK_SHIFT);
    if BitSet(Shift, 2) then SendKeyUp(VK_CONTROL);
    if BitSet(Shift, 4) then SendKeyUp(VK_MENU);
  end;

  { 0x5F9ED8 }
  procedure PopUpShiftKeys;
  begin
    if not UsingParens then
    begin
      if ShiftDown then SendKeyUp(VK_SHIFT);
      if ControlDown then SendKeyUp(VK_CONTROL);
      if AltDown then SendKeyUp(VK_MENU);
      ShiftDown := False;
      ControlDown := False;
      AltDown := False;
    end;
  end;

var
  Hi: Byte;
begin
  S := SendKeysString;
  Result := False;
  UsingParens := False;
  ShiftDown := False;
  ControlDown := False;
  AltDown := False;
  I := 1;
  L := Length(S);
  if L = 0 then Exit;
  while I <= L do
  begin
    case S[I] of
      '(':
        begin
          UsingParens := True;
          Inc(I);
        end;
      ')':
        begin
          UsingParens := False;
          PopUpShiftKeys;
          Inc(I);
        end;
      '%':
        begin
          AltDown := True;
          SendKeyDown(VK_MENU, 1, False);
          Inc(I);
        end;
      '+':
        begin
          ShiftDown := True;
          SendKeyDown(VK_SHIFT, 1, False);
          Inc(I);
        end;
      '^':
        begin
          ControlDown := True;
          SendKeyDown(VK_CONTROL, 1, False);
          Inc(I);
        end;
      '{':
        begin
          NumTimes := 1;
          if PAnsiChar(S)[I] = '{' then     { S[I + 1] }
          begin
            MKey := $DB;
            Hi := Byte(MKey shr 8);
            SetBit(Hi, 1);
            MKey := (Word(Hi) shl 8) or (MKey and $FF);
            SendKey(MKey, 1, True);
            PopUpShiftKeys;
            Inc(I, 3);
            Continue;
          end;
          KeyString := '';
          FoundClose := False;
          while I <= L do
          begin
            Inc(I);
            if PAnsiChar(S)[I - 1] = '}' then
            begin
              FoundClose := True;
              Inc(I);
              Break;
            end;
            KeyString := KeyString + UpCase(PAnsiChar(S)[I - 1]);
          end;
          if not FoundClose then
          begin
            DisplayMessage('No Close');
            Exit;
          end;
          if PAnsiChar(S)[I - 1] = '}' then
          begin
            MKey := $DD;
            Hi := Byte(MKey shr 8);
            SetBit(Hi, 1);
            MKey := (Word(Hi) shl 8) or (MKey and $FF);
            SendKey(MKey, 1, True);
            PopUpShiftKeys;
            Inc(I);
            Continue;
          end;
          PosSpace := Pos(' ', KeyString);
          if PosSpace <> 0 then
          begin
            NumTimes := Word(D7StrToInt(AnsiString(Copy(KeyString, PosSpace + 1, Length(KeyString) - PosSpace))));
            KeyString := Copy(KeyString, 1, PosSpace - 1);
          end;
          if Length(KeyString) = 1 then
            MKey := Word(VkKeyScanA(KeyString[1]))
          else
            MKey := StringToVKey(KeyString);
          if MKey <> $FFFF then
          begin
            SendKey(MKey, NumTimes, True);
            PopUpShiftKeys;
          end;
        end;
      '~':
        begin
          SendKeyDown(VK_RETURN, 1, True);
          PopUpShiftKeys;
          Inc(I);
        end;
    else
      begin
        MKey := Word(VkKeyScanA(S[I]));
        if MKey <> $FFFF then
        begin
          SendKey(MKey, 1, True);
          PopUpShiftKeys;
        end
        else
          DisplayMessage('Invalid KeyName');
        Inc(I);
      end;
    end;
  end;
  Result := True;
  PopUpShiftKeys;
end;

{ TExecuteForm }

constructor TExecuteForm.CreateNew(AOwner: TComponent; Num: Integer);
begin
  inherited CreateNew(AOwner, Num);
  FControls := TPersistentObjectList.Create;
  BorderStyle := bsToolWindow;
  ClientHeight := 40;
  FNextTop := 0;
  FOkButton := TButton.Create(Self);
  FOkButton.ParentWindow := Handle;
  FOkButton.Parent := Self;
  FOkButton.Caption := 'Ok';
  FOkButton.Left := $35;
  FOkButton.Top := 7;
  FOkButton.Default := True;
  FOkButton.ModalResult := 1;
  FCancelButton := TButton.Create(Self);
  FCancelButton.ParentWindow := Handle;
  FCancelButton.Parent := Self;
  FCancelButton.Caption := 'Cancel';
  FCancelButton.Left := $BB;
  FCancelButton.Top := 7;
  FCancelButton.Anchors := [akRight, akBottom];
  FCancelButton.Cancel := True;
  FCancelButton.ModalResult := 2;
  Position := poMainFormCenter;
  Visible := False;
end;

destructor TExecuteForm.Destroy;
begin
  if Self = G_009043E4 then
    G_009043E4 := nil;
  FControls.Free;
  inherited Destroy;
end;

procedure TExecuteForm.Sub_005FA5D8(const Name, Caption, Default: AnsiString);
begin
  if Sub_005FA86C(Name, Caption, 'edit') <> nil then
    Sub_005FAC50(Default);
end;

function TExecuteForm.Sub_005FA61C(const Name: AnsiString): AnsiString;
var
  C: TControl;
begin
  C := Sub_005FA828(Name);
  if (C <> nil) and (C is TLabeledEdit) then
    Result := TLabeledEdit(C).Text
  else if (C <> nil) and (C is TComboBox) then
    Result := TComboBox(C).Text
  else if (C <> nil) and (C is TCheckBox) then
    Result := BoolToStr(TCheckBox(C).Checked, True)
  else
    Result := '';
end;

procedure TExecuteForm.Sub_005FA69C;
begin
  FControls.Clean;
  FCurrent := nil;
  FNextTop := 0;
  ClientHeight := 40;
end;

function TExecuteForm.Sub_005FA6C8: Boolean;
begin
  if FOkButton.Visible and FCancelButton.Visible then
  begin
    FOkButton.Left := $35;
    FOkButton.Top := ClientHeight - $21;
    FCancelButton.Left := $BB;
    FCancelButton.Top := ClientHeight - $21;
  end
  else if FOkButton.Visible then
  begin
    FOkButton.Left := (ClientWidth - FOkButton.Width) div 2;
    FOkButton.Top := ClientHeight - $21;
  end
  else
  begin
    if not FCancelButton.Visible then
      FCancelButton.Caption := 'Close';
    FCancelButton.Visible := True;
    FCancelButton.Left := (ClientWidth - FCancelButton.Width) div 2;
    FCancelButton.Top := ClientHeight - $21;
  end;
  FCancelButton.Enabled := True;
  FOkButton.Enabled := True;
  Result := ShowModal = 1;
  FCancelButton.Enabled := False;
  FOkButton.Enabled := False;
end;

function TExecuteForm.Sub_005FA828(const Name: AnsiString): TControl;
var
  I: Integer;
begin
  for I := FControls.Count - 1 downto 0 do
  begin
    Result := TControl(FControls.Sub_0089DF30(I));
    if SameText(Result.Name, Name) then Exit;
  end;
  Result := nil;
end;

function TExecuteForm.Sub_005FA86C(const Name, Caption, Kind: AnsiString): TControl;
var
  E: TLabeledEdit;
  C: TComboBox;
  B: TCheckBox;
  L: TLabel;
begin
  if (Name = '') or (Sub_005FA828(Name) <> nil) then
    Result := nil
  else if SameText(Kind, 'edit') then
  begin
    E := TLabeledEdit.Create(Self);
    FControls.Sub_0089DD90(E);
    E.Name := Name;
    E.ParentWindow := Handle;
    E.Parent := Self;
    E.Left := $10;
    E.Width := ClientWidth - $20;
    if Caption = '' then E.EditLabel.Caption := Name else E.EditLabel.Caption := Caption;
    E.Text := '';
    E.Top := E.EditLabel.Height + (FNextTop + 5) + 5;
    FNextTop := E.Top + E.Height + 1;
    ClientHeight := FNextTop + $28;
    Result := E;
  end
  else if SameText(Kind, 'list') then
  begin
    C := TComboBox.Create(Self);
    FControls.Sub_0089DD90(C);
    C.Name := Name;
    C.ParentWindow := Handle;
    C.Parent := Self;
    C.Left := $10;
    C.Width := ClientWidth - $20;
    L := TLabel.Create(Self);
    FControls.Sub_0089DD90(L);
    L.Parent := Self;
    L.Left := $10;
    L.Width := ClientWidth - $20;
    if Caption = '' then L.Caption := Name else L.Caption := Caption;
    C.Text := '';
    L.Top := FNextTop + 5;
    C.Top := L.Top + L.Height + 5;
    FNextTop := C.Top + C.Height + 1;
    ClientHeight := FNextTop + $28;
    Result := C;
  end
  else if SameText(Kind, 'check') then
  begin
    B := TCheckBox.Create(Self);
    FControls.Sub_0089DD90(B);
    B.Name := Name;
    B.ParentWindow := Handle;
    B.Parent := Self;
    B.Left := $10;
    B.Width := ClientWidth - $20;
    if Caption = '' then B.Caption := Name else B.Caption := Caption;
    B.Top := FNextTop + 5;
    FNextTop := B.Top + B.Height + 1;
    ClientHeight := FNextTop + $28;
    Result := B;
  end
  else
    Result := nil;
  FCurrent := Result;
end;

procedure TExecuteForm.Sub_005FAB9C(const Value: AnsiString);
begin
  if (FCurrent <> nil) and (FCurrent is TLabeledEdit) then
    TLabeledEdit(FCurrent).Text := Value
  else if (FCurrent <> nil) and (FCurrent is TComboBox) then
    TComboBox(FCurrent).Items.Add(Value)
  else if (FCurrent <> nil) and (FCurrent is TCheckBox) then
    TCheckBox(FCurrent).Checked := StrToBool(Value);
end;

function TExecuteForm.Sub_005FAC34(const Name: AnsiString): Boolean;
begin
  FCurrent := Sub_005FA828(Name);
  { PORT: the original returns an unrelated register (EDI of the caller); the selected control here }
  Result := FCurrent <> nil;
end;

procedure TExecuteForm.Sub_005FAC50(const Value: AnsiString);
begin
  if (FCurrent <> nil) and (FCurrent is TLabeledEdit) then
    TLabeledEdit(FCurrent).Text := Value
  else if (FCurrent <> nil) and (FCurrent is TComboBox) then
    TComboBox(FCurrent).Text := Value
  else if (FCurrent <> nil) and (FCurrent is TCheckBox) then
    TCheckBox(FCurrent).Checked := StrToBool(Value);
end;

function Sub_005FACE0: TExecuteForm;
begin
  if G_009043E4 = nil then
    G_009043E4 := TExecuteForm.CreateNew(nil, 0);
  Result := G_009043E4;
end;

function HandleOf(Obj: TObject): Integer; inline;
begin
  Result := Integer(PtrInt(Obj));
end;

function Script: TXDMScript; inline;
begin
  Result := XDMScript.Sub_00705944;
end;

function Project: TXProject; inline;
begin
  Result := XDMScript.Sub_00705944.F4C;
end;

function Viewer: TXWorldViewer; inline;
begin
  Result := TXWorldViewer(XDMScript.Sub_00705944.F4C.GetRenderTree.FWorldViewer);
end;

function Brush: TXEditorBrush; inline;
begin
  Result := TXEditorBrush(XDMScript.Sub_00705944.F4C.FEditManager.Sub_0073E6C4);
end;

{ 0x5FAE1B: cursor coordinate scaled to the 0..65535 absolute mouse range }
function AbsMouse(V, Size: Integer): Integer;
var
  T: Extended;
  F: Single;
begin
  T := V * 65535;
  F := T / Size;
  Result := OSWGeometry.Sub_004A6A5C(F);
end;

procedure DScriptSetEditorFormButtonNames(const sok, scancel: AnsiString); stdcall; forward;

{ 0x005FAD04 }
function DScriptEditorExecuteMenu(const smenu: AnsiString): Boolean; stdcall;
begin
  Result := False;
end;

{ 0x005FAD10 }
procedure DScriptEditorLoadMap(const sMap: AnsiString); stdcall;
begin
end;

{ 0x005FAD18 }
procedure DScriptEditorSaveMap; stdcall;
begin
end;

{ 0x005FAD1C }
procedure DScriptEditorSaveMapAs(const map: AnsiString); stdcall;
begin
end;

{ 0x005FAD24 }
procedure DScriptEditorPlayerImportFromFile(const cplayername, cfilename: AnsiString); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayers(Script.Sub_00705DBC).Sub_0078F90C(cplayername);
  if P <> nil then
  begin
    P.Sub_0078EDBC;
    P.Sub_0078EF14(cfilename, 0);
  end;
end;

{ 0x005FAD58 }
procedure DScriptEditorPlayerExportToFile(const cplayername, cfilename: AnsiString); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayers(Script.Sub_00705DBC).Sub_0078F90C(cplayername);
  if P <> nil then
    P.Sub_0078EEC4(cfilename, 0);
end;

{ 0x005FAD80 }
procedure DScriptEditorPlayerArmiesImportFromFile(const cplayername, cfilename: AnsiString); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayers(Script.Sub_00705DBC).Sub_0078F90C(cplayername);
  if P <> nil then
    P.FArmies.Sub_0078A21C(cfilename, 0);
end;

{ 0x005FADA8 }
procedure DScriptEditorPlayerArmiesExportToFile(const cplayername, cfilename: AnsiString); stdcall;
var
  P: TXPlayer;
begin
  P := TXPlayers(Script.Sub_00705DBC).Sub_0078F90C(cplayername);
  if P <> nil then
    P.FArmies.Sub_0078A1BC(cfilename, 0);
end;

{ 0x005FADD0 }
procedure DScriptEditorRegisterMenu(const smenu: AnsiString; const sstate: AnsiString; const sshortcut: AnsiString); stdcall;
begin
end;

{ 0x005FADD8 }
procedure DScriptEditorUnRegisterMenu(const smenu: AnsiString); stdcall;
begin
end;

{ 0x005FADE0 }
procedure DScriptEditorMouseMove(x, y: Integer); stdcall;
begin
  mouse_event($8001, DWORD(x), DWORD(y), 0, 0);
end;

{ 0x005FAE00 }
procedure DScriptEditorMousePress(btn: Integer; press: Integer); stdcall;
var
  X, Y: Integer;
begin
  X := AbsMouse(Controls.Mouse.CursorPos.X, Screen.Width);
  Y := AbsMouse(Controls.Mouse.CursorPos.Y, Screen.Height);
  case btn of
    0:
      begin
        if (press = 0) or (press = 1) then mouse_event($8002, DWORD(X), DWORD(Y), 0, 0);
        if (press = 0) or (press = 2) then mouse_event($8004, DWORD(X), DWORD(Y), 0, 0);
      end;
    1:
      begin
        if (press = 0) or (press = 1) then mouse_event($8008, DWORD(X), DWORD(Y), 0, 0);
        if (press = 0) or (press = 2) then mouse_event($8010, DWORD(X), DWORD(Y), 0, 0);
      end;
    2:
      begin
        if (press = 0) or (press = 1) then mouse_event($8020, DWORD(X), DWORD(Y), 0, 0);
        if (press = 0) or (press = 2) then mouse_event($8040, DWORD(X), DWORD(Y), 0, 0);
      end;
  end;
end;

{ 0x005FAF54 }
procedure DScriptEditorKeyboardType(const avalue: AnsiString); stdcall;
begin
  Sub_005F9F3C(avalue, False);
end;

{ 0x005FAF68 }
procedure DScriptEditorExecuteShortCut(const sshortcut: AnsiString); stdcall;
var
  Opts: TShiftState;
  Key: Byte;
  K: Word;
begin
  if not TOSWKeyboard.Sub_005A261C(sshortcut, Opts, Key) then Exit;
  keybd_event(VK_LBUTTON, Byte(MapVirtualKeyA(VK_LBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  keybd_event(VK_RBUTTON, Byte(MapVirtualKeyA(VK_RBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  keybd_event(VK_MBUTTON, Byte(MapVirtualKeyA(VK_MBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  keybd_event(VK_SHIFT, Byte(MapVirtualKeyA(VK_SHIFT, 0)), KEYEVENTF_KEYUP, 0);
  keybd_event(VK_CONTROL, Byte(MapVirtualKeyA(VK_CONTROL, 0)), KEYEVENTF_KEYUP, 0);
  keybd_event(VK_MENU, Byte(MapVirtualKeyA(VK_MENU, 0)), KEYEVENTF_KEYUP, 0);
  if ssLeft in Opts then keybd_event(VK_LBUTTON, 0, 0, 0);
  if ssRight in Opts then keybd_event(VK_RBUTTON, 0, 0, 0);
  if ssMiddle in Opts then keybd_event(VK_MBUTTON, 0, 0, 0);
  if ssShift in Opts then keybd_event(VK_SHIFT, 0, 0, 0);
  if ssCtrl in Opts then keybd_event(VK_CONTROL, 0, 0, 0);
  if ssAlt in Opts then keybd_event(VK_MENU, 0, 0, 0);
  K := Word(TOSWKeyboard.Sub_005A2340(AnsiString(AnsiChar(Key))));
  keybd_event(Byte(K), $20, 0, 0);
  keybd_event(Byte(K), $20, KEYEVENTF_KEYUP, 0);
  if ssLeft in Opts then keybd_event(VK_LBUTTON, Byte(MapVirtualKeyA(VK_LBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  if ssRight in Opts then keybd_event(VK_RBUTTON, Byte(MapVirtualKeyA(VK_RBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  if ssMiddle in Opts then keybd_event(VK_MBUTTON, Byte(MapVirtualKeyA(VK_MBUTTON, 0)), KEYEVENTF_KEYUP, 0);
  if ssShift in Opts then keybd_event(VK_SHIFT, Byte(MapVirtualKeyA(VK_SHIFT, 0)), KEYEVENTF_KEYUP, 0);
  if ssCtrl in Opts then keybd_event(VK_CONTROL, Byte(MapVirtualKeyA(VK_CONTROL, 0)), KEYEVENTF_KEYUP, 0);
  if ssAlt in Opts then keybd_event(VK_MENU, Byte(MapVirtualKeyA(VK_MENU, 0)), KEYEVENTF_KEYUP, 0);
end;

{ 0x005FB18C }
procedure DScriptEditorShowMessage(const smsg: AnsiString); stdcall;
begin
end;

{ 0x005FB194 }
procedure DScriptAddEditorFormInput(const skey: AnsiString; const slabel: AnsiString; const sdefault: AnsiString); stdcall;
begin
  Sub_005FACE0.Sub_005FA5D8(skey, slabel, sdefault);
end;

{ 0x005FB1B0 }
procedure DScriptEditorFormClear(const scaption: AnsiString); stdcall;
begin
  Sub_005FACE0.Sub_005FA69C;
  Sub_005FACE0.Caption := scaption;
  DScriptSetEditorFormButtonNames('Ok', 'Cancel');
end;

{ 0x005FB1FC }
procedure DScriptSetEditorFormButtonNames(const sok, scancel: AnsiString); stdcall;
begin
  { 0x5FB24B: the Cancel button visibility follows the Ok caption (as in the original) }
  Sub_005FACE0.FOkButton.Caption := sok;
  Sub_005FACE0.FOkButton.Visible := sok <> '';
  Sub_005FACE0.FCancelButton.Caption := scancel;
  Sub_005FACE0.FCancelButton.Visible := sok <> '';
end;

{ 0x005FB25C }
function DScriptEditorFormExecute: Boolean; stdcall;
begin
  Result := Sub_005FACE0.Sub_005FA6C8;
end;

{ 0x005FB268 }
function DScriptGetEditorFormValue(const skey: AnsiString): AnsiString; stdcall;
begin
  Result := Sub_005FACE0.Sub_005FA61C(skey);
end;

{ 0x005FB280 }
function DScriptSetEditorCurrentControl(const skey: AnsiString): Boolean; stdcall;
begin
  Result := Sub_005FACE0.Sub_005FAC34(skey);
end;

{ 0x005FB29C }
function DScriptAddEditorControl(const skey: AnsiString; const slabel: AnsiString; const sclass: AnsiString): Boolean; stdcall;
begin
  Result := Sub_005FACE0.Sub_005FA86C(skey, slabel, sclass) <> nil;
end;

{ 0x005FB2BC }
function DScriptSetEditorControlValue(const svalue: AnsiString): Boolean; stdcall;
begin
  Sub_005FACE0.Sub_005FAC50(svalue);
  Result := True;
end;

{ 0x005FB2D4 }
function DScriptAddEditorControlValue(const svalue: AnsiString): Boolean; stdcall;
begin
  Sub_005FACE0.Sub_005FAB9C(svalue);
  Result := True;
end;

{ 0x005FB2EC }
procedure DScriptEditorProfManagerStart; stdcall;
begin
  XProfiler.Sub_005F1210(XProfiler.Sub_005F0A7C);
end;

{ 0x005FB2F8 }
procedure DScriptEditorProfManagerStop; stdcall;
begin
  XProfiler.Sub_005F1244(XProfiler.Sub_005F0A7C);
end;

{ 0x005FB304 }
procedure DScriptEditorProfManagerShowReport; stdcall;
begin
  XProfiler.Sub_005F0DA0(XProfiler.Sub_005F0A7C);
end;

{ 0x005FB310 }
function DScriptEditorProfManagerGetProfilerHandleByName(const sname: AnsiString): Integer; stdcall;
begin
  Result := HandleOf(XProfiler.Sub_005F0D28(XProfiler.Sub_005F0A7C, sname));
end;

{ 0x005FB324 }
function DScriptEditorProfManagerCreateProfiler(const sname: AnsiString): Integer; stdcall;
begin
  Result := HandleOf(XProfiler.Sub_005F0CC0(XProfiler.Sub_005F0A7C, sname));
end;

{ 0x005FB338 }
procedure DScriptEditorProfManagerDestroyProfiler(const sname: AnsiString); stdcall;
begin
  XProfiler.Sub_005F0D28(XProfiler.Sub_005F0A7C, sname).Free;
end;

{ 0x005FB354 }
procedure DScriptEditorProfilerBegin(profhandle: Integer); stdcall;
begin
  if profhandle <> 0 then XProfiler.Sub_005F0A9C(TObject(PtrInt(profhandle)));
end;

{ 0x005FB368 }
procedure DScriptEditorProfilerEnd(profhandle: Integer); stdcall;
begin
  if profhandle <> 0 then XProfiler.Sub_005F0AB0(TObject(PtrInt(profhandle)));
end;

{ 0x005FB37C }
procedure DScriptEditorStartCapture; stdcall;
begin
end;

{ 0x005FB380 }
procedure DScriptEditorStopCapture; stdcall;
begin
end;

{ 0x005FB384 }
function DScriptEditorGetCaptureMode: Integer; stdcall;
begin
  { PORT: the original returns EAX unchanged (undefined); 0 here }
  Result := 0;
end;

{ 0x005FB388 }
function DScriptEditorGetWorldViewerVisible: Boolean; stdcall;
begin
  Result := Viewer.FVisible;
end;

{ 0x005FB3A0 }
procedure DScriptEditorSetWorldViewerVisible(val: Boolean); stdcall;
begin
  Viewer.Visible := val;
end;

{ 0x005FB3C4 }
function DScriptEditorGetWorldViewerCollisionVisible: Boolean; stdcall;
begin
  Result := Viewer.CollisionVisible;
end;

{ 0x005FB3E0 }
procedure DScriptEditorSetWorldViewerCollisionVisible(val: Boolean); stdcall;
begin
  Viewer.CollisionVisible := val;
end;

{ 0x005FB404 }
function DScriptEditorGetWorldViewerTopologyVisible: Boolean; stdcall;
begin
  Result := Viewer.TopologyVisible;
end;

{ 0x005FB420 }
procedure DScriptEditorSetWorldViewerTopologyVisible(val: Boolean); stdcall;
begin
  Viewer.TopologyVisible := val;
end;

{ 0x005FB444 }
function DScriptEditorGetWorldViewerCollisionOffset: Single; stdcall;
begin
  Result := Viewer.Offset;
end;

{ 0x005FB468 }
procedure DScriptEditorSetWorldViewerCollisionOffset(val: Single); stdcall;
begin
  Viewer.Offset := val;
end;

{ 0x005FB48C }
function DScriptEditorGetWorldViewerTopologyOffset: Single; stdcall;
begin
  Result := Viewer.TopOffset;
end;

{ 0x005FB4B0 }
procedure DScriptEditorSetWorldViewerTopologyOffset(val: Single); stdcall;
begin
  Viewer.TopOffset := val;
end;

{ 0x005FB4D4 }
procedure DScriptEditorGetWorldViewerCollisionColor(var r, g, b, a: Single); stdcall;
begin
  r := Viewer.FCollisionColor[0];
  g := Viewer.FCollisionColor[1];
  b := Viewer.FCollisionColor[2];
  a := Viewer.FCollisionColor[3];
end;

{ 0x005FB554 }
procedure DScriptEditorSetWorldViewerCollisionColor(r, g, b, a: Single); stdcall;
var
  C: TVector;
begin
  OSWGeometry.Sub_004A21E8(C, r, g, b, a);
  Viewer.Sub_00777604(C);
end;

{ 0x005FB594 }
procedure DScriptEditorGetWorldViewerTopologyColor(var r, g, b, a: Single); stdcall;
begin
  r := Viewer.FTopologyColor[0];
  g := Viewer.FTopologyColor[1];
  b := Viewer.FTopologyColor[2];
  a := Viewer.FTopologyColor[3];
end;

{ 0x005FB614 }
procedure DScriptEditorSetWorldViewerTopologyColor(r, g, b, a: Single); stdcall;
var
  C: TVector;
begin
  OSWGeometry.Sub_004A21E8(C, r, g, b, a);
  Viewer.Sub_00777634(C);
end;

{ 0x005FB654 }
function DScriptEditorBrushGetVisible: Boolean; stdcall;
begin
  Result := Brush.FVisible;
end;

{ 0x005FB668 }
procedure DScriptEditorBrushSetVisible(const val: Boolean); stdcall;
begin
  Brush.Visible := val;
end;

{ 0x005FB688 }
function DScriptEditorBrushGetMode: Integer; stdcall;
begin
  Result := Brush.FMode;
end;

{ 0x005FB6A0 }
procedure DScriptEditorBrushSetMode(const val: Integer); stdcall;
begin
  Brush.FMode := Byte(val);
end;

{ 0x005FB6C0 }
procedure DScriptEditorBrushSetShowGroupTransform(const val: Boolean); stdcall;
begin
  Brush.FShowGroupTransform := val;
end;

{ 0x005FB6E0 }
function DScriptEditorBrushGetShowGroupTransform: Boolean; stdcall;
begin
  Result := Brush.FShowGroupTransform;
end;

{ 0x005FB6F8 }
procedure DScriptEditorBrushSetShowWorldTransform(const val: Boolean); stdcall;
begin
  Brush.FShowWorldTransform := val;
end;

{ 0x005FB718 }
function DScriptEditorBrushGetShowWorldTransform: Boolean; stdcall;
begin
  Result := Brush.FShowWorldTransform;
end;

{ 0x005FB730 }
procedure DScriptEditorBrushSetShowBoundingBox(const val: Boolean); stdcall;
begin
  Brush.FShowBoundingBox := val;
end;

{ 0x005FB750 }
function DScriptEditorBrushGetShowBoundingBox: Boolean; stdcall;
begin
  Result := Brush.FShowBoundingBox;
end;

{ 0x005FB768 }
procedure DScriptEditorBrushSetShowCustAABBinSP(const val: Boolean); stdcall;
begin
  Brush.FShowCustAABBinSP := val;
end;

{ 0x005FB788 }
function DScriptEditorBrushGetShowCustAABBinSP: Boolean; stdcall;
begin
  Result := Brush.FShowCustAABBinSP;
end;

{ 0x005FB7A0 }
procedure DScriptEditorBrushSetShowTerrainBrush(const val: Boolean); stdcall;
begin
  Brush.FShowTerrainBrush := val;
end;

{ 0x005FB7C0 }
function DScriptEditorBrushGetShowTerrainBrush: Boolean; stdcall;
begin
  Result := Brush.FShowTerrainBrush;
end;

{ 0x005FB7D8 }
procedure DScriptEditorBrushSetShowTrackPoints(const val: Boolean); stdcall;
begin
  Brush.FShowTrackPoints := val;
end;

{ 0x005FB7F8 }
function DScriptEditorBrushGetShowTrackPoints: Boolean; stdcall;
begin
  Result := Brush.FShowTrackPoints;
end;

{ 0x005FB810 }
procedure DScriptEditorBrushClearTargetObjects; stdcall;
begin
  Brush.Sub_00743D9C;
end;

{ 0x005FB828 }
procedure DScriptEditorBrushAddTargetObject(const hnd: Integer); stdcall;
begin
  Brush.Sub_00743DA8(TComponent(PtrInt(hnd)));
end;

{ 0x005FB848 }
procedure DScriptEditorBrushRemoveTargetObject(const hnd: Integer); stdcall;
begin
  Brush.Sub_00743E6C(TComponent(PtrInt(hnd)));
end;

{ 0x005FB868 }
function DScriptEditorBrushIndexOfTargetObject(const hnd: Integer): Integer; stdcall;
begin
  Result := Brush.Sub_00743DE8(TComponent(PtrInt(hnd)));
end;

{ 0x005FB888 }
procedure DScriptEditorSetWindowSize(left, top, width, height: Integer); stdcall;
begin
end;


{ 0x005F84B8: returns False (XOR EAX, EAX at 0x5F8962) }
function RegisterUnit(AUnit: TDSUnit): Boolean;
begin
  AUnit.Sub_0051A78C(' function EditorExecuteMenu(const smenu: String):Boolean', @DScriptEditorExecuteMenu);
  AUnit.Sub_0051A78C('procedure EditorLoadMap(const sMap: String)', @DScriptEditorLoadMap);
  AUnit.Sub_0051A78C('procedure EditorSaveMap', @DScriptEditorSaveMap);
  AUnit.Sub_0051A78C('procedure EditorSaveMapAs(const map : String)', @DScriptEditorSaveMapAs);
  AUnit.Sub_0051A78C('procedure EditorPlayerImportFromFile(const cplayername, cfilename : String)', @DScriptEditorPlayerImportFromFile);
  AUnit.Sub_0051A78C('procedure EditorPlayerExportToFile(const cplayername, cfilename : String)', @DScriptEditorPlayerExportToFile);
  AUnit.Sub_0051A78C('procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String)', @DScriptEditorPlayerArmiesImportFromFile);
  AUnit.Sub_0051A78C('procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String)', @DScriptEditorPlayerArmiesExportToFile);
  AUnit.Sub_0051A78C('procedure EditorRegisterMenu(const smenu: String; const sstate: String; const sshortcut: String)', @DScriptEditorRegisterMenu);
  AUnit.Sub_0051A78C('procedure EditorUnRegisterMenu(const smenu: String)', @DScriptEditorUnRegisterMenu);
  AUnit.Sub_0051A78C('procedure EditorMouseMove(x, y: Integer)', @DScriptEditorMouseMove);
  AUnit.Sub_0051A78C('procedure EditorMousePress(btn: Integer; press: Integer)', @DScriptEditorMousePress);
  AUnit.Sub_0051A78C('procedure EditorKeyboardType(const avalue: String)', @DScriptEditorKeyboardType);
  AUnit.Sub_0051A78C('procedure EditorExecuteShortCut(const sshortcut: String)', @DScriptEditorExecuteShortCut);
  AUnit.Sub_0051A78C('procedure EditorShowMessage(const smsg: String)', @DScriptEditorShowMessage);
  AUnit.Sub_0051A78C('procedure AddEditorFormInput(const skey: String; const slabel: String; const sdefault: String)', @DScriptAddEditorFormInput);
  AUnit.Sub_0051A78C('procedure EditorFormClear(const scaption: String)', @DScriptEditorFormClear);
  AUnit.Sub_0051A78C('procedure SetEditorFormButtonNames(const sok, scancel: String)', @DScriptSetEditorFormButtonNames);
  AUnit.Sub_0051A78C(' function EditorFormExecute: Boolean', @DScriptEditorFormExecute);
  AUnit.Sub_0051A78C(' function GetEditorFormValue(const skey: String): String', @DScriptGetEditorFormValue);
  AUnit.Sub_0051A78C(' function SetEditorCurrentControl(const skey: String): Boolean', @DScriptSetEditorCurrentControl);
  AUnit.Sub_0051A78C(' function AddEditorControl(const skey: String; const slabel: String; const sclass: String): Boolean', @DScriptAddEditorControl);
  AUnit.Sub_0051A78C(' function SetEditorControlValue(const svalue: String): Boolean', @DScriptSetEditorControlValue);
  AUnit.Sub_0051A78C(' function AddEditorControlValue(const svalue: String): Boolean', @DScriptAddEditorControlValue);
  AUnit.Sub_0051A78C('procedure EditorProfManagerStart', @DScriptEditorProfManagerStart);
  AUnit.Sub_0051A78C('procedure EditorProfManagerStop', @DScriptEditorProfManagerStop);
  AUnit.Sub_0051A78C('procedure EditorProfManagerShowReport', @DScriptEditorProfManagerShowReport);
  AUnit.Sub_0051A78C(' function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer', @DScriptEditorProfManagerGetProfilerHandleByName);
  AUnit.Sub_0051A78C(' function EditorProfManagerCreateProfiler(const sname: String): Integer', @DScriptEditorProfManagerCreateProfiler);
  AUnit.Sub_0051A78C('procedure EditorProfManagerDestroyProfiler(const sname: String)', @DScriptEditorProfManagerDestroyProfiler);
  AUnit.Sub_0051A78C('procedure EditorProfilerBegin(profhandle: Integer)', @DScriptEditorProfilerBegin);
  AUnit.Sub_0051A78C('procedure EditorProfilerEnd(profhandle: Integer)', @DScriptEditorProfilerEnd);
  AUnit.Sub_0051A78C('procedure EditorStartCapture', @DScriptEditorStartCapture);
  AUnit.Sub_0051A78C('procedure EditorStopCapture', @DScriptEditorStopCapture);
  AUnit.Sub_0051A78C(' function EditorGetCaptureMode : Integer', @DScriptEditorGetCaptureMode);
  AUnit.Sub_0051A78C(' function EditorGetWorldViewerVisible: Boolean', @DScriptEditorGetWorldViewerVisible);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerVisible(val: Boolean)', @DScriptEditorSetWorldViewerVisible);
  AUnit.Sub_0051A78C(' function EditorGetWorldViewerCollisionVisible: Boolean', @DScriptEditorGetWorldViewerCollisionVisible);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerCollisionVisible(val: Boolean)', @DScriptEditorSetWorldViewerCollisionVisible);
  AUnit.Sub_0051A78C(' function EditorGetWorldViewerTopologyVisible: Boolean', @DScriptEditorGetWorldViewerTopologyVisible);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerTopologyVisible(val: Boolean)', @DScriptEditorSetWorldViewerTopologyVisible);
  AUnit.Sub_0051A78C(' function EditorGetWorldViewerCollisionOffset: Float', @DScriptEditorGetWorldViewerCollisionOffset);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerCollisionOffset(val: Float)', @DScriptEditorSetWorldViewerCollisionOffset);
  AUnit.Sub_0051A78C(' function EditorGetWorldViewerTopologyOffset: Float', @DScriptEditorGetWorldViewerTopologyOffset);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerTopologyOffset(val: Float)', @DScriptEditorSetWorldViewerTopologyOffset);
  AUnit.Sub_0051A78C('procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float)', @DScriptEditorGetWorldViewerCollisionColor);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float)', @DScriptEditorSetWorldViewerCollisionColor);
  AUnit.Sub_0051A78C('procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float)', @DScriptEditorGetWorldViewerTopologyColor);
  AUnit.Sub_0051A78C('procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float)', @DScriptEditorSetWorldViewerTopologyColor);
  AUnit.Sub_0051A78C(' function EditorBrushGetVisible: Boolean', @DScriptEditorBrushGetVisible);
  AUnit.Sub_0051A78C('procedure EditorBrushSetVisible(const val: Boolean)', @DScriptEditorBrushSetVisible);
  AUnit.Sub_0051A78C(' function EditorBrushGetMode: Integer', @DScriptEditorBrushGetMode);
  AUnit.Sub_0051A78C('procedure EditorBrushSetMode(const val: Integer)', @DScriptEditorBrushSetMode);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowGroupTransform(const val: Boolean)', @DScriptEditorBrushSetShowGroupTransform);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowGroupTransform: Boolean', @DScriptEditorBrushGetShowGroupTransform);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowWorldTransform(const val: Boolean)', @DScriptEditorBrushSetShowWorldTransform);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowWorldTransform: Boolean', @DScriptEditorBrushGetShowWorldTransform);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowBoundingBox(const val: Boolean)', @DScriptEditorBrushSetShowBoundingBox);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowBoundingBox: Boolean', @DScriptEditorBrushGetShowBoundingBox);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowCustAABBinSP(const val: Boolean)', @DScriptEditorBrushSetShowCustAABBinSP);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowCustAABBinSP: Boolean', @DScriptEditorBrushGetShowCustAABBinSP);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowTerrainBrush(const val: Boolean)', @DScriptEditorBrushSetShowTerrainBrush);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowTerrainBrush: Boolean', @DScriptEditorBrushGetShowTerrainBrush);
  AUnit.Sub_0051A78C('procedure EditorBrushSetShowTrackPoints(const val: Boolean)', @DScriptEditorBrushSetShowTrackPoints);
  AUnit.Sub_0051A78C(' function EditorBrushGetShowTrackPoints: Boolean', @DScriptEditorBrushGetShowTrackPoints);
  AUnit.Sub_0051A78C('procedure EditorBrushClearTargetObjects', @DScriptEditorBrushClearTargetObjects);
  AUnit.Sub_0051A78C('procedure EditorBrushAddTargetObject(const hnd: Integer)', @DScriptEditorBrushAddTargetObject);
  AUnit.Sub_0051A78C('procedure EditorBrushRemoveTargetObject(const hnd: Integer)', @DScriptEditorBrushRemoveTargetObject);
  AUnit.Sub_0051A78C(' function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer', @DScriptEditorBrushIndexOfTargetObject);
  AUnit.Sub_0051A78C('procedure EditorSetWindowSize(left, top, width, height: Integer)', @DScriptEditorSetWindowSize);
  Result := False;
end;

function Sub_005F84B8(AUnit: TDSUnit): Boolean;
begin
  Result := RegisterUnit(AUnit);
end;

end.
