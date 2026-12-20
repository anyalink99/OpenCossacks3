unit GameUnit214;

{$I oc3.inc}

{ Keyboard state of the native unit GameUnit214 (code $005A21E4..$005A2C32 of the game image), translated literally from
  the disassembly of the game. TOSWKeyboard (VMT 0x5A21D0, InstanceSize 4) only has class methods: the native code
  calls them with EAX = the class (0x5A2184 = the VMT self pointer). The key state (0x9038CC, 256 bytes), the shift
  state (0x903DCC) and the key names (0x9039CC, 256 AnsiStrings) are unit globals. }

interface

uses
  Windows, Classes, SysUtils;

type
  TOSWKeyboard = class(TObject)
  public
    { slot 0 (+$00), 0x5A21E4 }
    constructor Create; virtual;
    class function Sub_005A2204(Key: Word): Char;                          { the character of a key }
    class function Sub_005A22A4(Key: Word): Boolean;                       { key pressed }
    class function Sub_005A2340(const AName: AnsiString): Integer;         { key by name (0 = none) }
    class function Sub_005A2374(Key: Word): Integer;                       { first pressed key from Key (>= 1) }
    class function Sub_005A23AC: TShiftState;                              { shift state }
    class procedure Sub_005A23B4;                                          { read the keyboard state }
    class function Sub_005A23CC: Boolean;                                  { release keys no longer pressed }
    class procedure Sub_005A2438;                                          { reset }
    class procedure Sub_005A2464(Key: Word);                               { key down }
    class procedure Sub_005A24B4(Key: Word);                               { key up }
    class procedure Sub_005A24D8;                                          { update the shift state }
    class function Sub_005A2544(Key: Word): AnsiString;                    { name of a key }
    class function Sub_005A2564: Boolean;                                  { caps lock toggled }
    class function Sub_005A261C(const S: AnsiString; var Opts: TShiftState; var Key: Byte): Boolean;  { parse 'CTRL+X' }
  end;

  TOSWKeyboardState = array[0..255] of Byte;

var
  Var_009038CC: TOSWKeyboardState;               { key state (bit 7 = pressed; VK_CAPITAL bit 0 = toggled) }
  Var_009039CC: array[0..255] of AnsiString;     { key names }
  Var_00903DCC: TShiftState;                     { shift state (1 byte) }

function Sub_005A2574(var S: AnsiString; const APrefix: AnsiString): Boolean;   { strip a key name prefix }
function Sub_005A27D0(P: Pointer): Boolean;                                     { GetKeyboardState }

{ procedure forms of the native calls with EAX = TOSWKeyboard (XManager 0x741C18 / 0x741C54) }
procedure Sub_005A2464(Key: Word);
procedure Sub_005A24B4(Key: Word);

implementation

{ 0x5A21E4 }
constructor TOSWKeyboard.Create;
begin
  inherited Create;
end;

{ 0x5A2204 }
class function TOSWKeyboard.Sub_005A2204(Key: Word): Char;
var
  S: AnsiString;
  K: TOSWKeyboardState;
begin
  Sub_005A27D0(@K);
  SetLength(S, 2);
  S[1] := #0;
  S[2] := #0;
  ToAscii(Key, MapVirtualKeyA(Key, 0), @K, PWord(@S[1]), 0);
  Result := Char(S[1]);
end;

{ 0x5A22A4 }
class function TOSWKeyboard.Sub_005A22A4(Key: Word): Boolean;
begin
  case Key of
    16: Result := ssShift in Var_00903DCC;
    17: Result := ssCtrl in Var_00903DCC;
    18: Result := ssAlt in Var_00903DCC;
    1: Result := ssLeft in Var_00903DCC;
    2: Result := ssRight in Var_00903DCC;
    4: Result := ssMiddle in Var_00903DCC;
  else
    Result := (Var_009038CC[Key and $FF] and $80) <> 0;
  end;
end;

{ 0x5A2340 }
class function TOSWKeyboard.Sub_005A2340(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to 255 do
    if SameText(AName, Var_009039CC[I]) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x5A2374 }
class function TOSWKeyboard.Sub_005A2374(Key: Word): Integer;
var
  I: Integer;
begin
  Result := 0;
  if Key < 1 then Key := 1;
  for I := Key to 255 do
    if (Var_009038CC[I] and $80) <> 0 then
    begin
      Result := I;
      Exit;
    end;
end;

