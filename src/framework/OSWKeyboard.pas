unit OSWKeyboard;

interface

uses {$IFDEF LINUX}LCLType, LCLIntf{$ELSE}Windows{$ENDIF}, Classes;

type
  TOSWKeyboard = class(TObject) // @size $04
  public
    constructor Create; virtual; // @addr $5A21E4 @slot 0
    class function KeyNameToShortcut(Name: AnsiString; var Shift: TShiftState; var Key: Char): Boolean; // @addr $5A261C
    class function VirtualKeyToChar(Key: Word): Char; // @addr $5A2204
    class function KeyPressed(MinKey: Word): Word; overload; // @addr $5A2374
    class function KeyNameToVirtualKeyCode(const Name: AnsiString): Word; // @addr $5A2340
    class function VirtualKeyCodeToKeyName(Code: Word): AnsiString; // @addr $5A2544
    class procedure UpdateKeys; // @addr $5A23B4
    class function IsKeyDown(Key: Word): Boolean; overload; // @addr $5A22A4
    class function UpdateKeysUpState: Boolean; // @addr $5A23CC
    class function ShiftState: TShiftState; // @addr $5A23AC
    class procedure ClearKeys; // @addr $5A2438
    class procedure KeyDown(Key: Word); // @addr $5A2464
    class procedure KeyUp(Key: Word); // @addr $5A24B4
    class procedure UpdateShiftStates; // @addr $5A24D8
    class function IsToggleCapsLock: Boolean; // @addr $5A2564
    class function CharToVirtualKeyCode(Key: Char): Word; // @unbound
    class function IsKeyDown(Key: Char): Boolean; overload; // @unbound
    class function KeyPressed(MinKey: Char): Char; overload; // @unbound
    class function ShiftStateToString(Shift: TShiftState): AnsiString; // @unbound
  end;

const
  VK_MOUSEWHEELUP = VK_F23;
  VK_MOUSEWHEELDOWN = VK_F24;

function VirtualKeyCodeToKeyName(Code: Word): AnsiString; // @unbound
function KeyNameToVirtualKeyCode(const Name: AnsiString): Word; // @unbound
function CharToVirtualKeyCode(Key: Char): Word; // @unbound
function IsKeyDown(Key: Char): Boolean; overload; // @unbound
function IsKeyDown(Key: Word): Boolean; overload; // @unbound
function KeyPressed(MinKey: Word = 0): Word; // @unbound
procedure KeyboardNotifyWheelMoved(WheelDelta: Integer); // @unbound

var
  vLastKeyPress: Char; // @addr $9038C4 @indirect $8FC7C4
  vLastWheelDelta: Integer; // @unbound

function GetKeyboardState(var State: TKeyboardState): Boolean; // @addr $5A27D0

implementation

// @unit-initialization $5A282C
// @unit-finalization $5A27E4

uses SysUtils{$IFDEF LINUX}, XLib{$ENDIF};

var
  PressedKeys: TKeyboardState; // @addr $9038CC
  KeyNames: array[0..255] of AnsiString; // @addr $9039CC
  PressedModifiers: TShiftState; // @addr $903DCC
  I: Integer;
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  CachedKeyState: TKeyboardState;
  CachedKeyStateTick: DWORD;
  CachedKeyStateValid: Boolean = False;
  {$ENDIF}
  {$ENDIF}

{ @routine $5A21E4 TOSWKeyboard_Create }
constructor TOSWKeyboard.Create;
begin
end;
{ @end $5A21E4 }

class function TOSWKeyboard.CharToVirtualKeyCode(Key: Char): Word;
begin
  {$IFDEF LINUX}
  Result := Ord(UpperCase(Key)[1]);
  {$ELSE}
  Result := VkKeyScan(Key) and $FF;
  {$ENDIF}
end;

