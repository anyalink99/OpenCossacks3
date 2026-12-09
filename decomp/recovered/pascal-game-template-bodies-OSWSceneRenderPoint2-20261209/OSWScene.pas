unit OSWScene;

{ Source revision of the three callback-array routines of the render point (library-glscene-renderpoint-arrays-20261121:
  RegisterCallBack 0x4CEF34, UnRegisterCallBack 0x4CEFB0, Clear 0x4CF0AC, compiled there as methods of the borrowed
  view TRenderPointView with a 164-byte gap for the inherited fields) as methods of TOSWRenderPoint, and of the scene
  buffer's three matrix-stack routines (PopModelViewMatrix 0x4D19AC, fast-script-98ae; PushProjectionMatrix 0x4D19F8, game-template-bodies-136-20261123;
  PopProjectionMatrix 0x4D1A54, game-template-bodies-142-20261123) as methods of TOSWSceneBuffer, in the real unit
  OSWScene (RTTI unit name; the OSW fork of GLScene's GLScene unit), with the unit's classes in their native order.

  Classes, in the order of their VMTs (game image 0x4C659C..0x4C93B4; the C3 editor, the Real Warfare editor and
  engine and the XIII Century editor link the same 23 classes with TypeInfo in the same order): TOSWBaseSceneObject,
  TOSWBaseBehaviour, TOSWBehaviour, TOSWBehaviours, TOSWObjectEffect, TOSWObjectPostEffect, TOSWObjectPrePostEffect,
  TOSWObjectEffects, TOSWCustomSceneObject, TOSWSceneRootObject, TOSWImmaterialSceneObject, TOSWCameraInvariantObject,
  TOSWSceneObject, TOSWDirectOpenGL, TOSWRenderPoint, TOSWProxyObject, TOSWLightSource, TOSWCamera, TOSWScene,
  TOSWFogEnvironment, TOSWSceneBuffer, TOSWNonVisualViewer, TOSWMemoryViewer, and EOpenGLError (VMT only;
  class-metadata-witness-26, GLScene 0.9 declares it last in GLScene.pas).

  Layouts: TOSWBaseSceneObject, TOSWCustomSceneObject, TOSWImmaterialSceneObject and TOSWSceneObject as in the
  WideDelimiters revision (class-metadata-witness-6 and the installed OSWScene bodies); TOSWObjectEffect/
  TOSWObjectEffects as there; TOSWCameraInvariantObject with class-metadata-witness-43's FCamInvarianceMode; the
  render point (VMT 0x4C7AE8, InstanceSize $B0, parent TOSWImmaterialSceneObject $A8) adds GLScene's FCallBacks +A8
  and FFreeCallBacks +AC, the two dynamic arrays its native InitTable lists (0x4C7BA2/0x4C7BAA: `.18` and `.19`)
  and that the three routines resize. The scene buffer: its fields +18..+AC (see the declaration). The other classes are member-less type stubs with their native parents (owner
  decision Q-META6-1 A); TDirectRenderEvent is GLScene's render event (its TypeInfo names it in the game image).

  Anonymous TypeInfo (DCC32 numbering: one number per class declaration, then its fields' anonymous types): the 14
  classes before the render point `.1`-`.14`, the two unexplained ordinals `.15`/`.16` (Gap1, Gap2 below), TOSWRenderPoint
  `.17`, FCallBacks `.18` and FFreeCallBacks `.19` (element size 8, unit OSWScene): the native records 0x4C7A58 and
  0x4C7A7C (names '.81'/'.91', DCC32 writes the digits reversed); the five stubs after the render point `.20`-`.24`,
  three unexplained ordinals `.25`-`.27` (Gap3-Gap5 below; GLScene 2004 has TPickRecord/TGLPickList there, which no
  build of the fork links), TOSWSceneBuffer `.28`, its model-view stack `.29` and projection stack `.30` (element size
  64, unit OSWScene): the native records 0x4C8B14 and 0x4C8B38 ('.92'/'.03'). }

interface

uses Classes, SysUtils, OSWCollection, OSWVectorTypes, OSWMisc, OSWPersistentClasses, OSWState, OSWTexture;

type
  TOSWBehaviours = class;
  TOSWObjectEffects = class;

  { Sixth route (class-metadata-witness-6): the scene object root of the OSW fork of GLScene. Every own field is
    evidenced by installed code of the class or of a unit-level routine of OSWScene (declarations.json); the names,
    the enumerations without TypeInfo and the matrix pointer are those of the GLScene ancestor TGLBaseSceneObject and
    of the installed OSWScene template bodies (pascal-game-template-bodies-329, TC004C6550), none reaches the image.
    Two fields are declared with the nearest declarable ancestor of their class (owner decision B2): FListHandle
    (TOSWListHandle, no unit evidence) and FScene (TOSWScene, not declared here). FChildren has its real class, the
    OSW fork's TPersistentObjectList (seventh route: declared OSWPersistentClasses, owner decision V1).
    XHeightField revision: the destructor override is the boundary of the installed TOSWBaseSceneObject.Destroy
    (0x4C980C, IDR OSWScene.TOSWBaseSceneObject.Destroy) that TXHeightField.Destroy calls as `inherited Destroy`
    (virtual slot placeholder bound to the real body, owner decision V2 of 2026-12-03). }
  PMatrix = ^TMatrix;
  TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWProgressEvent = procedure(sender: TObject; const deltatime, newtime: Double) of object;
  { The normal direction of the quadric objects; its TypeInfo names OSWScene as EnumUnitName. }
  TNormalDirection = (ndInside, ndOutside);

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
    FLocalMatrix: PMatrix;
    FObjectStyle: TOSWObjectStyles;
    FListHandle: TObject;
    FPosition: TOSWCoordinates;
    FDirection, FUp: TOSWCoordinates;
    FScaling: TOSWCoordinates;
    FChanges: TObjectChanges;
    FParent: TOSWBaseSceneObject;
    FScene: TOSWUpdateAbleComponent;
    FChildren: TPersistentObjectList;
    FVisible: Boolean;
    FUpdateCount: Integer;
    FShowAxes: Boolean;
    FRotation: TOSWCoordinates;
    FIsCalculating: Boolean;
    FObjectsSorting: TOSWObjectsSorting;
    FVisibilityCulling: TOSWVisibilityCulling;
    FOnProgress: TOSWProgressEvent;
    FOnAddedToParent: TNotifyEvent;
    FOnPicked: TNotifyEvent;
    FGLBehaviours: TOSWBehaviours;
    FGLObjectEffects: TOSWObjectEffects;
    FTagObject: TObject;
    FTagFloat: Single;
  public
    destructor Destroy; override;
    { XCliff revision: GLScene TGLBaseSceneObject's overrides of the TComponent dynamic methods GetChildren (-3),
      SetParentComponent (-8), GetParentComponent (-14) and HasParent (-15): the native dynamic table 0x4C664C of
      TOSWBaseSceneObject holds exactly these four (0x4C9D30, 0x4CB7B0, 0x4CACA0, 0x4CACA4), placeholders bound to
      the native bodies (owner decision V2). }
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
    procedure SetParentComponent(Value: TComponent); override;
    function GetParentComponent: TComponent; override;
    function HasParent: Boolean; override;
    { OSWLensFlare revision: virtual slots 14..40 (VMT+0x38..+0xA0) of TOSWBaseSceneObject (VMT 0x4C659C) as
      placeholders bound to the class's native slot bodies (owner decision V2 of 2026-12-03); TOSWLensFlare.
      SetResolution calls slot 40 (+0xA0, 0x4CB85C, GLScene's StructureChanged). }
    procedure dep_004CC3A4(Value: Boolean); virtual;  { slot 14: SetVisible (FREE20 v2: GLScene parameter) }
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    procedure dep_004C9928; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    procedure dep_004CA740; virtual;
    procedure dep_004CA884; virtual;
    procedure dep_004CA8F4; virtual;
    procedure dep_004CA980; virtual;
    procedure dep_004C9EE4; virtual;
    procedure dep_004C9F04; virtual;
    procedure dep_004C9E8C(AChild: TOSWBaseSceneObject); virtual;
    procedure dep_004C9A64; virtual;
    procedure dep_004CBBA0; virtual;
    procedure dep_004CBC20; virtual;
    procedure dep_004CB90C; virtual;
    procedure dep_004C99F0; virtual;
    procedure dep_004C99F4; virtual;
    procedure dep_004C9A0C; virtual;
    procedure dep_004CBD30; virtual;
    procedure dep_004CBF58; virtual;
    procedure dep_004CBFB4; virtual;
    procedure dep_004CB85C; virtual;
  { FREE20 (source revision v2, wave 14): GLScene TGLBaseSceneObject's public properties that
    TOSWImmaterialSceneObject publishes; the accessors are boundaries of the installed OSWScene bodies
    (dep_<VA>, as the class witness routes declare them). }
  private
    function dep_004CB5E4: Single;
    function dep_004CB5F4: Single;
    function dep_004CB604: Single;
    procedure dep_004CB1B4(Value: Single);
    procedure dep_004CB374(Value: Single);
    procedure dep_004CB524(Value: Single);
    procedure dep_004CB6C4(Value: Boolean);
    procedure dep_004CB6D0(Value: TOSWCoordinates);
    procedure dep_004CC340(Value: TOSWCoordinates);
    procedure dep_004CC354(Value: TOSWCoordinates);
    procedure dep_004CC37C(Value: TOSWCoordinates);
    procedure dep_004CC3B4(Value: TOSWObjectsSorting);
    procedure dep_004CC3C0(Value: TOSWVisibilityCulling);
    function dep_004CC3E4: TOSWBehaviours;
    procedure dep_004CC3CC(Value: TOSWBehaviours);
    function dep_004CC430: TOSWObjectEffects;
    procedure dep_004CC418(Value: TOSWObjectEffects);
  public
    property ObjectsSorting: TOSWObjectsSorting read FObjectsSorting write dep_004CC3B4 default osInherited;
    property VisibilityCulling: TOSWVisibilityCulling read FVisibilityCulling write dep_004CC3C0 default vcInherited;
    property Direction: TOSWCoordinates read FDirection write dep_004CC354;
    property PitchAngle: Single read dep_004CB5E4 write dep_004CB1B4;
    property Position: TOSWCoordinates read FPosition write dep_004CC340;
    property RollAngle: Single read dep_004CB604 write dep_004CB374;
    property Scale: TOSWCoordinates read FScaling write dep_004CB6D0;
    property ShowAxes: Boolean read FShowAxes write dep_004CB6C4 default False;
    property TurnAngle: Single read dep_004CB5F4 write dep_004CB524;
    property Up: TOSWCoordinates read FUp write dep_004CC37C;
    property Visible: Boolean read FVisible write dep_004CC3A4 default True;
    property OnProgress: TOSWProgressEvent read FOnProgress write FOnProgress;
    property Behaviours: TOSWBehaviours read dep_004CC3E4 write dep_004CC3CC stored False;
    property Effects: TOSWObjectEffects read dep_004CC430 write dep_004CC418 stored False;
  end;

  TOSWBaseBehaviour = class(TOSWCollectionItem);

  TOSWBehaviour = class(TOSWBaseBehaviour);

  TOSWBehaviours = class(TOSWCollection);

  TOSWObjectEffect = class(TOSWBaseBehaviour)
  private
    FDeferred: Boolean;
  end;

  TOSWObjectPostEffect = class(TOSWObjectEffect);

  TOSWObjectPrePostEffect = class(TOSWObjectEffect);

  TOSWObjectEffects = class(TOSWCollection)
  private
    FDeferredCount: Integer;
    FAlpha: Single;
  end;

  { FMaterial: the installed constructor creates TOSWMaterial into it (declared with its nearest declarable ancestor,
    owner decision B2); FHint: the String the native InitTable lists at $A4. Names of GLScene TGLCustomSceneObject. }
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  private
    FMaterial: TOSWUpdateAbleObject;
    FHint: String;
  public
    property Hint: String read FHint write FHint;  { FREE20 v2: GLScene TGLCustomSceneObject's public Hint }
  end;

  TOSWSceneRootObject = class(TOSWBaseSceneObject);

  { WideDelimiters revision: no fields of its own (InstanceSize 0xA8 in the game image, VMT 0x4C708C). }
  { Source revision v2 (FREE20, wave 14): the published section of its native TypeInfo (GLScene
    TGLImmaterialSceneObject). }
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  published
    property ObjectsSorting;
    property VisibilityCulling;
    property Direction;
    property PitchAngle;
    property Position;
    property RollAngle;
    property Scale;
    property ShowAxes;
    property TurnAngle;
    property Up;
    property Visible;
    property OnProgress;
    property Behaviours;
    property Effects;
    property Hint;
  end;

  TOSWCameraInvarianceMode = (cimNone, cimPosition, cimOrientation);

  { class-metadata-witness-43 (VMT 0x4C73F0, InstanceSize $AC) }
  TOSWCameraInvariantObject = class(TOSWImmaterialSceneObject)
  private
    FCamInvarianceMode: TOSWCameraInvarianceMode;
  end;

  { WideDelimiters revision: no fields of its own (InstanceSize 0xA8 in the game image, VMT 0x4C753C). }
  TOSWSceneObject = class(TOSWImmaterialSceneObject);

  TDirectRenderEvent = procedure(sender: TObject; var rci: TRenderContextInfo) of object;  { parameter names as in its native TypeInfo 0x4C7864 }

  TOSWDirectOpenGL = class(TOSWImmaterialSceneObject)
  end;

var
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. (GLScene 2004 has two more effect classes
    here, TGLObjectPreEffect and TGLObjectAfterEffect, which no build of the fork links; the exact positions of
    the two unexplained ordinals before the render point are not known.) }
  Gap1: record end;
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. }
  Gap2: record end;

type
  TOSWRenderPoint = class(TOSWImmaterialSceneObject)
  private
    FCallBacks: array of TDirectRenderEvent;
    FFreeCallBacks: array of TNotifyEvent;
  public
    procedure RegisterCallBack(renderEvent: TDirectRenderEvent; renderPointFreed: TNotifyEvent);
    procedure UnRegisterCallBack(renderEvent: TDirectRenderEvent);
    procedure Clear;
  end;

  TOSWProxyObject = class(TOSWBaseSceneObject)
  end;

  TOSWLightSource = class(TOSWBaseSceneObject)
  end;

  TOSWCamera = class(TOSWBaseSceneObject)
  end;

  TOSWScene = class(TOSWUpdateAbleComponent)
  end;

  TOSWFogEnvironment = class(TOSWUpdateAbleObject)
  end;

var
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. (Three unexplained ordinals lie between the
    render point's arrays and the scene buffer; GLScene 2004 declares TPickRecord and TGLPickList there, which no
    build of the fork contains (coordinator decision 2026-12-07: not declared); their positions are not known.) }
  Gap3: record end;
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. }
  Gap4: record end;
  { the native numbering shows one more anonymous type here; no build keeps a trace of it (DRM-free, C3 editor,
    GOG 5965, oldest Steam depot 333422); owner decision 2026-12-07. }
  Gap5: record end;

