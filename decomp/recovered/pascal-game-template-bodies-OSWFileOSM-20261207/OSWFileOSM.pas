unit OSWFileOSM;

{ Source revision (LIT15, OSWFileOSM) of round 357's TOSWOSMVectorFile.SaveToStream (0x553F4C) in its real unit
  OSWFileOSM (IDR unit name): the 16-character frame record name is the unit's typed constant FrameName
  ('FRAME 000.......', native DATA object 0x8F6214) instead of the dep_<VA> stand-in of the round (a stand-in never
  names an object). Declarations and body unchanged. }

//VA 00553F4C
//SYM TOSWOSMVectorFile.SaveToStream
//NOTE OSWFileOSM TOSWOSMVectorFile.SaveToStream: writes the first morphable mesh object with an index/texcoord face group as an MD2 ('IDP2') file (header, ':' skins, texcoords, reversed triangles, one 'FRAME 000' record per frame, colors); GLScene-shaped views of the mesh classes

interface

uses
  Classes;

type
  TAffineVector = array[0..2] of Single;
  TVector = array[0..3] of Single;

  { PersistentClasses }
  TVirtualWriter = class(TObject);
  TVirtualReader = class(TObject);

  IPersistentObject = interface(IInterface)
    procedure WriteToFiler(writer : TVirtualWriter);
    procedure ReadFromFiler(reader : TVirtualReader);
  end;

  TPersistentObject = class(TPersistent, IPersistentObject)
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  public
    procedure WriteToFiler(writer : TVirtualWriter); dynamic;
    procedure ReadFromFiler(reader : TVirtualReader); dynamic;
    procedure dep_0089D73C; virtual;   // slot 3
    procedure dep_0089D82C; virtual;   // slot 4
    procedure dep_0089D84C; virtual;   // slot 5
    procedure dep_0089D858; virtual;   // slot 6
    procedure dep_0089D860; virtual;   // slot 7
    procedure dep_0089D868; virtual;   // slot 8
    procedure dep_0089D86C; virtual;   // slot 9
    procedure dep_0089D984; virtual;   // slot 10
    procedure dep_0089DA50; virtual;   // slot 11
    procedure dep_0089DB78; virtual;   // slot 12
    procedure dep_0089DBE0; virtual;   // slot 13
    procedure dep_0089DC48; virtual;   // slot 14
    procedure dep_0089DCB4; virtual;   // slot 15
  end;

  TPersistentObjectList = class(TPersistentObject)
  private
    FList: PPointerList;
    FCount: Integer;
    FCapacity: Integer;
    FGrowthDelta: Integer;
  public
    property Count: Integer read FCount;
  end;

  { VectorLists }
  TBaseList = class(TPersistentObject)
  private
    FCount: Integer;
  public
    property Count: Integer read FCount;
  end;

  TBaseVectorList = class(TBaseList);

  TAffineVectorList = class(TBaseVectorList)
  protected
    function Get(Index: Integer): TAffineVector;
  public
    property Items[Index: Integer]: TAffineVector read Get; default;
  end;

  TVectorList = class(TBaseVectorList)
  protected
    function Get(Index: Integer): TVector;
  public
    property Items[Index: Integer]: TVector read Get; default;
  end;

  TIntegerList = class(TBaseList)
  protected
    function Get(Index: Integer): Integer;
  public
    property Items[Index: Integer]: Integer read Get; default;
  end;

  { GLVectorFileObjects }
  TFaceGroups = class;
  TMeshObjectList = class;

  TAABB = record
    min, max: TAffineVector;
  end;

  TBaseMeshObject = class(TPersistentObject)
  private
    FName: string;
    FVertices: TAffineVectorList;
    FNormals: TAffineVectorList;
    FVisible: Boolean;
    FExtentCache: TAABB;
  public
    property Vertices: TAffineVectorList read FVertices;
  end;

  TMeshObjectMode = (momTriangles, momTriangleStrip, momFaceGroups);
  TMeshObjectRenderingOption = (moroGroupByMaterial);
  TMeshObjectRenderingOptions = set of TMeshObjectRenderingOption;

  TMeshObject = class(TBaseMeshObject)
  private
    FOwner: TMeshObjectList;
    FTexCoords: TAffineVectorList;
    FLightMapTexCoords: TAffineVectorList;
    FColors: TVectorList;
    FFaceGroups: TFaceGroups;
    FMode: TMeshObjectMode;
    FRenderingOptions: TMeshObjectRenderingOptions;
    FArraysDeclared: Boolean;
    FLightMapArrayEnabled: Boolean;
    FLastLightMapIndex: Integer;
    FTexCoordsEx: TList;
    FBinormalsTexCoordIndex: Integer;
    FTangentsTexCoordIndex: Integer;
    FLastXOpenGLTexMapping: Cardinal;
    FUseVBO: Boolean;
  public
    property Colors: TVectorList read FColors;
    property FaceGroups: TFaceGroups read FFaceGroups;
  end;

  TMeshMorphTarget = class(TBaseMeshObject);

  TMeshMorphTargetList = class(TPersistentObjectList)
  private
    function GetMeshMorphTarget(Index: Integer): TMeshMorphTarget;
  public
    property Items[Index: Integer]: TMeshMorphTarget read GetMeshMorphTarget; default;
  end;

  TFaceGroup = class(TPersistentObject)
  private
    FOwner: TFaceGroups;
    FMaterialName: string;
    FMaterialCache: TObject;
    FLightMapIndex: Integer;
    FRenderGroupID: Integer;
  public
    procedure dep_005060A0; virtual;   // slot 16
    procedure dep_00403490; virtual;   // slot 17
    procedure dep_0050630C; virtual;   // slot 18
    function TriangleCount: Integer; virtual; abstract;   // slot 19
  end;

  TFGVertexIndexList = class(TFaceGroup)
  private
    FVertexIndices: TIntegerList;
    FMode: Byte;
  public
    property VertexIndices: TIntegerList read FVertexIndices;
  end;

  TFGIndexTexCoordList = class(TFGVertexIndexList)
  private
    FTexCoords: TAffineVectorList;
  public
    property TexCoords: TAffineVectorList read FTexCoords;
  end;

  TFaceGroups = class(TPersistentObjectList)
  private
    function GetFaceGroup(Index: Integer): TFaceGroup;
  public
    property Items[Index: Integer]: TFaceGroup read GetFaceGroup; default;
  end;

  TMeshObjectList = class(TPersistentObjectList)
  private
    function GetMeshObject(Index: Integer): TMeshObject;
  public
    property Items[Index: Integer]: TMeshObject read GetMeshObject; default;
  end;

  { the native classes tested with `is` }
  TC004F68EC = class(TFGIndexTexCoordList);

  TOSWBaseMesh = class(TComponent)
  public
    procedure dep_004CBB04; virtual;   // slot 12
    procedure dep_004CC248; virtual;   // slot 13
    procedure dep_004CC3A4; virtual;   // slot 14
    procedure dep_004CC3B0; virtual;   // slot 15
    procedure dep_00509A80; virtual;   // slot 16
    procedure dep_004CAB0C; virtual;   // slot 17
    procedure dep_004CD0D0; virtual;   // slot 18
    procedure dep_004C9928; virtual;   // slot 19
    procedure dep_004CA590; virtual;   // slot 20
    procedure dep_005099C4; virtual;   // slot 21
    procedure dep_004CA6AC; virtual;   // slot 22
    procedure dep_004CA740; virtual;   // slot 23
    procedure dep_004CA884; virtual;   // slot 24
    procedure dep_00509EA4; virtual;   // slot 25
    procedure dep_0050A048; virtual;   // slot 26
    procedure dep_004C9EE4; virtual;   // slot 27
    procedure dep_004C9F04; virtual;   // slot 28
    procedure dep_004C9E8C; virtual;   // slot 29
    procedure dep_004C9A64; virtual;   // slot 30
    procedure dep_004CBBA0; virtual;   // slot 31
    procedure dep_004CBC20; virtual;   // slot 32
    procedure dep_004CB90C; virtual;   // slot 33
    procedure dep_004C99F0; virtual;   // slot 34
    procedure dep_004C99F4; virtual;   // slot 35
    procedure dep_00509CE0; virtual;   // slot 36
    procedure dep_004CBD30; virtual;   // slot 37
    procedure dep_00509CFC; virtual;   // slot 38
    procedure dep_004CBFB4; virtual;   // slot 39
    procedure dep_00509E78; virtual;   // slot 40
    procedure dep_004CB948; virtual;   // slot 41
    procedure dep_004CB8DC; virtual;   // slot 42
    procedure dep_004CC514; virtual;   // slot 43
    procedure dep_00509AAC; virtual;   // slot 44
    procedure dep_00509C08; virtual;   // slot 45
    procedure dep_00509C6C; virtual;   // slot 46
    function GetMeshObjects: TMeshObjectList; virtual;   // slot 47
    property MeshObjects: TMeshObjectList read GetMeshObjects;
  end;

  TMorphableMeshObject = class(TMeshObject)
  private
    FMorphTargets: TMeshMorphTargetList;
  public
    property MorphTargets: TMeshMorphTargetList read FMorphTargets;
  end;

  TC004F6368 = class(TMorphableMeshObject);

  { ApplicationFileIO / GLVectorFileObjects }
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;
    FResourceName: string;
  end;

  TVectorFile = class(TDataFile)
  private
    FNormalsOrientation: Byte;
    FFramesPerTarget: Integer;
  public
    function Owner: TOSWBaseMesh;
  end;

  TMD2Header = record
    ident: Integer;
    version: Integer;
    skinwidth: Integer;
    skinheight: Integer;
    framesize: Integer;
    num_skins: Integer;
    num_xyz: Integer;
    num_st: Integer;
    num_tris: Integer;
    num_glcmds: Integer;
    num_frames: Integer;
    ofs_skins: Integer;
    ofs_st: Integer;
    ofs_tris: Integer;
    ofs_frames: Integer;
    ofs_glcmds: Integer;
    ofs_end: Integer;
  end;

  TMD2TexCoord = record
    s, t: Single;
  end;

  TMD2Triangle = record
    index_xyz: array[0..2] of Integer;
    index_st: array[0..2] of Integer;
  end;

  TMD2FrameVertex = record
    v: TAffineVector;
    index: Integer;
  end;

  TOSWOSMVectorFile = class(TVectorFile)
  public
    procedure SaveToStream(aStream: TStream);
  end;