{ 0x5A23AC }
class function TOSWKeyboard.Sub_005A23AC: TShiftState;
begin
  Result := Var_00903DCC;
end;

{ 0x5A23B4 }
class procedure TOSWKeyboard.Sub_005A23B4;
begin
  Sub_005A27D0(@Var_009038CC);
  Sub_005A24D8;
end;

{ 0x5A23CC }
class function TOSWKeyboard.Sub_005A23CC: Boolean;
var
  K: TOSWKeyboardState;
  I: Integer;
begin
  Result := False;
  Sub_005A27D0(@K);
  for I := 0 to $1F do
    if Sub_005A22A4(I) and ((K[I] and $80) = 0) then
    begin
      Result := True;
      Sub_005A24B4(I);
    end;
  for I := $20 to $FF do
    if ((Var_009038CC[I] and $80) <> 0) and ((K[I] and $80) = 0) then
    begin
      Result := True;
      Var_009038CC[I] := 0;
    end;
end;

{ 0x5A2438 }
class procedure TOSWKeyboard.Sub_005A2438;
var
  I: Integer;
begin
  for I := 255 downto 0 do Var_009038CC[I] := 0;
  Var_009038CC[VK_CAPITAL] := Byte(GetKeyState(VK_CAPITAL)) and 1;
  Sub_005A24D8;
end;

{ 0x5A2464 }
class procedure TOSWKeyboard.Sub_005A2464(Key: Word);
begin
  if Key = VK_CAPITAL then
  begin
    if not Sub_005A22A4(VK_CAPITAL) then
      if Sub_005A2564 then
        Var_009038CC[VK_CAPITAL] := $80
      else
        Var_009038CC[VK_CAPITAL] := $81;
  end
  else
    Var_009038CC[Key and $FF] := $80;
  Sub_005A24D8;
end;

{ 0x5A24B4 }
class procedure TOSWKeyboard.Sub_005A24B4(Key: Word);
begin
  if Key = VK_CAPITAL then
    Var_009038CC[VK_CAPITAL] := Var_009038CC[VK_CAPITAL] and 1
  else
    Var_009038CC[Key and $FF] := 0;
  Sub_005A24D8;
end;

{ 0x5A24D8: entry 0 is always marked pressed }
class procedure TOSWKeyboard.Sub_005A24D8;
begin
  Var_009038CC[0] := $80;
  Var_00903DCC := [];
  Var_009038CC[VK_CAPITAL] := Var_009038CC[VK_CAPITAL] and $81;
  if (Var_009038CC[VK_SHIFT] and $80) <> 0 then Include(Var_00903DCC, ssShift);
  if (Var_009038CC[VK_CONTROL] and $80) <> 0 then Include(Var_00903DCC, ssCtrl);
  if (Var_009038CC[VK_MENU] and $80) <> 0 then Include(Var_00903DCC, ssAlt);
  if (Var_009038CC[VK_LBUTTON] and $80) <> 0 then Include(Var_00903DCC, ssLeft);
  if (Var_009038CC[VK_RBUTTON] and $80) <> 0 then Include(Var_00903DCC, ssRight);
  if (Var_009038CC[VK_MBUTTON] and $80) <> 0 then Include(Var_00903DCC, ssMiddle);
end;

{ 0x5A2544 }
class function TOSWKeyboard.Sub_005A2544(Key: Word): AnsiString;
begin
  Result := Var_009039CC[Key and $FF];
end;

{ 0x5A2564 }
class function TOSWKeyboard.Sub_005A2564: Boolean;
begin
  Result := (Var_009038CC[VK_CAPITAL] and 1) = 1;
end;

{ 0x5A2574 }
function Sub_005A2574(var S: AnsiString; const APrefix: AnsiString): Boolean;
begin
  Result := False;
  if Length(S) >= Length(APrefix) then
    if AnsiStrLIComp(PAnsiChar(S), PAnsiChar(APrefix), Length(APrefix)) = 0 then
      if (Length(APrefix) = Length(S)) or (S[Length(APrefix) + 1] = '+') then
      begin
        Result := True;
        Delete(S, 1, Length(APrefix));
      end;
end;

{ 0x5A261C: a lone modifier ('SHIFT') also sets Key }
class function TOSWKeyboard.Sub_005A261C(const S: AnsiString; var Opts: TShiftState; var Key: Byte): Boolean;
var
  T: AnsiString;
  I, Found: Word;
