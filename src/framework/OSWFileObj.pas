unit OSWFileObj;

// Adapted from Marian Aldenhoevel's Wavefront OBJ reader for GLScene.
// The original contribution is distributed under the GLScene license.

interface

uses Classes, SysUtils, OSWApplicationFileIO, OSWVectorFileObjects, OSWGeometry,
  OSWVectorLists, OSWState;

type
  TOSWOBJVectorFile = class(TVectorFile) // @size $2C
  private
    FSourceStream: TStream; // @offset $14
    FBuffer: AnsiString; // @offset $18
    FLine: AnsiString; // @offset $1C
    FLineNo: Integer; // @offset $20
    FEof: Boolean; // @offset $24
    FBufPos: Integer; // @offset $28
    procedure ReadLine; // @addr $559384
    procedure Error(const Msg: AnsiString); // @addr $5594B8
    procedure CalcMissingOBJNormals(Mesh: TMeshObject); // @addr $5596D4
  public
    class function Capabilities: TDataFileCapabilities; override; // @addr $5594DC @slot $10
    procedure LoadFromStream(AStream: TStream); override; // @addr $55A0EC @slot $20
    procedure SaveToStream(AStream: TStream); override; // @addr $55B028 @slot $28
  end;

  EGLOBJFileError = class(Exception) // @size $10
  private
    FLineNo: Integer; // @offset $0C
  end;

  TOSWMTLFile = class(TStringList) // @size $30
  public
    procedure Prepare; // @addr $55B0CC
    function MaterialStringProperty(const MaterialName, PropertyName: AnsiString): AnsiString; // @addr $55B1A8
    function MaterialVectorProperty(const MaterialName, PropertyName: AnsiString;
      const DefaultValue: TVector): TVector; // @addr $55B2FC @ida "void __userpurge $name(void *Self@<eax>, char *MaterialName@<edx>, char *PropertyName@<ecx>, float *DefaultValue@<^4>, float *Result@<^0>);"
  end;

function StreamEOF(S: TStream): Boolean; // @addr $558A94
function Rest(const s: AnsiString; Count: integer): AnsiString; // @addr $558ABC
function NextToken(var s: AnsiString; delimiter: Char): AnsiString; // @addr $558AE0

implementation

// @unit-initialization $55B430
// @unit-finalization $55B400

uses OSWVectorTypes, OSWUtils, OSWOpenGL, OSWXOpenGL, OSWTexture, OSWMeshUtils;

const
  BufSize = 10240;
  LineLen = 100;
  GL_TRIANGLE_STRIP = 5;
  GL_POLYGON = 9;

{ @routine $558A94 StreamEOF }
function StreamEOF(S: TStream): Boolean;
begin
  Result := (S.Position >= S.Size);
end;
{ @end $558A94 }

{ @routine $558ABC Rest }
function Rest(const s: AnsiString; Count: integer): AnsiString;
{ Return the right part of s starting with s[Count]. }
begin
  Result := copy(s, Count, Length(s) - Count + 1);
end;
{ @end $558ABC }

{ @routine $558AE0 NextToken }
function NextToken(var s: AnsiString; delimiter: Char): AnsiString;
{ Return the next Delimiter-delimited Token from the string and
  remove it from s }
var
  p: Integer;
begin
  p := Pos(Delimiter, s);
  if p = 0 then
  begin
    Result := s;
    s := '';
  end
  else
  begin
    Result := copy(s, 1, p - 1);
    s := TrimLeft(Rest(s, p + 1));
  end;
end;
{ @end $558AE0 }

{ - based on TFGVertexNormalTexIndexList (GLVectorFileObjects.pas)
  - supports polygons with missing normals and texture coordinates. Pass -1 to Add for the index of a missing object.
  - Polygons are defined by counting off the number of vertices added to the
    PolygonVertices-property. So a PolygonVertices-List of

      [3,4,6]

    says "Vertex indices 0,1 and 2 make up a triangle, 3,4,5 and 6 a quad and
    7,8,9,10,11 and 12 a hexagon".

}

type
  TOBJFGMode = (objfgmmPolygons, objfgmmTriangleStrip); // @size $01

  TOBJFGVertexNormalTexIndexList = class(TFGVertexNormalTexIndexList) // @size $40
  private
    FMode: TOBJFGMode; // @offset $2C
    FName: AnsiString; // @offset $30
    FPolygonVertices: TIntegerList; // @offset $34
    FCurrentVertexCount: Integer; // @offset $38
    FShowNormals: Boolean; // @offset $3C
    procedure PolygonComplete; // @addr $558D44
    procedure SetMode(AMode: TOBJFGMode); // @addr $558D5C
  public
    constructor CreateOwned(AOwner: TFaceGroups); override; // @addr $558CBC @slot $40
    destructor Destroy; override; // @addr $558CF8
    procedure Add(VertexIdx, NormalIdx, TexCoordIdx: Integer); // @addr $558D28
    procedure BuildList(var RCI: TRenderContextInfo); override; // @addr $559004 @slot $44
    procedure AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList); override; // @addr $559078 @slot $48
    function TriangleCount: Integer; override; // @addr $5592D4 @slot $4C
    property Mode: TOBJFGMode read FMode write SetMode;
    property Name: AnsiString read FName write FName;
    property PolygonVertices: TIntegerList read FPolygonVertices;
  end;

