unit C3BitmapExchange;
interface
uses Classes,Graphics,SysUtils,C3BitmapCpu;
type
 TBitmapExchange=class(TBitmapCpu)
 public
 function Export32(Bitmap:TBitmap=nil):TBitmap;
 end;
 TScanlineHook=function(Bitmap:TBitmap;Index:Integer):Pointer;
var ScanlineHook:TScanlineHook;
function BitmapScanline(Bitmap:TBitmap;Index:Integer):Pointer;
implementation
function BitmapScanline(Bitmap:TBitmap;Index:Integer):Pointer;
begin if Assigned(ScanlineHook)then Result:=ScanlineHook(Bitmap,Index)else Result:=Bitmap.ScanLine[Index];end;
function TBitmapExchange.Export32(Bitmap:TBitmap):TBitmap;
var I,J,K:Integer;Src,Dest:PByteArray;
begin
 if Bitmap=nil then Result:=TBitmap.Create else Result:=Bitmap;
 Result.PixelFormat:=pf32bit;Result.Width:=FWidth;Result.Height:=FHeight;
 if FHeight>0 then begin
  Src:=@PByteArray(FData)^[(FWidth shl 2)*(FHeight-1)];
  for I:=0 to FHeight-1 do begin
   Dest:=BitmapScanline(Result,I);
   for J:=0 to FWidth-1 do begin
    K:=J*4;
    Dest^[K]:=Src^[K+2];Dest^[K+1]:=Src^[K+1];Dest^[K+2]:=Src^[K];Dest^[K+3]:=Src^[K+3];
   end;
   Src:=Pointer(Integer(Src)-FWidth*4);
  end;
 end;
end;
end.
