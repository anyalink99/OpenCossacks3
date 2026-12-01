unit GB004CC298_W8A;
//VA 004CC298
//SYM TC004C6550.SetMatrix
//NOTE hand-written: GLScene TGLBaseSceneObject.SetMatrix port (matrix copy, normalised direction/up, scaling from row lengths, position, TransformationChanged slot $A8); TOSWBaseSceneObject declared with its GLScene fields (ctor 004C96F4/Assign 004CAB18 offsets) and its MAP/VMT methods in GLScene order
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
{ OSWMisc: GLScene TGLUpdateAbleObject / TGLCoordinates (ctor 00890888 stores the style at +18) }
TOSWCoordinatesStyle = (csUnknown, csPoint2D, csPoint, csVector);
TOSWUpdateAbleObject = class(TPersistent)
private
  FOwner: TPersistent;
  FUpdating: Integer;
  FOnNotifyChange: TNotifyEvent;
end;
TOSWCoordinates = class(TOSWUpdateAbleObject)
private
  FStyle: TOSWCoordinatesStyle;
  FCoords: TVector;
public
  procedure dep_00890C60(X, Y, Z, W: Single);  { SetVector }
  property DirectVector: TVector read FCoords write FCoords;
end;
{ OSW port of GLScene PersistentClasses }
TPointerObjectList = array [0..MaxInt shr 3] of TObject;
PPointerObjectList = ^TPointerObjectList;
TPersistentObject = class(TPersistent, IInterface)
protected
  function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
  function _AddRef: Integer; stdcall;
  function _Release: Integer; stdcall;
end;
TPersistentObjectList = class(TPersistentObject)
private
  FList: PPointerObjectList;
  FCount: Integer;
  FCapacity: Integer;
  FGrowthDelta: Integer;
protected
  procedure Error; virtual;
  function dep_0089DF30(Index: Integer): TObject;  { Get }
public
  property Items[Index: Integer]: TObject read dep_0089DF30; default;
  property Count: Integer read FCount;
end;
TOSWScene = class(TComponent)
public
  procedure dep_004CFEF4;  { BeginUpdate }
  procedure dep_004CFEF8;  { EndUpdate }
end;
{ OSWMisc: GLScene TGLCadenceAbleComponent / TGLUpdateAbleComponent (VMT slots $30 / $34) }
TOSWCadenceAbleComponent = class(TComponent)
protected
  procedure Notification(AComponent: TComponent; Operation: TOperation); override;
public
  procedure DoProgress(const progressTime: TProgressTimes); virtual;
end;
TOSWUpdateAbleComponent = class(TOSWCadenceAbleComponent)
public
  procedure NotifyChange(Sender: TObject); virtual;
