//bind System.TObject.Free 404574
unit GB0055817C_P11;
{ View unit of the OSS loader (source revision OSWFileOSS, wave 14 ANON14): round 236's borrowed views of the
  native classes that TOSWOSSVectorFile.LoadFromStream uses, at their native offsets, with the dep_<VA> call
  boundaries, unchanged except that the loader moved into its real unit OSWFileOSS; TDataFile and TVectorFile are
  the loader class's native parents (OSWApplicationFileIO, OSWVectorFileObjects; virtual slots up to LoadFromStream,
  slot 8 of the native VMT 0x558090). }
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TTexPoint = record
    S, T: Single;
  end;
  TBaseList = class(TPersistent)
  public
    F4: Integer;
    FCount: Integer;
    FC: array[$C..$23] of Byte;
    FList: Pointer;
    procedure dep_004A95B4(Value: Integer);                 { SetCount }
    function dep_004A967C: Integer;                         { DataSize }
    property Count: Integer read FCount write dep_004A95B4;
  end;
  TIntegerList = class(TBaseList)
  end;
  TAffineVectorList = class(TBaseList)
  public
    procedure dep_004A9E64(Index: Integer; const Value: TAffineVector);   { SetItems }
    property Items[Index: Integer]: TAffineVector write dep_004A9E64; default;
  end;
  TVectorList = class(TBaseList)
  public
    procedure dep_004AA9E8(Index: Integer; const Value: TVector);         { SetItems }
    property Items[Index: Integer]: TVector write dep_004AA9E8; default;
  end;
  TTexPointList = class(TBaseList)
  public
    constructor dep_004AA3F8;                                             { Create }
    function dep_004AA4BC(Index: Integer): TTexPoint;                     { GetItems }
    property Items[Index: Integer]: TTexPoint read dep_004AA4BC; default;
  end;
  TTexPointListClass = class of TTexPointList;
  TPersistentObjectList = class(TPersistent)
  public
    F4: Integer;
    FList: Pointer;
    FCount: Integer;
  end;
  TMeshObjectList = class(TPersistentObjectList)
  public
    F10: array[$10..$23] of Byte;
    FFrameCount: Integer;
  end;
  TSkeletonFrameList = class;
  TSkeletonFrame = class(TPersistent)
  public
    F4: array[$4..$F] of Byte;
    FPosition: TAffineVectorList;
    F14: Integer;
    FRotation: TVectorList;
    F1C: Integer;
    FIsQuaternion: Boolean;
    constructor dep_004F7AD4(AOwner: TSkeletonFrameList);   { CreateOwned }
  end;
  TSkeletonFrameList = class(TPersistentObjectList)
  public
    function dep_004F8404(Index: Integer): TSkeletonFrame;               { GetSkeletonFrame }
    property Items[Index: Integer]: TSkeletonFrame read dep_004F8404; default;
  end;
  TSkeletonFrameClass = class of TSkeletonFrame;
  TFGVertexNormalTexIndexList = class(TPersistent)
  public
    F4: array[$4..$1B] of Byte;
    FVertexIndices: TIntegerList;
    F20: Integer;
    FNormalIndices: TIntegerList;
    FTexCoordIndices: TIntegerList;
    constructor dep_005060A0(AOwner: TObject);              { CreateOwned }
  end;
  TFGVertexNormalTexIndexListClass = class of TFGVertexNormalTexIndexList;
  TSkinnedMeshObject = class(TPersistent)
  public
    F4: array[$4..$B] of Byte;
    FVertices: TAffineVectorList;
    FNormals: TAffineVectorList;
    F14: array[$14..$33] of Byte;
    FTexCoords: TAffineVectorList;
    F38: array[$38..$3F] of Byte;
    FFaceGroups: TObject;
    FMode: Byte;
    F45: array[$45..$5F] of Byte;
    FSkeletonFrames: TSkeletonFrameList;
    F64: Pointer;
    FVerticeBoneWeightCount: Integer;
    F6C: Integer;
    FBonesPerVertex: Integer;
    F74: array[$74..$7B] of Byte;
    FFrameCount: Integer;
    constructor dep_004F8E8C(AOwner: TMeshObjectList);      { CreateOwned }
    procedure dep_004F75BC(VertexIndices: TIntegerList; Mode: Byte; NormalIndices: TIntegerList);  { BuildNormals }
    procedure dep_004FBA38(Value: Integer);                 { SetVerticeBoneWeightCount }
    procedure dep_004FBA70(Value: Integer);                 { SetBonesPerVertex }
    procedure dep_00505D7C(VertexID, BoneIndex, BoneID: Integer; Weight: Single);  { sets a bone weight }
  end;
  TSkinnedMeshObjectClass = class of TSkinnedMeshObject;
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
    function dep_00509C98: TMeshObjectList; virtual;        { GetMeshObjects }
  end;
  TDataFileCapability = (dfcRead, dfcWrite);
  TDataFileCapabilities = set of TDataFileCapability;
  TDataFile = class(TPersistent)                            { OSWApplicationFileIO.TDataFile, VMT 0x4C3060, size $0C }
  public
    FOwner: TPersistent;
    FResourceName: string;
    constructor Create(AOwner: TPersistent); virtual; abstract;
    class function Capabilities: TDataFileCapabilities; virtual; abstract;
    function CreateCopy(AOwner: TPersistent): TDataFile; virtual; abstract;
    procedure LoadFromFile(const FileName: string); virtual; abstract;
    procedure SaveToFile(const FileName: string); virtual; abstract;
    procedure LoadFromStream(Stream: TStream); virtual; abstract;  { VMT slot 8 }
  end;
  TMeshNormalsOrientation = (mnoDefault, mnoInvert);
  TVectorFile = class(TDataFile)                            { OSWVectorFileObjects.TVectorFile, VMT 0x4F6B7C, size $14 }
  public
    FNormalsOrientation: TMeshNormalsOrientation;
    FFrameStep: Integer;                                    { the frame step of the OSS loader; name not evidenced }
    function dep_005091FC: TOSWBaseMesh;                    { Owner }
  end;
