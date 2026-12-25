unit OSWScene;

{$WARNINGS OFF}{$HINTS OFF}

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus, Buttons,
  CheckLst, Grids, ActnList, EngineDecl;

const
  fmLinear = EngineDecl.fmLinear;
  fmExp = EngineDecl.fmExp;
  fmExp2 = EngineDecl.fmExp2;
  fdDefault = EngineDecl.fdDefault;
  fdEyeRadial = EngineDecl.fdEyeRadial;
  fdEyePlane = EngineDecl.fdEyePlane;
  roDoubleBuffer = EngineDecl.roDoubleBuffer;
  roStencilBuffer = EngineDecl.roStencilBuffer;
  roRenderToWindow = EngineDecl.roRenderToWindow;
  roTwoSideLighting = EngineDecl.roTwoSideLighting;
  roStereo = EngineDecl.roStereo;
  roDestinationAlpha = EngineDecl.roDestinationAlpha;
  roNoColorBuffer = EngineDecl.roNoColorBuffer;
  roNoColorBufferClear = EngineDecl.roNoColorBufferClear;
  roNoSwapBuffers = EngineDecl.roNoSwapBuffers;
  smDefault = EngineDecl.smDefault;
  smSmooth = EngineDecl.smSmooth;
  smFlat = EngineDecl.smFlat;

type
  TOSWBaseSceneObject = EngineDecl.TOSWBaseSceneObject;
  TOSWCustomSceneObject = EngineDecl.TOSWCustomSceneObject;
  TOSWImmaterialSceneObject = EngineDecl.TOSWImmaterialSceneObject;
  TOSWSceneObject = EngineDecl.TOSWSceneObject;
  TOSWBehaviours = EngineDecl.TOSWBehaviours;
  TOSWCamera = EngineDecl.TOSWCamera;
  TOSWCameraInvariantObject = EngineDecl.TOSWCameraInvariantObject;
  TOSWFogEnvironment = EngineDecl.TOSWFogEnvironment;
  TOSWNonVisualViewer = EngineDecl.TOSWNonVisualViewer;
  TOSWMemoryViewer = EngineDecl.TOSWMemoryViewer;
  TOSWObjectEffects = EngineDecl.TOSWObjectEffects;
  TOSWSceneBuffer = EngineDecl.TOSWSceneBuffer;
  TFogMode = EngineDecl.TFogMode;
  TFogDistance = EngineDecl.TFogDistance;
  TContextOption = EngineDecl.TContextOption;
  TContextOptions = EngineDecl.TContextOptions;
  TOSWShadeModel = EngineDecl.TOSWShadeModel;


implementation

end.
