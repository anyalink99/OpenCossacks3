unit GB00578704;
{$G+}
interface
uses GC00578704;
type
TPFD = packed record
  nSize: Word; nVersion: Word; dwFlags: Cardinal;
  iPixelType: Byte; cColorBits: Byte; cRedBits: Byte; cRedShift: Byte; cGreenBits: Byte; cGreenShift: Byte;
  cBlueBits: Byte; cBlueShift: Byte; cAlphaBits: Byte; cAlphaShift: Byte; cAccumBits: Byte; cAccumRedBits: Byte;
  cAccumGreenBits: Byte; cAccumBlueBits: Byte; cAccumAlphaBits: Byte; cDepthBits: Byte; cStencilBits: Byte;
  cAuxBuffers: Byte; iLayerType: Byte; bReserved: Byte; dwLayerMask: Cardinal; dwVisibleMask: Cardinal; dwDamageMask: Cardinal;
end;
TAA = (aaDefault, aaNone, aa2x);
TRCO = (rcoDoubleBuffered, rcoStereo, rco2, rco3);
TNotify = procedure(Sender: TObject) of object;
TX00578704 = class
  F4: Integer; F8: Integer; FC: Integer; F10: Integer; F14: Integer; F18: Integer;
  F1C: TAA;
  F1D: set of TRCO;
  Pad1E: array[0..$40-$1E-1] of Byte;
  F40: Byte;
  Pad41: array[0..6] of Byte;
  F48: Integer;
  F4C: Integer;
  F50: Integer;
  Pad54: array[0..$64-$54-1] of Byte;
  F64: Boolean;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure DoDestroyContext; virtual;
  procedure DoActivate; virtual;
  procedure DoDeactivate; virtual;
  procedure dep_005781E8(Sender: TObject);
  procedure dep_00578B58(DC: Integer);
  procedure dep_00578038;
  procedure dep_0057805C(A, V: Integer);
  procedure dep_00578238(DC: Integer; nMax: Cardinal; piFormats: PInteger; var nNum: Integer; BufferCount: Integer);
  procedure dep_0057853C(DC: Integer);
  procedure sub_00578704(ADC: Integer);
