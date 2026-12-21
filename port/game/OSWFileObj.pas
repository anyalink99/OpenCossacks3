unit OSWFileObj;
{$I oc3.inc}

{ The Wavefront OBJ vector file (unit OSWFileObj, 0x558A94..0x55B463): reader/writer of .obj and .objf meshes and
  the companion .mtl material file. Written from the disassembly of the game image; the decomp/ recovery sources of
  the OBJ loader (pascal-model-assets C3OBJModel, pascal-lwo-model C3OBJText) were used as the readable reference
  and every routine was checked against the binary (field offsets in the comments are the native ones).
  Numbers are parsed with the Delphi 7 Val algorithm (D7Val) so that the loaded vertices are bit-identical. }

interface

uses
  Classes, SysUtils, OSWVectorTypes, OSWVectorLists, OSWApplicationFileIO, OSWVectorFileObjects, OSWTexture;

type
  { companion material file (VMT 0x55897C, no fields) }
  TOSWMTLFile = class(TStringList)
  public
    procedure Prepare;                                                                          { 0x55B0CC }
    function MaterialStringProperty(const MaterialName, PropertyName: String): String;         { 0x55B1A8 }
    function MaterialVectorProperty(const MaterialName, PropertyName: String;
      const DefaultValue: TVector): TVector;                                                    { 0x55B2FC }
  end;

  { exception of the reader (VMT 0x558920): line number at +0C }
  EGLOBJFileError = class(Exception)
  public
    FLineNo: Integer;
    property LineNo: Integer read FLineNo;
  end;

  { the OBJ reader (VMT 0x558848, InstanceSize 0x2C) }
  TOSWOBJVectorFile = class(TVectorFile)
  private
    FSourceStream: TStream;                      { 14 }
    FBuffer: String;                             { 18 }
    FLine: String;                               { 1C }
    FLineNo: Integer;                            { 20 }
    FEof: Boolean;                               { 24 }
    FBufPos: Integer;                            { 28 }
  public
    procedure ReadLine;                                                 { 0x559384 }
    procedure Error(const Msg: String);                                 { 0x5594B8 }
    procedure CalcMissingOBJNormals(Mesh: TMeshObject);                 { 0x5596D4 }
    class function Capabilities: TDataFileCapabilities; override;       { 0x5594DC, slot 0x10 }
    procedure LoadFromStream(Stream: TStream); override;                { 0x55A0EC, slot 0x20 }
    procedure SaveToStream(Stream: TStream); override;                  { 0x55B028, slot 0x28 }
  end;

  TOBJFGMode = (objfgmmPolygons, objfgmmTriangleStrip);

  { face group of an OBJ mesh (VMT 0x558B8C, InstanceSize 0x40) }
  TOBJFGVertexNormalTexIndexList = class(TFGVertexNormalTexIndexList)
  private
    FObjMode: TOBJFGMode;                        { 2C  (FMode of the native class) }
    FName: String;                               { 30 }
    FPolygonVertices: TIntegerList;              { 34 }
    FCurrentVertexCount: Integer;                { 38 }
    FShowNormals: Boolean;                       { 3C }
  public
    constructor CreateOwned(AOwner: TFaceGroups); override;             { 0x558CBC, slot 0x40 }
    destructor Destroy; override;                                       { 0x558CF8 }
    procedure Add(VertexIdx, NormalIdx, TexCoordIdx: Integer);          { 0x558D28 }
    procedure PolygonComplete;                                          { 0x558D44 }
    procedure SetMode(AMode: TOBJFGMode);                               { 0x558D5C }
    procedure Sub_0050798C(var mrci: TRenderContextInfo); override;     { 0x559004, slot 0x44 BuildList }
    procedure Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList = nil;
      ANormals: TAffineVectorList = nil); override;                     { 0x559078, slot 0x48 AddToTriangles }
    function Sub_00506734: Integer; override;                           { 0x5592D4, slot 0x4C TriangleCount }
    property Mode: TOBJFGMode read FObjMode write SetMode;
    property Name: String read FName write FName;
    property PolygonVertices: TIntegerList read FPolygonVertices;
    property ShowNormals: Boolean read FShowNormals write FShowNormals;
  end;

function Sub_00558A94(S: TStream): Boolean;                                     { StreamEOF }
function Sub_00558ABC(const S: String; Count: Integer): String;                 { Rest }
function Sub_00558AE0(var S: String; Delimiter: AnsiChar): String;              { NextToken }

implementation

uses
  D7StrFloat, D7StrUtils, D7FloatStr,
  D7Val, OSWGeometry, OSWOpenGL, OSWXOpenGL, OSWMeshUtils, OSWUtils;

const
  BufSize = 10240;    { 0x2800 }
  LineLen = 100;

{ 0x558A94 }
function Sub_00558A94(S: TStream): Boolean;
begin
  Result := S.Position >= S.Size;
end;

