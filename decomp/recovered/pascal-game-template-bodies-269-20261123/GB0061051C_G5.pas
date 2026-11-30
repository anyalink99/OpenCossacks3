unit GB0061051C_G5;
{@KEY 0061051C} {@SYM SetBitmapFormat} {@NOTE hand-written: script binding 'procedure SetBitmapFormat(const bitmap, numbit: Integer)' (stdcall): case on the bit count setting TBitmap.PixelFormat inside try/except}
interface
type
  TPixelFormat = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom);
  {Graphics.TBitmap: only its PixelFormat setter (0x004386F4) is used here}
  TBitmap = class(TObject)
  public
    procedure dep_004386F4(Value: TPixelFormat); {SetPixelFormat}
    property PixelFormat: TPixelFormat write dep_004386F4;
  end;
procedure SetBitmapFormat(const bitmap, numbit: Integer); stdcall;
implementation
procedure TBitmap.dep_004386F4(Value: TPixelFormat); begin end;
procedure SetBitmapFormat(const bitmap, numbit: Integer); stdcall;
begin
  try
    if bitmap <> 0 then
      case numbit of
        1: TBitmap(bitmap).PixelFormat := pf1bit;
        4: TBitmap(bitmap).PixelFormat := pf4bit;
        8: TBitmap(bitmap).PixelFormat := pf8bit;
        15: TBitmap(bitmap).PixelFormat := pf15bit;
        16: TBitmap(bitmap).PixelFormat := pf16bit;
        24: TBitmap(bitmap).PixelFormat := pf24bit;
        32: TBitmap(bitmap).PixelFormat := pf32bit;
      end;
  except
  end;
end;
end.
