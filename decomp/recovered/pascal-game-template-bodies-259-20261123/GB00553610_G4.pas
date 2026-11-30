unit GB00553610_G4;
//SYM TXBaseActor.sub_00553610
{ XBaseActor: TXBaseActor (VMT 0x550B30, size 340, TOSWBaseMesh descendant) mesh render:
  builds the frame on the fly (00552380) or calls the display list of GetHandle (slot 19),
  inside a pushed matrix for mode 3, with the GL state saved/restored by the two nested
  helpers 00553588/005535D0 (accepted in rounds 92/93, bodies as there); slot 36 renders the
  plain case; afterwards the triangle statistics are updated. The scene/mesh ancestors are
  declared with their GLScene fields (TOSWBaseSceneObject as in round 246, TOSWBaseMesh as in
  round 220) so that the TXBaseActor fields sit at their native offsets. }
interface
uses Classes;
type
  TOSWStateCache = class(TObject)
  public
    FStates: set of 0..7;
    procedure dep_0088F0F0(aState: Byte);                  { Enable }
    procedure dep_0088F148(aState: Byte);                  { Disable }
    procedure dep_0088F7BC;                                { ResetGLMaterialColors }
    procedure dep_0088FC8C(face, mode: Integer);           { SetGLPolygonMode }
  end;
  TRenderContextInfo = record
    Pad: array[0..$63] of Byte;
    GLStates: TOSWStateCache;
    Pad2: array[$68..$101] of Byte;
    ignoreMaterials: Boolean;
  end;
  TPersistentObject = class(TPersistent, IInterface)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;
  TPersistentObjectList = class(TPersistentObject)
  private
    FList: Pointer;
    FCount: Integer;
  public
    property Count: Integer read FCount;
  end;
  TMeshObject = class(TPersistentObject)
  end;
  TMeshObjectList = class(TPersistentObjectList)
  public
    FCapacity: Integer;
    FGrowthDelta: Integer;
    FOwner: TObject;
    F1C: Integer;
    F20: Integer;          { 1: the frames are built on the fly (BuildList) }
    function dep_004FB530: Integer;   { TriangleCount }
    function dep_004FB2F0(Index: Integer): TMeshObject;   { GetMeshObject }
    property Items[Index: Integer]: TMeshObject read dep_004FB2F0; default;
  end;
  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure dep_00890850; virtual;
  end;
  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure dep_00890854; virtual;
  end;
  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  public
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
    FOnProgress: TMethod;   { TGLProgressEvent }
    FGLBehaviours: TObject;
    FGLObjectEffects: TObject;
    FTagObject: TObject;
    FTagFloat: Single;
    F90, F94, F98, F9C: Integer;
    procedure dep_004CC3A4; virtual;
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    function GetHandle(var rci: TRenderContextInfo): Cardinal; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    procedure dep_004CA740; virtual;
    procedure dep_004CA884; virtual;
    procedure dep_004CA8F4; virtual;
    procedure dep_004CA980; virtual;
    procedure dep_004C9EE4; virtual;
    procedure dep_004C9F04; virtual;
    procedure dep_004C9E8C; virtual;
    procedure dep_004C9A64; virtual;
    procedure dep_004CBBA0; virtual;
    procedure dep_004CBC20; virtual;
    procedure dep_004CB90C; virtual;
    procedure dep_004C99F0; virtual;
    procedure dep_004C99F4; virtual;
    procedure dep_004C9A0C(var rci: TRenderContextInfo); virtual;
    procedure dep_004CBD30; virtual;
    procedure dep_004CBF58; virtual;
    procedure dep_004CBFB4; virtual;
    procedure dep_004CB85C; virtual;
    procedure dep_004CB948; virtual;
    procedure dep_004CB8DC; virtual;
    procedure dep_004CC514; virtual;
  end;
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  public
    FMaterial: TObject;
    FHint: string;
  end;
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;
  TOSWBaseMesh = class(TOSWSceneObject)
  public
    FNormalsOrientation: Byte;
    FMaterialLibrary: TObject;
    FLightmapLibrary: TObject;
    FAxisAlignedDimensionsCache: array[0..3] of Single;
    FUseMeshMaterials: Boolean;
    FOverlaySkeleton: Boolean;
    FIgnoreMissingTextures: Boolean;
    FAutoCentering: Byte;
    FAutoScaling: TObject;
    FMaterialLibraryCachesPrepared: Boolean;
    FConnectivity: TObject;
    FMeshObjects: TMeshObjectList;
    FSkeleton: TObject;
    procedure dep_00509AAC; virtual;
    procedure dep_00509C08; virtual;
    procedure dep_00509C6C; virtual;
    function dep_00509C98: TMeshObjectList; virtual;   { GetMeshObjects }
    property MeshObjects: TMeshObjectList read dep_00509C98;
  end;

  TXBaseActor = class(TOSWBaseMesh)
  public
    FDC, FE0, FE4, FE8: Integer;
    FMode: Byte;              { EC: 3 = rendered in its own pushed matrix }
    FF0, FF4: Integer;
    FF8: Boolean;
    FFC, F100: Integer;
    F104: Boolean;
    F108, F10C, F110, F114, F118, F11C, F120, F124, F128, F12C: Integer;
    FOptions: set of 0..7;    { 130 }
    F134, F138, F13C, F140, F144: Integer;
    FWireframe: Boolean;      { 148 }
    procedure dep_00552380(var rci: TRenderContextInfo);   { BuildList }
    procedure dep_00553344;
    procedure dep_00553484;
    procedure sub_00553610(var rci: TRenderContextInfo);
  end;
