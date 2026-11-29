unit GB006570C0_C1;
//VA 006570C0
//SYM ScriptObjectProgressDelta
//NOTE hand-written: script command (stdcall) that runs DoProgress of a game object with the project cadencer progress times (last progress time moved back by Delta, delta time = Delta); shared C1 declarations (TOSWBaseSceneObject, TXLODProxyActor, TXGameObject, TXProject from RTTI, dsBase TDS* chain and TXDMScript from their initialisers)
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
  procedure dep_004CC298(const aValue: TMatrix);  { SetMatrix }
  procedure Assign(Source: TPersistent); override;
  procedure dep_004CBB74(const progressTime: TProgressTimes);  { progress of children, behaviours and effects }
  property Behaviours: TPersistent read dep_004CC3E4;
  property Effects: TPersistent read dep_004CC430;
end;
TAffineVector = array[0..2] of Single;
TXLODProxyActor = class(TOSWBaseSceneObject)
private
  FLODObject: TObject;
  FCurrentLOD: Integer;
  FA8: Integer;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  FD0: Boolean;
  FOnD8: TNotifyEvent;
  FOnE0: TNotifyEvent;
  FOnE8: TNotifyEvent;
  FF0: Integer;
  FF4: Integer;
  FF8: Single;
  F100: Double;
  F108: TVector;
  F118: Integer;
  F11C: Integer;
  FOn120: TNotifyEvent;
  F128: Boolean;
  F12C: Integer;
  F130: Integer;
  F134: Integer;
  procedure dep_00568820;
  procedure dep_005688DC;
  procedure dep_00568904;
  procedure dep_00568920;
  procedure dep_00568A78;
  procedure dep_00568BDC(Value: Integer);
  procedure dep_00568C20;
  procedure dep_00568C48(Value: Integer);
  function dep_00568C70: TObject;
  procedure dep_00568C80;
  procedure dep_00568C8C(Value: Integer);
  procedure dep_00568CB4(Value: Integer);
protected
  procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  procedure dep_004CAB0C; override;  { slot $44 (00568CD4) }
  procedure dep_004C99EC; override;  { slot $48 (00569194) }
  procedure dep_004CA690; override;  { slot $54 (005691D4) }
  procedure dep_004CBF58; override;  { slot $98 (0056905C) }
public
  constructor Create(AOwner: TComponent); override;
  procedure Assign(Source: TPersistent); override;
  procedure DoProgress(const progressTime: TProgressTimes); override;
  procedure dep_00568FF8;
  procedure dep_00569104;
  function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
    intersectNormal: PVector = nil): Boolean; override;  { RayCastIntersect, slot $64 (00569208) }
end;
TXBaseProperty = class(TObject)
private
  FOwner: TObject;
  FKind: Byte;
  FShared: Boolean;
end;
TXStateMachineProperty = class(TXBaseProperty)
private
  FEnabled: Boolean;
  FStates: TObject;
  F14: string;
  F18: string;
  F1C: string;
  FMode: Byte;
  F21: Byte;
  F24: Integer;
  F28: string;
  F2C: Integer;
  F30: string;
  F34: Integer;
  F38: string;
  F3C: Integer;
  F40: string;
  F44: Integer;
end;
TXProperties = class(TObject)
private
  FOwner: TObject;
  F08: TXBaseProperty;
  F0C: TXBaseProperty;
  F10: TXBaseProperty;
  F14: TXBaseProperty;
  F18: TXBaseProperty;
  F1C: TXBaseProperty;
  F20: TXBaseProperty;
  F24: TXBaseProperty;
  FStateMachine: TXStateMachineProperty;
  F2C: TXBaseProperty;
  F30: TXBaseProperty;
  F34: TXBaseProperty;
  F38: TXBaseProperty;
  F3C: TXBaseProperty;
  F40: TXBaseProperty;
  F44: TXBaseProperty;
  F48: TXBaseProperty;
  F4C: TXBaseProperty;
  F50: TXBaseProperty;
  F54: TXBaseProperty;
  F58: TXBaseProperty;
  F5C: TXBaseProperty;
  F60: TObject;
end;
TXDateTimeManager = class(TComponent)
public
  function dep_00872DBC: Single;  { interval factor }
