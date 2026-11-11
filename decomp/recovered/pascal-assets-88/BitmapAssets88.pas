// Selected routines ported from GLScene GLGraphics, retained svn-2005-06-30.
// Original GLScene authorship/history is recorded in provenance.json.
unit BitmapAssets88;
{$C-}{$R-}{$Q-}{$B-}
interface
uses Classes,SysUtils,Graphics,Types;
type
 TMinFilter=(miNearest,miLinear,miNearestMipmapNearest,miLinearMipmapNearest,miNearestMipmapLinear,miLinearMipmapLinear);
 TPixel32=packed record R,G,B,A:Byte;end;
 PPixel32=^TPixel32;
 TPixel32Array=array[0..$1FFFFFF]of TPixel32;
 PPixel32Array=^TPixel32Array;
 TBitmap32View=class(TPersistent)
 public
  FData:PPixel32Array;FWidth,FHeight,FDataSize:Integer;
  FVerticalReverseOnAssignFromBitmap:Boolean;
  function GetScanLine(Index:Integer):PPixel32Array;
  procedure AssignFrom32BitsBitmap(aBitmap:TBitmap);
  procedure RegisterTextureSimple(Target:Cardinal;minFilter:TMinFilter;texFormat:Integer);
  procedure RegisterTexture(Target:Cardinal;minFilter:TMinFilter;texFormat:Integer;var TexWidth,TexHeight:Integer);
  procedure ReadPixels(const Area:TRect);
  procedure GrayScaleToNormalMap(const Scale:Single;WrapX:Boolean=True;WrapY:Boolean=True);
  property Width:Integer read FWidth;property Height:Integer read FHeight;
  property DataSize:Integer read FDataSize;
  property Data:PPixel32Array read FData;
  property VerticalReverseOnAssignFromBitmap:Boolean read FVerticalReverseOnAssignFromBitmap;
 end;
 function BitmapScanLine(Bitmap:TBitmap;Index:Integer):PChar;
 procedure BGRA32ToRGBA32(Source,Dest:PChar;Count:Integer);
 function RSqrt(const Value:Single):Single;
 function ClampValue(const Value,Minimum,Maximum:Single):Single;
 function RoundSingle(const Value:Single):Integer;
 procedure glReadPixels(X,Y,Width,Height:Integer;Format,ValueType:Cardinal;Data:Pointer);stdcall;
 function IsFloatTextureFormat(Format:Integer):Boolean;
var MipmapSupport:PBoolean;
implementation
const GL_MAX_TEXTURE_SIZE=$D33;GL_RGBA=$1908;GL_UNSIGNED_BYTE=$1401;
 GL_TEXTURE_2D=$DE1;GL_GENERATE_MIPMAP_SGIS=$8191;GL_TRUE=1;GL_FLOAT=$1406;GL_TEXTURE_RECTANGLE_NV=$84F5;
