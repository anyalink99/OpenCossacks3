unit GB0088F244_P5;
{@KEY 0088F244} {@SYM TOSWStateCache.UnApplyShader} {@EXTRA GC0088F088_P5} {@NOTE hand-written: TOSWStateCache shader pop (two parameters per round 217 report): unapply the top shader if it is Shader, then re-apply the next one; Result is never assigned (ebx)}
interface
uses GC0088F088_P5;
type
  {_Unit104.TOSWStateCache: the OpenGL state cache of the OSW scene graph (fields from its Create 0088ED9C)}
  TOSWStateCache = class(TObject)
  private
    FFrontBackColors: array[0..1, 0..3] of TVector;
    FFrontBackShininess: array[0..1] of Integer;
    FStates: TGLStates;
    FTextureHandle: array[0..7] of Integer;
    FB0: Integer;
    FB4: Integer;
    FTextureMatrixIsIdentity: Boolean;
    FForwardContext: Boolean;
    FBC: Integer;
    FC0: Integer;
    FC4: array[0..7] of Integer;
    FShaderLevel: Integer;
    FShaders: array[0..7] of TOSWShader;
  public
    function dep_0088F1A0: TOSWShader; {CurrentShader}
    function UnApplyShader(Shader: TOSWShader; var rci: TRenderContextInfo): Boolean;
  end;

implementation
function TOSWStateCache.dep_0088F1A0: TOSWShader; begin Result := nil; end;
function TOSWStateCache.UnApplyShader(Shader: TOSWShader; var rci: TRenderContextInfo): Boolean;
begin
  if Shader.dep_004EB7B8(dep_0088F1A0) then
  begin
    if FShaders[FShaderLevel - 1].ShaderActive then
      FShaders[FShaderLevel - 1].dep_004EB794(rci);
    Dec(FShaderLevel);
  end;
  if FShaderLevel > 0 then
  begin
    FShaders[FShaderLevel - 1].V50;
    FShaders[FShaderLevel - 1].dep_004EB760(rci, Self);
  end;
end;
end.