type
  { The scene buffer (VMT 0x4C8BA8, InstanceSize $1AC, parent TOSWUpdateAbleObject $18) as far as its matrix stacks:
    the fields +18..+AC of the accepted view of round 270 (GB004D10C8_CL2, TOSWSceneBuffer.CreateRC), with GLScene's
    names (GLScene 1.0.0.0714 TGLSceneBuffer, the carrier of the accepted PopModelViewMatrix of fast-script-98ae; the
    round-270 view calls the model-view pair FViewMatrix/FViewMatrixStack). The rendering context is declared with
    its nearest declarable ancestor TObject (owner decision B2; the view types it OSWContext's TOSWContext). The two
    stacks are the dynamic arrays the native InitTable lists (0x4C8BC6/0x4C8BCE: `.29`, `.30`) and that the stack
    routines resize. The fields after +AC are outside this description. }
  TOSWSceneBuffer = class(TOSWUpdateAbleObject)
  private
    FGLStates: TOSWStateCache;                        { 18 }
    FRendering: Boolean;                              { 1C }
    FRenderingContext: TObject;                       { 20 }
    FAfterRenderEffects: TPersistentObjectList;       { 24 }
    FProjectionMatrix: TMatrix;                       { 28 }
    FModelViewMatrix: TMatrix;                        { 68 }
    FModelViewMatrixStack: array of TMatrix;          { A8 }
    FProjectionMatrixStack: array of TMatrix;         { AC }
  public
    procedure PopModelViewMatrix;
    procedure PushProjectionMatrix(const newMatrix: TMatrix);
    procedure PopProjectionMatrix;
  end;

  TOSWNonVisualViewer = class(TComponent)
  end;

  TOSWMemoryViewer = class(TOSWNonVisualViewer)
  end;

  EOpenGLError = class(Exception);

implementation

destructor TOSWBaseSceneObject.Destroy; begin end;
procedure TOSWBaseSceneObject.GetChildren(Proc: TGetChildProc; Root: TComponent); begin end;
procedure TOSWBaseSceneObject.SetParentComponent(Value: TComponent); begin end;
function TOSWBaseSceneObject.GetParentComponent: TComponent; begin Result := nil; end;
function TOSWBaseSceneObject.HasParent: Boolean; begin Result := False; end;
procedure TOSWBaseSceneObject.dep_004CC3A4(Value: Boolean); begin end;
function TOSWBaseSceneObject.dep_004CB5E4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB5F4: Single; begin Result := 0; end;
function TOSWBaseSceneObject.dep_004CB604: Single; begin Result := 0; end;
procedure TOSWBaseSceneObject.dep_004CB1B4(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB374(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB524(Value: Single); begin end;
procedure TOSWBaseSceneObject.dep_004CB6C4(Value: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB6D0(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC340(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC354(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC37C(Value: TOSWCoordinates); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B4(Value: TOSWObjectsSorting); begin end;
procedure TOSWBaseSceneObject.dep_004CC3C0(Value: TOSWVisibilityCulling); begin end;
function TOSWBaseSceneObject.dep_004CC3E4: TOSWBehaviours; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC3CC(Value: TOSWBehaviours); begin end;
function TOSWBaseSceneObject.dep_004CC430: TOSWObjectEffects; begin Result := nil; end;
procedure TOSWBaseSceneObject.dep_004CC418(Value: TOSWObjectEffects); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
procedure TOSWBaseSceneObject.dep_004CA8F4; begin end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C(AChild: TOSWBaseSceneObject); begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.dep_004CBC20; begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.dep_004C9A0C; begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.dep_004CB85C; begin end;

procedure TOSWRenderPoint.RegisterCallBack(renderEvent : TDirectRenderEvent;
                                          renderPointFreed : TNotifyEvent);
var
   n : Integer;
begin
   n:=Length(FCallBacks);
   SetLength(FCallBacks, n+1);
   SetLength(FFreeCallBacks, n+1);
   FCallBacks[n]:=renderEvent;
   FFreeCallBacks[n]:=renderPointFreed;
end;

// UnRegisterCallBack
//
procedure TOSWRenderPoint.UnRegisterCallBack(renderEvent : TDirectRenderEvent);
type
   TEventContainer = record
      event : TDirectRenderEvent;
   end;
var
   i, j, n : Integer;
   refContainer, listContainer : TEventContainer;
begin
   refContainer.event:=renderEvent;
   n:=Length(FCallBacks);
   for i:=0 to n-1 do begin
      listContainer.event:=FCallBacks[i];
      if CompareMem(@listContainer, @refContainer, SizeOf(TEventContainer)) then begin
         for j:=i+1 to n-1 do begin
            FCallBacks[j-1]:=FCallBacks[j];
            FFreeCallBacks[j-1]:=FFreeCallBacks[j];
         end;
         SetLength(FCallBacks, n-1);
         SetLength(FFreeCallBacks, n-1);
         Break;
      end;
   end;
end;

// Clear
//
procedure TOSWRenderPoint.Clear;
begin
   while Length(FCallBacks)>0 do begin
      FFreeCallBacks[High(FCallBacks)](Self);
      SetLength(FCallBacks, Length(FCallBacks)-1);
   end;
end;

// PopModelViewMatrix (0x4D19AC, fast-script-98ae)
//
procedure TOSWSceneBuffer.PopModelViewMatrix;
var
   n : Integer;
begin
   n:=High(FModelViewMatrixStack);
   FModelViewMatrix:=FModelViewMatrixStack[n];
   SetLength(FModelViewMatrixStack, n);
end;

// PushProjectionMatrix (0x4D19F8, round 136)
//
procedure TOSWSceneBuffer.PushProjectionMatrix(const newMatrix : TMatrix);
var
   n : Integer;
begin
   n:=Length(FProjectionMatrixStack);
   SetLength(FProjectionMatrixStack, n+1);
   FProjectionMatrixStack[n]:=FProjectionMatrix;
   FProjectionMatrix:=newMatrix;
end;

// PopProjectionMatrix (0x4D1A54, round 142)
//
procedure TOSWSceneBuffer.PopProjectionMatrix;
var
   n : Integer;
begin
   n:=High(FProjectionMatrixStack);
   FProjectionMatrix:=FProjectionMatrixStack[n];
   SetLength(FProjectionMatrixStack, n);
end;

end.
