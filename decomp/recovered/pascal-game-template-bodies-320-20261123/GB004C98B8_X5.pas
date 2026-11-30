unit GB004C98B8_X5;

{ OSWScene: TOSWBaseSceneObject.GetHandle (GLScene TGLBaseSceneObject.GetHandle port) with its nested DoBuild, which
  compiles the object's display list. The scene-object chain is declared as reconstructed by wave5/CL3 (fields 30..9F
  from the ctor/Destroy/Assign, virtual slots 14..43 at their native VAs, GLScene names where identified); slot 36
  (VMT +90h) is BuildList. The parent GetHandle 0x4C9928 is accepted separately. }

{$A4}

interface

uses Classes;

type
  TVector = array[0..3] of Single;
  PVector = ^TVector;
  TMatrix = array[0..3] of TVector;
  PMatrix = ^TMatrix;

  TProgressTimes = record
    deltaTime, newTime: Double;
  end;
  TOSWObjectStyle = (osDirectDraw, osDoesTemperWithColorsOrFaceWinding, osIgnoreDepthBuffer,
    osNoVisibilityCulling);
  TOSWObjectStyles = set of TOSWObjectStyle;
  TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
  TObjectChanges = set of TObjectChange;
  TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
  TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
  TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;

  TOSWCoordinates = class(TObject);       { OSWMisc (type reference) }
  TOSWScene = class(TComponent);          { OSWScene (type reference) }
  TOSWBehaviours = class(TObject);        { OSWScene (type reference) }
  TOSWObjectEffects = class(TObject);     { OSWScene (type reference) }
  TPersistentObjectList = class(TObject); { OSWPersistentClasses (type reference) }
  TRenderContextInfo = record end;        { OSWRenderContextInfo (type reference) }

  { OSWContext: GLScene TGLContextHandle / TGLListHandle (handle at +8) }
  TOSWContextHandle = class(TObject)
  private
    FRenderingContext: TObject;
    FHandle: Cardinal;
  public
    procedure dep_004C06C0;  { AllocateHandle }
    property Handle: Cardinal read FHandle;
  end;
  TOSWListHandle = class(TOSWContextHandle)
  end;

  TOSWCadenceAbleComponent = class(TComponent)
  public
    procedure DoProgress(const progressTime: TProgressTimes); virtual;
  end;

  TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
  public
    procedure NotifyChange(Sender: TObject); virtual;
  end;

  TOSWBaseSceneObject = class(TOSWUpdateAbleComponent)
  private
    FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;   { 30, 34 }
    FLocalMatrix: PMatrix;                          { 38 }
    FObjectStyle: TOSWObjectStyles;                 { 3C }
    FListHandle: TOSWListHandle;                    { 40 }
    FPosition: TOSWCoordinates;                     { 44 }
    FDirection, FUp: TOSWCoordinates;               { 48, 4C }
    FScaling: TOSWCoordinates;                      { 50 }
    FChanges: TObjectChanges;                       { 54 }
    FParent: TOSWBaseSceneObject;                   { 58 }
    FScene: TOSWScene;                              { 5C }
    FChildren: TPersistentObjectList;               { 60 }
    FVisible: Boolean;                              { 64 }
    FUpdateCount: Integer;                          { 68 }
    FShowAxes: Boolean;                             { 6C }
    FRotation: TOSWCoordinates;                     { 70 }
    FIsCalculating: Boolean;                        { 74 }
    FObjectsSorting: TOSWObjectsSorting;            { 75 }
    FVisibilityCulling: TOSWVisibilityCulling;      { 76 }
    FOnProgress: TOSWProgressEvent;                 { 78 }
    FOnTransformationChanged: TNotifyEvent;         { 80 }
    FOnStructureChanged: TNotifyEvent;              { 88 }
    FGLBehaviours: TOSWBehaviours;                  { 90 }
    FGLObjectEffects: TOSWObjectEffects;            { 94 }
    FTagObject: TObject;                            { 98 }
    FTagFloat: Single;                              { 9C }
  public
    procedure SetVisible(aValue: Boolean); virtual;                 { 14  0x4CC3A4 }
    procedure dep_004CC3B0; virtual;                                { 15 }
    procedure dep_004C99A8; virtual;                                { 16 }
    procedure dep_004CAB0C; virtual;                                { 17 }
    procedure dep_004C99EC; virtual;                                { 18 }
    function GetHandle(var rci: TRenderContextInfo): Cardinal; virtual; { 19  0x4C9928 }
    procedure dep_004CA590; virtual;                                { 20 }
    procedure dep_004CA690; virtual;                                { 21 }
    procedure dep_004CA6AC; virtual;                                { 22 }
    procedure dep_004CA740; virtual;                                { 23 }
    procedure dep_004CA884; virtual;                                { 24 }
    function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
      intersectNormal: PVector = nil): Boolean; virtual;            { 25  0x4CA8F4 }
    procedure dep_004CA980; virtual;                                { 26 }
    procedure dep_004C9EE4; virtual;                                { 27 }
    procedure dep_004C9F04; virtual;                                { 28 }
    procedure dep_004C9E8C; virtual;                                { 29 }
    procedure dep_004C9A64; virtual;                                { 30 }
    procedure dep_004CBBA0; virtual;                                { 31 }
    procedure Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); virtual; { 32  0x4CBC20 }
    procedure dep_004CB90C; virtual;                                { 33 }
    procedure dep_004C99F0; virtual;                                { 34 }
    procedure dep_004C99F4; virtual;                                { 35 }
    procedure BuildList(var rci: TRenderContextInfo); virtual;      { 36  0x4C9A0C }
    procedure dep_004CBD30; virtual;                                { 37 }
    procedure dep_004CBF58; virtual;                                { 38 }
    procedure dep_004CBFB4; virtual;                                { 39 }
    procedure StructureChanged; virtual;                            { 40  0x4CB85C }
    procedure dep_004CB948; virtual;                                { 41 }
    procedure TransformationChanged; virtual;                       { 42  0x4CB8DC }
    procedure dep_004CC514; virtual;                                { 43 }
    property Parent: TOSWBaseSceneObject read FParent;
    property TagObject: TObject read FTagObject;
  end;