{ 0x558ABC: the right part of S from S[Count] }
function Sub_00558ABC(const S: String; Count: Integer): String;
begin
  Result := Copy(S, Count, Length(S) - Count + 1);
end;

{ 0x558AE0: next Delimiter-separated token of S, removed from S }
function Sub_00558AE0(var S: String; Delimiter: AnsiChar): String;
var
  P: Integer;
begin
  P := Pos(String(Delimiter), S);
  if P = 0 then
  begin
    Result := S;
    S := '';
  end
  else
  begin
    Result := Copy(S, 1, P - 1);
    S := TrimLeft(Sub_00558ABC(S, P + 1));
  end;
end;

{ Val(S, Single, Code) of the original: the Delphi 7 extended parser, then rounded to Single }
procedure ValSingle(const S: String; var V: Single; var Code: Integer);
begin
  V := D7ValExt(S, Code);
end;

{ ------------------------------------------------------------------------------------------------------------ }
{ TOBJFGVertexNormalTexIndexList }

{ 0x558CBC }
constructor TOBJFGVertexNormalTexIndexList.CreateOwned(AOwner: TFaceGroups);
begin
  inherited CreateOwned(AOwner);
  FObjMode := objfgmmTriangleStrip;
end;

{ 0x558CF8 }
destructor TOBJFGVertexNormalTexIndexList.Destroy;
begin
  FPolygonVertices.Free;
  inherited Destroy;
end;

{ 0x558D28 }
procedure TOBJFGVertexNormalTexIndexList.Add(VertexIdx, NormalIdx, TexCoordIdx: Integer);
begin
  Sub_00507BE8(VertexIdx, NormalIdx, TexCoordIdx);
  Inc(FCurrentVertexCount);
end;

{ 0x558D44 (the Assert on the mode is compiled out in the game) }
procedure TOBJFGVertexNormalTexIndexList.PolygonComplete;
begin
  FPolygonVertices.Sub_004AA56C(FCurrentVertexCount);
  FCurrentVertexCount := 0;
end;

{ 0x558D5C }
procedure TOBJFGVertexNormalTexIndexList.SetMode(AMode: TOBJFGMode);
begin
  if AMode = FObjMode then
    Exit;
  FObjMode := AMode;
  if FObjMode = objfgmmPolygons then
    FPolygonVertices := TIntegerList.Create
  else
  begin
    FPolygonVertices.Free;
    FPolygonVertices := nil;
  end;
end;

{ 0x559004 BuildList, nested 0x558D90 BuildPolygons and 0x558F58 BuildTriangleStrip }
procedure TOBJFGVertexNormalTexIndexList.Sub_0050798C(var mrci: TRenderContextInfo);
var
  VertexPool: OSWVectorLists.PAffineVectorArray;
  NormalPool: OSWVectorLists.PAffineVectorArray;
  TexCoordPool: OSWVectorLists.PAffineVectorArray;

  procedure BuildPolygons;
  var
    Polygon, Index, J, Idx: Integer;
    N, T: TAffineVector;
  begin
    Index := 0;
    for Polygon := 0 to FPolygonVertices.Count - 1 do
    begin
      glBegin(GL_POLYGON);
      for J := 0 to FPolygonVertices.Sub_004AA618(Polygon) - 1 do
      begin
        Idx := FNormalIndices.List^[Index];
        if Idx >= 0 then
          glNormal3fv(@NormalPool^[Idx]);
        if Assigned(TexCoordPool) then
        begin
          Idx := FTexCoordIndices.List^[Index];
          if Idx >= 0 then
            glTexCoord2fv(@TexCoordPool^[Idx]);
        end;
        glVertex3fv(@VertexPool^[FVertexIndices.List^[Index]]);
        Inc(Index);
      end;
      glEnd;
    end;
    { visible normals (debug) }
    if FShowNormals then
    begin
      Index := 0;
      for Polygon := 0 to FPolygonVertices.Count - 1 do
      begin
        for J := 0 to FPolygonVertices.Sub_004AA618(Polygon) - 1 do
        begin
          Idx := FNormalIndices.List^[Index];
          if Idx <> -1 then
          begin
            glBegin(GL_LINES);
            glVertex3fv(@VertexPool^[FVertexIndices.List^[Index]]);
            Sub_004A368C(NormalPool^[Idx], 0.1, T);
            N := Sub_004A2338(VertexPool^[FVertexIndices.List^[Index]], T);
            glVertex3fv(@N);
            glEnd;
          end;
          Inc(Index);
        end;
      end;
    end;
  end;

  procedure BuildTriangleStrip;
  var
    Index, Idx: Integer;
  begin
    glBegin(GL_TRIANGLE_STRIP);
    for Index := 0 to FVertexIndices.Count - 1 do
    begin
      Idx := FNormalIndices.List^[Index];
      if Idx <> -1 then
        glNormal3fv(@NormalPool^[Idx]);
      if Assigned(TexCoordPool) then
      begin
        Idx := FTexCoordIndices.List^[Index];
        if Idx <> -1 then
          xglTexCoord2fv(@TexCoordPool^[Idx]);
      end;
      glVertex3fv(@VertexPool^[FVertexIndices.List^[Index]]);
    end;
    glEnd;
  end;

