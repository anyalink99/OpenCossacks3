unit ImposterTextureSize;

interface

uses GLCrossPlatform, GLImposter;

type
  { Borrowed view of a live static imposter builder. Only the two sampled
    fields are read. The native class controls its lifetime. }
  TImposterTextureSizeView = class(TGLImposterBuilder)
  private
    FBeforeCoronas: array[0..23] of Byte;
    FCoronas: TGLStaticImposterBuilderCoronas;
    FSampleSize: Integer;
    FAfterSampleSize: array[0..35] of Byte;
    function ComputeOptimalTextureSize: TGLPoint;
    function GetTextureSizeInfo: String;
  published
    property Coronas: TGLStaticImposterBuilderCoronas read FCoronas;
    property SampleSize: Integer read FSampleSize;
    property TextureSizeInfo: String read GetTextureSizeInfo;
  end;

implementation

uses GLContext, GLUtils, OpenGL1x, SysUtils, VectorGeometry;

function TImposterTextureSizeView.ComputeOptimalTextureSize: TGLPoint;
var
   texDim, bestTexDim : TGLPoint;
   nbSamples, maxSamples, maxTexSize, baseSize : Integer;
   requiredSurface, currentSurface, bestSurface : Integer;
begin
   nbSamples:=Coronas.SampleCount;
   if CurrentGLContext=nil then
      maxTexSize:=16*1024
   else glGetIntegerv(GL_MAX_TEXTURE_SIZE, @maxTexSize);
   maxSamples:=Sqr(maxTexSize div SampleSize);
   if nbSamples<maxSamples then begin
      Result.X:=-1;
      Result.Y:=-1;
   end;
   requiredSurface:=nbSamples*SampleSize*SampleSize;
   baseSize:=RoundUpToPowerOf2(SampleSize);

   // determine the texture size with the best fill ratio
   bestSurface:=MaxInt;
   texDim.X:=baseSize;
   while texDim.X<=maxTexSize do begin
      texDim.Y:=baseSize;
      while texDim.Y<=maxTexSize do begin
         currentSurface:=texDim.X*texDim.Y;
         if currentSurface>=requiredSurface then begin
            if currentSurface<bestSurface then begin
               bestTexDim:=texDim;
               bestSurface:=currentSurface;
            end else if (currentSurface=bestSurface)
                  and (MaxInteger(texDim.X, texDim.Y)<MaxInteger(bestTexDim.X, bestTexDim.Y)) then begin
               bestTexDim:=texDim;
               bestSurface:=currentSurface;
            end else Break;
         end;
         texDim.Y:=texDim.Y*2;
      end;
      texDim.X:=texDim.X*2;
   end;
   Assert(bestSurface<>MaxInt);

   Result:=bestTexDim;
end;

function TImposterTextureSizeView.GetTextureSizeInfo: String;
var
   t : TGLPoint;
   fill : Integer;
begin
   t:=ComputeOptimalTextureSize;
   Result:=Format('%d x %d', [t.X, t.Y]);
   fill:=Coronas.SampleCount*SampleSize*SampleSize;
   if fill<t.X*t.Y then
      Result:=Result+Format(' (%.1f%%)', [(100*fill)/(t.X*t.Y)]);
end;

end.