{ @routine $5A2204 TOSWKeyboard_VirtualKeyToChar }
class function TOSWKeyboard.VirtualKeyToChar(Key: Word): Char;
{$IFDEF LINUX}
begin
  Result := Char(Key);
  if Result <> #0 then
    if IsToggleCapsLock then
    begin
      if ssShift in PressedModifiers then CharLowerBuff(@Result, 1);
    end
    else if not (ssShift in PressedModifiers) then
      CharLowerBuff(@Result, 1);
{$ELSE}
{$IFDEF FPC}
var
  State: TKeyboardState;
  CharBuf: array[0..1] of AnsiChar;
begin
  Result := #0;
  if not Windows.GetKeyboardState(State) then Exit;
  CharBuf[0] := #0;
  CharBuf[1] := #0;
  if Windows.ToAscii(Key, Windows.MapVirtualKey(Key, 0), State, @CharBuf[0], 0) = 1 then
    Result := CharBuf[0];
{$ELSE}
var
  State: TKeyboardState;
  Text: AnsiString;
begin
  GetKeyboardState(State);
  SetLength(Text, 2);
  Text[1] := #0;
  Text[2] := #0;
  ToAscii(Key, MapVirtualKey(Key, 0), State, @Text[1], 0);
  Result := Text[1];
{$ENDIF}
{$ENDIF}
end;
{ @end $5A2204 }

class function TOSWKeyboard.IsKeyDown(Key: Char): Boolean;
begin
  {$IFDEF LINUX}
  Result := (PressedKeys[Ord(UpperCase(Key)[1])] and $80) <> 0;
  {$ELSE}
  Result := (PressedKeys[VkKeyScan(Key) and $FF] and $80) <> 0;
  {$ENDIF}
end;

{ @routine $5A22A4 TOSWKeyboard_IsKeyDown }
class function TOSWKeyboard.IsKeyDown(Key: Word): Boolean;
begin
  case Key of
    VK_SHIFT: Result := ssShift in PressedModifiers;
    VK_CONTROL: Result := ssCtrl in PressedModifiers;
    VK_MENU: Result := ssAlt in PressedModifiers;
    VK_LBUTTON: Result := ssLeft in PressedModifiers;
    VK_RBUTTON: Result := ssRight in PressedModifiers;
    VK_MBUTTON: Result := ssMiddle in PressedModifiers;
  else
    Result := PressedKeys[Key and $FF] and $80 <> 0;
  end;
end;
{ @end $5A22A4 }

{ @routine $5A2340 TOSWKeyboard_KeyNameToVirtualKeyCode }
class function TOSWKeyboard.KeyNameToVirtualKeyCode(const Name: AnsiString): Word;
var
  I: Integer;
