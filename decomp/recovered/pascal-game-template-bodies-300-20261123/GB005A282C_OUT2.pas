unit GB005A282C_OUT2;

interface

uses Windows, SysUtils;

var
  dep_009038CC: TKeyboardState;           { keyboard state snapshot }
  dep_009039CC: array[Byte] of string;    { key names by virtual-key code }

procedure KeepUnit;

implementation

const
  { OEM key codes of the Platform SDK (not declared by Delphi 7's Windows unit) }
  VK_OEM_1 = $BA;       { semicolon }
  VK_OEM_PLUS = $BB;    { equals }
  VK_OEM_COMMA = $BC;   { comma }
  VK_OEM_MINUS = $BD;   { minus }
  VK_OEM_PERIOD = $BE;  { period }
  VK_OEM_2 = $BF;       { slash }
  VK_OEM_3 = $C0;       { grave accent }
  VK_OEM_4 = $DB;       { left bracket }
  VK_OEM_5 = $DC;       { backslash }
  VK_OEM_6 = $DD;       { right bracket }
  VK_OEM_7 = $DE;       { quote }

var
  I: Integer;

procedure KeepUnit;
begin
end;

initialization
  { _Unit214: the names of the virtual keys, as the game's key binding
    configuration writes and reads them }
  ZeroMemory(@dep_009038CC, SizeOf(dep_009038CC));
  for I := 0 to 255 do
    dep_009039CC[I] := #0;
  dep_009039CC[VK_OEM_1] := ';';
  dep_009039CC[VK_OEM_PLUS] := '=';
  dep_009039CC[VK_OEM_COMMA] := ',';
  dep_009039CC[VK_OEM_MINUS] := '-';
  dep_009039CC[VK_OEM_PERIOD] := '.';
  dep_009039CC[VK_OEM_2] := '/';
  dep_009039CC[VK_OEM_3] := '`';
  dep_009039CC[VK_OEM_4] := '[';
  dep_009039CC[VK_OEM_5] := '\';
  dep_009039CC[VK_OEM_6] := ']';
  dep_009039CC[VK_OEM_7] := '''';
  for I := Ord('A') to Ord('Z') do
    dep_009039CC[I] := Chr(I);
  for I := Ord('0') to Ord('9') do
    dep_009039CC[I] := Chr(I);
  for I := VK_NUMPAD0 to VK_NUMPAD9 do
    dep_009039CC[I and $FF] := 'NUM' + IntToStr(I - VK_NUMPAD0);
  for I := VK_F1 to VK_F24 do
    dep_009039CC[I and $FF] := 'F' + IntToStr(I - VK_F1 + 1);
  dep_009039CC[VK_LBUTTON] := 'LBUTTON';
  dep_009039CC[VK_RBUTTON] := 'RBUTTON';
  dep_009039CC[VK_MBUTTON] := 'MBUTTON';
  dep_009039CC[VK_BACK] := 'BACK';
  dep_009039CC[VK_TAB] := 'TAB';
  dep_009039CC[VK_RETURN] := 'RETURN';
  dep_009039CC[VK_SHIFT] := 'SHIFT';
  dep_009039CC[VK_CONTROL] := 'CTRL';
  dep_009039CC[VK_MENU] := 'ALT';
  dep_009039CC[VK_PAUSE] := 'PAUSE';
  dep_009039CC[VK_ESCAPE] := 'ESCAPE';
  dep_009039CC[VK_SPACE] := 'SPACE';
  dep_009039CC[VK_PRIOR] := 'PGUP';
  dep_009039CC[VK_NEXT] := 'PGDN';
  dep_009039CC[VK_END] := 'END';
  dep_009039CC[VK_HOME] := 'HOME';
  dep_009039CC[VK_LEFT] := 'LEFT';
  dep_009039CC[VK_RIGHT] := 'RIGHT';
  dep_009039CC[VK_UP] := 'UP';
  dep_009039CC[VK_DOWN] := 'DOWN';
  dep_009039CC[VK_INSERT] := 'INS';
  dep_009039CC[VK_DELETE] := 'DEL';
  dep_009039CC[VK_LWIN] := 'LWIN';
  dep_009039CC[VK_RWIN] := 'RWIN';
  dep_009039CC[VK_APPS] := 'APPS';
  dep_009039CC[VK_MULTIPLY] := 'MUL';
  dep_009039CC[VK_ADD] := 'ADD';
  dep_009039CC[VK_SUBTRACT] := 'SUB';
  dep_009039CC[VK_DIVIDE] := 'DIV';
  dep_009039CC[VK_DECIMAL] := 'DECIMAL';
  dep_009039CC[VK_SCROLL] := 'SCROLL';
  dep_009039CC[VK_NUMLOCK] := 'NUMLOCK';
  dep_009039CC[VK_LSHIFT] := 'LSHIFT';
  dep_009039CC[VK_RSHIFT] := 'RSHIFT';
  dep_009039CC[VK_LCONTROL] := 'LCONTROL';
  dep_009039CC[VK_RCONTROL] := 'RCONTROL';
  dep_009039CC[VK_LMENU] := 'LALT';
  dep_009039CC[VK_RMENU] := 'RALT';
  dep_009039CC[VK_SNAPSHOT] := 'SNAPSHOT';
end.