var
  dep_008F61FC: Integer;   { rendered triangles }
  dep_008F6200: Integer;   { rendered objects }
procedure dep_004AFDCC; stdcall;                 { glPushMatrix }
procedure dep_004AFDBC; stdcall;                 { glPopMatrix }
procedure dep_004AFC7C(list: Cardinal); stdcall; { glCallList }
implementation
procedure dep_004AFDCC; stdcall; begin end;
procedure dep_004AFDBC; stdcall; begin end;
procedure dep_004AFC7C(list: Cardinal); stdcall; begin end;
procedure TOSWStateCache.dep_0088F0F0(aState: Byte); begin end;
procedure TOSWStateCache.dep_0088F148(aState: Byte); begin end;
procedure TOSWStateCache.dep_0088F7BC; begin end;
procedure TOSWStateCache.dep_0088FC8C(face, mode: Integer); begin end;
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
function TMeshObjectList.dep_004FB2F0(Index: Integer): TMeshObject; begin Result := nil; end;
procedure TOSWCadenceAbleComponent.dep_00890850; begin end;
procedure TOSWUpdateAbleComponent.dep_00890854; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWBaseMesh.dep_00509AAC; begin end;
procedure TOSWBaseMesh.dep_00509C08; begin end;
procedure TOSWBaseMesh.dep_00509C6C; begin end;
function TOSWBaseMesh.dep_00509C98: TMeshObjectList; begin Result := nil; end;
function TMeshObjectList.dep_004FB530: Integer; begin Result := 0; end;
procedure TXBaseActor.dep_00552380(var rci: TRenderContextInfo); begin end;
procedure TXBaseActor.dep_00553344; begin end;
procedure TXBaseActor.dep_00553484; begin end;

procedure TXBaseActor.sub_00553610(var rci: TRenderContextInfo);
var
  Saved: Boolean;

  procedure dep_00553588;
  begin
    Saved := 3 in rci.GLStates.FStates;
    rci.GLStates.dep_0088F0F0(3);
    rci.GLStates.dep_0088FC8C($408, $1602);
  end;

  procedure dep_005535D0;
  begin
    if Saved then rci.GLStates.dep_0088F0F0(3) else rci.GLStates.dep_0088F148(3);
    rci.GLStates.dep_0088F7BC;
  end;

begin
  if rci.ignoreMaterials then
  begin
    if FMode = 3 then
    begin
      dep_004AFDCC;
      dep_00553484;
      if MeshObjects.F20 = 1 then
        dep_00552380(rci)
      else
        dep_004AFC7C(GetHandle(rci));
      dep_004AFDBC;
    end
    else if (1 in FOptions) and not FF8 then
    begin
      if MeshObjects.F20 = 1 then
        dep_00552380(rci)
      else
        dep_004AFC7C(GetHandle(rci));
    end
    else
      dep_004C9A0C(rci);
  end
  else if FMode = 3 then
  begin
    dep_004AFDCC;
    if not FF8 or not F104 then
      dep_00553484
    else
      dep_00553344;
    if FWireframe then
    begin
      dep_00553588;
      if MeshObjects.F20 = 1 then
        dep_00552380(rci)
      else
        dep_004AFC7C(GetHandle(rci));
      dep_005535D0;
    end
    else
    begin
      if MeshObjects.F20 = 1 then
        dep_00552380(rci)
      else
        dep_004AFC7C(GetHandle(rci));
    end;
    dep_004AFDBC;
  end
  else if FWireframe then
  begin
    if (1 in FOptions) and not FF8 then
    begin
      dep_00553588;
      if MeshObjects.F20 = 1 then
        dep_00552380(rci)
      else
        dep_004AFC7C(GetHandle(rci));
      dep_005535D0;
    end
    else
      dep_004C9A0C(rci);
  end
  else if (1 in FOptions) and not FF8 then
  begin
    if MeshObjects.F20 = 1 then
      dep_00552380(rci)
    else
      dep_004AFC7C(GetHandle(rci));
  end
  else
    dep_004C9A0C(rci);
  Inc(dep_008F61FC, MeshObjects.dep_004FB530);
  Inc(dep_008F6200);
end;

end.
