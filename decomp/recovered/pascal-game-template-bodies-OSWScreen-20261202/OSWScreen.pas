unit OSWScreen;

{ Source revision of GB0057A5A4 (game-template-bodies-76-20261123) and GB0057A9A8 (game-template-bodies-143-20261123):
  GLScene's TryToAddToList (0x57A5A4) and the finalization section (0x57A9A8) of the real unit OSWScreen (the OSW fork
  of GLScene's GLScreen; IDR unit segment _Unit230, shared with the scene viewer). The unit declares no class (no VMT
  in its part of the segment); its video mode list is GLScene's implementation-section variable vVideoModes, an
  array of TVideoMode (TypeInfo 0x57A478, packed, size 10, its description string at 6). Entering the implementation
  section takes one anonymous ordinal (ANONA, wave 11; measured with DCC32), so the list's type is `.2` (0x57A498,
  unit OSWScreen). TryToAddToList fills the list; the finalization frees it after restoring the display mode (a layer
  with the finalization alone smart-links the variable away and loses that DynArrayClear, measured).
  Cells: vNumberVideoModes 0x8F701C and vCurrentVideoMode 0x8F7020 (initialized DATA, GLScene's `= 0`), vVideoModes
  0x903874 (BSS). RestoreDefaultMode (0x57A958, round 162) and the import ChangeDisplaySettingsA (thunk 0x4087E4) stay
  the rounds' `dep_<VA>` boundaries; Format is the stock SysUtils routine. }

interface

uses
  Windows, SysUtils;

type
  TVideoMode = packed record
    Width: Word;
    Height: Word;
    ColorDepth: Byte;
    MaxFrequency: Byte;
    Description: string;
  end;
  PVideoMode = ^TVideoMode;

procedure dep_0057A958;   { RestoreDefaultMode }
function dep_004087E4(var lpDevMode: TDeviceMode; dwFlags: DWORD): Longint; stdcall;   { ChangeDisplaySettingsA }
procedure TryToAddToList(deviceMode: TDevMode);

implementation

var
  vNumberVideoModes: Integer = 0;
  vCurrentVideoMode: Integer = 0;
  vVideoModes: array of TVideoMode;

procedure dep_0057A958;
begin
end;

function dep_004087E4(var lpDevMode: TDeviceMode; dwFlags: DWORD): Longint; stdcall;
begin
  Result := 0;
end;

procedure TryToAddToList(deviceMode: TDevMode);
var
  I: Integer;
  P: PVideoMode;
begin
  for I := 1 to vNumberVideoModes - 1 do
  begin
    P := @vVideoModes[I];
    if (P.ColorDepth = deviceMode.dmBitsPerPel) and (P.Width = deviceMode.dmPelsWidth) and
      (P.Height = deviceMode.dmPelsHeight) and (P.MaxFrequency = deviceMode.dmDisplayFrequency) then
      Exit;
  end;
  if dep_004087E4(deviceMode, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then
    Exit;
  P := @vVideoModes[vNumberVideoModes];
  begin
    P.ColorDepth := deviceMode.dmBitsPerPel;
    P.Width := deviceMode.dmPelsWidth;
    P.Height := deviceMode.dmPelsHeight;
    P.MaxFrequency := deviceMode.dmDisplayFrequency;
    P.Description := Format('%d x %d, %d bpp', [deviceMode.dmPelsWidth, deviceMode.dmPelsHeight, deviceMode.dmBitsPerPel]);
  end;
  Inc(vNumberVideoModes);
end;

initialization

finalization
  if vCurrentVideoMode <> 0 then
    dep_0057A958;

end.