end;
TXGameObject = class(TOSWBaseSceneObject)
private
  FActive: Boolean;
  FModel: TXLODProxyActor;
  FA8: TObject;
  FAC: Integer;
  FB0: Integer;
  FB4: Integer;
  FB8: TAffineVector;
  FC4: Integer;
  FProperties: TXProperties;
  FCC: TObject;
  FD0: TObject;
  FD4: TObject;
  FD8: Integer;
  FDC: TAffineVector;
  FE8: TAffineVector;
  FF4: TAffineVector;
  F100: TAffineVector;
  F10C: Boolean;
  F110: Double;
  F118: Double;
  F120: Double;
  F128: string;
  F12C: string;
  F130: string;
  F134: Integer;
  F138: Integer;
  F13C: Integer;
  FFrameAccumulator: Single;
  FLastProgressTime: Double;
  F150: Boolean;
  F154: Integer;
  F158: Integer;
  FProgressed: Boolean;
  F160: Integer;
  F164: Integer;
  F168: Integer;
  F16C: Integer;
  F170: Integer;
  F174: Integer;
  F178: Single;
  F17C: Single;
  F180: Integer;
  F184: Integer;
  F188: TAffineVector;
  F194: TObject;
  F198: TObject;
  F19C: Boolean;
  F1A0: Integer;
  F1A4: Integer;
  F1A8: Double;
  F1B0: Double;
  function dep_007C3384: Integer;
  procedure dep_007C4EEC(const progressTime: TProgressTimes; Flag: Boolean);
  procedure dep_007C4F50(const progressTime: TProgressTimes);
public
  constructor Create(AOwner: TComponent); override;
  procedure Assign(Source: TPersistent); override;
  procedure DoProgress(const progressTime: TProgressTimes); override;
  procedure dep_004CC3B0; override;  { slot $3C (007C32B8) }
  procedure dep_004CAB0C; override;  { slot $44 (007CEEA8) }
  procedure dep_004C99EC; override;  { slot $48 (007C5090) }
  procedure dep_004CA590; override;  { slot $50 (007C4F6C) }
  procedure dep_004CA690; override;  { slot $54 (007C4F80) }
  procedure dep_004CA6AC; override;  { slot $58 (007C4F98) }
  procedure dep_004CA740; override;  { slot $5C (007C501C) }
  function RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector = nil;
    intersectNormal: PVector = nil): Boolean; override;  { slot $64 (007CD1A4) }

  property LastProgressTime: Double read FLastProgressTime write FLastProgressTime;
end;
TOSWCadencer = class(TComponent)
public
  function dep_0050B6D4: TProgressTimes;  { current progress times }
end;
TXProject = class(TComponent)
private
  F30: Integer;
  F34: Integer;
  FProjectName: string;
  FStartMapFile: string;
  FMapName: string;
  FMapDescription: string;
  FPatternPlayerName: string;
  FMachineLibrary: TObject;
  FResource: TObject;
  FViewer: TObject;
  F58: TObject;
  FMap: TObject;
  FPlayers: TObject;
  FEditManager: TObject;
  FGameManager: TObject;
  FRecordManager: TObject;
  FCadencer: TOSWCadencer;
published
  property Cadencer: TOSWCadencer read FCadencer;
end;
TDSBaseObject = class(TObject)
private
  FName: string;
  FOwner: TObject;
  FC: Integer;
  FFlags: Integer;
  F14: Pointer;
end;
TDSTypeBase = class(TDSBaseObject)
private
  F18: TObject;
  F1C: TObject;
  F20: TObject;
  F24: TObject;
  F28: Integer;
  F2C: Boolean;
  F2D: Boolean;
  F30: Pointer;
end;
TDSUnit = class(TDSTypeBase)
private
  F34: TObject;
end;
TDSManager = class(TDSUnit)
private
  F38: Integer;
  F3C: TObject;
  F40: TObject;
  F44: TObject;
  F48: Boolean;
end;
TXDMScript = class(TDSManager)
private
  FProject: TXProject;
  procedure dep_00705D34(Value: TXProject);  { SetProject }
public
  function dep_00706090(Obj: TObject): TXGameObject;  { Obj as game object, nil otherwise }
  property Project: TXProject read FProject write dep_00705D34;
