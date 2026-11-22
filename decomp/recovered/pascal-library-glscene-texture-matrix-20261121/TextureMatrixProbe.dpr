library TextureMatrixProbe;
uses
  GLMisc in 'GLMisc.pas',
  GLTexture in 'GLTexture.pas',
  GLScene in '..\pascal-glscene-scene\1000714-GLScene\GLScene.pas';
function Keep0: TClass; begin Result := TGLBaseBehaviour; end;
function Keep1: TClass; begin Result := TGLBaseSceneObject; end;
function Keep2: TClass; begin Result := TGLBehaviour; end;
function Keep3: TClass; begin Result := TGLBehaviours; end;
function Keep4: TClass; begin Result := TGLCamera; end;
function Keep5: TClass; begin Result := TGLCameraInvariantObject; end;
function Keep6: TClass; begin Result := TGLCustomSceneObject; end;
function Keep7: TClass; begin Result := TGLDirectOpenGL; end;
function Keep8: TClass; begin Result := TGLFogEnvironment; end;
function Keep9: TClass; begin Result := TGLImmaterialSceneObject; end;
function Keep10: TClass; begin Result := TGLLightSource; end;
function Keep11: TClass; begin Result := TGLMemoryViewer; end;
function Keep12: TClass; begin Result := TGLNonVisualViewer; end;
function Keep13: TClass; begin Result := TGLObjectAfterEffect; end;
function Keep14: TClass; begin Result := TGLObjectEffect; end;
function Keep15: TClass; begin Result := TGLObjectEffects; end;
function Keep16: TClass; begin Result := TGLObjectPostEffect; end;
function Keep17: TClass; begin Result := TGLObjectPreEffect; end;
function Keep18: TClass; begin Result := TGLPickList; end;
function Keep19: TClass; begin Result := TGLProxyObject; end;
function Keep20: TClass; begin Result := TGLRenderPoint; end;
function Keep21: TClass; begin Result := TGLScene; end;
function Keep22: TClass; begin Result := TGLSceneBuffer; end;
function Keep23: TClass; begin Result := TGLSceneObject; end;
function Keep24: TClass; begin Result := TGLSceneRootObject; end;
function Keep25: TClass; begin Result := TPickRecord; end;
exports Keep0, Keep1, Keep2, Keep3, Keep4, Keep5, Keep6, Keep7, Keep8, Keep9, Keep10, Keep11, Keep12, Keep13, Keep14, Keep15, Keep16, Keep17, Keep18, Keep19, Keep20, Keep21, Keep22, Keep23, Keep24, Keep25;
begin end.