begin
  T := S;
  Key := 0;
  Opts := [];
  Result := False;
  T := UpperCase(T);
  repeat
    Found := 0;
    I := 0;
    repeat
      if Sub_005A2574(T, Var_009039CC[I]) then
      begin
        Found := I;
        Break;
      end;
      Inc(I);
    until I = $100;
    case Found of
      16: Include(Opts, ssShift);
      17: Include(Opts, ssCtrl);
      18: Include(Opts, ssAlt);
      1: Include(Opts, ssLeft);
      2: Include(Opts, ssRight);
      4: Include(Opts, ssMiddle);
    else
      Break;
    end;
    if Length(T) - 1 <= 0 then Break;
    if T[1] <> '+' then Exit;
    Delete(T, 1, 1);
  until False;
  Result := True;
  if Found <> 0 then Key := Byte(Found);
end;

{ 0x5A27D0 }
function Sub_005A27D0(P: Pointer): Boolean;
begin
  Result := GetKeyboardState(PByte(P));
end;

procedure Sub_005A2464(Key: Word);
begin
  TOSWKeyboard.Sub_005A2464(Key);
end;

procedure Sub_005A24B4(Key: Word);
begin
  TOSWKeyboard.Sub_005A24B4(Key);
end;

{ 0x5A282C }
procedure Sub_005A282C;
var
  I: Integer;
begin
  FillChar(Var_009038CC, $100, 0);
  for I := 0 to 255 do Var_009039CC[I] := #0;
  Var_009039CC[186] := ';';
  Var_009039CC[187] := '=';
  Var_009039CC[188] := ',';
  Var_009039CC[189] := '-';
  Var_009039CC[190] := '.';
  Var_009039CC[191] := '/';
  Var_009039CC[192] := '`';
  Var_009039CC[219] := '[';
  Var_009039CC[220] := '\';
  Var_009039CC[221] := ']';
  Var_009039CC[222] := '''';
  for I := $41 to $5A do Var_009039CC[I] := AnsiChar(I);
  for I := $30 to $39 do Var_009039CC[I] := AnsiChar(I);
  for I := $60 to $69 do Var_009039CC[I and $FF] := 'NUM' + IntToStr(I - $60);
  for I := $70 to $87 do Var_009039CC[I and $FF] := 'F' + IntToStr(I - $70 + 1);
  Var_009039CC[1] := 'LBUTTON';
  Var_009039CC[2] := 'RBUTTON';
  Var_009039CC[4] := 'MBUTTON';
  Var_009039CC[8] := 'BACK';
  Var_009039CC[9] := 'TAB';
  Var_009039CC[13] := 'RETURN';
  Var_009039CC[16] := 'SHIFT';
  Var_009039CC[17] := 'CTRL';
  Var_009039CC[18] := 'ALT';
  Var_009039CC[19] := 'PAUSE';
  Var_009039CC[27] := 'ESCAPE';
  Var_009039CC[32] := 'SPACE';
  Var_009039CC[33] := 'PGUP';
  Var_009039CC[34] := 'PGDN';
  Var_009039CC[35] := 'END';
  Var_009039CC[36] := 'HOME';
  Var_009039CC[37] := 'LEFT';
  Var_009039CC[39] := 'RIGHT';
  Var_009039CC[38] := 'UP';
  Var_009039CC[40] := 'DOWN';
  Var_009039CC[45] := 'INS';
  Var_009039CC[46] := 'DEL';
  Var_009039CC[91] := 'LWIN';
  Var_009039CC[92] := 'RWIN';
  Var_009039CC[93] := 'APPS';
  Var_009039CC[106] := 'MUL';
  Var_009039CC[107] := 'ADD';
  Var_009039CC[109] := 'SUB';
  Var_009039CC[111] := 'DIV';
  Var_009039CC[110] := 'DECIMAL';
  Var_009039CC[145] := 'SCROLL';
  Var_009039CC[144] := 'NUMLOCK';
  Var_009039CC[160] := 'LSHIFT';
  Var_009039CC[161] := 'RSHIFT';
  Var_009039CC[162] := 'LCONTROL';
  Var_009039CC[163] := 'RCONTROL';
  Var_009039CC[164] := 'LALT';
  Var_009039CC[165] := 'RALT';
  Var_009039CC[44] := 'SNAPSHOT';
end;

initialization
  Sub_005A282C;

end.
