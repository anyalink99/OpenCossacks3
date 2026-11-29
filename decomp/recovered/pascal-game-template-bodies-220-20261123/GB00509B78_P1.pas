unit GB00509B78_P1;
interface
uses Classes;
type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;
  TPersistentObject = class(TPersistent)
  public
    Pad4: array[$4..$7] of Byte;
  end;
  TPersistentObjectList = class(TPersistentObject)
  public
    FList: Pointer;
    FCount: Integer;
    property Count: Integer read FCount;
  end;
  TAffineVectorList = class(TObject)
    procedure dep_004AA0B4(const Factor: TAffineVector);
  end;
  TBaseMeshObject = class(TPersistentObject)
  public
    FName: string;
    FVertices: TAffineVectorList;
    property Vertices: TAffineVectorList read FVertices;
  end;
  TMeshObjectList = class(TPersistentObjectList)
  public
    function dep_004FB2F0(Index: Integer): TBaseMeshObject;
    property Items[Index: Integer]: TBaseMeshObject read dep_004FB2F0; default;
  end;
  TOSWUpdateAbleObject = class(TPersistent)
  public
    Pad4: array[$4..$1B] of Byte;
  end;
  TOSWCoordinates = class(TOSWUpdateAbleObject)
  public
    FCoords: TVector;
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
    Pad30: array[$30..$9F] of Byte;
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
  public
    PadA0: array[$A0..$A7] of Byte;
  end;
  TOSWImmaterialSceneObject = class(TOSWCustomSceneObject)
  public
  end;
  TOSWSceneObject = class(TOSWImmaterialSceneObject)
  public
  end;
  TOSWBaseMesh = class(TOSWSceneObject)
  public
    PadA8: array[$A8..$C7] of Byte;
    FAutoScaling: TOSWCoordinates;
    PadCC: array[$CC..$D3] of Byte;
    FMeshObjects: TMeshObjectList;
    PadD8: array[$D8..$DB] of Byte;
    procedure dep_00509AAC; virtual;
    procedure dep_00509C08; virtual;
    procedure dep_00509C6C; virtual;
    function dep_00509C98: TMeshObjectList; virtual;
    procedure dep_00509CA0; virtual;
    procedure dep_00509ABC; virtual;
    procedure PerformAutoScaling; virtual;
    procedure dep_00509408; virtual;
    procedure dep_00509468; virtual;
    procedure dep_0050956C; virtual;
    procedure dep_005095CC; virtual;
    procedure dep_00509648; virtual;
    procedure dep_005096A8; virtual;
    property MeshObjects: TMeshObjectList read dep_00509C98;
  end;
procedure dep_004A22F4(var V: TAffineVector; const X, Y, Z: Single);
implementation
procedure dep_004A22F4(var V: TAffineVector; const X, Y, Z: Single); begin end;
procedure TAffineVectorList.dep_004AA0B4(const Factor: TAffineVector); begin end;
function TMeshObjectList.dep_004FB2F0(Index: Integer): TBaseMeshObject; begin Result := nil; end;
procedure TOSWBaseMesh.PerformAutoScaling;
var
  I: Integer;
  Scale: TAffineVector;
begin
  if (FAutoScaling.FCoords[0] <> 1) or (FAutoScaling.FCoords[1] <> 1) or (FAutoScaling.FCoords[2] <> 1) then
  begin
    dep_004A22F4(Scale, FAutoScaling.FCoords[0], FAutoScaling.FCoords[1], FAutoScaling.FCoords[2]);
    for I := 0 to MeshObjects.Count - 1 do
      MeshObjects[I].Vertices.dep_004AA0B4(Scale);
  end;
end;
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
function TOSWBaseMesh.dep_00509C98: TMeshObjectList; begin Result := FMeshObjects; end;
procedure TOSWBaseMesh.dep_00509CA0; begin end;
procedure TOSWBaseMesh.dep_00509ABC; begin end;
procedure TOSWBaseMesh.dep_00509408; begin end;
procedure TOSWBaseMesh.dep_00509468; begin end;
procedure TOSWBaseMesh.dep_0050956C; begin end;
procedure TOSWBaseMesh.dep_005095CC; begin end;
procedure TOSWBaseMesh.dep_00509648; begin end;
procedure TOSWBaseMesh.dep_005096A8; begin end;
end.