end;
{ TC004C6550 is OSWScene.TOSWBaseSceneObject (VMT 004C659C); the prover binds a class reference by this name }
TC004C6550 = class;
TOSWBaseSceneObject = TC004C6550;
TOSWSceneObjectClass = class of TC004C6550;
TOSWProgressEvent = procedure(Sender: TObject; const deltaTime, newTime: Double) of object;
TOSWObjectStyle = (osDirectDraw, osIgnoreDepthBuffer, osNoVisibilityCulling);
TOSWObjectStyles = set of TOSWObjectStyle;
TObjectChange = (ocTransformation, ocAbsoluteMatrix, ocInvAbsoluteMatrix, ocStructure);
TObjectChanges = set of TObjectChange;
TOSWObjectsSorting = (osInherited, osNone, osRenderFarthestFirst, osRenderBlendedLast, osRenderNearestFirst);
TOSWVisibilityCulling = (vcInherited, vcNone, vcObjectBased, vcHierarchical);
TC004C6550 = class(TOSWUpdateAbleComponent)
private
  FAbsoluteMatrix, FInvAbsoluteMatrix: PMatrix;
  FLocalMatrix: PMatrix;
  FObjectStyle: TOSWObjectStyles;
  FListHandle: TObject;
  FPosition: TOSWCoordinates;
  FDirection, FUp: TOSWCoordinates;
  FScaling: TOSWCoordinates;
  FChanges: TObjectChanges;
  FParent: TC004C6550;
  FScene: TOSWScene;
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
  FGLBehaviours: TPersistent;
  FGLObjectEffects: TPersistent;
  FTagObject: TObject;
  FTagFloat: Single;
  procedure dep_004CC354(AVector: TOSWCoordinates);  { SetDirection }
  procedure dep_004CC37C(AVector: TOSWCoordinates);  { SetUp }
  procedure dep_004CC340(APosition: TOSWCoordinates);  { SetPosition }
  procedure dep_004CB1B4(AValue: Single);  { SetPitchAngle }
  procedure dep_004CB374(AValue: Single);  { SetRollAngle }
  procedure dep_004CB524(AValue: Single);  { SetTurnAngle }
  function dep_004CB5E4: Single;  { GetPitchAngle }
  function dep_004CB5F4: Single;  { GetTurnAngle }
  function dep_004CB604: Single;  { GetRollAngle }
  procedure dep_004CB6C4(AValue: Boolean);  { SetShowAxes }
  procedure dep_004CB6D0(AValue: TOSWCoordinates);  { SetScaling }
  procedure dep_004CC3B4(const val: TOSWObjectsSorting);  { SetObjectsSorting }
  procedure dep_004CC3C0(const val: TOSWVisibilityCulling);  { SetVisibilityCulling }
  procedure dep_004CC3CC(const val: TPersistent);  { SetBehaviours }
  function dep_004CC3E4: TPersistent;  { GetBehaviours }
  procedure dep_004CC418(const val: TPersistent);  { SetEffects }
  function dep_004CC430: TPersistent;  { GetEffects }
protected
  procedure dep_004CC3A4(aValue: Boolean); virtual;  { SetVisible, slot $38 }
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
  function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
    intersectNormal: PVector = nil): Boolean; virtual;  { RayCastIntersect, slot $64 }
  procedure dep_004CA980; virtual;
  procedure dep_004C99B8;  { DestroyHandles }
  procedure dep_004C9F24;  { RebuildMatrix }
  procedure dep_004CC470(const Value: TOSWScene);  { SetScene }
public
  function dep_004C9EE4(aChild: TOSWSceneObjectClass): TC004C6550; virtual;  { AddNewChild, slot $6C }
  procedure dep_004C9F04; virtual;
  procedure dep_004C9E8C; virtual;
  procedure dep_004C9A64; virtual;  { DeleteChildren, slot $78 }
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
  procedure dep_004CB948; virtual;
  procedure dep_004CB8DC; virtual;  { TransformationChanged, slot $A8 }
  procedure SetMatrix(const aValue: TMatrix);  { SetMatrix }
  procedure Assign(Source: TPersistent); override;
  procedure dep_004CBB74(const progressTime: TProgressTimes);  { progress of children, behaviours and effects }
  property Behaviours: TPersistent read dep_004CC3E4;
  property Effects: TPersistent read dep_004CC430;
end;
function dep_004A34A0(const V: TVector): TVector;  { VectorNormalize }
function dep_004A3224(const V: TVector): Single;  { VectorLength }