function RoundUpToPowerOf2(Value:Integer):Integer;begin raise Exception.Create('Retained native power-of-two boundary');end;
procedure glGetIntegerv(Name:Cardinal;Value:Pointer);stdcall;begin raise Exception.Create('Retained native GL query');end;
function gluScaleImage(Format:Cardinal;Width,Height:Integer;ValueType:Cardinal;Data:Pointer;OutWidth,OutHeight:Integer;OutType:Cardinal;OutData:Pointer):Integer;stdcall;begin raise Exception.Create('Retained native GL scale');end;
procedure glTexImage2D(Target:Cardinal;Level,InternalFormat,Width,Height,Border:Integer;Format,ValueType:Cardinal;Data:Pointer);stdcall;begin raise Exception.Create('Retained native GL upload');end;
procedure glTexParameteri(Target,Name:Cardinal;Value:Integer);stdcall;begin raise Exception.Create('Retained native GL parameter');end;
function gluBuild2DMipmaps(Target:Cardinal;Components,Width,Height:Integer;Format,ValueType:Cardinal;Data:Pointer):Integer;stdcall;begin raise Exception.Create('Retained native GL mipmaps');end;
function TBitmap32View.GetScanLine(Index:Integer):PPixel32Array;begin raise Exception.Create('Retained native scan-line boundary');end;
function BitmapScanLine(Bitmap:TBitmap;Index:Integer):PChar;begin raise Exception.Create('Retained native bitmap boundary');end;
procedure BGRA32ToRGBA32(Source,Dest:PChar;Count:Integer);begin raise Exception.Create('Retained native assembler boundary');end;
function RSqrt(const Value:Single):Single;begin raise Exception.Create('Retained native reciprocal square root boundary');end;
function ClampValue(const Value,Minimum,Maximum:Single):Single;begin raise Exception.Create('Retained native clamp boundary');end;
function RoundSingle(const Value:Single):Integer;begin raise Exception.Create('Retained native rounding boundary');end;
procedure glReadPixels(X,Y,Width,Height:Integer;Format,ValueType:Cardinal;Data:Pointer);stdcall;begin raise Exception.Create('Retained native OpenGL boundary');end;
function IsFloatTextureFormat(Format:Integer):Boolean;
begin Result:=(Format=$888A)or(Format=$888B)or(Format=$881A)or(Format=$8814);end;
procedure TBitmap32View.AssignFrom32BitsBitmap(aBitmap : TBitmap);
var
   y, rowOffset : Integer;
   pSrc, pDest : PChar;
begin
   Assert(aBitmap.PixelFormat=pf32bit);
   Assert((aBitmap.Width and 3)=0);
   FWidth:=aBitmap.Width;
   FHeight:=aBitmap.Height;
   FDataSize:=FWidth*FHeight*4;
   ReallocMem(FData, FDataSize);
   if Height>0 then begin
      pDest:=@PChar(FData)[Width*4*(Height-1)];
      if VerticalReverseOnAssignFromBitmap then begin
         pSrc:=BitmapScanLine(aBitmap, Height-1);
         if Height>1 then
            rowOffset:=Integer(BitmapScanLine(aBitmap, Height-2))-Integer(pSrc)
         else rowOffset:=0;
      end else begin
         pSrc:=BitmapScanLine(aBitmap, 0);
         if Height>1 then
            rowOffset:=Integer(BitmapScanLine(aBitmap, 1))-Integer(pSrc)
         else rowOffset:=0;
      end;
      for y:=0 to Height-1 do begin
         BGRA32ToRGBA32(pSrc, pDest, Width);
         Dec(pDest, Width*4);
         Inc(pSrc, rowOffset);
      end;
   end;
end;

procedure TBitmap32View.ReadPixels(const area : TRect);
begin
   FWidth:=(area.Right-area.Left) and $FFFC;
   FHeight:=(area.Bottom-area.Top);
   FDataSize:=FWidth*FHeight*4;
   ReallocMem(FData, FDataSize);
   glReadPixels(0, 0, FWidth, FHeight, $1908, $1401, FData);
end;

procedure TBitmap32View.GrayScaleToNormalMap(const scale : Single;
                                           wrapX : Boolean = True; wrapY : Boolean = True);
var
   x, y : Integer;
   dcx, dcy : Single;
   invLen : Single;
   maskX, maskY : Integer;
   curRow, nextRow, prevRow : PPixel32Array;
   normalMapBuffer : PPixel32Array;
   p : PPixel32;