var
  Mesh: TMeshObject;
begin
  Mesh := TFaceGroups(FOwner).FOwner;
  VertexPool := Mesh.FVertices.List;
  NormalPool := Mesh.FNormals.List;
  if FTexCoordIndices.Count = 0 then
    TexCoordPool := nil
  else
    TexCoordPool := Mesh.FTexCoords.List;
  case FObjMode of
    objfgmmPolygons: BuildPolygons;
    objfgmmTriangleStrip: BuildTriangleStrip;
  end;
end;

{ 0x559078 AddToTriangles }
procedure TOBJFGVertexNormalTexIndexList.Sub_00507B94(AList: TAffineVectorList; ATexCoords: TAffineVectorList;
  ANormals: TAffineVectorList);
var
  I, J, N, N0: Integer;
  VertexList, TexCoordList, NormalsList: TAffineVectorList;
  Mesh: TMeshObject;
begin
  Mesh := TFaceGroups(FOwner).FOwner;
  VertexList := Mesh.FVertices;
  TexCoordList := Mesh.FTexCoords;
  NormalsList := Mesh.FNormals;
  case FObjMode of
    objfgmmPolygons:
      begin
        N := 0;
        for I := 0 to FPolygonVertices.Count - 1 do
        begin
          N0 := N;
          for J := 0 to FPolygonVertices.Sub_004AA618(I) - 1 do
          begin
            if J > 1 then
            begin
              AList.Sub_004A9C50(VertexList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N0)),
                VertexList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N - 1)),
                VertexList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N)));
              if Assigned(ATexCoords) then
              begin
                if TexCoordList.Count > 0 then
                  ATexCoords.Sub_004A9C50(TexCoordList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N0)),
                    TexCoordList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N - 1)),
                    TexCoordList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N)))
                else
                  ATexCoords.Sub_004A962C(3);
              end;
              if Assigned(ANormals) then
              begin
                if NormalsList.Count > 0 then
                  ANormals.Sub_004A9C50(NormalsList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N0)),
                    NormalsList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N - 1)),
                    NormalsList.Sub_004A9D98(FVertexIndices.Sub_004AA618(N)))
                else
                  ANormals.Sub_004A962C(3);
              end;
            end;
            Inc(N);
          end;
        end;
      end;
    objfgmmTriangleStrip:
      begin
        Sub_004F5024(VertexList, FVertexIndices, AList);
        N := (FVertexIndices.Count - 2) * 3;
        if Assigned(ATexCoords) then
        begin
          if TexCoordList.Count > 0 then
            Sub_004F5024(TexCoordList, FVertexIndices, ATexCoords)
          else
            ATexCoords.Sub_004A962C(N);
        end;
        if Assigned(ANormals) then
        begin
          if NormalsList.Count > 0 then
            Sub_004F5024(NormalsList, FVertexIndices, ANormals)
          else
            ANormals.Sub_004A962C(N);
        end;
      end;
  end;
end;

{ 0x5592D4 TriangleCount }
function TOBJFGVertexNormalTexIndexList.Sub_00506734: Integer;
var
  I: Integer;
begin
  case FObjMode of
    objfgmmPolygons:
      begin
        Result := 0;
        for I := 0 to FPolygonVertices.Count - 1 do
          Result := Result + FPolygonVertices.Sub_004AA618(I) - 2;
      end;
    objfgmmTriangleStrip:
      begin
        Result := FVertexIndices.Count - 2;
        if Result < 0 then
          Result := 0;
      end;
  else
    Result := 0;
  end;
end;

{ ------------------------------------------------------------------------------------------------------------ }
{ TOSWOBJVectorFile }

{ 0x559384, nested 0x559324 FillBuffer }
procedure TOSWOBJVectorFile.ReadLine;
var
  J: Integer;

  procedure FillBuffer;
  var
    L: Integer;
  begin
    L := Integer(FSourceStream.Size) - Integer(FSourceStream.Position);
    if L > BufSize then
      L := BufSize;
    SetLength(FBuffer, L);
    UniqueString(FBuffer);
    FSourceStream.Read(Pointer(FBuffer)^, L);
    FBufPos := 1;
  end;

