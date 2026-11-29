unit GB00652244_P10;
{ SYM GetGameObjectRayCastAABBByHandle }
{ KEEPCLASS TC0081EC58 }
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TMatrix = array[0..3] of TVector;
  TAABB = record
    min, max: TAffineVector;
  end;
  THmgBoundingBox = array[0..7] of TVector;
  TProgressTimes = record
    deltaTime, newTime: Double;
  end;

  { XSpacePartition.TXSpaceChild (VMT 0x81ECA4, size 0x80; the TC<VMT-76 slot> name binds its class for `is`) }
  TC0081EC58 = class(TObject)
  private
    F04: array[$04..$30] of Byte;      // 04..30: not identified here
    FKind: Byte;                       // 31
  public
    function dep_0081F95C: THmgBoundingBox;
  end;
  TXSpaceChild = TC0081EC58;

  { OSWMisc / OSWScene bases (VMT slots 0x30, 0x34; TOSWBaseSceneObject VMT 0x4C659C, size 0xA0, new slots from 0x38) }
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
    F30: array[$30..$97] of Byte;      // 30..97: not identified here
    FSpaceChild: TObject;              // 98
    F9C: Integer;                      // 9C
  public
    function dep_004CA134: TMatrix;
    { new virtual slots 0x38..0x58 (VMT 0x4C659C), then 0x5C }
    procedure dep_004CC3A4; virtual;
    procedure dep_004CC3B0; virtual;
    procedure dep_004C99A8; virtual;
    procedure dep_004CAB0C; virtual;
    procedure dep_004C99EC; virtual;
    procedure dep_004C9928; virtual;
    procedure dep_004CA590; virtual;
    procedure dep_004CA690; virtual;
    procedure dep_004CA6AC; virtual;
    function AxisAlignedBoundingBox: TAABB; virtual;
  end;

  { XLODActor: a LOD mesh level and its actor }
  TXLODLevel = class(TObject)
  public
    procedure dep_005624F4(Frame: Integer; var AMin, AMax: TAffineVector);
  end;
  TXLODActor = class(TOSWBaseSceneObject)
  private
    FA0: array[$A0..$EB] of Byte;      // A0..EB: not identified here
    FMode: Byte;                       // EC
  public
    function dep_005658F4(Index: Integer): TXLODLevel;
  end;
  { XLODProxyActor: the game object's LOD proxy }
  TXLODProxyActor = class(TOSWBaseSceneObject)
  private
    FMaster: TXLODActor;               // A0
    FLevel: Integer;                   // A4
  public
    function dep_0056A530: Integer;
  end;

  { XGameObject.TXGameObject (VMT 0x7C31AC) }
  TXGameObject = class(TOSWBaseSceneObject)
  private
    FA0: Integer;                      // A0
    FLODProxy: TXLODProxyActor;        // A4
  public
    function dep_007C772C: Integer;
    function AxisAlignedBoundingBox: TAABB; override;
  end;

  TXDMScript = class(TObject)
  public
    function dep_00706090(AObject: Integer): TXGameObject;
  end;

function dep_00705944: TXDMScript;
function dep_004A2144(const X, Y, Z: Single): TAffineVector;
function dep_004C5390(const AABB: TAABB): THmgBoundingBox;
procedure dep_004C4F10(var BB: THmgBoundingBox; const M: TMatrix);
function dep_004C5798(const BB: THmgBoundingBox; const RayStart, RayVector: TAffineVector): Boolean;

{ Script function: whether the ray hits the bounding box of the game object (its space-partition box, else its
  axis-aligned box or the LOD level's frame box, in absolute coordinates) }
function GetGameObjectRayCastAABBByHandle(Handle: Integer; X1, Y1, Z1, X2, Y2, Z2: Single): Boolean; stdcall;

implementation

function TC0081EC58.dep_0081F95C: THmgBoundingBox; begin end;
procedure TOSWCadenceAbleComponent.DoProgress(const progressTime: TProgressTimes); begin end;
procedure TOSWUpdateAbleComponent.NotifyChange(Sender: TObject); begin end;
function TOSWBaseSceneObject.dep_004CA134: TMatrix; begin end;
procedure TOSWBaseSceneObject.dep_004CC3A4; begin end;
procedure TOSWBaseSceneObject.dep_004CC3B0; begin end;
procedure TOSWBaseSceneObject.dep_004C99A8; begin end;
procedure TOSWBaseSceneObject.dep_004CAB0C; begin end;
procedure TOSWBaseSceneObject.dep_004C99EC; begin end;
procedure TOSWBaseSceneObject.dep_004C9928; begin end;
procedure TOSWBaseSceneObject.dep_004CA590; begin end;
procedure TOSWBaseSceneObject.dep_004CA690; begin end;
procedure TOSWBaseSceneObject.dep_004CA6AC; begin end;
function TOSWBaseSceneObject.AxisAlignedBoundingBox: TAABB; begin end;
procedure TXLODLevel.dep_005624F4(Frame: Integer; var AMin, AMax: TAffineVector); begin end;
function TXLODActor.dep_005658F4(Index: Integer): TXLODLevel; begin Result := nil; end;
function TXLODProxyActor.dep_0056A530: Integer; begin Result := 0; end;
function TXGameObject.dep_007C772C: Integer; begin Result := 0; end;
function TXGameObject.AxisAlignedBoundingBox: TAABB; begin end;
function TXDMScript.dep_00706090(AObject: Integer): TXGameObject; begin Result := nil; end;
function dep_00705944: TXDMScript; begin Result := nil; end;
function dep_004A2144(const X, Y, Z: Single): TAffineVector; begin end;
function dep_004C5390(const AABB: TAABB): THmgBoundingBox; begin end;
procedure dep_004C4F10(var BB: THmgBoundingBox; const M: TMatrix); begin end;
function dep_004C5798(const BB: THmgBoundingBox; const RayStart, RayVector: TAffineVector): Boolean; begin Result := False; end;

function GetGameObjectRayCastAABBByHandle(Handle: Integer; X1, Y1, Z1, X2, Y2, Z2: Single): Boolean; stdcall;
var
  RayStart, RayVector: TAffineVector;
  AABB: TAABB;
  BB: THmgBoundingBox;
  GameObject: TXGameObject;
  SpaceChild: TXSpaceChild;
  Proxy: TXLODProxyActor;
begin
  GameObject := dep_00705944.dep_00706090(Handle);
  if (GameObject <> nil) and (GameObject.FSpaceChild is TXSpaceChild) then
  begin
    RayStart := dep_004A2144(X1, Y1, Z1);
    RayVector := dep_004A2144(X2, Y2, Z2);
    SpaceChild := TXSpaceChild(GameObject.FSpaceChild);
    if SpaceChild.FKind = 1 then
      BB := SpaceChild.dep_0081F95C
    else
    begin
      Proxy := GameObject.FLODProxy;
      if (Proxy.FMaster.FMode = 2) or ((Proxy.FMaster.FMode = 0) and (Proxy.dep_0056A530 <= 1)) then
        AABB := GameObject.AxisAlignedBoundingBox
      else
        Proxy.FMaster.dep_005658F4(Proxy.FLevel).dep_005624F4(GameObject.dep_007C772C, AABB.min, AABB.max);
      BB := dep_004C5390(AABB);
      dep_004C4F10(BB, GameObject.dep_004CA134);
    end;
    Result := dep_004C5798(BB, RayStart, RayVector);
  end;
end;

end.
