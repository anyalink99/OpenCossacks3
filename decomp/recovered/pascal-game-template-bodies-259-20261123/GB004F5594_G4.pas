unit GB004F5594_G4;
//SYM TOSWBaseMeshConnectivity.SetGLBaseMesh
//BIND Classes.TList.Add=424BA4
//KEEP TC004F5130
{ _Unit111 (OSW port of GLScene GLSilhouette): TOSWBaseMeshConnectivity.SetGLBaseMesh.
  TBaseConnectivity (VMT 0x4C5B5C, 4 slots) and TOSWBaseMeshConnectivity (VMT 0x4F51F4,
  size 16) in GLScene declaration order; TFaceGroupConnectivity is the class whose
  vmtSelfPtr slot is 0x4F5130 (VMT 0x4F517C), CreateFromMesh 004F52D8. The mesh class
  TOSWBaseMesh is declared as in the accepted round 220 (GetMeshObjects at slot 47). }
interface
uses Classes;
type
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
    procedure dep_004CC3A4; virtual;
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
    procedure dep_004C9E8C; virtual;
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
    procedure dep_004CB948; virtual;
    procedure dep_004CB8DC; virtual;
    procedure dep_004CC514; virtual;
  end;
  TOSWCustomSceneObject = class(TOSWBaseSceneObject)
  end;
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  end;
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  end;
  TOSWBaseMesh = class(TOSWSceneObject)
  public
    procedure dep_00509AAC; virtual;
    procedure dep_00509C08; virtual;
    procedure dep_00509C6C; virtual;
    function dep_00509C98: TMeshObjectList; virtual;   { GetMeshObjects }
    property MeshObjects: TMeshObjectList read dep_00509C98;
  end;

  TBaseConnectivity = class(TObject)
  protected
    FPrecomputeFaceNormal: Boolean;
    function GetEdgeCount: Integer; virtual;
    function GetFaceCount: Integer; virtual;
  public
    procedure CreateSilhouette; virtual;
    constructor Create(APrecomputeFaceNormal: Boolean); virtual;
  end;

  TC004F5130 = class(TBaseConnectivity)                 { TFaceGroupConnectivity }
  public
    constructor dep_004F52D8(aMeshObject: TMeshObject; APrecomputeFaceNormal: Boolean);  { CreateFromMesh }
  end;

  TOSWBaseMeshConnectivity = class(TBaseConnectivity)
  public   { private in GLScene; public so that the probe can keep SetGLBaseMesh }
    FGLBaseMesh: TOSWBaseMesh;
    FFaceGroupConnectivityList: TList;
    function dep_004F5720(i: Integer): TC004F5130;      { GetFaceGroupConnectivity }
    function dep_004F56B0: Integer;                     { GetConnectivityCount }
    procedure SetGLBaseMesh(const Value: TOSWBaseMesh);
  protected
    function GetEdgeCount: Integer; override;
    function GetFaceCount: Integer; override;
  public
    property ConnectivityCount: Integer read dep_004F56B0;
    property FaceGroupConnectivity[i: Integer]: TC004F5130 read dep_004F5720;
    property GLBaseMesh: TOSWBaseMesh read FGLBaseMesh write SetGLBaseMesh;
    procedure dep_004F5480(SaveFaceGroupConnectivity: Boolean);  { Clear }
  end;

var
  dep_008F20B8: TClass;   { actor class tested by SetGLBaseMesh (DATA 0x8F20B8, set at run time) }

implementation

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
procedure TOSWBaseSceneObject.dep_004C9E8C; begin end;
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
procedure TOSWBaseSceneObject.dep_004CB948; begin end;
procedure TOSWBaseSceneObject.dep_004CB8DC; begin end;
procedure TOSWBaseSceneObject.dep_004CC514; begin end;
procedure TOSWBaseMesh.dep_00509AAC; begin end;
procedure TOSWBaseMesh.dep_00509C08; begin end;
procedure TOSWBaseMesh.dep_00509C6C; begin end;
function TOSWBaseMesh.dep_00509C98: TMeshObjectList; begin Result := nil; end;
function TBaseConnectivity.GetEdgeCount: Integer; begin Result := 0; end;
function TBaseConnectivity.GetFaceCount: Integer; begin Result := 0; end;
procedure TBaseConnectivity.CreateSilhouette; begin end;
constructor TBaseConnectivity.Create(APrecomputeFaceNormal: Boolean); begin end;
constructor TC004F5130.dep_004F52D8(aMeshObject: TMeshObject; APrecomputeFaceNormal: Boolean); begin end;
function TOSWBaseMeshConnectivity.dep_004F5720(i: Integer): TC004F5130; begin Result := nil; end;
function TOSWBaseMeshConnectivity.dep_004F56B0: Integer; begin Result := 0; end;
function TOSWBaseMeshConnectivity.GetEdgeCount: Integer; begin Result := 0; end;
function TOSWBaseMeshConnectivity.GetFaceCount: Integer; begin Result := 0; end;
procedure TOSWBaseMeshConnectivity.dep_004F5480(SaveFaceGroupConnectivity: Boolean); begin end;

procedure TOSWBaseMeshConnectivity.SetGLBaseMesh(const Value: TOSWBaseMesh);
var
  i: Integer;
  MO: TMeshObject;
  Connectivity: TC004F5130;
begin
  dep_004F5480(False);
  FGLBaseMesh := Value;
  { only precalc shadow volumes on actors if the user forces it }
  FPrecomputeFaceNormal := not (Value is dep_008F20B8);
  FGLBaseMesh := Value;
  for i := 0 to Value.MeshObjects.Count - 1 do
  begin
    MO := Value.MeshObjects[i];
    Connectivity := TC004F5130.dep_004F52D8(MO, FPrecomputeFaceNormal);
    FFaceGroupConnectivityList.Add(Connectivity);
  end;
end;

end.