begin
   if Assigned(FData) then begin
      normalMapBuffer:=AllocMem(DataSize);
      try
         maskX:=Width-1;
         maskY:=Height-1;
         p:=@normalMapBuffer[0];
         for y:=0 to Height-1 do begin
            curRow:=GetScanLine(y);
            if wrapY then begin
               prevRow:=GetScanLine((y-1) and maskY);
               nextRow:=GetScanLine((y+1) and maskY);
            end else begin
               if y>0 then
                  prevRow:=GetScanLine(y-1)
               else prevRow:=curRow;
               if y<Height-1 then
                  nextRow:=GetScanLine(y+1)
               else nextRow:=curRow;
            end;
            for x:=0 to Width-1 do begin
               if wrapX then
                  dcx:=scale*(curRow[(x-1) and maskX].g-curRow[(x+1) and maskX].g)
               else begin
                  if x=0 then
                     dcx:=scale*(curRow[x].g-curRow[x+1].g)
                  else if x<Width-1 then
                     dcx:=scale*(curRow[x-1].g-curRow[x].g)
                  else dcx:=scale*(curRow[x-1].g-curRow[x+1].g);
               end;
               dcy:=scale*(prevRow[x].g-nextRow[x].g);
               invLen:=127*RSqrt(dcx*dcx+dcy*dcy+1);
               with p^ do begin
                  r:=Integer(RoundSingle(128+ClampValue(dcx*invLen, -128, 127)));
                  g:=Integer(RoundSingle(128+ClampValue(dcy*invLen, -128, 127)));
                  b:=Integer(RoundSingle(128+ClampValue(invLen, -128, 127)));
                  a:=255;
               end;
               Inc(p);
            end;
         end;
         Move(normalMapBuffer^, FData^, DataSize);
      finally
         FreeMem(normalMapBuffer);
      end;
   end;
end;
procedure TBitmap32View.RegisterTextureSimple(target : Cardinal;
                                              minFilter : TMinFilter;
                                              texFormat : Integer);
var
   tw, th : Integer;
begin
   RegisterTexture(target, minFilter, texFormat, tw, th);
end;

// RegisterAsOpenGLTexture
//
procedure TBitmap32View.RegisterTexture(target : Cardinal;
                                              minFilter : TMinFilter;
                                              texFormat : Integer;
                                              var texWidth, texHeight : Integer);
var
   w2, h2, maxSize : Integer;
   buffer : Pointer;
begin
   if (DataSize>0) then begin
      w2:=RoundUpToPowerOf2(Width);
      h2:=RoundUpToPowerOf2(Height);
      glGetIntegerv(GL_MAX_TEXTURE_SIZE, @maxSize);
      if w2>maxSize then w2:=maxSize;
      if h2>maxSize then h2:=maxSize;
      texWidth:=w2;
      texHeight:=h2;

      if not IsFloatTextureFormat(texFormat) then begin // Non-power-of-two for float_type
         if (w2<>Width) or (h2<>Height) then begin
            GetMem(buffer, w2*h2*4);
            gluScaleImage(GL_RGBA, Width, Height, GL_UNSIGNED_BYTE, Data, w2, h2,
                          GL_UNSIGNED_BYTE, buffer);
         end else buffer:=Pointer(FData);
      end else buffer:=Pointer(FData);

      try
         if IsFloatTextureFormat(texFormat) then begin // float_type
            // Note: see note in TGLFloatDataImage.NativeTextureTarget
//            if GL_ATI_texture_float then
//              assert(target=GL_TEXTURE_2D, 'ATI Float-type texture must use GL_TEXTURE_2D')
//            else
            Assert(target=GL_TEXTURE_RECTANGLE_NV, 'NV Float-type texture must use GL_TEXTURE_RECTANGLE_NV');
            // currently doesn't support
            glTexImage2d( target, 0, texFormat, w2, h2, 0, GL_RGBA, GL_FLOAT, nil)
         end else begin
            case minFilter of
               miNearest, miLinear :
                  glTexImage2d(target, 0, texFormat, w2, h2, 0,
                               GL_RGBA, GL_UNSIGNED_BYTE, buffer)
            else
               if MipmapSupport^ and (target=GL_TEXTURE_2D) then begin
                  // hardware-accelerated when supported
                  glTexParameteri(target, GL_GENERATE_MIPMAP_SGIS, GL_TRUE);
                  glTexImage2d(target, 0, texFormat, w2, h2, 0,
                               GL_RGBA, GL_UNSIGNED_BYTE, buffer);
               end else begin
                  // slower (software mode)
                  gluBuild2DMipmaps(target, texFormat, w2, h2,
                                    GL_RGBA, GL_UNSIGNED_BYTE, buffer);
               end;
            end;
         end;
      finally
         if buffer<>Pointer(FData) then
            FreeMem(buffer);
      end;
   end;
end;


end.