implementation
function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult; begin Result := 0; end;
function TPersistentObject._AddRef: Integer; begin Result := -1; end;
function TPersistentObject._Release: Integer; begin Result := -1; end;
procedure TPersistentObjectList.Error; begin end;
function TPersistentObjectList.dep_0089DF30(Index: Integer): TObject; begin Result := FList^[Index]; end;
procedure TOSWScene.dep_004CFEF4; begin end;
procedure TOSWScene.dep_004CFEF8; begin end;
procedure TOSWCadenceAbleComponent.Notification(AComponent: TComponent; Operation: TOperation); begin end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
procedure TOSWCoordinates.dep_00890C60(X, Y, Z, W: Single); begin end;
procedure TC004C6550.dep_004CC354(AVector: TOSWCoordinates); begin end;
procedure TC004C6550.dep_004CC37C(AVector: TOSWCoordinates); begin end;
procedure TC004C6550.dep_004CC340(APosition: TOSWCoordinates); begin end;
procedure TC004C6550.dep_004CB1B4(AValue: Single); begin end;
procedure TC004C6550.dep_004CB374(AValue: Single); begin end;
procedure TC004C6550.dep_004CB524(AValue: Single); begin end;
function TC004C6550.dep_004CB5E4: Single; begin Result := 0; end;
function TC004C6550.dep_004CB5F4: Single; begin Result := 0; end;
function TC004C6550.dep_004CB604: Single; begin Result := 0; end;
procedure TC004C6550.dep_004CB6C4(AValue: Boolean); begin end;
procedure TC004C6550.dep_004CB6D0(AValue: TOSWCoordinates); begin end;
procedure TC004C6550.dep_004CC3B4(const val: TOSWObjectsSorting); begin end;
procedure TC004C6550.dep_004CC3C0(const val: TOSWVisibilityCulling); begin end;
procedure TC004C6550.dep_004CC3CC(const val: TPersistent); begin end;
function TC004C6550.dep_004CC3E4: TPersistent; begin Result := nil; end;
procedure TC004C6550.dep_004CC418(const val: TPersistent); begin end;
function TC004C6550.dep_004CC430: TPersistent; begin Result := nil; end;
procedure TC004C6550.dep_004CC3A4(aValue: Boolean); begin end;
function TC004C6550.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector; intersectNormal: PVector): Boolean; begin Result := False; end;
procedure TC004C6550.dep_004CC470(const Value: TOSWScene); begin end;
function TC004C6550.dep_004C9EE4(aChild: TOSWSceneObjectClass): TC004C6550; begin Result := nil; end;
procedure TC004C6550.dep_004CC3B0; begin end;
procedure TC004C6550.dep_004C99A8; begin end;
procedure TC004C6550.dep_004CAB0C; begin end;
procedure TC004C6550.dep_004C99EC; begin end;
procedure TC004C6550.dep_004C9928; begin end;
procedure TC004C6550.dep_004CA590; begin end;
procedure TC004C6550.dep_004CA690; begin end;
procedure TC004C6550.dep_004CA6AC; begin end;
procedure TC004C6550.dep_004CA740; begin end;
procedure TC004C6550.dep_004CA884; begin end;
procedure TC004C6550.dep_004CA980; begin end;
procedure TC004C6550.dep_004C99B8; begin end;
procedure TC004C6550.dep_004C9F24; begin end;
procedure TC004C6550.dep_004C9F04; begin end;
procedure TC004C6550.dep_004C9E8C; begin end;
procedure TC004C6550.dep_004C9A64; begin end;
procedure TC004C6550.dep_004CBBA0; begin end;
procedure TC004C6550.dep_004CBC20; begin end;
procedure TC004C6550.dep_004CB90C; begin end;
procedure TC004C6550.dep_004C99F0; begin end;
procedure TC004C6550.dep_004C99F4; begin end;
procedure TC004C6550.dep_004C9A0C; begin end;
procedure TC004C6550.dep_004CBD30; begin end;
procedure TC004C6550.dep_004CBF58; begin end;
procedure TC004C6550.dep_004CBFB4; begin end;
procedure TC004C6550.dep_004CB85C; begin end;
procedure TC004C6550.dep_004CB948; begin end;
procedure TC004C6550.dep_004CB8DC; begin end;
procedure TC004C6550.dep_004CBB74(const progressTime: TProgressTimes); begin end;
procedure TC004C6550.Assign(Source: TPersistent); begin inherited Assign(Source); end;
function dep_004A34A0(const V: TVector): TVector; begin Result := V; end;
function dep_004A3224(const V: TVector): Single; begin Result := V[0]; end;

procedure TC004C6550.SetMatrix(const aValue: TMatrix);
begin
  FLocalMatrix^ := aValue;
  FDirection.DirectVector := dep_004A34A0(FLocalMatrix^[2]);
  FUp.DirectVector := dep_004A34A0(FLocalMatrix^[1]);
  FScaling.dep_00890C60(dep_004A3224(FLocalMatrix^[0]), dep_004A3224(FLocalMatrix^[1]),
                        dep_004A3224(FLocalMatrix^[2]), 0);
  FPosition.DirectVector := FLocalMatrix^[3];
  dep_004CB8DC;
end;
end.