{ @routine $558CBC TOBJFGVertexNormalTexIndexList_CreateOwned }
constructor TOBJFGVertexNormalTexIndexList.CreateOwned(aOwner: TFaceGroups);
begin
  inherited CreateOwned(aOwner);
  FMode := objfgmmTriangleStrip;
end;
{ @end $558CBC }

{ @routine $558CF8 TOBJFGVertexNormalTexIndexList_Destroy }
destructor TOBJFGVertexNormalTexIndexList.Destroy;
begin
  FPolygonVertices.Free;
  inherited Destroy;
end;
{ @end $558CF8 }

{ @routine $558D28 TOBJFGVertexNormalTexIndexList_Add }
procedure TOBJFGVertexNormalTexIndexList.Add(VertexIdx, NormalIdx, TexCoordIdx: Integer);
begin
  inherited Add(VertexIdx, NormalIdx, TexCoordIdx);
  inc(FCurrentVertexCount);
end;
{ @end $558D28 }

{ @routine $558D44 TOBJFGVertexNormalTexIndexList_PolygonComplete }
procedure TOBJFGVertexNormalTexIndexList.PolygonComplete;
begin
  FPolygonVertices.Add(FCurrentVertexCount);
  FCurrentVertexCount := 0;
end;
{ @end $558D44 }

{ @routine $558D5C TOBJFGVertexNormalTexIndexList_SetMode }
procedure TOBJFGVertexNormalTexIndexList.SetMode(aMode: TOBJFGMode);
begin
  if aMode = FMode then
    exit;
  FMode := aMode;
  if FMode = objfgmmPolygons then
    FPolygonVertices := TIntegerList.Create
  else
  begin
    FPolygonVertices.Free;
    FPolygonVertices := nil;
  end;
end;
{ @end $558D5C }

{ @routine $559004 TOBJFGVertexNormalTexIndexList_BuildList }
procedure TOBJFGVertexNormalTexIndexList.BuildList(var RCI: TRenderContextInfo);
var
  VertexPool: PAffineVectorArray;
  NormalPool: PAffineVectorArray;
  TexCoordPool: PAffineVectorArray;

  // @nested $558D90 BuildPolygons
  procedure BuildPolygons; // @addr $558D90
  var
    Polygon, Index, j, idx: Integer;
    N: TAffineVector;
  begin
    { Build it. Ignoring texture-coordinates and normals that are missing. }
    Index := 0; { Current index into the Index-Lists. }
    { For every Polygon }
    for Polygon := 0 to FPolygonVertices.Count - 1 do
    begin
      glBegin(GL_POLYGON);
      { For every Vertex in the current Polygon }
      for j := 0 to FPolygonVertices[Polygon] - 1 do
      begin
        idx := NormalIndices.Data^[Index];
        if idx >= 0 then
          glNormal3fv(@NormalPool^[idx]);

        if Assigned(TexCoordPool) then
        begin
          idx := TexCoordIndices.Data^[Index];
          if idx >= 0 then
            glTexCoord2fv(@TexCoordPool^[idx]);
        end;

        glVertex3fv(@VertexPool^[VertexIndices.Data^[Index]]);
        Index := Index + 1;
      end;
      glEnd;
    end;

    { Draw the normals when debugging is enabled. }
    if FShowNormals then
    begin
      Index := 0;
      for Polygon := 0 to FPolygonVertices.Count - 1 do
      begin
        { For every Vertex in the current Polygon }
        for j := 0 to FPolygonVertices[Polygon] - 1 do
        begin
          idx := NormalIndices.Data^[Index];
          if idx <> -1 then
          begin
            glBegin(GL_LINES);
            glVertex3fv(@VertexPool^[VertexIndices.Data^[Index]]);
            N := VectorAdd(VertexPool^[VertexIndices.Data^[Index]], VectorScale(NormalPool^[idx], 0.1));
            glVertex3fv(@N);
            glEnd;
          end;
          Index := Index + 1;
        end;
      end;
    end;
  end;

  // @nested $558F58 BuildTriangleStrip
  procedure BuildTriangleStrip; // @addr $558F58

  var
    Index, idx: Integer;
  begin
    { Build it. Ignoring texture-coordinates and normals that are missing. }
    glBegin(GL_TRIANGLE_STRIP);
    for Index := 0 to VertexIndices.Count - 1 do
    begin
      idx := NormalIndices.Data^[Index];
      if idx <> -1 then
        glNormal3fv(@NormalPool^[idx]);

      if Assigned(TexCoordPool) then
      begin
        idx := TexCoordIndices.Data^[Index];
        if idx <> -1 then
          xglTexCoord2fv(@TexCoordPool^[idx]);
      end;

      glVertex3fv(@VertexPool^[VertexIndices.Data^[Index]]);
    end;
    glEnd;
  end;