implementation

uses Windows;

const
  FrameName: array[0..15] of Char = 'FRAME 000.......';   { the frame record's name field (MD2 frame header) }

function TPersistentObject.QueryInterface(const IID: TGUID; out Obj): HResult;
begin
  Result := E_NOINTERFACE;
end;

function TPersistentObject._AddRef: Integer;
begin
  Result := -1;
end;

function TPersistentObject._Release: Integer;
begin
  Result := -1;
end;

procedure TPersistentObject.WriteToFiler(writer : TVirtualWriter); begin end;
procedure TPersistentObject.ReadFromFiler(reader : TVirtualReader); begin end;
procedure TPersistentObject.dep_0089D73C; begin end;
procedure TPersistentObject.dep_0089D82C; begin end;
procedure TPersistentObject.dep_0089D84C; begin end;
procedure TPersistentObject.dep_0089D858; begin end;
procedure TPersistentObject.dep_0089D860; begin end;
procedure TPersistentObject.dep_0089D868; begin end;
procedure TPersistentObject.dep_0089D86C; begin end;
procedure TPersistentObject.dep_0089D984; begin end;
procedure TPersistentObject.dep_0089DA50; begin end;
procedure TPersistentObject.dep_0089DB78; begin end;
procedure TPersistentObject.dep_0089DBE0; begin end;
procedure TPersistentObject.dep_0089DC48; begin end;
procedure TPersistentObject.dep_0089DCB4; begin end;

function TAffineVectorList.Get(Index: Integer): TAffineVector; begin end;
function TVectorList.Get(Index: Integer): TVector; begin end;
function TIntegerList.Get(Index: Integer): Integer; begin Result := 0; end;
function TMeshMorphTargetList.GetMeshMorphTarget(Index: Integer): TMeshMorphTarget; begin Result := nil; end;
function TFaceGroups.GetFaceGroup(Index: Integer): TFaceGroup; begin Result := nil; end;
function TMeshObjectList.GetMeshObject(Index: Integer): TMeshObject; begin Result := nil; end;
procedure TFaceGroup.dep_005060A0; begin end;
procedure TFaceGroup.dep_00403490; begin end;
procedure TFaceGroup.dep_0050630C; begin end;
procedure TOSWBaseMesh.dep_004CBB04; begin end;
procedure TOSWBaseMesh.dep_004CC248; begin end;
procedure TOSWBaseMesh.dep_004CC3A4; begin end;
procedure TOSWBaseMesh.dep_004CC3B0; begin end;
procedure TOSWBaseMesh.dep_00509A80; begin end;
procedure TOSWBaseMesh.dep_004CAB0C; begin end;
procedure TOSWBaseMesh.dep_004CD0D0; begin end;
procedure TOSWBaseMesh.dep_004C9928; begin end;
procedure TOSWBaseMesh.dep_004CA590; begin end;
procedure TOSWBaseMesh.dep_005099C4; begin end;
procedure TOSWBaseMesh.dep_004CA6AC; begin end;
procedure TOSWBaseMesh.dep_004CA740; begin end;
procedure TOSWBaseMesh.dep_004CA884; begin end;
procedure TOSWBaseMesh.dep_00509EA4; begin end;
procedure TOSWBaseMesh.dep_0050A048; begin end;
procedure TOSWBaseMesh.dep_004C9EE4; begin end;
procedure TOSWBaseMesh.dep_004C9F04; begin end;
procedure TOSWBaseMesh.dep_004C9E8C; begin end;
procedure TOSWBaseMesh.dep_004C9A64; begin end;
procedure TOSWBaseMesh.dep_004CBBA0; begin end;
procedure TOSWBaseMesh.dep_004CBC20; begin end;
procedure TOSWBaseMesh.dep_004CB90C; begin end;
procedure TOSWBaseMesh.dep_004C99F0; begin end;
procedure TOSWBaseMesh.dep_004C99F4; begin end;
procedure TOSWBaseMesh.dep_00509CE0; begin end;
procedure TOSWBaseMesh.dep_004CBD30; begin end;
procedure TOSWBaseMesh.dep_00509CFC; begin end;
procedure TOSWBaseMesh.dep_004CBFB4; begin end;
procedure TOSWBaseMesh.dep_00509E78; begin end;
procedure TOSWBaseMesh.dep_004CB948; begin end;
procedure TOSWBaseMesh.dep_004CB8DC; begin end;
procedure TOSWBaseMesh.dep_004CC514; begin end;
procedure TOSWBaseMesh.dep_00509AAC; begin end;
procedure TOSWBaseMesh.dep_00509C08; begin end;
procedure TOSWBaseMesh.dep_00509C6C; begin end;
function TOSWBaseMesh.GetMeshObjects: TMeshObjectList; begin Result := nil; end;
function TVectorFile.Owner: TOSWBaseMesh; begin Result := nil; end;

{ VectorGeometry.SetVector overloads }
procedure dep_004A21A0(var v: TAffineVector; const vSrc: TVector);
begin
end;

procedure dep_004A21B4(var v: TAffineVector; const vSrc: TAffineVector);
begin
end;

procedure TOSWOSMVectorFile.SaveToStream(aStream: TStream);
var
  mo: TMorphableMeshObject;
  fg: TFGIndexTexCoordList;
  color: TAffineVector;
  header: TMD2Header;
  tri: TMD2Triangle;
  vert: TMD2FrameVertex;
  skins: array[0..31] of array[0..63] of Char;
  st: array[0..81919] of TMD2TexCoord;
  mt: TMeshMorphTarget;
  i, j: Integer;
begin
  mo := nil;
  fg := nil;
  mt := nil;
  for j := 0 to Owner.MeshObjects.Count - 1 do
    if (Owner.MeshObjects[j] is TC004F6368)
       and (TMorphableMeshObject(Owner.MeshObjects[j]).MorphTargets.Count > 0) then
    begin
      mo := TMorphableMeshObject(Owner.MeshObjects[j]);
      mt := mo.MorphTargets[0];
      Break;
    end;
  if mo <> nil then
    for j := 0 to mo.FaceGroups.Count - 1 do
      if mo.FaceGroups[j] is TC004F68EC then
      begin
        fg := TFGIndexTexCoordList(mo.FaceGroups[j]);
        Break;
      end;
  if fg <> nil then
  begin
    // header
    header.ident := $32504449; // 'IDP2'
    header.version := 8;
    header.skinwidth := 256;
    header.skinheight := 256;
    header.framesize := mt.Vertices.Count * 16 + 16;
    header.num_skins := 1;
    header.num_xyz := mt.Vertices.Count;
    header.num_st := fg.TexCoords.Count;
    header.num_tris := fg.TriangleCount;
    header.num_glcmds := 0;
    header.num_frames := mo.MorphTargets.Count * FFramesPerTarget;
    header.ofs_skins := SizeOf(TMD2Header);
    header.ofs_st := header.ofs_skins + header.num_skins * 64;
    header.ofs_tris := header.ofs_st + header.num_st * SizeOf(TMD2TexCoord);
    header.ofs_frames := header.ofs_tris + header.num_tris * SizeOf(TMD2Triangle);
    header.ofs_glcmds := header.ofs_frames + header.num_frames * header.framesize;
    header.ofs_end := header.ofs_glcmds + header.num_glcmds * 4;
    aStream.Write(header, SizeOf(TMD2Header));
    // skins
    for i := 0 to header.num_skins - 1 do
      for j := 0 to 63 do
        skins[i][j] := ':';
    aStream.Write(skins, header.num_skins * 64);
    // texture coordinates
    for i := 0 to fg.TexCoords.Count - 1 do
    begin
      st[i].s := fg.TexCoords[i][0];
      st[i].t := -fg.TexCoords[i][1];
    end;
    aStream.Write(st, header.num_st * SizeOf(TMD2TexCoord));
    // triangles
    for i := 0 to header.num_tris - 1 do
    begin
      tri.index_xyz[2] := fg.VertexIndices[i * 3];
      tri.index_xyz[1] := fg.VertexIndices[i * 3 + 1];
      tri.index_xyz[0] := fg.VertexIndices[i * 3 + 2];
      tri.index_st[2] := i * 3;
      tri.index_st[1] := i * 3 + 1;
      tri.index_st[0] := i * 3 + 2;
      aStream.Write(tri, SizeOf(TMD2Triangle));
    end;
    // frames
    for i := 0 to header.num_frames - 1 do
    begin
      aStream.Write(FrameName, 16);
      for j := 0 to mo.MorphTargets[i div FFramesPerTarget].Vertices.Count - 1 do
      begin
        dep_004A21B4(vert.v, mo.MorphTargets[i div FFramesPerTarget].Vertices[j]);
        vert.index := j;
        aStream.Write(vert, SizeOf(TMD2FrameVertex));
      end;
    end;
    // vertex colors
    if mo.Colors.Count = mo.Vertices.Count then
      for i := 0 to mo.Colors.Count - 1 do
      begin
        dep_004A21A0(color, mo.Colors[i]);
        aStream.Write(color, SizeOf(TAffineVector));
      end;
  end;
end;

end.