begin
  Result := 0;
  for I := Low(KeyNames) to High(KeyNames) do
    if SameText(Name, KeyNames[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $5A2340 }

class function TOSWKeyboard.KeyPressed(MinKey: Char): Char;
var
  I: Integer;
begin
  Result := #0;
  for I := CharToVirtualKeyCode(MinKey) to High(PressedKeys) do
    if (PressedKeys[I] and $80) <> 0 then
    begin
      Result := Char(I);
      Break;
    end;
end;

{ @routine $5A2374 TOSWKeyboard_KeyPressed }
class function TOSWKeyboard.KeyPressed(MinKey: Word): Word;
var
  I: Integer;
begin
  Result := 0;
  if MinKey < 1 then MinKey := 1;
  for I := MinKey to High(PressedKeys) do
  begin
    {$IFDEF FPC}{$IFNDEF LINUX}
    // Skip left/right modifier aliases (VK_LSHIFT..VK_RMENU) when scanning
    // non-control keys so Shift+OEM/Cyrillic keys (186..222) are not masked.
    if (MinKey >= 32) and (I >= VK_LSHIFT) and (I <= VK_RMENU) then
      Continue;
    {$ENDIF}{$ENDIF}
    if PressedKeys[I] and $80 <> 0 then
    begin
      Result := I;
      Exit;
    end;
  end;
end;
{ @end $5A2374 }

{ @routine $5A23AC TOSWKeyboard_ShiftState }
class function TOSWKeyboard.ShiftState: TShiftState;
begin
  Result := PressedModifiers;
end;
{ @end $5A23AC }

{ @routine $5A23B4 TOSWKeyboard_UpdateKeys }
class procedure TOSWKeyboard.UpdateKeys;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  CachedKeyStateValid := False;
  {$ENDIF}
  {$ENDIF}
  GetKeyboardState(PressedKeys);
  UpdateShiftStates;
end;
{ @end $5A23B4 }

{ @routine $5A23CC TOSWKeyboard_UpdateKeysUpState }
class function TOSWKeyboard.UpdateKeysUpState: Boolean;
var
  State: TKeyboardState;
  Key: Integer;
begin
  Result := False;
  GetKeyboardState(State);
  for Key := 0 to 31 do
    if IsKeyDown(Key) and (State[Key] and $80 = 0) then
    begin
      Result := True;
      KeyUp(Key);
    end;
  for Key := 32 to 255 do
    if (PressedKeys[Key] and $80 <> 0) and (State[Key] and $80 = 0) then
    begin
      Result := True;
      PressedKeys[Key] := 0;
    end;
end;
{ @end $5A23CC }

{ @routine $5A2438 TOSWKeyboard_ClearKeys }
class procedure TOSWKeyboard.ClearKeys;
var
  Key: Integer;
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  CachedKeyStateValid := False;
  {$ENDIF}
  {$ENDIF}
  for Key := High(PressedKeys) downto Low(PressedKeys) do PressedKeys[Key] := 0;
  PressedKeys[VK_CAPITAL] := GetKeyState(VK_CAPITAL) and 1;
  UpdateShiftStates;
end;
{ @end $5A2438 }

{ @routine $5A2464 TOSWKeyboard_KeyDown }
class procedure TOSWKeyboard.KeyDown(Key: Word);
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if Key <> 0 then
    CachedKeyStateValid := False;
  {$ENDIF}
  {$ENDIF}
  if Key = VK_CAPITAL then
  begin
    if not IsKeyDown(VK_CAPITAL) then
      if IsToggleCapsLock then PressedKeys[VK_CAPITAL] := $80
      else PressedKeys[VK_CAPITAL] := $81;
  end
  else PressedKeys[Key and $FF] := $80;
  UpdateShiftStates;
end;
{ @end $5A2464 }

{ @routine $5A24B4 TOSWKeyboard_KeyUp }
class procedure TOSWKeyboard.KeyUp(Key: Word);
begin
  {$IFDEF FPC}
  {$IFNDEF LINUX}
  if Key <> 0 then
    CachedKeyStateValid := False;
  {$ENDIF}
  {$ENDIF}
  if Key = VK_CAPITAL then PressedKeys[VK_CAPITAL] := PressedKeys[VK_CAPITAL] and 1
  else PressedKeys[Key and $FF] := 0;
  UpdateShiftStates;
end;
{ @end $5A24B4 }

{ @routine $5A24D8 TOSWKeyboard_UpdateShiftStates }
class procedure TOSWKeyboard.UpdateShiftStates;
begin
  PressedKeys[0] := $80;
  PressedModifiers := [];
  PressedKeys[VK_CAPITAL] := PressedKeys[VK_CAPITAL] and $81;
  if PressedKeys[VK_SHIFT] and $80 <> 0 then Include(PressedModifiers, ssShift);
  if PressedKeys[VK_CONTROL] and $80 <> 0 then Include(PressedModifiers, ssCtrl);
  if PressedKeys[VK_MENU] and $80 <> 0 then Include(PressedModifiers, ssAlt);
  if PressedKeys[VK_LBUTTON] and $80 <> 0 then Include(PressedModifiers, ssLeft);
  if PressedKeys[VK_RBUTTON] and $80 <> 0 then Include(PressedModifiers, ssRight);
  if PressedKeys[VK_MBUTTON] and $80 <> 0 then Include(PressedModifiers, ssMiddle);
end;
{ @end $5A24D8 }

{ @routine $5A2544 TOSWKeyboard_VirtualKeyCodeToKeyName }
class function TOSWKeyboard.VirtualKeyCodeToKeyName(Code: Word): AnsiString;
begin
  Result := KeyNames[Code and $FF];
end;
{ @end $5A2544 }

{ @routine $5A2564 TOSWKeyboard_IsToggleCapsLock }
class function TOSWKeyboard.IsToggleCapsLock: Boolean;
begin
  Result := (PressedKeys[VK_CAPITAL] and 1) = 1;
end;
{ @end $5A2564 }

{ @routine $5A261C TOSWKeyboard_KeyNameToShortcut }
class function TOSWKeyboard.KeyNameToShortcut(Name: AnsiString;
  var Shift: TShiftState; var Key: Char): Boolean;
  // @nested $5A2574 CompareFront
  function CompareFront(var Text: AnsiString; const Prefix: AnsiString): Boolean; // @addr $5A2574
  var
    PrefixText: AnsiString;
  begin
    Result := False;
    if (Length(Text) >= Length(Prefix)) and
       (AnsiStrLIComp(PChar(Text), PChar(Prefix), Length(Prefix)) = 0) and
       ((Length(Prefix) = Length(Text)) or (Text[Length(Prefix) + 1] = '+')) then
    begin
      Result := True;
      Delete(Text, 1, Length(Prefix));
    end;
  end;

var
  Code, I: Word;
begin
  Key := #0;
  Shift := [];
  Result := False;
  Name := UpperCase(Name);
  repeat
    Code := 0;
    for I := 0 to 255 do
      if CompareFront(Name, KeyNames[I]) then
      begin
        Code := I;
        Break;
      end;
    case Code of
      VK_SHIFT: Shift := Shift + [ssShift];
      VK_CONTROL: Shift := Shift + [ssCtrl];
      VK_MENU: Shift := Shift + [ssAlt];
      VK_LBUTTON: Shift := Shift + [ssLeft];
      VK_RBUTTON: Shift := Shift + [ssRight];
      VK_MBUTTON: Shift := Shift + [ssMiddle];
    else
      Break;
    end;
    if Length(Name) > 1 then
    begin
      if Name[1] = '+' then Delete(Name, 1, 1)
      else Exit;
    end
    else Break;
  until False;
  Result := True;
  if Code <> 0 then Key := Char(Code);
end;
{ @end $5A261C }

class function TOSWKeyboard.ShiftStateToString(Shift: TShiftState): AnsiString;
begin
  Result := '';
  if ssShift in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_SHIFT) + ' ';
  if ssCtrl in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_CONTROL) + ' ';
  if ssAlt in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_MENU) + ' ';
  if ssLeft in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_LBUTTON) + ' ';
  if ssRight in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_RBUTTON) + ' ';
  if ssMiddle in Shift then Result := Result + VirtualKeyCodeToKeyName(VK_MBUTTON) + ' ';
