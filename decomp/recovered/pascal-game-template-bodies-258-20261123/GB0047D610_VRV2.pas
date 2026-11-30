{$P+,S-,W-,R-,T-,H+,X+}
unit GB0047D610_VRV2;
interface
uses Windows, GC0047D610_VRV2;
procedure dep_00433EF4(Bitmap: HBITMAP; var InfoHeaderSize: DWORD; var ImageSize: DWORD);
function dep_00433FAC(Bitmap: HBITMAP; Palette: HPALETTE; var BitmapInfo; var Bits): Boolean;
function dep_0040BC58(Size: Cardinal): Pointer;
function GetCursorHeightMargin: Integer;
function dep_004089DC: HCURSOR; stdcall;
function dep_00408A24(hIcon: HICON; var piconinfo: TIconInfo): BOOL; stdcall;
function dep_00408544(p1: HGDIOBJ): BOOL; stdcall;
implementation
function dep_004089DC: HCURSOR; stdcall; begin Result := 0; end;
function dep_00408A24(hIcon: HICON; var piconinfo: TIconInfo): BOOL; stdcall; begin Result := False; end;
function dep_00408544(p1: HGDIOBJ): BOOL; stdcall; begin Result := False; end;
procedure dep_00433EF4(Bitmap: HBITMAP; var InfoHeaderSize: DWORD; var ImageSize: DWORD); begin end;
function dep_00433FAC(Bitmap: HBITMAP; Palette: HPALETTE; var BitmapInfo; var Bits): Boolean; begin Result := False; end;
function dep_0040BC58(Size: Cardinal): Pointer; begin Result := nil; end;
  function GetCursorHeightMargin: Integer;
  var
    IconInfo: TIconInfo;
    BitmapInfoSize, BitmapBitsSize, ImageSize: DWORD;
    Bitmap: PBitmapInfoHeader;
    Bits: Pointer;
    BytesPerScanline: Integer;

      function FindScanline(Source: Pointer; MaxLen: Cardinal;
        Value: Cardinal): Cardinal; assembler;
      asm
              PUSH    ECX
              MOV     ECX,EDX
              MOV     EDX,EDI
              MOV     EDI,EAX
              POP     EAX
              REPE    SCASB
              MOV     EAX,ECX
              MOV     EDI,EDX
      end;

  begin
    { Default value is entire icon height }
    Result := dep_008FFDB0(SM_CYCURSOR);
    if dep_00408A24(dep_004089DC, IconInfo) then
    try
      dep_00433EF4(IconInfo.hbmMask, BitmapInfoSize, BitmapBitsSize);
      Bitmap := dep_0040BC58(DWORD(BitmapInfoSize) + BitmapBitsSize);
      try
      Bits := Pointer(DWORD(Bitmap) + BitmapInfoSize);
      if dep_00433FAC(IconInfo.hbmMask, 0, Bitmap^, Bits^) and
        (Bitmap^.biBitCount = 1) then
      begin
        { Point Bits to the end of this bottom-up bitmap }
        with Bitmap^ do
        begin
          BytesPerScanline := ((biWidth * biBitCount + 31) and not 31) div 8;
          ImageSize := biWidth * BytesPerScanline;
          Bits := Pointer(DWORD(Bits) + BitmapBitsSize - ImageSize);
          { Use the width to determine the height since another mask bitmap
            may immediately follow }
          Result := FindScanline(Bits, ImageSize, $FF);
          { In case the and mask is blank, look for an empty scanline in the
            xor mask. }
          if (Result = 0) and (biHeight >= 2 * biWidth) then
            Result := FindScanline(Pointer(DWORD(Bits) - ImageSize),
            ImageSize, $00);
          Result := Result div BytesPerScanline;
        end;
        Dec(Result, IconInfo.yHotSpot);
      end;
      finally
        FreeMem(Bitmap, BitmapInfoSize + BitmapBitsSize);
      end;
    finally
      if IconInfo.hbmColor <> 0 then dep_00408544(IconInfo.hbmColor);
      if IconInfo.hbmMask <> 0 then dep_00408544(IconInfo.hbmMask);
    end;
  end;
end.