begin
  Inc(FLineNo);
  if FBufPos < 1 then
    FillBuffer;
  J := 1;
  while True do
  begin
    if FBufPos > Length(FBuffer) then
    begin
      if Sub_00558A94(FSourceStream) then
      begin
        FEof := True;
        Break;
      end
      else
        FillBuffer;
    end
    else
    begin
      case FBuffer[FBufPos] of
        #10, #13:
          begin
            Inc(FBufPos);
            if FBufPos > Length(FBuffer) then
              if Sub_00558A94(FSourceStream) then
                Break
              else
                FillBuffer;
            if (FBuffer[FBufPos] = #10) or (FBuffer[FBufPos] = #13) then
              Inc(FBufPos);
            Break;
          end;
      else
        if J > Length(FLine) then
          SetLength(FLine, Length(FLine) + LineLen);
        if FBuffer[FBufPos] = #9 then
          FLine[J] := #32
        else
          FLine[J] := FBuffer[FBufPos];
        Inc(FBufPos);
        Inc(J);
      end;
    end;
  end;
  SetLength(FLine, J - 1);
end;

{ 0x5594B8 }
procedure TOSWOBJVectorFile.Error(const Msg: String);
var
  E: EGLOBJFileError;
begin
  E := EGLOBJFileError.Create(Msg);
  E.FLineNo := FLineNo;
  raise E;
end;

{ 0x5594DC }
class function TOSWOBJVectorFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead, dfcWrite];
end;

{ 0x5596D4, nested 0x5594E8 DoCalcNormal, 0x559588 CalcForPolygons, 0x5596D0 CalcForTriangleStrip (empty) }
procedure TOSWOBJVectorFile.CalcMissingOBJNormals(Mesh: TMeshObject);
var
  VertexPool: OSWVectorLists.PAffineVectorArray;
  N: TAffineVector;
  P: array[1..3] of OSWVectorLists.PAffineVector;
  Face, Index: Integer;
  FG: TOBJFGVertexNormalTexIndexList;

  procedure DoCalcNormal;
  var
    Idx: Integer;
    T: TAffineVector;
  begin
    Idx := TOBJFGVertexNormalTexIndexList(Mesh.FFaceGroups.Sub_00509074(Face)).FNormalIndices.List^[Index];
    if Idx < 0 then
    begin
      Sub_004A5654(P[1]^, P[2]^, P[3]^, T);
      N := T;
      Idx := Mesh.FNormals.Sub_004A9C10(N);
      TOBJFGVertexNormalTexIndexList(Mesh.FFaceGroups.Sub_00509074(Face)).FNormalIndices.List^[Index] := Idx;
    end;
  end;

  procedure CalcForPolygons;
  var
    Polygon, FirstVertexIndex, J: Integer;
  begin
    with FG do
    begin
      Index := 0;
      for Polygon := 0 to FPolygonVertices.Count - 1 do
      begin
        FirstVertexIndex := Index;
        FillChar(P, SizeOf(P), 0);
        P[2] := @VertexPool^[FVertexIndices.List^[Index + FPolygonVertices.Sub_004AA618(Polygon) - 1]];
        P[3] := @VertexPool^[FVertexIndices.List^[Index]];
        for J := 0 to FPolygonVertices.Sub_004AA618(Polygon) - 2 do
        begin
          Move(P[2], P[1], 2 * SizeOf(Pointer));
          P[3] := @VertexPool^[FVertexIndices.List^[Index + 1]];
          DoCalcNormal;
          Inc(Index);
        end;
        Move(P[2], P[1], 2 * SizeOf(Pointer));
        P[3] := @VertexPool^[FVertexIndices.List^[FirstVertexIndex]];
        DoCalcNormal;
        Inc(Index);
      end;
    end;
  end;

  procedure CalcForTriangleStrip;
  begin
  end;

begin
  VertexPool := Mesh.FVertices.List;
  for Face := 0 to Mesh.FFaceGroups.Count - 1 do
  begin
    FG := TOBJFGVertexNormalTexIndexList(Mesh.FFaceGroups.Sub_00509074(Face));
    case FG.FObjMode of
      objfgmmPolygons: CalcForPolygons;
      objfgmmTriangleStrip: CalcForTriangleStrip;
    end;
  end;
end;

{ 0x55A0EC; nested routines 0x559738 ReadHomogeneousVector, 0x559830 ReadAffineVector, 0x559928
  SetCurrentFaceGroup, 0x559AF0 AddFaceVertex (0x559A74 GetIndex), 0x559B8C ReadFace, 0x559C44
  ReadTriangleStripContinued, 0x559CE8 ReadTriangleStrip, 0x559D20 GetOrAllocateMaterial }
