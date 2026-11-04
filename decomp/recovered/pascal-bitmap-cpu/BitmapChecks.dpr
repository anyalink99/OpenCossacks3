program BitmapChecks;
{$APPTYPE CONSOLE}
uses Windows,Classes,SysUtils,C3BitmapCpu,C3WinColors,C3ColorSlots;
{$I BitmapGolden.inc}
type TBitmapSentinel=class(TBitmapCpu)public Untouched:Cardinal;end;
const ExpectedDivisor=3;PixelCount=16777216;
var Checks:Int64;ColorCalls:Integer;
procedure Check(Value:Boolean);begin if not Value then raise Exception.Create('Bitmap check '+IntToStr(Checks));Inc(Checks);end;
function OwnedColor(Color:Integer;Alpha:Single):TColorVector;
var I:Integer;
begin Check(Color=(Integer($FF000000)or ColorCalls));Check(Alpha=1);for I:=0 to 3 do Result[I]:=ColorCalls*4+I+0.25;Inc(ColorCalls);end;
procedure Dimensions;
var B:TBitmapCpu;I,J:Integer;Old:Pointer;
begin B:=TBitmapSentinel.Create;TBitmapSentinel(B).Untouched:=$DEADBEEF;try
 Check(TBitmapCpu.InstanceSize=20);Check(Integer(@B.FData)-Integer(B)=4);Check(Integer(@B.FWidth)-Integer(B)=8);Check(Integer(@B.FHeight)-Integer(B)=12);Check(Integer(@B.FDataSize)-Integer(B)=16);Check(B.IsEmpty);B.Width:=3;Check(B.Width=4);Check(B.IsEmpty);B.Height:=2;Check(not B.IsEmpty);Check(B.FDataSize=32);Check(B.FData<>nil);
 Old:=B.FData;B.Height:=2;Check(B.FData=Old);Check(Integer(B.GetScanLine(1))-Integer(B.GetScanLine(0))=16);
 Check(Integer(B.GetScanLine(-1))-Integer(B.FData)=-16);
 for I:=0 to 9 do begin B.Width:=I;J:=I;if J mod 4<>0 then J:=(J and $FFFC)+4;Check(B.Width=J);Check(B.FDataSize=J*8);end;
 B.Width:=65537;Check(B.Width=4);B.Width:=65536;Check(B.Width=65536);B.Height:=0;Check(B.FData=nil);Check(B.IsEmpty);
 B.Width:=0;B.Height:=2;Check(B.IsEmpty);Check(B.FDataSize=0);Check(TBitmapSentinel(B).Untouched=$DEADBEEF);
 finally if B.FData<>nil then FreeMem(B.FData);B.Free;end;
end;
procedure ExhaustiveAlpha;
var B:TBitmapCpu;I,V:Integer;P:PPixelArray;
begin B:=TBitmapCpu.Create;GetMem(P,PixelCount*4);try
 B.FData:=P;B.FWidth:=PixelCount;B.FHeight:=1;B.FDataSize:=PixelCount*4;
 for I:=0 to PixelCount-1 do begin P[I].r:=Byte(I);P[I].g:=Byte(I shr 8);P[I].b:=Byte(I shr 16);P[I].a:=$A5;end;
 B.SetAlphaFromIntensity;
 for I:=0 to PixelCount-1 do begin V:=(I and 255)+((I shr 8)and 255)+((I shr 16)and 255);Check((P[I].r=Byte(I))and(P[I].g=Byte(I shr 8))and(P[I].b=Byte(I shr 16))and(P[I].a=Byte(V div ExpectedDivisor)));end;
 B.SqrtAlpha;
 for I:=0 to PixelCount-1 do begin V:=((I and 255)+((I shr 8)and 255)+((I shr 16)and 255))div 3;Check((P[I].r=Byte(I))and(P[I].g=Byte(I shr 8))and(P[I].b=Byte(I shr 16))and(P[I].a=GoldenSqrt[V]));end;
 finally FreeMem(P);B.FData:=nil;B.Free;end;
