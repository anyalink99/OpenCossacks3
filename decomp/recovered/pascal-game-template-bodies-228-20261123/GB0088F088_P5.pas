unit GB0088F088_P5;
{@KEY 0088F088} {@SYM TOSWStateCache.ForceUnSetGLState} {@EXTRA GC0088F088_P5} {@NOTE hand-written: TOSWStateCache unconditional unset of a GL state (the checked UnSetGLState is 0088EFE8): Exclude, then the top shader or glDisable}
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
    procedure ForceUnSetGLState(const aState: TGLState);
  end;
var
  dep_008FB0DC: array[TGLState] of Cardinal;
procedure dep_004AFB6C(cap: Cardinal); stdcall; {opengl32.glDisable}
implementation
procedure dep_004AFB6C(cap: Cardinal); stdcall; begin end;
procedure TOSWStateCache.ForceUnSetGLState(const aState: TGLState);
begin
  Exclude(FStates, aState);
  if FShaderLevel > 0 then
    FShaders[FShaderLevel - 1].dep_004EB7D4(aState)
  else
    dep_004AFB6C(dep_008FB0DC[aState]);
end;
end.
