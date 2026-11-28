unit GB0047D610;
{$G+}
interface
uses Windows, GC0047D610;
type
TGetSM = function(nIndex: Integer): Integer; stdcall;
procedure dep_00433EF4(Bitmap: HBITMAP; var InfoHeaderSize: DWORD; var ImageSize: DWORD);
function dep_00433FAC(Bitmap: HBITMAP; Palette: HPALETTE; var BitmapInfo; var Bits): Boolean;
function dep_0040BC58(Size: Cardinal): Pointer;
function dep_0047D600(Source: Pointer; MaxLen: Cardinal; Value: Cardinal): Cardinal;
function sub_0047D610: Integer;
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
function dep_0047D600(Source: Pointer; MaxLen: Cardinal; Value: Cardinal): Cardinal; begin Result := 0; end;
function sub_0047D610: Integer;
var
  IconInfo: TIconInfo;
  BitmapInfoSize, BitmapBitsSize, ImageSize: DWORD;
  Bitmap: PBitmapInfoHeader;
  Bits: Pointer;
  BytesPerScanline: Integer;
begin
  Result := dep_008FFDB0(SM_CYCURSOR);
  if dep_00408A24(dep_004089DC, IconInfo) then
  try
    dep_00433EF4(IconInfo.hbmMask, BitmapInfoSize, BitmapBitsSize);
    Bitmap := dep_0040BC58(DWORD(BitmapInfoSize) + BitmapBitsSize);
    try
    Bits := Pointer(DWORD(Bitmap) + BitmapInfoSize);
    while False and (@Bits = nil) do ;
    if dep_00433FAC(IconInfo.hbmMask, 0, PBitmapInfoHeader(Integer(Bitmap))^, Bits^) and
      (Bitmap^.biBitCount = 1) then
    begin
      with Bitmap^ do
      begin
        BytesPerScanline := ((biWidth * biBitCount + 31) and not 31) div 8;
        ImageSize := biWidth * BytesPerScanline;
        Bits := Pointer(DWORD(Bits) + BitmapBitsSize - ImageSize);
        Result := dep_0047D600(Bits, ImageSize, $FF);
        if (Result = 0) and (biHeight >= 2 * biWidth) then
          Result := dep_0047D600(Pointer(DWORD(Bits) - ImageSize),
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
