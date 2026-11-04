unit C3BitmapCpu;
{ Adapted from GLScene GLGraphics (Eric Grange et al.). CPU-only RGBA view.
  Source history and archive hashes are recorded in README.md. }
{$C-}
interface
uses Classes,SysUtils;
type TPixel=packed record r,g,b,a:Byte;end;
 TPixelArray=array[0..MaxInt shr 3]of TPixel;PPixelArray=^TPixelArray;
 TSqrt255Array=array[0..255]of Byte;PSqrt255Array=^TSqrt255Array;
 TByteArray=array[0..MaxInt div 2-1]of Byte;PByteArray=^TByteArray;
 TBitmapCpu=class(TPersistent)
 public
 FData:PPixelArray;FWidth,FHeight,FDataSize:Integer;
 procedure SetWidth(val:Integer);procedure SetHeight(const val:Integer);
 function GetScanLine(index:Integer):PPixelArray;
 function IsEmpty:Boolean;procedure SetAlphaFromIntensity;procedure SqrtAlpha;
 procedure BrightnessCorrection(const factor:Single);procedure GammaCorrection(const gamma:Single);
 property Width:Integer read FWidth write SetWidth;property Height:Integer read FHeight write SetHeight;
 end;
procedure GammaCorrectRGBAArray(base:Pointer;pixelCount:Integer;gamma:Single);
procedure BrightenRGBAArray(base:Pointer;pixelCount:Integer;factor:Single);
function GetSqrt255Array:PSqrt255Array;
function Power(const Base,Exponent:Single):Single;
function Round(v:Single):Integer;
implementation
function Power(const Base,Exponent:Single):Single;begin if Base=0 then Result:=0 else Result:=Exp(Exponent*Ln(Base));end;
function Round(v:Single):Integer;begin Result:=System.Round(v);end;
function Trunc(v:Single):Integer;begin Result:=System.Trunc(v);end;
var SqrtTable:TSqrt255Array;
const OneDiv255:Single=1/255;
function GetSqrt255Array:PSqrt255Array;
var I:Integer;begin if SqrtTable[255]<>255 then for I:=0 to 255 do SqrtTable[I]:=Trunc(255*Sqrt(I*OneDiv255));Result:=@SqrtTable;end;
function TBitmapCpu.IsEmpty : Boolean;
begin
	Result:=(Width=0) or (Height=0);
end;

procedure TBitmapCpu.SetWidth(val : Integer);
begin
   if (val and 3)>0 then
      val:=(val and $FFFC)+4;
   if val<>FWidth then begin
      Assert(val>=0);
      FWidth:=val;
      FDataSize:=FWidth*FHeight*4;
      ReallocMem(FData, FDataSize);
   end;
end;

procedure TBitmapCpu.SetHeight(const val : Integer);
begin
   if val<>FHeight then begin
      Assert(val>=0);
      FHeight:=val;
      FDataSize:=FWidth*FHeight*4;
      ReallocMem(FData, FDataSize);
   end;
end;

function TBitmapCpu.GetScanLine(index : Integer) : PPixelArray;
begin
   Result:=PPixelArray(@FData[index*Width]);
end;

procedure TBitmapCpu.SetAlphaFromIntensity;
var
   i : Integer;
begin
   for i:=0 to (FDataSize div 4)-1 do with FData[i] do
      a:=(Integer(r)+Integer(g)+Integer(b)) div 3;
end;

procedure TBitmapCpu.SqrtAlpha;
var
   i : Integer;
	sqrt255Array : PSqrt255Array;
begin
   sqrt255Array:=GetSqrt255Array;
   for i:=0 to (FDataSize div 4)-1 do with FData[i] do
      a:=sqrt255Array[(Integer(r)+Integer(g)+Integer(b)) div 3];
end;

procedure TBitmapCpu.BrightnessCorrection(const factor : Single);
begin
   if Assigned(FData) then
      BrightenRGBAArray(FData, FDataSize div 4, factor);
end;

procedure TBitmapCpu.GammaCorrection(const gamma : Single);
begin
   if Assigned(FData) then
      GammaCorrectRGBAArray(FData, FDataSize div 4, gamma);
end;

procedure GammaCorrectRGBAArray(base : Pointer; pixelCount : Integer;
                               gamma : Single);
type
   PByte = ^Byte;
var
   vGammaLUT : array [0..255] of Byte;
   pLUT : PByteArray;
   invGamma : Single;
   i : Integer; p : PByte;
begin
   if pixelCount<1 then Exit;
   Assert(gamma>0);
   // build LUT
   if gamma<0.1 then
      invGamma:=10
   else invGamma:=1/gamma;
   for i:=0 to 255 do
      vGammaLUT[i]:=Round(255*Power(i*(1/255), InvGamma));
   // perform correction
   p:=base;
   pLUT:=@vGammaLUT[0];
   for i:=0 to pixelCount-1 do begin
      p^:=pLUT[p^]; Inc(p);
      p^:=pLUT[p^]; Inc(p);
      p^:=pLUT[p^]; Inc(p, 2);
   end;
end;

procedure BrightenRGBAArray(base : Pointer; pixelCount : Integer;
                           factor : Single);
type
   PByte = ^Byte;
var
   vBrightnessLUT : array [0..255] of Byte;
   pLUT : PByteArray;
   i, k : Integer; p : PByte;
begin
   if pixelCount<1 then Exit;
   Assert(factor>=0);
   // build LUT
   for i:=0 to 255 do begin
      k:=Round(factor*i);
      if k>255 then k:=255;
      vBrightnessLUT[i]:=k;
   end;
   // perform correction
   p:=base;
   pLUT:=@vBrightnessLUT[0];
   for i:=0 to pixelCount-1 do begin
      p^:=pLUT[p^]; Inc(p);
      p^:=pLUT[p^]; Inc(p);
      p^:=pLUT[p^]; Inc(p, 2);
   end;
end;
end.
