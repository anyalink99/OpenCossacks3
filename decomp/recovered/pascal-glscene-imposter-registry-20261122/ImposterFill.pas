unit ImposterFill;

interface

uses GLCrossPlatform, GLImposter;

type
  { Borrowed view of a live static imposter builder. }
  TImposterFillView = class(TGLImposterBuilder)
  private
    FBeforeCoronas: array[0..23] of Byte;
    FCoronas: TGLStaticImposterBuilderCoronas;
    FSampleSize: Integer;
    FAfterSampleSize: array[0..35] of Byte;
  public
    function TextureFillRatio: Single;
  published
    property Coronas: TGLStaticImposterBuilderCoronas read FCoronas;
    property SampleSize: Integer read FSampleSize;
  end;

implementation

type
  TImposterSizingAccess = class(TGLStaticImposterBuilder);

function TImposterFillView.TextureFillRatio: Single;
var
   texDim : TGLPoint;
begin
   texDim:=TImposterSizingAccess(Self).ComputeOptimalTextureSize;
   Result:=(Coronas.SampleCount*SampleSize*SampleSize)/(texDim.X*texDim.Y);
end;

end.