procedure TOSWOBJVectorFile.LoadFromStream(Stream: TStream);
var
  hv: TVector;
  av: TAffineVector;
  Mesh: TMeshObject;
  FaceGroup: TOBJFGVertexNormalTexIndexList;
  FaceGroupNames: TStringList;

  procedure ReadHomogeneousVector;
  var
    I, C: Integer;
    F: String;
  begin
    FillChar(hv, SizeOf(hv), 0);
    I := 0;
    while (FLine <> '') and (I < 4) do
    begin
      F := Sub_00558AE0(FLine, ' ');
      ValSingle(F, hv[I], C);
      if C <> 0 then
        Error(Format('''%s'' is not a valid floating-point constant.', [F]));
      Inc(I);
    end;
  end;

  procedure ReadAffineVector;
  var
    I, C: Integer;
    F: String;
  begin
    FillChar(av, SizeOf(av), 0);
    I := 0;
    while (FLine <> '') and (I < 3) do
    begin
      F := Sub_00558AE0(FLine, ' ');
      ValSingle(F, av[I], C);
      if C <> 0 then
        Error(Format('''%s'' is not a valid floating-point constant.', [F]));
      Inc(I);
    end;
  end;

  procedure SetCurrentFaceGroup(AName: String; const MatlName: String);
  var
    I: Integer;
  begin
    I := FaceGroupNames.IndexOf(AName);
    if I >= 0 then
    begin
      FaceGroup := TOBJFGVertexNormalTexIndexList(FaceGroupNames.Objects[I]);
      if FaceGroup.FMaterialName <> MatlName then
      begin
        AName := AName + '-' + MatlName;
        I := FaceGroupNames.IndexOf(AName);
        if I >= 0 then
        begin
          FaceGroup := TOBJFGVertexNormalTexIndexList(FaceGroupNames.Objects[I]);
          if FaceGroup.FMaterialName <> MatlName then
            FaceGroup := nil;
        end;
      end;
    end;
    if (FaceGroup = nil) or (FaceGroup.FName <> AName) or (FaceGroup.FPolygonVertices.Count > 0)
      or (FaceGroup.FMaterialName <> MatlName) then
    begin
      FaceGroup := TOBJFGVertexNormalTexIndexList.CreateOwned(Mesh.FFaceGroups);
      FaceGroup.FName := AName;
      FaceGroup.SetMode(objfgmmPolygons);
      FaceGroup.FMaterialName := MatlName;
      FaceGroupNames.AddObject(AName, FaceGroup);
    end;
  end;

  procedure AddFaceVertex(FaceVertices: String);
  var
    S: String;
    VIdx, TIdx, NIdx: Integer;

    function GetIndex(Count: Integer): Integer;
    begin
      S := Sub_00558AE0(FaceVertices, '/');
      Result := D7StrToIntDef(S, 0);
      if Result = 0 then
        Result := -1
      else if Result < 0 then
        Result := Count + Result
      else
        Dec(Result);
    end;

  begin
    VIdx := GetIndex(Mesh.FVertices.Count);
    TIdx := GetIndex(Mesh.FTexCoords.Count);
    NIdx := GetIndex(Mesh.FNormals.Count);
    FaceGroup.Add(VIdx, NIdx, TIdx);
  end;

  procedure ReadFace(const CurMtlName: String);
  var
    FaceVertices: String;
  begin
    if FLine <> '' then
    begin
      if not Assigned(FaceGroup) then
        SetCurrentFaceGroup('', CurMtlName);
      try
        while FLine <> '' do
        begin
          FaceVertices := Sub_00558AE0(FLine, ' ');
          AddFaceVertex(FaceVertices);
        end;
      finally
        FaceGroup.PolygonComplete;
      end;
    end;
  end;

  procedure ReadTriangleStripContinued;
  var
    FaceVertices: String;
  begin
    if FaceGroup = nil then
      Error('q-line without preceding t-line.');
    while FLine <> '' do
    begin
      FaceVertices := Sub_00558AE0(FLine, ' ');
      AddFaceVertex(FaceVertices);
    end;
  end;

  procedure ReadTriangleStrip;
  begin
    FaceGroup := TOBJFGVertexNormalTexIndexList.CreateOwned(Mesh.FFaceGroups);
    FaceGroup.SetMode(objfgmmTriangleStrip);
    ReadTriangleStripContinued;
  end;

  { 0x559D20 }
  function GetOrAllocateMaterial(const LibName, MatName: String): String;
  var
    FS: TStream;
    ObjMtl: TOSWMTLFile;
    MatLib: TOSWMaterialLibrary;
    LibMat: TOSWLibMaterial;
    Front: TOSWFaceProperties;
    Tex: TOSWTexture;
    TexName: String;
  begin
    if GetOwner is TOSWBaseMesh then
    begin
      MatLib := TOSWBaseMesh(GetOwner).FMaterialLibrary;
      if Assigned(MatLib) then
      begin
        Result := MatName;
        LibMat := MatLib.FMaterials.Sub_004F0D48(MatName);
        if not Assigned(LibMat) then
        begin
          LibMat := MatLib.FMaterials.Sub_004F0C24;
          LibMat.dep_004F0798(MatName);
          try
            FS := Sub_004C32FC(LibName, fmOpenRead or fmShareDenyNone, False);
          except
            FS := nil;
          end;
          if not Assigned(FS) then
            Exit;
          ObjMtl := TOSWMTLFile.Create;
          try
            ObjMtl.LoadFromStream(FS);
            ObjMtl.Prepare;
            Front := LibMat.FMaterial.FFrontProperties;
            Front.FAmbient.Sub_004E9A90(ObjMtl.MaterialVectorProperty(MatName, 'Ka', clrGray20));
            Front.FDiffuse.Sub_004E9A90(ObjMtl.MaterialVectorProperty(MatName, 'Kd', clrGray80));
            Front.FDiffuse.dep_004E9A9C(3, Sub_0089A5D4(ObjMtl.MaterialStringProperty(MatName, 'd'), 1));
            if Front.FDiffuse.FColor[3] < 1 then
              LibMat.FMaterial.dep_004EF134(bmTransparency);
            case D7StrToIntDef(ObjMtl.MaterialStringProperty(MatName, 'illum'), 1) of
              0: LibMat.FMaterial.dep_004EF140([moNoLighting]);
              1: ;
              2: Front.FSpecular.Sub_004E9A90(ObjMtl.MaterialVectorProperty(MatName, 'Ks', clrBlack));
            else
              LibMat.FMaterial.dep_004EF140([moNoLighting]);
              Front.FDiffuse.Sub_004E9A90(clrGray80);
            end;
            Front.dep_004EA064(TShininess(D7StrToIntDef(ObjMtl.MaterialStringProperty(MatName, 'Ns'), 1)));
            TexName := ObjMtl.MaterialStringProperty(MatName, 'map_Kd');
            if TexName <> '' then
            begin
              try
                Tex := LibMat.FMaterial.dep_004EF158;
                Tex.FImage.LoadFromFile(TexName);
                Tex.dep_004EC124(False);
                Tex.dep_004EC114(tmModulate);
              except
                on E: ETexture do
                  if not Sub_005091FC.FIgnoreMissingTextures then
                    raise;
              end;
            end;
          finally
            ObjMtl.Free;
            FS.Free;
          end;
        end
        else
          Result := MatName;
      end
      else
        Result := '';
    end;
  end;

var
  Command, ObjMtlFileName, CurMtlName: String;
begin
  FEof := False;
  FSourceStream := Stream;
  FLineNo := 0;
  ObjMtlFileName := '';
  CurMtlName := '';
  Mesh := TMeshObject.CreateOwned(Sub_005091FC.Sub_00509C98);
  Mesh.FMode := momFaceGroups;
  FaceGroupNames := TStringList.Create;
  FaceGroupNames.Duplicates := dupAccept;
  FaceGroupNames.Sorted := True;
  try
    FaceGroup := nil;
    while not FEof do
    begin
      ReadLine;
      if FLine = '' then
        Continue;
      if FLine[1] in ['#', '$'] then
        Continue;
      Command := D7AnsiUpperCase(Sub_00558AE0(FLine, ' '));
      if Command = 'V' then
      begin
        ReadHomogeneousVector;
        Mesh.FVertices.Sub_004A9D04(hv[0], hv[1], hv[2]);
      end
      else if Command = 'VT' then
      begin
        ReadAffineVector;
        Mesh.FTexCoords.Sub_004A9D04(av[0], av[1], 0);
      end
      else if Command = 'VN' then
      begin
        ReadAffineVector;
        Mesh.FNormals.Sub_004A9D04(av[0], av[1], av[2]);
      end
      else if Command = 'VP' then
        { parameter space vertex: ignored }
      else if Command = 'G' then
        SetCurrentFaceGroup(Sub_00558AE0(FLine, ' '), CurMtlName)
      else if Command = 'F' then
        ReadFace(CurMtlName)
      else if Command = 'O' then
        { object name: ignored }
      else if Command = 'MTLLIB' then
        ObjMtlFileName := Sub_00558AE0(FLine, ' ')
      else if Command = 'USEMTL' then
      begin
        CurMtlName := GetOrAllocateMaterial(ObjMtlFileName, Sub_00558AE0(FLine, ' '));
        if FaceGroup = nil then
          SetCurrentFaceGroup('', CurMtlName)
        else
          SetCurrentFaceGroup(FaceGroup.FName, CurMtlName);
      end
      else if Command = 'S' then
        { smooth group: ignored }
      else if Command = 'T' then
        ReadTriangleStrip
      else if Command = 'Q' then
        ReadTriangleStripContinued
      else
        Error('Unsupported Command ''' + Command + '''');
    end;
    Mesh.FFaceGroups.Sub_00509174;
    CalcMissingOBJNormals(Mesh);
  finally
    FaceGroupNames.Free;
  end;
end;

{ 0x55B028; nested 0x55A4F0 Write, 0x55A554 WriteLn, 0x55A5BC WriteHeader, 0x55A60C WriteVertices, 0x55A744
  WriteNormals, 0x55A87C WriteTexCoords, 0x55AB14 WriteOBJFaceGroup, 0x55AD30 WriteIndexTexCoordList,
  0x55AFB4 WriteFaceGroups.
  Format('%g') of the original (SysUtils.Format 0x40DDF8: 15 digits, at least 3 exponent digits) is D7FormatG:
  FPC's Format writes 17 digits and the shortest exponent. }
procedure TOSWOBJVectorFile.SaveToStream(Stream: TStream);
var
  Mesh: TMeshObject;
  OldDecimalSeparator: Char;

  procedure WriteStr(S: String);
  begin
    if S <> '' then
      Stream.Write(S[1], Length(S));
  end;

  procedure WriteLine(S: String);
  begin
    WriteStr(S);
    WriteStr(#13#10);
  end;

  procedure WriteHeader;
  begin
    WriteLine('# OBJ-File exported by One Small Engine');
    WriteLine('');
  end;

  procedure WriteVertices;
  var
    S: String;
    I: Integer;
  begin
    WriteLine(Format('# %d Vertices:', [Mesh.FVertices.Count]));
    with Mesh.FVertices do
      for I := 0 to Count - 1 do
      begin
        S := 'v ' + D7FormatG(List^[I][0]) + ' ' + D7FormatG(List^[I][1]) + ' ' + D7FormatG(List^[I][2]);
        WriteLine(S);
      end;
    WriteLine('');
  end;

  procedure WriteNormals;
  var
    S: String;
    I: Integer;
  begin
    WriteLine(Format('# %d Normals:', [Mesh.FNormals.Count]));
    with Mesh.FNormals do
      for I := 0 to Count - 1 do
      begin
        S := 'vn ' + D7FormatG(List^[I][0]) + ' ' + D7FormatG(List^[I][1]) + ' ' + D7FormatG(List^[I][2]);
        WriteLine(S);
      end;
    WriteLine('');
  end;

  procedure WriteTexCoords;
  var
    S: String;
    I, N, J: Integer;
    FG: TFaceGroup;
  begin
    if Mesh.FTexCoords.Count > 0 then
    begin
      WriteLine(Format('# %d Texture-Coordinates:', [Mesh.FTexCoords.Count]));
      with Mesh.FTexCoords do
        for I := 0 to Count - 1 do
        begin
          S := 'vt ' + D7FormatG(List^[I][0]) + ' ' + D7FormatG(List^[I][1]);
          WriteLine(S);
        end;
      WriteLine('');
    end
    else if Mesh.FFaceGroups.Count > 0 then
    begin
      N := 0;
      for I := 0 to Mesh.FFaceGroups.Count - 1 do
        if Mesh.FFaceGroups.Sub_00509074(I) is TFGIndexTexCoordList then
          N := N + TFGIndexTexCoordList(Mesh.FFaceGroups.Sub_00509074(I)).FTexCoords.Count;
      WriteLine(Format('# %d Texture-Coordinates:', [N]));
      for I := 0 to Mesh.FFaceGroups.Count - 1 do
      begin
        FG := Mesh.FFaceGroups.Sub_00509074(I);
        if FG is TFGIndexTexCoordList then
          for J := 0 to TFGIndexTexCoordList(FG).FTexCoords.Count - 1 do
          begin
            S := 'vt ' + D7FormatG(TFGIndexTexCoordList(FG).FTexCoords.List^[J][0]) + ' ' +
              D7FormatG(TFGIndexTexCoordList(FG).FTexCoords.List^[J][1]);
            WriteLine(S);
          end;
      end;
      WriteLine('');
    end;
  end;

  procedure WriteOBJFaceGroup(AFaceGroup: TOBJFGVertexNormalTexIndexList);
  var
    VIdx, NIdx, TIdx: Integer;
    I, Index, Polygon: Integer;
    Line, T: String;
  begin
    with AFaceGroup do
    begin
      if FName = '' then
        WriteLine('g')
      else
        WriteLine('g ' + FName);
      Index := 0;
      for Polygon := 0 to FPolygonVertices.Count - 1 do
      begin
        Line := 'f ';
        for I := 1 to FPolygonVertices.Sub_004AA618(Polygon) do
        begin
          VIdx := FVertexIndices.Sub_004AA618(Index) + 1;
          NIdx := FNormalIndices.Sub_004AA618(Index) + 1;
          TIdx := FTexCoordIndices.Sub_004AA618(Index) + 1;
          T := IntToStr(VIdx) + '/';
          if TIdx = -1 then
            T := T + '/'
          else
            T := T + IntToStr(TIdx) + '/';
          if NIdx = -1 then
            T := T + '/'
          else
            T := T + IntToStr(NIdx) + '/';
          Line := Line + Copy(T, 1, Length(T) - 1) + ' ';
          Inc(Index);
        end;
        WriteLine(Line);
      end;
    end;
    WriteLine('');
  end;

  procedure WriteIndexTexCoordList(FG: TFGIndexTexCoordList);
  var
    I, N: Integer;
  begin
    case Ord(FG.FMode) of
      0: { fgmmTriangles }
        begin
          WriteLine('g');
          N := FG.FVertexIndices.Count - 3;
          I := 0;
          while I <= N do
          begin
            WriteLine(Format('f %d/%0:d %d/%1:d %d/%2:d', [FG.FVertexIndices.Sub_004AA618(I) + 1,
              FG.FVertexIndices.Sub_004AA618(I + 1) + 1, FG.FVertexIndices.Sub_004AA618(I + 2) + 1]));
            Inc(I, 3);
          end;
        end;
      3: { fgmmTriangleFan }
        begin
          WriteLine('g');
          WriteStr('f ');
          N := FG.FVertexIndices.Count - 1;
          I := 0;
          while I <= N do
          begin
            if I < N then
              WriteStr(Format('%d/%0:d ', [FG.FVertexIndices.Sub_004AA618(I) + 1]))
            else
              WriteLine(Format('%d/%0:d', [FG.FVertexIndices.Sub_004AA618(I) + 1]));
            Inc(I);
          end;
        end;
      1: { fgmmTriangleStrip }
        begin
          WriteLine('g');
          N := FG.FVertexIndices.Count - 3;
          I := 0;
          while I <= N do
          begin
            WriteLine(Format('f %d/%0:d %d/%1:d %d/%2:d', [FG.FVertexIndices.Sub_004AA618(I) + 1,
              FG.FVertexIndices.Sub_004AA618(I + 1) + 1, FG.FVertexIndices.Sub_004AA618(I + 2) + 1]));
            Inc(I);
          end;
        end;
    end;
  end;

  procedure WriteFaceGroups;
  var
    I: Integer;
    FG: TObject;
  begin
    for I := 0 to Mesh.FFaceGroups.Count - 1 do
    begin
      FG := Mesh.FFaceGroups.Sub_00509074(I);
      if FG is TOBJFGVertexNormalTexIndexList then
        WriteOBJFaceGroup(TOBJFGVertexNormalTexIndexList(FG))
      else if FG is TFGIndexTexCoordList then
        WriteIndexTexCoordList(TFGIndexTexCoordList(FG));
    end;
  end;

begin
  OldDecimalSeparator := DefaultFormatSettings.DecimalSeparator;
  DefaultFormatSettings.DecimalSeparator := '.';
  try
    WriteHeader;
    if Sub_005091FC.Sub_00509C98.Count > 0 then
    begin
      Mesh := Sub_005091FC.Sub_00509C98.Sub_004FB2F0(0);
      WriteVertices;
      WriteNormals;
      WriteTexCoords;
      WriteFaceGroups;
    end;
  finally
    DefaultFormatSettings.DecimalSeparator := OldDecimalSeparator;
  end;
end;

{ ------------------------------------------------------------------------------------------------------------ }
{ TOSWMTLFile }

{ 0x55B0CC }
procedure TOSWMTLFile.Prepare;
var
  I: Integer;
  Buf: String;
begin
  for I := Count - 1 downto 0 do
  begin
    Buf := UpperCase(Trim(Strings[I]));
    if (Buf = '') or (Buf[1] in ['#', '$']) then
      Delete(I)
    else
      Strings[I] := StringReplace(Buf, #9, #32, [rfIgnoreCase]);
  end;
end;

{ 0x55B1A8 }
function TOSWMTLFile.MaterialStringProperty(const MaterialName, PropertyName: String): String;
var
  I, N: Integer;
  Buf, Line: String;
begin
  Buf := 'NEWMTL ' + UpperCase(MaterialName);
  I := IndexOf(Buf);
  if I >= 0 then
  begin
    Buf := UpperCase(PropertyName) + ' ';
    N := Length(Buf);
    Inc(I);
    while I < Count do
    begin
      Line := Strings[I];
      if Copy(Line, 1, 7) = 'NEWMTL ' then
        Break;
      if Copy(Line, 1, N) = Buf then
      begin
        Result := Copy(Strings[I], N + 1, MaxInt);
        Exit;
      end;
      Inc(I);
    end;
  end;
  Result := '';
end;

{ 0x55B2FC }
function TOSWMTLFile.MaterialVectorProperty(const MaterialName, PropertyName: String;
  const DefaultValue: TVector): TVector;
var
  I: Integer;
  SL: TStringList;
begin
  SL := TStringList.Create;
  try
    SL.CommaText := MaterialStringProperty(MaterialName, PropertyName);
    if SL.Count > 0 then
    begin
      Result := NullHmgVector;
      for I := 0 to 3 do
        if SL.Count > I then
          Result[I] := Sub_0089A5D4(SL[I], 0)
        else
          Break;
    end
    else
      Result := DefaultValue;
  finally
    SL.Free;
  end;
end;

initialization
  { 0x55B430 }
  Sub_004F70B4('obj', 'WaveFront model file', TOSWOBJVectorFile);
  Sub_004F70B4('objf', 'Stripe model file', TOSWOBJVectorFile);

end.
