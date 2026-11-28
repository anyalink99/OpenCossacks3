//0057A890 197 GB0057A890.sub_0057A890 @sub_0057A890
unit GB0057A890;
interface
uses Windows;
type
TMode = packed record W, H: Word; Bpp, Freq: Byte; Pad: array[6..9] of Byte; end;
TModes = array[0..0] of TMode;
PModes = ^TModes;
var dep_00903874: PModes;
var dep_008F7020: Integer;
procedure dep_0057A700;
function dep_004087E4(var DM: TDeviceMode; Flags: DWORD): Longint; stdcall;
procedure dep_004039EC(var X; Count: Integer; Value: Byte);
procedure sub_0057A890(Mode: Word; Freq: Integer);
implementation
procedure dep_0057A700; begin end;
function dep_004087E4(var DM: TDeviceMode; Flags: DWORD): Longint; stdcall; begin Result := 0; end;
procedure dep_004039EC(var X; Count: Integer; Value: Byte); begin end;
procedure sub_0057A890(Mode: Word; Freq: Integer);
var DM: TDeviceMode; Ok: Boolean;
begin
  dep_0057A700;
  dep_004039EC(DM, SizeOf(DM), 0);
  DM.dmSize := SizeOf(DM);
  DM.dmBitsPerPel := dep_00903874^[Mode].Bpp;
  DM.dmPelsWidth := dep_00903874^[Mode].W;
  DM.dmPelsHeight := dep_00903874^[Mode].H;
  DM.dmFields := $1C0000;
  if Freq <= 0 then Freq := dep_00903874^[Mode].Freq;
  if Freq > 0 then begin
    DM.dmFields := DM.dmFields or $400000;
    if Freq > dep_00903874^[Mode].Freq then Freq := dep_00903874^[Mode].Freq;
    DM.dmDisplayFrequency := Freq;
  end;
  Ok := dep_004087E4(DM, 4) = 0;
  if Ok then dep_008F7020 := Mode;
end;
end.