end;

function IsKeyDown(Key: Char): Boolean;
var
  Code: Integer;
begin
  {$IFDEF LINUX}
  Key := UpperCase(Key)[1];
  Result := GetKeyState(Ord(Key)) < 0;
  {$ELSE}
  Code := VkKeyScan(Key) and $FF;
  Result := (Code <> $FF) and (GetAsyncKeyState(Code) < 0);
  {$ENDIF}
end;

function IsKeyDown(Key: Word): Boolean;
begin
  case Key of
    VK_MOUSEWHEELUP:
      begin
        Result := vLastWheelDelta > 0;
        if Result then vLastWheelDelta := 0;
      end;
    VK_MOUSEWHEELDOWN:
      begin
        Result := vLastWheelDelta < 0;
        if Result then vLastWheelDelta := 0;
      end;
  else
    {$IFDEF LINUX}
    Result := GetKeyState(Key) < 0;
    {$ELSE}
    Result := GetAsyncKeyState(Key) < 0;
    {$ENDIF}
  end;
end;

function KeyPressed(MinKey: Word): Word;
var
  I: Integer;
  State: TKeyboardState;
begin
  Result := 0;
  if GetKeyboardState(State) then
    for I := MinKey to High(State) do
      if (State[I] and $80) <> 0 then
      begin
        Result := I;
        Exit;
      end;
  if vLastWheelDelta <> 0 then
  begin
    if vLastWheelDelta > 0 then Result := VK_MOUSEWHEELUP
    else Result := VK_MOUSEWHEELDOWN;
    vLastWheelDelta := 0;
  end;
