unit ImposterSampling;

interface

uses GLImposter;

type
  { Borrowed view of a live native static imposter builder. The native
    constructor and destructor own it. Only the declared views are accessible. }
  TImposterSamplingView = class(TGLImposterBuilder)
  private
    FNativeBuilderTail: array[0..23] of Byte;
    FCoronas: TGLStaticImposterBuilderCoronas;
    FOtherSamplingFields: array[0..27] of Byte;
    FSamplingRatioBias: Single;
    FInvSamplingRatioBias: Single;
    FSamplesAlphaScale: Single;
  protected
    procedure SetCoronas(val: TGLStaticImposterBuilderCoronas);
    procedure SetSamplingRatioBias(val: Single);
    function StoreSamplingRatioBias: Boolean;
    procedure SetSamplesAlphaScale(val: Single);
    function StoreSamplesAlphaScale: Boolean;
  published
    property Coronas: TGLStaticImposterBuilderCoronas read FCoronas write SetCoronas;
    property SamplingRatioBias: Single read FSamplingRatioBias
      write SetSamplingRatioBias stored StoreSamplingRatioBias;
    property SamplesAlphaScale: Single read FSamplesAlphaScale
      write SetSamplesAlphaScale stored StoreSamplesAlphaScale;
  end;

implementation

uses VectorGeometry;

procedure TImposterSamplingView.SetCoronas(val: TGLStaticImposterBuilderCoronas);
begin
   FCoronas.Assign(val);
   NotifyChange(Self);
end;

procedure TImposterSamplingView.SetSamplingRatioBias(val: Single);
begin
   val:=ClampValue(val, 0.1, 10);
   if val<>FSamplingRatioBias then begin
      FSamplingRatioBias:=val;
      FInvSamplingRatioBias:=1/val;
      NotifyChange(Self);
   end;
end;

function TImposterSamplingView.StoreSamplingRatioBias: Boolean;
begin
   Result:=(FSamplingRatioBias<>1);
end;

procedure TImposterSamplingView.SetSamplesAlphaScale(val: Single);
begin
   if FSamplesAlphaScale<>val then begin
      FSamplesAlphaScale:=val;
      NotifyChange(Self);
   end;
end;

function TImposterSamplingView.StoreSamplesAlphaScale: Boolean;
begin
   Result:=(FSamplesAlphaScale<>1);
end;

end.
