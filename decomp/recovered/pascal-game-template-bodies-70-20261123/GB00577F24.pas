unit GB00577F24;
interface
type
TPFD00577F24 = packed record
  nSize, nVersion: Word; dwFlags: Cardinal;
  iPixelType, cColorBits, cRedBits, cRedShift, cGreenBits, cGreenShift, cBlueBits, cBlueShift,
  cAlphaBits, cAlphaShift, cAccumBits, cAccumRedBits, cAccumGreenBits, cAccumBlueBits, cAccumAlphaBits,
  cDepthBits, cStencilBits, cAuxBuffers, iLayerType, bReserved: Byte;
  dwLayerMask, dwVisibleMask, dwDamageMask: Cardinal;
end;
TPE00577F24 = packed record peRed, peGreen, peBlue, peFlags: Byte; end;
TLP00577F24 = packed record
  palVersion, palNumEntries: Word;
  palPalEntry: array[0..255] of TPE00577F24;
end;
function dep_00408514(const LP: TLP00577F24): Cardinal; stdcall;
function dep_004086EC(DC: Cardinal; Pal: Cardinal; Force: LongBool): Cardinal; stdcall;
function dep_004086B4(DC: Cardinal): Cardinal; stdcall;
procedure dep_00412540;
function sub_00577F24(DC: Cardinal; PFD: TPFD00577F24): Cardinal;
implementation
function dep_00408514(const LP: TLP00577F24): Cardinal; stdcall;
begin Result := 0; end;
function dep_004086EC(DC: Cardinal; Pal: Cardinal; Force: LongBool): Cardinal; stdcall;
begin Result := 0; end;
function dep_004086B4(DC: Cardinal): Cardinal; stdcall;
begin Result := 0; end;
procedure dep_00412540;
begin end;
function sub_00577F24(DC: Cardinal; PFD: TPFD00577F24): Cardinal;
var RMask, GMask, BMask: Byte; Pal: TLP00577F24; N, I: Integer;
begin
  N := 1 shl PFD.cColorBits;
  Pal.palVersion := $300;
  Pal.palNumEntries := N;
  RMask := (1 shl PFD.cRedBits) - 1;
  GMask := (1 shl PFD.cGreenBits) - 1;
  BMask := (1 shl PFD.cBlueBits) - 1;
  for I := 0 to N - 1 do begin
    Pal.palPalEntry[I].peRed := (I shr PFD.cRedShift and RMask) * 255 div RMask;
    Pal.palPalEntry[I].peGreen := (I shr PFD.cGreenShift and GMask) * 255 div GMask;
    Pal.palPalEntry[I].peBlue := (I shr PFD.cBlueShift and BMask) * 255 div BMask;
    Pal.palPalEntry[I].peFlags := 0;
  end;
  Result := dep_00408514(Pal);
  if Result <> 0 then begin
    dep_004086EC(DC, Result, False);
    dep_004086B4(DC);
  end else
    dep_00412540;
end;
end.