procedure dep_004AFD84(list, mode: Cardinal); stdcall;  { glNewList }
procedure dep_004AFCDC; stdcall;                        { glEndList }

implementation

const
  GL_COMPILE = $1300;

procedure TOSWContextHandle.dep_004C06C0; begin end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWBaseSceneObject.SetVisible(aValue: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
procedure TOSWBaseSceneObject.dep_004CA740; begin end;
procedure TOSWBaseSceneObject.dep_004CA884; begin end;
function TOSWBaseSceneObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector;
  intersectNormal: PVector): Boolean; begin Result := False; end;
procedure TOSWBaseSceneObject.dep_004CA980; begin end;
procedure TOSWBaseSceneObject.dep_004C9EE4; begin end;
procedure TOSWBaseSceneObject.dep_004C9F04; begin end;
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
procedure TOSWBaseSceneObject.dep_004C9A64; begin end;
procedure TOSWBaseSceneObject.dep_004CBBA0; begin end;
procedure TOSWBaseSceneObject.Remove(aChild: TOSWBaseSceneObject; keepChildren: Boolean); begin end;
procedure TOSWBaseSceneObject.dep_004CB90C; begin end;
procedure TOSWBaseSceneObject.dep_004C99F0; begin end;
procedure TOSWBaseSceneObject.dep_004C99F4; begin end;
procedure TOSWBaseSceneObject.BuildList(var rci: TRenderContextInfo); begin end;
procedure TOSWBaseSceneObject.dep_004CBD30; begin end;
procedure TOSWBaseSceneObject.dep_004CBF58; begin end;
procedure TOSWBaseSceneObject.dep_004CBFB4; begin end;
procedure TOSWBaseSceneObject.StructureChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.TransformationChanged; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure dep_004AFD84(list, mode: Cardinal); stdcall; begin end;
procedure dep_004AFCDC; stdcall; begin end;

function TOSWBaseSceneObject.GetHandle(var rci: TRenderContextInfo): Cardinal;

  procedure DoBuild(var rci: TRenderContextInfo);
  begin
    if FListHandle.Handle = 0 then
      FListHandle.dep_004C06C0;
    dep_004AFD84(FListHandle.Handle, GL_COMPILE);
    try
      BuildList(rci);
    finally
      dep_004AFCDC;
    end;
  end;

begin
  if Assigned(FListHandle) then
    Result := FListHandle.Handle
  else
    Result := 0;
  if (Result = 0) or (ocStructure in FChanges) then
  begin
    Result := 0;
    DoBuild(rci);
    Result := FListHandle.Handle;
  end;
end;

end.