end;
var dep_008F6F9C: Boolean;
const dep_008F7008: array[False..True] of Integer = (0, 1);
procedure dep_00577C40(H: Integer; Ev: TNotify);
function dep_004BDBB0: Boolean;
procedure dep_00412540;
function dep_004BDC84: Boolean;
procedure dep_004B03B8;
function dep_00577DA8: Integer;
procedure dep_00577F24(DC: Integer; const pfd: TPFD);
function dep_00408EE4(DC: Integer): Integer; stdcall;
function dep_0040860C(H: Integer): Integer; stdcall;
function dep_004089EC(H: Integer): Integer; stdcall;
function dep_00408CFC(H, DC: Integer): Integer; stdcall;
function dep_004088C4(H: Integer): LongBool; stdcall;
function dep_004084BC(DC: Integer; P: Pointer): Integer; stdcall;
function dep_00408624(DC: Integer): Integer; stdcall;
function dep_0040872C(DC, F: Integer; P: Pointer): LongBool; stdcall;
function dep_0040854C(DC, F: Integer; N: Cardinal; var pfd: TPFD): Integer; stdcall;
implementation
procedure TX00578704.V0; begin end; procedure TX00578704.V1; begin end; procedure TX00578704.V2; begin end;
procedure TX00578704.V3; begin end; procedure TX00578704.V4; begin end; procedure TX00578704.V5; begin end;
procedure TX00578704.DoDestroyContext; begin end;
procedure TX00578704.DoActivate; begin end;
procedure TX00578704.DoDeactivate; begin end;
procedure TX00578704.dep_005781E8(Sender: TObject); begin end;
procedure TX00578704.dep_00578B58(DC: Integer); begin end;
procedure TX00578704.dep_00578038; begin end;
procedure TX00578704.dep_0057805C(A, V: Integer); begin end;
procedure TX00578704.dep_00578238(DC: Integer; nMax: Cardinal; piFormats: PInteger; var nNum: Integer; BufferCount: Integer); begin end;
procedure TX00578704.dep_0057853C(DC: Integer); begin end;
procedure dep_00577C40(H: Integer; Ev: TNotify); begin end;
function dep_004BDBB0: Boolean; begin Result := False; end;
procedure dep_00412540; begin end;
function dep_004BDC84: Boolean; begin Result := False; end;
procedure dep_004B03B8; begin end;
function dep_00577DA8: Integer; begin Result := 0; end;
procedure dep_00577F24(DC: Integer; const pfd: TPFD); begin end;
function dep_00408EE4(DC: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040860C(H: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004089EC(H: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CFC(H, DC: Integer): Integer; stdcall; begin Result := 0; end;
function dep_004088C4(H: Integer): LongBool; stdcall; begin Result := False; end;
function dep_004084BC(DC: Integer; P: Pointer): Integer; stdcall; begin Result := 0; end;
function dep_00408624(DC: Integer): Integer; stdcall; begin Result := 0; end;
function dep_0040872C(DC, F: Integer; P: Pointer): LongBool; stdcall; begin Result := False; end;
function dep_0040854C(DC, F: Integer; N: Cardinal; var pfd: TPFD): Integer; stdcall; begin Result := 0; end;

procedure TX00578704.sub_00578704(ADC: Integer);
const
  cMemoryDCs = [4, 10, 12];
var
  pfDescriptor: TPFD;
  pixelFormat, outputDevice, nbFormats, softwarePixelFormat: Integer;
  aType: Cardinal;
  iFormats: array[0..31] of Integer;
  tempWnd, tempDC, localDC, localRC, backupRC: Integer;

  function dep_005786C0: Boolean;
  var
    localPFD: TPFD;
  begin
    Result := False;
    if pixelFormat = 0 then Exit;
    with localPFD do begin
      nSize := SizeOf(localPFD);
      nVersion := 1;
    end;
    dep_0040854C(outputDevice, pixelFormat, SizeOf(localPFD), localPFD);
    Result := ((localPFD.dwFlags and $40) = 0);
  end;

var
  i, iAttrib, iValue: Integer;
begin
  outputDevice := ADC;
  if dep_008F6F9C and not F64 then
    dep_00577C40(dep_00408EE4(outputDevice), dep_005781E8);
  if not dep_004BDBB0 then dep_00412540;
  FillChar(pfDescriptor, SizeOf(pfDescriptor), 0);
  with pfDescriptor do begin
    nSize := SizeOf(pfDescriptor);
    nVersion := 1;
    dwFlags := $20;
    aType := dep_0040860C(outputDevice);
    if aType = 0 then dep_00412540;
    if aType in cMemoryDCs then dwFlags := dwFlags or 8
    else dwFlags := dwFlags or 4;
    if rcoDoubleBuffered in F1D then dwFlags := dwFlags or 1;
    if rcoStereo in F1D then dwFlags := dwFlags or 2;
    iPixelType := 0;
    cColorBits := F4;
    cDepthBits := FC;
    cStencilBits := F10;
    cAccumBits := F14;
    cAlphaBits := F8;
    cAuxBuffers := F18;
    iLayerType := 0;
  end;
  pixelFormat := 0;
  if not (dep_004BDC84 or F64 or (aType in cMemoryDCs)) then begin
    tempWnd := dep_00577DA8;
    tempDC := dep_004089EC(tempWnd);
    localDC := 0;
    localRC := 0;
    try
      dep_00578B58(tempDC);
      try
        DoActivate;
        try
          dep_004B03B8;
          if dep_00901BED then begin
            dep_00578038;
            dep_0057805C($2001, 1);
            dep_0057805C($2012, dep_008F7008[rcoStereo in F1D]);
            dep_0057805C($2011, dep_008F7008[rcoDoubleBuffered in F1D]);
            dep_00578238(outputDevice, 32, @iFormats, nbFormats, 1);
            if nbFormats > 0 then begin
              if dep_00901BEB and (F1C in [aaDefault, aaNone]) then begin
                iAttrib := $2041;
                for i := 0 to nbFormats - 1 do begin
                  pixelFormat := iFormats[i];
                  iValue := 0;
                  dep_00902118(outputDevice, pixelFormat, 0, 1, @iAttrib, @iValue);
                  if iValue = 0 then Break;
                end;
              end else
                pixelFormat := iFormats[0];
              if dep_00408624(outputDevice) <> pixelFormat then
                if not dep_0040872C(outputDevice, pixelFormat, @pfDescriptor) then dep_00412540;
            end;
          end;
        finally
          DoDeactivate;
        end;
      finally
        backupRC := F50;
        DoDestroyContext;
        F50 := backupRC;
      end;
    finally
      dep_00408CFC(0, tempDC);
      dep_004088C4(tempWnd);
      F4C := localDC;
      F48 := localRC;
    end;
  end;
  if pixelFormat = 0 then begin
    pixelFormat := dep_004084BC(outputDevice, @pfDescriptor);
    if (not (aType in cMemoryDCs)) and (not dep_005786C0) then begin
      softwarePixelFormat := pixelFormat;
      pixelFormat := 0;
    end else
      softwarePixelFormat := 0;
    if pixelFormat = 0 then begin
      pfDescriptor.cDepthBits := 16;
      pixelFormat := dep_004084BC(outputDevice, @pfDescriptor);
      if not dep_005786C0 then pixelFormat := 0;
      if pixelFormat = 0 then begin
        pfDescriptor.cColorBits := 16;
        pixelFormat := dep_004084BC(outputDevice, @pfDescriptor);
      end;
      if not dep_005786C0 then pixelFormat := softwarePixelFormat;
      if pixelFormat = 0 then dep_00412540;
    end;
    dep_004B03B8;
  end;
  if dep_00408624(outputDevice) <> pixelFormat then
    if not dep_0040872C(outputDevice, pixelFormat, @pfDescriptor) then dep_00412540;
  dep_0040854C(outputDevice, pixelFormat, SizeOf(pfDescriptor), pfDescriptor);
  if (pfDescriptor.dwFlags and $80) <> 0 then dep_00577F24(outputDevice, pfDescriptor);
  if (pfDescriptor.dwFlags and $40) > 0 then F40 := 2 else F40 := 1;
  dep_0057853C(outputDevice);
end;
end.
