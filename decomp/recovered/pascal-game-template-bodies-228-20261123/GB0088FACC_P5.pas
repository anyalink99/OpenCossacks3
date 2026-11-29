unit GB0088FACC_P5;
{@KEY 0088FACC} {@SYM TOSWStateCache.SetBC} {@EXTRA GC0088F088_P5} {@NOTE hand-written: TOSWStateCache setter of the +BCh state forwarded to the top shader (slot 5Ch); needs the GLScene TGLShader members BeginUpdate, EndUpdate, GetShaderInitialized declared}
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
    procedure SetBC(const Value: Integer);
  end;

implementation
procedure TOSWStateCache.SetBC(const Value: Integer);
begin
  if Value <> FBC then
  begin
    FBC := Value;
    if FShaderLevel > 0 then
      FShaders[FShaderLevel - 1].dep_004EB7E8(FBC);
  end;
end;
end.