begin

  { Shorthand notations. }
  VertexPool := Owner.OwnerMesh.Vertices.Data;
  NormalPool := Owner.OwnerMesh.Normals.Data;
  if TexCoordIndices.Count = 0 then
    TexCoordPool := nil
  else
    TexCoordPool := Owner.OwnerMesh.TexCoords.Data;

  case FMode of
    objfgmmPolygons: BuildPolygons;
    objfgmmTriangleStrip: BuildTriangleStrip;
  end;
end;
{ @end $559004 }

{ @routine $559078 TOBJFGVertexNormalTexIndexList_AddToTriangles }
procedure TOBJFGVertexNormalTexIndexList.AddToTriangles(AList, ATexCoords, ANormals: TAffineVectorList);
var
  i, j, n, n0: Integer;
  vertexList, texCoordList, normalsList: TAffineVectorList;
begin
  vertexList := Owner.OwnerMesh.Vertices;
  texCoordList := Owner.OwnerMesh.TexCoords;
  normalsList := Owner.OwnerMesh.Normals;
  case FMode of
    objfgmmPolygons:
      begin
        n := 0;
        for i := 0 to FPolygonVertices.Count - 1 do
        begin
          n0 := n;
          for j := 0 to FPolygonVertices[i] - 1 do
          begin
            if j > 1 then
            begin
              aList.Add(vertexList[VertexIndices[n0]],
                vertexList[VertexIndices[n - 1]],
                vertexList[VertexIndices[n]]);
              if Assigned(aTexCoords) then
              begin
                if texCoordList.Count > 0 then
                  aTexCoords.Add(texCoordList[VertexIndices[n0]],
                    texCoordList[VertexIndices[n - 1]],
                    texCoordList[VertexIndices[n]])
                else
                  aTexCoords.AddNulls(3);
              end;
              if Assigned(aNormals) then
              begin
                if normalsList.Count > 0 then
                  aNormals.Add(normalsList[VertexIndices[n0]],
                    normalsList[VertexIndices[n - 1]],
                    normalsList[VertexIndices[n]])
                else
                  aNormals.AddNulls(3);
              end;
            end;
            Inc(n);
          end;
        end;
      end;
    objfgmmTriangleStrip:
      begin
        ConvertStripToList(vertexList, VertexIndices, aList);
        n := (VertexIndices.Count - 2) * 3;
        if Assigned(aTexCoords) then
        begin
          if texCoordList.Count > 0 then
            ConvertStripToList(texCoordList, VertexIndices, aTexCoords)
          else
            aTexCoords.AddNulls(n);
        end;
        if Assigned(aNormals) then
        begin
          if normalsList.Count > 0 then
            ConvertStripToList(normalsList, VertexIndices, aNormals)
          else
            aNormals.AddNulls(n);
        end;
      end;
  end;
end;
{ @end $559078 }

{ @routine $5592D4 TOBJFGVertexNormalTexIndexList_TriangleCount }
function TOBJFGVertexNormalTexIndexList.TriangleCount: Integer;
var
  i: Integer;
begin
  case FMode of
    objfgmmPolygons:
      begin
        Result := 0;
        for i := 0 to FPolygonVertices.Count - 1 do
        begin
          Result := Result + FPolygonVertices[i] - 2;
        end;
      end;
    objfgmmTriangleStrip:
      begin
        Result := VertexIndices.Count - 2;
        if Result < 0 then
          Result := 0;
      end;
  else
    Result := 0;
  end;
end;
{ @end $5592D4 }

{ @routine $559384 TOSWOBJVectorFile_ReadLine }
procedure TOSWOBJVectorFile.ReadLine;
var
  j: Integer;
  Ch: AnsiChar;

  // @nested $559324 FillBuffer
  procedure FillBuffer; // @addr $559324
  var
    Remaining: Int64;
    l: Integer;
  begin
    Remaining := FSourceStream.Size - FSourceStream.Position;
    if Remaining > BufSize then
      l := BufSize
    else if Remaining > 0 then
      l := Integer(Remaining)
    else
      l := 0;
    SetLength(FBuffer, l);
    if l > 0 then
      FSourceStream.Read(FBuffer[1], l);
    FBufPos := 1;
  end;

