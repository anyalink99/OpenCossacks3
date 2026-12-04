unit OSWScreen;

{ Source revision of GB0057A700 (game-template-bodies-173-20261123): GLScene's ReadVideoModes (0x57A700) in the real
  unit OSWScreen (the OSW fork of GLScene's GLScreen), so that GLScene's typed constant LowResModes (0x8F7024, 15 packed
  TLowResMode records of 5 bytes: 320x200, 400x300, 512x384 at 8/15/16/24/32 bpp) is declared by the compile that
  reads it. The unit text is the OSWScreen revision's (game-template-bodies-OSWScreen-20261202: TryToAddToList and the
  finalization, unchanged) plus ReadVideoModes, TLowResMode/NumberLowResModes/LowResModes (GLScene names) and the
  native boundaries of ReadVideoModes as dep_<VA> stubs (GetDC, GetDeviceCaps, ReleaseDC, EnumDisplaySettingsA,
  Screen and its Width/Height getters), as in round 173. MaxVideoModes = $400 as in GLScene. }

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

type
  TS = class(TObject)   { Forms.TScreen view: Width/Height getters }
    function dep_0047A1D0: Integer;
    function dep_0047A1C4: Integer;
  end;
  PS = ^TS;

var
  dep_008FCD5C: PS;   { cell of Forms.Screen }

function dep_004089EC(W: Cardinal): Cardinal; stdcall;   { GetDC }
function dep_004085CC(DC: Cardinal; I: Integer): Integer; stdcall;   { GetDeviceCaps }
function dep_00408CFC(W: Cardinal; DC: Cardinal): Integer; stdcall;   { ReleaseDC }
function dep_00408954(N: PChar; I: Cardinal; var DM: TDevMode): LongBool; stdcall;   { EnumDisplaySettingsA }
procedure ReadVideoModes;

implementation

var
  vNumberVideoModes: Integer = 0;
  vCurrentVideoMode: Integer = 0;
  vVideoModes: array of TVideoMode;

type
  TLowResMode = packed record
    Width: Word;
    Height: Word;
    ColorDepth: Byte;
  end;

const
  MaxVideoModes = $400;
  NumberLowResModes = 15;
  LowResModes: array[0..NumberLowResModes - 1] of TLowResMode = (
    (Width: 320; Height: 200; ColorDepth: 8), (Width: 320; Height: 200; ColorDepth: 15),
    (Width: 320; Height: 200; ColorDepth: 16), (Width: 320; Height: 200; ColorDepth: 24),
    (Width: 320; Height: 200; ColorDepth: 32),
    (Width: 400; Height: 300; ColorDepth: 8), (Width: 400; Height: 300; ColorDepth: 15),
    (Width: 400; Height: 300; ColorDepth: 16), (Width: 400; Height: 300; ColorDepth: 24),
    (Width: 400; Height: 300; ColorDepth: 32),
    (Width: 512; Height: 384; ColorDepth: 8), (Width: 512; Height: 384; ColorDepth: 15),
    (Width: 512; Height: 384; ColorDepth: 16), (Width: 512; Height: 384; ColorDepth: 24),
    (Width: 512; Height: 384; ColorDepth: 32));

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

function TS.dep_0047A1D0: Integer; begin Result := 0; end;
function TS.dep_0047A1C4: Integer; begin Result := 0; end;
function dep_004089EC(W: Cardinal): Cardinal; stdcall; begin Result := 0; end;
function dep_004085CC(DC: Cardinal; I: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CFC(W: Cardinal; DC: Cardinal): Integer; stdcall; begin Result := 0; end;
function dep_00408954(N: PChar; I: Cardinal; var DM: TDevMode): LongBool; stdcall; begin Result := False; end;

procedure ReadVideoModes;
var
  DeskDC: Cardinal;
  DeviceMode: TDevMode;
  ModeNumber: Cardinal;
  Done: Boolean;
  I: Integer;
begin
  if vNumberVideoModes <= 0 then begin
    SetLength(vVideoModes, MaxVideoModes);
    vNumberVideoModes := 1;
    DeskDC := dep_004089EC(0);
    with vVideoModes[0] do
    try
      ColorDepth := dep_004085CC(DeskDC, BITSPIXEL) * dep_004085CC(DeskDC, PLANES);
      Width := dep_008FCD5C^.dep_0047A1D0;
      Height := dep_008FCD5C^.dep_0047A1C4;
      Description := 'default';
    finally
      dep_00408CFC(0, DeskDC);
    end;
    ModeNumber := 0;
    repeat
      Done := not dep_00408954(nil, ModeNumber, DeviceMode);
      TryToAddToList(DeviceMode);
      Inc(ModeNumber);
    until Done or (vNumberVideoModes >= MaxVideoModes);
    DeviceMode.dmBitsPerPel := 8;
    DeviceMode.dmPelsWidth := 42;
    DeviceMode.dmPelsHeight := 37;
    DeviceMode.dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
    if dep_004087E4(DeviceMode, CDS_TEST or CDS_FULLSCREEN) <> DISP_CHANGE_SUCCESSFUL then begin
      I := 0;
      while (I < NumberLowResModes - 1) and (vNumberVideoModes < MaxVideoModes) do begin
        DeviceMode.dmSize := SizeOf(DeviceMode);
        with LowResModes[I] do begin
          DeviceMode.dmBitsPerPel := ColorDepth;
          DeviceMode.dmPelsWidth := Width;
          DeviceMode.dmPelsHeight := Height;
        end;
        DeviceMode.dmFields := DM_BITSPERPEL or DM_PELSWIDTH or DM_PELSHEIGHT;
        TryToAddToList(DeviceMode);
        Inc(I);
      end;
    end;
  end;
end;

initialization

finalization
  if vCurrentVideoMode <> 0 then
    dep_0057A958;

end.
