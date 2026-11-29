unit GB008891AC_P5;
{@KEY 008891AC} {@SYM TOSWParticleFXManager.UnapplyBlendingMode} {@EXTRA GC0088F088_P5} {@NOTE hand-written: TOSWParticleFXManager.UnapplyBlendingMode (GLScene TGLParticleFXManager shape with bmModulate and the state cache blend function)}
interface
uses Classes, GC0088F088_P5;
type
  TBlendingMode = (bmOpaque, bmTransparency, bmAdditive, bmAlphaTest50, bmAlphaTest100, bmModulate);
  TBlendFunction = (bfZero, bfOne, bfSrcColor, bfOneMinusSrcColor, bfDstColor, bfOneMinusDstColor, bfSrcAlpha, bfOneMinusSrcAlpha, bfDstAlpha, bfOneMinusDstAlpha);
  {_Unit104.TOSWStateCache: the methods called here}
  TOSWStateCache = class(TObject)
  public
    procedure dep_0088EF90(const aState: TGLState); {SetGLState}
    procedure dep_0088EFE8(const aState: TGLState); {UnSetGLState}
    procedure dep_0088FB78(const Src, Dst: TBlendFunction); {SetBlendFunc}
  end;
  {OSW render context: GLScene TRenderContextInfo with the OSW state cache at +64h}
  TOSWRenderContextInfo = record
    scene: TObject;
    buffer: TObject;
    cameraPosition: TVector;
    cameraDirection, cameraUp: TVector;
    modelViewMatrix: Pointer;
    viewPortSize: array[0..1] of Integer;
    renderDPI: Integer;
    materialLibrary: TObject;
    lightmapLibrary: TObject;
    fogDisabledCounter: Integer;
    lightingDisabledCounter: Integer;
    drawState: Byte;
    objectsSorting: Byte;
    visibilityCulling: Byte;
    F5C: Integer;
    F60: Integer;
    GLStates: TOSWStateCache;
  end;
  {OSWScene.TOSWBaseSceneObject (size A0h): the GLScene TGLBaseSceneObject fields (FObjectStyle +3Ch, FChildren +60h,
   FVisible +64h as in the native Create 004C96F4 and RTTI) and four OSW fields}
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: Pointer;
    FLocalMatrix: Pointer;
    FObjectStyle: Byte;
    FListHandle: TObject;
    FPosition: TObject;
    FDirection, FUp: TObject;
    FScaling: TObject;
    FChanges: Byte;
    FParent: TOSWBaseSceneObject;
    FScene: TObject;
    FChildren: TObject;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TObject;
    FIsCalculating: Boolean;
    FObjectsSorting: Byte;
    FVisibilityCulling: Byte;
    FOnProgress: TNotifyEvent;
    FGLBehaviours: TObject;
    FGLObjectEffects: TObject;
    FTagObject: TObject;
    FTagFloat: Single;
    F90, F94, F98, F9C: Integer;
  end;
  {OSWParticleFX.TOSWParticleFXRenderer (VMT 008879C4): GLScene TGLParticleFXRenderer fields, BlendingMode at +BCh}
  TOSWParticleFXRenderer = class(TOSWBaseSceneObject)
  private
    FManagerList: TList;
    FLastSortTime: Double;
    FLastParticleCount: Integer;
    FZWrite, FZTest, FZCull: Boolean;
    FZSortAccuracy: Byte;
    FZMaxDistance: Single;
    FBlendingMode: TBlendingMode;
  public
    property BlendingMode: TBlendingMode read FBlendingMode;
  end;
  {OSWParticleFX.TOSWParticleFXManager (VMT 008875DC): a TOSWCadencedComponent}
  TOSWParticleFXManager = class(TComponent)
  private
    FCadencer: TComponent;
    FBlendingMode: TBlendingMode;
    FRenderer: TOSWParticleFXRenderer;
  public
    procedure UnapplyBlendingMode(var rci: TOSWRenderContextInfo);
    property BlendingMode: TBlendingMode read FBlendingMode;
    property Renderer: TOSWParticleFXRenderer read FRenderer;
  end;
implementation
procedure TOSWStateCache.dep_0088EF90(const aState: TGLState); begin end;
procedure TOSWStateCache.dep_0088EFE8(const aState: TGLState); begin end;
procedure TOSWStateCache.dep_0088FB78(const Src, Dst: TBlendFunction); begin end;
procedure TOSWParticleFXManager.UnapplyBlendingMode(var rci: TOSWRenderContextInfo);
begin
  if Renderer.BlendingMode <> BlendingMode then
  begin
    // case disjunction to minimize OpenGL state changes
    if BlendingMode in [bmTransparency, bmAdditive] then
    begin
      case Renderer.BlendingMode of
        bmAdditive: rci.GLStates.dep_0088FB78(bfSrcAlpha, bfOne);
        bmTransparency: rci.GLStates.dep_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
        bmModulate: rci.GLStates.dep_0088FB78(bfDstColor, bfZero);
      else
        rci.GLStates.dep_0088EFE8(e02);
      end;
    end
    else
    begin
      case Renderer.BlendingMode of
        bmAdditive:
          begin
            rci.GLStates.dep_0088FB78(bfSrcAlpha, bfOne);
            rci.GLStates.dep_0088EF90(e02);
          end;
        bmTransparency:
          begin
            rci.GLStates.dep_0088FB78(bfSrcAlpha, bfOneMinusSrcAlpha);
            rci.GLStates.dep_0088EF90(e02);
          end;
        bmModulate:
          begin
            rci.GLStates.dep_0088FB78(bfDstColor, bfZero);
            rci.GLStates.dep_0088EF90(e02);
          end;
      end;
    end;
  end;
end;
end.
