unit OSWTexture;

{ XDecal revision companion: the OSW fork of GLScene's GLTexture (RTTI unit name OSWTexture of its classes, e.g.
  TOSWMaterialLibrary 0x4E9118, TOSWShader 0x4E79D8) as far as this layer needs it: GLScene's render context record
  and the two types GLScene declares with it in GLTexture (TGLSize, TDrawState).

  TRenderContextInfo (no TypeInfo: no managed field) is GLScene's record with the two fields the OSW port inserts
  before GLStates: guiRenderIndex at 5C (the OSWGui DoRender 0x869330 sets it to 1 and increments it per control)
  and renderPass at 60 (the pass a render callback is in, tested for 1..3 by the shadow, horizon and
  space-partition renderers); the layout and these two fields are those of the accepted views of the same record
  (pascal-game-template-bodies-315 GB00590628_O1B, -332 GB00825E34_BOOL, -356). XDecal's BuildList tests
  ignoreMaterials (102) and calls the state cache GLStates (64). The material libraries are OSWTexture's
  TOSWMaterialLibrary (parent TOSWCadenceAbleComponent), declared with that nearest declarable ancestor (owner
  decision B2); the fields after ignoreMaterials are outside this description (the record is passed by
  reference). }

interface

uses OSWVectorTypes, OSWMisc, OSWGeometry, OSWState;

type
  TGLSize = record
    cx, cy: Longint;
  end;

  TDrawState = (dsRendering, dsPicking, dsPrinting);

  TRenderContextInfo = record
    scene: TObject;                              { 00 }
    buffer: TObject;                             { 04 }
    cameraPosition: TVector;                     { 08 }
    cameraDirection, cameraUp: TVector;          { 18, 28 }
    modelViewMatrix: PMatrix;                    { 38 }
    viewPortSize: TGLSize;                       { 3C }
    renderDPI: Integer;                          { 44 }
    materialLibrary: TOSWCadenceAbleComponent;   { 48 }
    lightmapLibrary: TOSWCadenceAbleComponent;   { 4C }
    fogDisabledCounter: Integer;                 { 50 }
    lightingDisabledCounter: Integer;            { 54 }
    drawState: TDrawState;                       { 58 }
    objectsSorting: TOSWObjectsSorting;          { 59 }
    visibilityCulling: TOSWVisibilityCulling;    { 5A }
    guiRenderIndex: Integer;                     { 5C }
    renderPass: Byte;                            { 60 }
    GLStates: TOSWStateCache;                    { 64 }
    rcci: TRenderContextClippingInfo;            { 68 }
    sceneAmbientColor: TVector;                  { F0 }
    bufferFaceCull: Boolean;                     { 100 }
    proxySubObject: Boolean;                     { 101 }
    ignoreMaterials: Boolean;                    { 102 }
  end;

implementation

end.