end;

function VirtualKeyCodeToKeyName(Code: Word): AnsiString;
var
  Size: Integer;
begin
  case Code of
    VK_LBUTTON: Result := 'LBUTTON';
    VK_MBUTTON: Result := 'MBUTTON';
    VK_RBUTTON: Result := 'RBUTTON';
    VK_UP: Result := 'Up';
    VK_DOWN: Result := 'Down';
    VK_LEFT: Result := 'Left';
    VK_RIGHT: Result := 'Right';
    VK_PRIOR: Result := 'Page up';
    VK_NEXT: Result := 'Page down';
    VK_HOME: Result := 'Home';
    VK_END: Result := 'End';
    VK_MOUSEWHEELUP: Result := 'Mouse Wheel Up';
    VK_MOUSEWHEELDOWN: Result := 'Mouse Wheel Down';
    VK_PAUSE: Result := 'Pause';
    VK_SNAPSHOT: Result := 'Print Screen';
    VK_NUMLOCK: Result := 'Num Lock';
    VK_INSERT: Result := 'Insert';
    VK_DELETE: Result := 'Delete';
    VK_DIVIDE: Result := 'Num /';
    VK_LWIN: Result := 'Left Win';
    VK_RWIN: Result := 'Right Win';
    VK_APPS: Result := 'Application Key';
    192: Result := '~';
    219: Result := '[';
    221: Result := ']';
    186: Result := ';';
    222: Result := '''';
    188: Result := '<';
    190: Result := '>';
    191: Result := '/';
    220: Result := '\';
  else
    Size := 32;
    SetLength(Result, Size);
{$IFDEF LINUX}
    { The shipped X11 fallback passes a nil display and a shifted virtual key. }
    Result := Trim(XKeysymToString(XKeycodeToKeysym(nil, (Code and $FF) shl 16, 0)));
{$ELSE}
    Size := GetKeyNameText((MapVirtualKey(Code, 0) and $FF) shl 16, PChar(Result), Size);
    SetLength(Result, Size);
{$ENDIF}
  end;
end;

function KeyNameToVirtualKeyCode(const Name: AnsiString): Word;
var
  I: Integer;
begin
  if Name = 'LBUTTON' then Result := VK_LBUTTON
  else if Name = 'MBUTTON' then Result := VK_MBUTTON
  else if Name = 'RBUTTON' then Result := VK_RBUTTON
  else
  begin
    Result := 0;
    for I := 0 to 255 do
      if SameText(VirtualKeyCodeToKeyName(I), Name) then
      begin
        Result := I;
        Break;
      end;
  end;
end;

function CharToVirtualKeyCode(Key: Char): Word;
begin
  {$IFDEF LINUX}
  Key := UpperCase(Key)[1];
  Result := Ord(Key);
  {$ELSE}
  Result := VkKeyScan(Key) and $FF;
  if Result = $FF then Result := 0;
  {$ENDIF}
end;

procedure KeyboardNotifyWheelMoved(WheelDelta: Integer);
begin
  vLastWheelDelta := WheelDelta;
end;

{ @routine $5A27D0 GetKeyboardState }
function GetKeyboardState(var State: TKeyboardState): Boolean;
{$IFDEF LINUX}
var
  Key: Word;
begin
  { The Linux routine leaves its Boolean result unassigned. }
  for Key := Low(State) to High(State) do State[Key] := Byte(GetKeyState(Key));
{$ELSE}
{$IFDEF FPC}
var
  NowTick: DWORD;
begin
  // Cache the 256-byte Windows.GetKeyboardState snapshot for up to 4 ms
  // (invalidated immediately on real KeyDown/KeyUp/ClearKeys/UpdateKeys),
  // replacing the old 256-iteration GetKeyState loop that hammered win32u.dll.
  NowTick := Windows.GetTickCount;
  if CachedKeyStateValid and (DWORD(NowTick - CachedKeyStateTick) < 4) then
  begin
    State := CachedKeyState;
    Result := True;
    Exit;
  end;
  Result := Windows.GetKeyboardState(CachedKeyState);
  if Result then
  begin
    CachedKeyStateTick := NowTick;
    CachedKeyStateValid := True;
    State := CachedKeyState;
  end
  else
    FillChar(State, SizeOf(State), 0);
{$ELSE}
begin
  Result := Windows.GetKeyboardState(State);
{$ENDIF}
{$ENDIF}
end;
{ @end $5A27D0 }

initialization
  {$IFDEF FPC}
  FillChar(PressedKeys, SizeOf(PressedKeys), 0);
  {$ELSE}
  ZeroMemory(@PressedKeys, SizeOf(PressedKeys));
  {$ENDIF}
  for I := 0 to 255 do KeyNames[I] := #0;
  KeyNames[186] := ';';
  KeyNames[187] := '=';
  KeyNames[188] := ',';
  KeyNames[189] := '-';
  KeyNames[190] := '.';
  KeyNames[191] := '/';
  KeyNames[192] := '`';
  KeyNames[219] := '[';
  KeyNames[220] := '\';
  KeyNames[221] := ']';
  KeyNames[222] := '''';
  for I := 65 to 90 do KeyNames[I] := Chr(I);
  for I := 48 to 57 do KeyNames[I] := Chr(I);
  for I := 96 to 105 do KeyNames[I and $FF] := 'NUM' + IntToStr(I - 96);
  for I := 112 to 135 do KeyNames[I and $FF] := 'F' + IntToStr(I - 112 + 1);
  KeyNames[1] := 'LBUTTON';
  KeyNames[2] := 'RBUTTON';
  KeyNames[4] := 'MBUTTON';
  KeyNames[8] := 'BACK';
  KeyNames[9] := 'TAB';
  KeyNames[13] := 'RETURN';
  KeyNames[16] := 'SHIFT';
  KeyNames[17] := 'CTRL';
  KeyNames[18] := 'ALT';
  KeyNames[19] := 'PAUSE';
  KeyNames[27] := 'ESCAPE';
  KeyNames[32] := 'SPACE';
  KeyNames[33] := 'PGUP';
  KeyNames[34] := 'PGDN';
  KeyNames[35] := 'END';
  KeyNames[36] := 'HOME';
  KeyNames[37] := 'LEFT';
  KeyNames[39] := 'RIGHT';
  KeyNames[38] := 'UP';
  KeyNames[40] := 'DOWN';
  KeyNames[45] := 'INS';
  KeyNames[46] := 'DEL';
  KeyNames[91] := 'LWIN';
  KeyNames[92] := 'RWIN';
  KeyNames[93] := 'APPS';
  KeyNames[106] := 'MUL';
  KeyNames[107] := 'ADD';
  KeyNames[109] := 'SUB';
  KeyNames[111] := 'DIV';
  KeyNames[110] := 'DECIMAL';
  KeyNames[145] := 'SCROLL';
  KeyNames[144] := 'NUMLOCK';
  KeyNames[160] := 'LSHIFT';
  KeyNames[161] := 'RSHIFT';
  KeyNames[162] := 'LCONTROL';
  KeyNames[163] := 'RCONTROL';
  KeyNames[164] := 'LALT';
  KeyNames[165] := 'RALT';
  KeyNames[44] := 'SNAPSHOT';
end.