end;
procedure Corrections;
var B:TBitmapCpu;Raw:array[0..1039]of Byte;P:PPixelArray;I,J,K:Integer;
 procedure Fill;
 var Q:Integer;
 begin FillChar(Raw,SizeOf(Raw),$A5);for Q:=0 to 255 do begin P[Q].r:=Q;P[Q].g:=255-Q;P[Q].b:=(Q*37)and 255;P[Q].a:=(Q*17)and 255;end;end;
 procedure Guards;
 var Q:Integer;
 begin for Q:=0 to 7 do begin Check(Raw[Q]=$A5);Check(Raw[1032+Q]=$A5);end;end;
begin B:=TBitmapCpu.Create;P:=@Raw[8];B.FData:=P;B.FDataSize:=1024;try
 for K:=0 to 1 do begin
 for J:=0 to 5 do begin Fill;if K=0 then BrightenRGBAArray(P,256,BrightnessValues[J])else B.BrightnessCorrection(BrightnessValues[J]);
 for I:=0 to 255 do begin Check(P[I].r=GoldenBrightness[J,I]);Check(P[I].g=GoldenBrightness[J,255-I]);Check(P[I].b=GoldenBrightness[J,(I*37)and 255]);Check(P[I].a=Byte(I*17));end;Guards;end;
 for J:=0 to 6 do begin Fill;if K=0 then GammaCorrectRGBAArray(P,256,GammaValues[J])else B.GammaCorrection(GammaValues[J]);
 for I:=0 to 255 do begin Check(P[I].r=GoldenGamma[J,I]);Check(P[I].g=GoldenGamma[J,255-I]);Check(P[I].b=GoldenGamma[J,(I*37)and 255]);Check(P[I].a=Byte(I*17));end;Guards;end;
 end;
 Fill;BrightenRGBAArray(P,0,2);GammaCorrectRGBAArray(P,-1,0);for I:=0 to 255 do Check(P[I].r=I);Guards;
 B.FData:=nil;B.BrightnessCorrection(2);B.GammaCorrection(0);B.FDataSize:=0;B.SetAlphaFromIntensity;B.SqrtAlpha;
 finally B.FData:=nil;B.Free;end;
end;
procedure Colors;
var V:TColorVector;Index,I:Integer;P:^TColorVector;Actual:Cardinal;
begin ColorCalls:=0;ColorResolver:=OwnedColor;try InitWinColors;Check(ColorCalls=25);
 for Index:=0 to 24 do begin
 case Index of
0:P:=@clrScrollBar;
1:P:=@clrBackground;
2:P:=@clrActiveCaption;
3:P:=@clrInactiveCaption;
4:P:=@clrMenu;
5:P:=@clrWindow;
6:P:=@clrWindowFrame;
7:P:=@clrMenuText;
8:P:=@clrWindowText;
9:P:=@clrCaptionText;
10:P:=@clrActiveBorder;
11:P:=@clrInactiveBorder;
12:P:=@clrAppWorkSpace;
13:P:=@clrHighlight;
14:P:=@clrHighlightText;
15:P:=@clrBtnFace;
16:P:=@clrBtnShadow;
17:P:=@clrGrayText;
18:P:=@clrBtnText;
19:P:=@clrInactiveCaptionText;
20:P:=@clrBtnHighlight;
21:P:=@clr3DDkShadow;
22:P:=@clr3DLight;
23:P:=@clrInfoText;
24:P:=@clrInfoBk;
 end;
 for I:=0 to 3 do Check(P^[I]=Index*4+I+0.25);end;
 finally ColorResolver:=nil;end;
 V:=ConvertWinColor($123456,0.375);Check(Abs(V[0]-$56/255)<0.000001);Check(Abs(V[1]-$34/255)<0.000001);Check(Abs(V[2]-$12/255)<0.000001);Check(V[3]=0.375);
 for Index:=0 to 24 do begin Actual:=GetSysColor(Index);V:=ConvertWinColor(Integer($FF000000)or Index);Check(Abs(V[0]-(Actual and 255)/255)<0.000001);Check(Abs(V[1]-((Actual shr 8)and 255)/255)<0.000001);Check(Abs(V[2]-((Actual shr 16)and 255)/255)<0.000001);Check(V[3]=1);end;
end;
begin Dimensions;ExhaustiveAlpha;Corrections;Colors;WriteLn('checks ',Checks);end.