const
  momTriangles = 0;
  momFaceGroups = 2;
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single);                { SetVector }
implementation
procedure TBaseList.dep_004A95B4(Value: Integer); begin end;
function TBaseList.dep_004A967C: Integer; begin Result := 0; end;
procedure TAffineVectorList.dep_004A9E64(Index: Integer; const Value: TAffineVector); begin end;
procedure TVectorList.dep_004AA9E8(Index: Integer; const Value: TVector); begin end;
constructor TTexPointList.dep_004AA3F8; begin end;
function TTexPointList.dep_004AA4BC(Index: Integer): TTexPoint; begin end;
function TSkeletonFrameList.dep_004F8404(Index: Integer): TSkeletonFrame; begin Result := nil; end;
constructor TSkeletonFrame.dep_004F7AD4(AOwner: TSkeletonFrameList); begin end;
constructor TFGVertexNormalTexIndexList.dep_005060A0(AOwner: TObject); begin end;
constructor TSkinnedMeshObject.dep_004F8E8C(AOwner: TMeshObjectList); begin end;
procedure TSkinnedMeshObject.dep_004F75BC(VertexIndices: TIntegerList; Mode: Byte; NormalIndices: TIntegerList); begin end;
procedure TSkinnedMeshObject.dep_004FBA38(Value: Integer); begin end;
procedure TSkinnedMeshObject.dep_004FBA70(Value: Integer); begin end;
procedure TSkinnedMeshObject.dep_00505D7C(VertexID, BoneIndex, BoneID: Integer; Weight: Single); begin end;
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
function TVectorFile.dep_005091FC: TOSWBaseMesh; begin Result := nil; end;
procedure dep_004A2188(var V: TAffineVector; X, Y, Z: Single); begin end;
end.