begin
  Inc(FLineNo);

  if FBufPos < 1 then
    FillBuffer;

  j := 1;
  while True do
  begin
    if FBufPos > Length(FBuffer) then
    begin
      if StreamEof(FSourceStream) then
      begin
        FEof := True;
        break;
      end
      else
        FillBuffer
    end
    else
    begin
      case FBuffer[FBufPos] of
        #10, #13:
          begin
            Inc(FBufPos);
            if FBufPos > Length(FBuffer) then
              if StreamEof(FSourceStream) then
                break
              else
                FillBuffer;
            if (FBuffer[FBufPos] = #10) or (FBuffer[FBufPos] = #13) then
              Inc(FBufPos);
            break;
          end;
      else
        if j > Length(FLine) then
          SetLength(FLine, Length(FLine) + LineLen);
        Ch := FBuffer[FBufPos];
        if Ch = #9 then
          FLine[j] := #32
        else
          FLine[j] := Ch;
        Inc(FBufPos);
        Inc(j);
      end;
    end;
  end;

  SetLength(FLine, j - 1);
end;
{ @end $559384 }

{ @routine $5594B8 TOSWOBJVectorFile_Error }
procedure TOSWOBJVectorFile.Error(const msg: AnsiString);
var
  E: EGLOBJFileError;
begin
  E := EGLOBJFileError.Create(Msg);
  E.FLineNo := FLineNo;
  raise E;
end;
{ @end $5594B8 }

{ @routine $5594DC TOSWOBJVectorFile_Capabilities }
class function TOSWOBJVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;
{ @end $5594DC }

{ @routine $5596D4 TOSWOBJVectorFile_CalcMissingOBJNormals }
procedure TOSWOBJVectorFile.CalcMissingOBJNormals(mesh: TMeshObject);
var
  vertexPool: PAffineVectorArray;
  n: TAffineVector;
  p: array[1..3] of PAffineVector;
  face, index: Integer;
  fg: TOBJFGVertexNormalTexIndexList;

  // @nested $5594E8 DoCalcNormal
  procedure DoCalcNormal; // @addr $5594E8
  var
    idx: Integer;
  begin
    idx := TOBJFGVertexNormalTexIndexList(Mesh.FaceGroups[Face]).NormalIndices.Data^[Index];
    if idx < 0 then
    begin
      n := CalcPlaneNormal(p[1]^, p[2]^, p[3]^);
      idx := Mesh.Normals.Add(n);
      TOBJFGVertexNormalTexIndexList(Mesh.FaceGroups[Face]).NormalIndices.Data^[Index] := idx;
    end;
  end;

  // @nested $559588 CalcForPolygons
  procedure CalcForPolygons; // @addr $559588
  var
    polygon, firstVertexIndex, j: Integer;
  begin
    with FG do
    begin
      { Walk the polygons and calculate normals for those vertices that
        are missing. }
      Index := 0; { Current index into the Index-List of this Facegroup. }

      { For every Polygon }
      for Polygon := 0 to FPolygonVertices.Count - 1 do
      begin
        { Init }
        FirstVertexIndex := Index;
        FillChar(p, SizeOf(p), 0);
        { Last Vertex in this polygon }
        p[2] := @VertexPool^[VertexIndices.Data^[Index + FPolygonVertices[Polygon] - 1]];
        { First Vertex in this polygon }
        p[3] := @VertexPool^[VertexIndices.Data^[Index]];
        { For every Vertex in the current Polygon but the last. }
        for j := 0 to FPolygonVertices[Polygon] - 2 do
        begin
          Move(p[2], p[1], 2 * SizeOf(PAffineVector));
          p[3] := @VertexPool^[VertexIndices.Data^[Index + 1]];
          DoCalcNormal;
          Inc(Index);
        end;

        { For the last vertex use the first as partner to span the plane. }
        Move(p[2], p[1], 2 * SizeOf(PAffineVector));
        p[3] := @VertexPool^[VertexIndices.Data^[FirstVertexIndex]];
        DoCalcNormal;
        inc(Index);
      end; { of for FPolygonVertices }
    end; { of with Facegroup }
  end;

  // @nested $5596D0 CalcForTriangleStrip
  procedure CalcForTriangleStrip; // @addr $5596D0
  begin
  end;

begin
  { Shorthand notations. }
  VertexPool := Mesh.Vertices.Data;

  for Face := 0 to Mesh.FaceGroups.Count - 1 do
  begin
    FG := TOBJFGVertexNormalTexIndexList(Mesh.FaceGroups[Face]);
    case FG.Mode of
      objfgmmPolygons: CalcForPolygons;
      objfgmmTriangleStrip: CalcForTriangleStrip;
    end;
  end;
end;
{ @end $5596D4 }

{ @routine $55A0EC TOSWOBJVectorFile_LoadFromStream }
procedure TOSWOBJVectorFile.LoadFromStream(aStream: TStream);
var
  hv: TVector4f;
  av: TAffineVector;
  mesh: TMeshObject;
  faceGroup: TOBJFGVertexNormalTexIndexList;
  faceGroupNames: TStringList;

  // @nested $559738 ReadHomogeneousVector
  procedure ReadHomogeneousVector; // @addr $559738
    { Read a vector with a maximum of 4 elements from the current line. }
  var
    i, c: Integer;
    f: AnsiString;
  begin
    FillChar(hv, SizeOf(hv), 0);
    i := 0;
    while (FLine <> '') and (i < 4) do
    begin
      f := NextToken(FLine, ' ');
      Val(f, hv[i], c);
      if c <> 0 then
        Error(Format('''%s'' is not a valid floating-point constant.', [f]));
      Inc(i);
    end;
  end;

  // @nested $559830 ReadAffineVector
  procedure ReadAffineVector; // @addr $559830
    { Read a vector with a maximum of 3 elements from the current line. }
  var
    i, c: integer;
    f: AnsiString;
  begin
    FillChar(av, SizeOf(av), 0);
    i := 0;
    while (FLine <> '') and (i < 3) do
    begin
      f := NextToken(FLine, ' ');
      Val(f, av[i], c);
      if c <> 0 then
        Error(Format('''%s'' is not a valid floating-point constant.', [f]));
      inc(i);
    end;
  end;

  // @nested $559928 SetCurrentFaceGroup
  procedure SetCurrentFaceGroup(aName: AnsiString; const matlName: AnsiString); // @addr $559928
  var
    i: Integer;
  begin
    i := faceGroupNames.IndexOf(aName);
    if i >= 0 then
    begin
      faceGroup := TOBJFGVertexNormalTexIndexList(faceGroupNames.Objects[i]);
      if faceGroup.MaterialName <> matlName then
      begin
        aName := aName + '-' + matlName;
        i := faceGroupNames.IndexOf(aName);
        if i >= 0 then
        begin
          faceGroup := TOBJFGVertexNormalTexIndexList(faceGroupNames.Objects[i]);
          if faceGroup.MaterialName <> matlName then
            faceGroup := nil;
        end;
      end;
    end;

    if (faceGroup = nil) or (faceGroup.Name <> aName)
      or (faceGroup.PolygonVertices.Count > 0)
      or (faceGroup.MaterialName <> matlName) then
    begin
      faceGroup := TOBJFGVertexNormalTexIndexList.CreateOwned(Mesh.FaceGroups);
      faceGroup.FName := aName;
      faceGroup.Mode := objfgmmPolygons;
      faceGroup.MaterialName := matlName;
      faceGroupNames.AddObject(aName, faceGroup);
    end;
  end;

  // @nested $559AF0 AddFaceVertex
  procedure AddFaceVertex(faceVertices: AnsiString); // @addr $559AF0
  var
    Token: AnsiString;

    // @nested $559A74 GetIndex
    function GetIndex(Count: Integer): Integer; // @addr $559A74
    begin
      Token := NextToken(FaceVertices, '/');
      Result := StrToIntDef(Token, 0);
      if Result = 0 then
        Result := -1
      else if Result < 0 then
      begin
        { Relative, make absolute. "-1" means last, "-2" second last. }
        Result := Count + Result
      end
      else
      begin
        { Absolute, correct for zero-base. }
        Dec(Result);
      end;
    end;

  var
    vIdx, tIdx, nIdx: Integer;
  begin
    vIdx := GetIndex(mesh.Vertices.Count);
    tIdx := GetIndex(mesh.TexCoords.Count);
    nIdx := GetIndex(mesh.Normals.Count);

    faceGroup.Add(vIdx, nIdx, tIdx);
  end;

  // @nested $559B8C ReadFace
  procedure ReadFace(const curMtlName: AnsiString); // @addr $559B8C
  var
    faceVertices: AnsiString;
  begin
    if FLine <> '' then
    begin
      if not Assigned(FaceGroup) then
        SetCurrentFaceGroup('', curMtlName);
      try
        while FLine <> '' do
        begin
          faceVertices := NextToken(FLine, ' ');
          AddFaceVertex(faceVertices);
        end;
      finally
        FaceGroup.PolygonComplete;
      end;
    end;
  end;

  // @nested $559C44 ReadTriangleStripContinued
  procedure ReadTriangleStripContinued; // @addr $559C44
  var
    faceVertices: AnsiString;
  begin
    if faceGroup = nil then
      Error('q-line without preceding t-line.');
    while FLine <> '' do
    begin
      FaceVertices := NextToken(FLine, ' ');
      AddFaceVertex(FaceVertices);
    end;
  end;

  // @nested $559CE8 ReadTriangleStrip
  procedure ReadTriangleStrip; // @addr $559CE8
  begin
    { Start a new Facegroup, mode=triangle strip }
    faceGroup := TOBJFGVertexNormalTexIndexList.CreateOwned(Mesh.FaceGroups);
    faceGroup.Mode := objfgmmTriangleStrip;
    { The rest is the same as for continuation of a strip. }
    ReadTriangleStripContinued;
  end;

  // @nested $559D20 GetOrAllocateMaterial
  function GetOrAllocateMaterial(const libName, matName: AnsiString): AnsiString; // @addr $559D20
  var
    fs: TStream;
    objMtl: TOSWMTLFile;
    matLib: TOSWMaterialLibrary;
    libMat: TOSWLibMaterial;
    texName: AnsiString;
  begin
    if GetOwner is TOSWBaseMesh then
    begin

      matLib := TOSWBaseMesh(GetOwner).MaterialLibrary;
      if Assigned(matLib) then
      begin
        Result := matName;
        libMat := matLib.Materials.GetLibMaterialByName(matName);
        if not Assigned(libMat) then
        begin

          libMat := matLib.Materials.Add;
          libMat.SetName(matName);
          try
            fs := CreateFileStream(libName, fmOpenRead or fmShareDenyNone, False);
          except
            fs := nil;
          end;
          if Assigned(fs) then
          begin
            objMtl := TOSWMTLFile.Create;
            try
              objMtl.LoadFromStream(fs);
              objMtl.Prepare;

              with libMat.Material.FrontProperties do
              begin
                Ambient.SetColorVector(objMtl.MaterialVectorProperty(matName, 'Ka', OSWTexture.clrGray20));
                Diffuse.SetColorVector(objMtl.MaterialVectorProperty(matName, 'Kd', OSWTexture.clrGray80));
                Diffuse.SetColorComponent(3, OSWUtils.StrToFloatDef(objMtl.MaterialStringProperty(matName, 'd'), 1));
                if Diffuse.Channels[3] < 1 then
                  libMat.Material.BlendingMode := bmTransparency;
                case StrToIntDef(objMtl.MaterialStringProperty(matName, 'illum'), 1) of
                  0:
                    begin // non-lit material
                      libMat.Material.MaterialOptions := [moNoLighting];
                    end;
                  1: ;
                  2:
                    begin // specular material
                      Specular.SetColorVector(objMtl.MaterialVectorProperty(matName, 'Ks', clrTransparent));
                    end;
                else

                  libMat.Material.MaterialOptions := [moNoLighting];
                  Diffuse.SetColorVector(OSWTexture.clrGray80);
                end;
                SetShininess(StrToIntDef(objMtl.MaterialStringProperty(matName, 'Ns'), 1));
              end;

              texName := objMtl.MaterialStringProperty(matName, 'map_Kd');
              if texName <> '' then
              begin
                try
                  with libMat.Material.GetTexture do
                  begin
                    Image.LoadFromFile(texName);
                    SetDisabled(False);
                    SetTextureMode(tmModulate);
                  end;
                except
                  on E: ETexture do
                  begin
                    if not Owner.IgnoreMissingTextures then
                      raise;
                  end;
                end;
              end;
            finally
              objMtl.Free;
              fs.Free;
            end;
          end;
        end
        else
          Result := matName;
      end
      else
        Result := '';
    end;
  end;

var
  command, objMtlFileName, curMtlName: AnsiString;
begin

  FEof := False;
  FSourceStream := aStream;
  FLineNo := 0;
  objMtlFileName := '';
  curMtlName := '';

  mesh := TMeshObject.CreateOwned(Owner.GetMeshObjects);
  mesh.Mode := momFaceGroups;

  faceGroupNames := TStringList.Create;
  faceGroupNames.Duplicates := dupAccept;
  faceGroupNames.Sorted := True;
  try

    faceGroup := nil;

    while not FEof do
    begin
      ReadLine;
      if FLine = '' then
        Continue; { Skip blank line }
      if (FLine[1] in ['#', '$']) then
        Continue; { Skip comment and alternate comment }

      command := AnsiUpperCase(NextToken(FLine, ' '));

      if command = 'V' then
      begin
        ReadHomogeneousVector;
        Mesh.Vertices.Add(hv[0], hv[1], hv[2]);
      end
      else if command = 'VT' then
      begin
        ReadAffineVector;
        Mesh.TexCoords.Add(av[0], av[1], 0);
      end
      else if command = 'VN' then
      begin
        ReadAffineVector;
        Mesh.Normals.Add(av[0], av[1], av[2]);
      end
      else if command = 'VP' then
      begin
        { Parameter Space Vertex: Ignore }
      end
      else if command = 'G' then
      begin
        { Only the first name on the line, multiple groups not supported. }
        SetCurrentFaceGroup(NextToken(FLine, ' '), curMtlName);
      end
      else if command = 'F' then
      begin
        ReadFace(curMtlName);
      end
      else if command = 'O' then
      begin
        { Object Name:  Ignore }
      end
      else if command = 'MTLLIB' then
      begin
        objMtlFileName := NextToken(FLine, ' ');
      end
      else if command = 'USEMTL' then
      begin
        curMtlName := GetOrAllocateMaterial(objMtlFileName, NextToken(FLine, ' '));
        if faceGroup = nil then
          SetCurrentFaceGroup('', curMtlName)
        else
          SetCurrentFaceGroup(faceGroup.FName, curMtlName);
      end
      else if command = 'S' then
      begin
        { Smooth Group: Ignore }
      end
      else if command = 'T' then
      begin
        ReadTriangleStrip;
      end
      else if command = 'Q' then
      begin
        ReadTriangleStripContinued;
      end
      else
        Error('Unsupported Command ''' + command + '''');
    end;

    mesh.FaceGroups.SortByMaterial;

    CalcMissingOBJNormals(mesh);

  finally
    faceGroupNames.Free;
  end;
end;
{ @end $55A0EC }

{ @routine $55B028 TOSWOBJVectorFile_SaveToStream }
procedure TOSWOBJVectorFile.SaveToStream(aStream: TStream);
var
  Mesh: TMeshObject;
  OldDecimalSeparator: Char;

  // @nested $55A4F0 Write
  procedure Write(s: AnsiString); // @addr $55A4F0
  begin
    if s <> '' then
      aStream.Write(s[1], Length(s));
  end;

  // @nested $55A554 WriteLn
  procedure WriteLn(s: AnsiString); // @addr $55A554
  begin
    Write(s);
    Write(#13#10);
  end;

  // @nested $55A5BC WriteHeader
  procedure WriteHeader; // @addr $55A5BC
  begin
    WriteLn('# OBJ-File exported by One Small Engine');
    WriteLn('');
  end;

  // @nested $55A60C WriteVertices
  procedure WriteVertices; // @addr $55A60C
  var
    S: AnsiString;
    I: Integer;
  begin
    WriteLn(Format('# %d Vertices:', [Mesh.Vertices.Count]));
    with Mesh.Vertices do
      for I := 0 to Count - 1 do
      begin
        S := Format('v %g %g %g', [Data^[I][0], Data^[I][1], Data^[I][2]]);
        WriteLn(S);
      end;
    WriteLn('');
  end;

  // @nested $55A744 WriteNormals
  procedure WriteNormals; // @addr $55A744
  var
    S: AnsiString;
    I: Integer;
  begin
    WriteLn(Format('# %d Normals:', [Mesh.Normals.Count]));
    with Mesh.Normals do
      for I := 0 to Count - 1 do
      begin
        S := Format('vn %g %g %g', [Data^[I][0], Data^[I][1], Data^[I][2]]);
        WriteLn(S);
      end;
    WriteLn('');
  end;

  // @nested $55A87C WriteTexCoords
  procedure WriteTexCoords; // @addr $55A87C
  var
    S: AnsiString;
    I, J, N: Integer;
    FG: TFaceGroup;
  begin
    if Mesh.TexCoords.Count > 0 then
    begin
      WriteLn(Format('# %d Texture-Coordinates:', [Mesh.TexCoords.Count]));
      with Mesh.TexCoords do
        for I := 0 to Count - 1 do
        begin
          S := Format('vt %g %g', [Data^[I][0], Data^[I][1]]);
          WriteLn(S);
        end;
      WriteLn('');
    end
    else if Mesh.FaceGroups.Count > 0 then
    begin
      N := 0;
      for I := 0 to Mesh.FaceGroups.Count - 1 do
        if Mesh.FaceGroups[I] is TFGIndexTexCoordList then
          N := N + TFGIndexTexCoordList(Mesh.FaceGroups[I]).TexCoords.Count;
      WriteLn(Format('# %d Texture-Coordinates:', [N]));
      for I := 0 to Mesh.FaceGroups.Count - 1 do
      begin
        FG := Mesh.FaceGroups[I];
        if FG is TFGIndexTexCoordList then
          for J := 0 to TFGIndexTexCoordList(FG).TexCoords.Count - 1 do
          begin
            S := Format('vt %g %g', [TFGIndexTexCoordList(FG).TexCoords.Data^[J][0],
              TFGIndexTexCoordList(FG).TexCoords.Data^[J][1]]);
            WriteLn(S);
          end;
      end;
      WriteLn('');
    end;
  end;

  // @nested $55AB14 WriteOBJFaceGroup
  procedure WriteOBJFaceGroup(aFaceGroup: TOBJFGVertexNormalTexIndexList); // @addr $55AB14
  var
    vIdx, nIdx, tIdx: integer;
    i, Index, Polygon: integer;
    Line, t: AnsiString;
  begin
    with aFaceGroup do
    begin
      if Name = '' then
        WriteLn('g')
      else
        WriteLn('g ' + Name);
      Index := 0;
      for Polygon := 0 to PolygonVertices.Count - 1 do
      begin
        Line := 'f ';
        for i := 1 to PolygonVertices[Polygon] do
        begin
          vIdx := VertexIndices[Index] + 1;
          nIdx := NormalIndices[Index] + 1;
          tIdx := TexCoordIndices[Index] + 1;
          t := IntToStr(vIdx) + '/';
          if tIdx = -1 then
            t := t + '/'
          else
            t := t + IntToStr(tIdx) + '/';
          if nIdx = -1 then
            t := t + '/'
          else
            t := t + IntToStr(nIdx) + '/';
          Line := Line + Copy(t, 1, length(t) - 1) + ' ';
          inc(Index);
        end;
        Writeln(Line);
      end;
    end;
    Writeln('');
  end;

  // @nested $55AD30 WriteIndexTexCoordList
  procedure WriteIndexTexCoordList(fg: TFGIndexTexCoordList); // @addr $55AD30
  var
    i, n: Integer;
  begin
    case fg.Mode of
      fgmmTriangles:
        begin
          WriteLn('g');
          n := fg.VertexIndices.Count - 3;
          i := 0;
          while i <= n do
          begin
            Writeln(Format('f %d/%0:d %d/%1:d %d/%2:d',
              [fg.VertexIndices[i] + 1,
              fg.VertexIndices[i + 1] + 1,
                fg.VertexIndices[i + 2] + 1]));
            Inc(i, 3);
          end;
        end;
      fgmmTriangleFan:
        begin
          WriteLn('g');
          Write('f ');
          n := fg.VertexIndices.Count - 1;
          i := 0;
          while i <= n do
          begin
            if i < n then
              Write(Format('%d/%0:d ', [fg.VertexIndices[i] + 1]))
            else
              Writeln(Format('%d/%0:d', [fg.VertexIndices[i] + 1]));
            Inc(i);
          end;
        end;
      fgmmTriangleStrip:
        begin
          WriteLn('g');
          n := fg.VertexIndices.Count - 3;
          i := 0;
          while i <= n do
          begin
            Writeln(Format('f %d/%0:d %d/%1:d %d/%2:d',
              [fg.VertexIndices[i] + 1,
              fg.VertexIndices[i + 1] + 1,
                fg.VertexIndices[i + 2] + 1]));

            Inc(i);
          end;
        end;
    end;
  end;

  // @nested $55AFB4 WriteFaceGroups
  procedure WriteFaceGroups; // @addr $55AFB4
  var
    I: Integer;
    FG: TFaceGroup;
  begin
    for I := 0 to Mesh.FaceGroups.Count - 1 do
    begin
      FG := Mesh.FaceGroups[I];
      if FG is TOBJFGVertexNormalTexIndexList then
        WriteOBJFaceGroup(TOBJFGVertexNormalTexIndexList(FG))
      else if FG is TFGIndexTexCoordList then
        WriteIndexTexCoordList(TFGIndexTexCoordList(FG));
    end;
  end;

begin

  OldDecimalSeparator := DecimalSeparator;
  DecimalSeparator := '.';
  try
    WriteHeader;
    if Owner.GetMeshObjects.Count > 0 then
    begin
      Mesh := Owner.GetMeshObjects[0];
      WriteVertices;
      WriteNormals;
      WriteTexCoords;
      WriteFaceGroups;
    end;
  finally
    DecimalSeparator := OldDecimalSeparator;
  end;
end;
{ @end $55B028 }

{ @routine $55B0CC TOSWMTLFile_Prepare }
procedure TOSWMTLFile.Prepare;
var
  i: Integer;
  buf: AnsiString;
begin

  for i := Count - 1 downto 0 do
  begin
    buf := UpperCase(Trim(Strings[i]));
    if (buf = '') or (buf[1] in ['#', '$']) then
      Delete(i)
    else
    begin
      Strings[i] := StringReplace(buf, #9, #32, [rfIgnoreCase]);
    end;
  end;
end;
{ @end $55B0CC }

{ @routine $55B1A8 TOSWMTLFile_MaterialStringProperty }
function TOSWMTLFile.MaterialStringProperty(const materialName, propertyName: AnsiString): AnsiString;
var
  i, n: Integer;
  buf, line: AnsiString;
begin
  buf := 'NEWMTL ' + UpperCase(materialName);
  i := IndexOf(buf);
  if i >= 0 then
  begin
    buf := UpperCase(propertyName) + ' ';
    n := Length(buf);
    Inc(i);
    while i < Count do
    begin
      line := Strings[i];
      if Copy(line, 1, 7) = 'NEWMTL ' then
        Break;
      if Copy(line, 1, n) = buf then
      begin
        Result := Copy(Strings[i], n + 1, MaxInt);
        Exit;
      end;
      Inc(i);
    end;
  end;
  Result := '';
end;
{ @end $55B1A8 }

{ @routine $55B2FC TOSWMTLFile_MaterialVectorProperty }
function TOSWMTLFile.MaterialVectorProperty(const materialName, propertyName: AnsiString;
  const defaultValue: TVector): TVector;
var
  i: Integer;
  sl: TStringList;
begin
  sl := TStringList.Create;
  try
    sl.CommaText := MaterialStringProperty(materialName, propertyName);
    if sl.Count > 0 then
    begin
      Result := NullHmgVector;
      for i := 0 to 3 do
        if sl.Count > i then
          Result[i] := OSWUtils.StrToFloatDef(sl[i], 0)
        else
          Break;
    end
    else
      Result := defaultValue;
  finally
    sl.Free;
  end;
end;
{ @end $55B2FC }

initialization
  RegisterVectorFileFormat('obj', 'WaveFront model file', TOSWOBJVectorFile);
  RegisterVectorFileFormat('objf', 'Stripe model file', TOSWOBJVectorFile);

finalization

end.