end;
function dep_00705944: TXDMScript;  { script manager singleton }
procedure ScriptObjectProgressDelta(Obj: TObject; Delta: Single); stdcall;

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
procedure TC004C6550.dep_004CC298(const aValue: TMatrix); begin end;
procedure TXLODProxyActor.dep_00568820; begin end;
procedure TXLODProxyActor.dep_005688DC; begin end;
procedure TXLODProxyActor.dep_00568904; begin end;
procedure TXLODProxyActor.dep_00568920; begin end;
procedure TXLODProxyActor.dep_00568A78; begin end;
procedure TXLODProxyActor.dep_00568BDC(Value: Integer); begin end;
procedure TXLODProxyActor.dep_00568C20; begin end;
procedure TXLODProxyActor.dep_00568C48(Value: Integer); begin end;
function TXLODProxyActor.dep_00568C70: TObject; begin Result := nil; end;
procedure TXLODProxyActor.dep_00568C80; begin end;
procedure TXLODProxyActor.dep_00568C8C(Value: Integer); begin end;
procedure TXLODProxyActor.dep_00568CB4(Value: Integer); begin end;
procedure TXLODProxyActor.dep_004CAB0C; begin end;
procedure TXLODProxyActor.Notification(AComponent: TComponent; Operation: TOperation); begin inherited Notification(AComponent, Operation); end;
constructor TXLODProxyActor.Create(AOwner: TComponent); begin inherited Create(AOwner); end;
procedure TXLODProxyActor.Assign(Source: TPersistent); begin inherited Assign(Source); end;
procedure TXLODProxyActor.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TXLODProxyActor.dep_00568FF8; begin end;
procedure TXLODProxyActor.dep_004CBF58; begin end;
procedure TXLODProxyActor.dep_00569104; begin end;
procedure TXLODProxyActor.dep_004C99EC; begin end;
procedure TXLODProxyActor.dep_004CA690; begin end;
function TXLODProxyActor.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector; intersectNormal: PVector): Boolean; begin Result := False; end;
function TXGameObject.dep_007C3384: Integer; begin Result := 0; end;
procedure TXGameObject.dep_007C4EEC(const progressTime: TProgressTimes; Flag: Boolean); begin end;
procedure TXGameObject.dep_007C4F50(const progressTime: TProgressTimes); begin end;
procedure TXGameObject.dep_004CC3B0; begin end;
procedure TXGameObject.dep_004CAB0C; begin end;
procedure TXGameObject.dep_004C99EC; begin end;
procedure TXGameObject.dep_004CA590; begin end;
procedure TXGameObject.dep_004CA690; begin end;
procedure TXGameObject.dep_004CA6AC; begin end;
procedure TXGameObject.dep_004CA740; begin end;
function TXDateTimeManager.dep_00872DBC: Single; begin Result := 0; end;
constructor TXGameObject.Create(AOwner: TComponent); begin inherited Create(AOwner); end;
procedure TXGameObject.Assign(Source: TPersistent); begin inherited Assign(Source); end;
procedure TXGameObject.DoProgress(const progressTime: TProgressTimes); begin end;
function TXGameObject.RayCastIntersect(const rayStart, rayVector: TVector; intersectPoint: PVector; intersectNormal: PVector): Boolean; begin Result := False; end;
function TOSWCadencer.dep_0050B6D4: TProgressTimes; begin Result.deltaTime := 0; Result.newTime := 0; end;
procedure TXDMScript.dep_00705D34(Value: TXProject); begin FProject := Value; end;
function TXDMScript.dep_00706090(Obj: TObject): TXGameObject; begin Result := nil; end;
function dep_00705944: TXDMScript; begin Result := nil; end;

procedure ScriptObjectProgressDelta(Obj: TObject; Delta: Single);
var
  GameObject: TXGameObject;
  pt: TProgressTimes;
begin
  GameObject := dep_00705944.dep_00706090(Obj);
  if GameObject <> nil then
  begin
    pt := dep_00705944.Project.Cadencer.dep_0050B6D4;
    GameObject.LastProgressTime := pt.newTime - Delta;
    pt.deltaTime := Delta;
    GameObject.DoProgress(pt);
  end;
end;
end.
