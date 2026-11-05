unit C3MeshPacket;
{ Selected GLScene Utils3DS routines; Mike Lischke/GLScene historical reference.
  Existing reader/records/payload/material sources are reused unchanged. }
{$C-}{$ALIGN ON}{$MINENUMSIZE 4}{$R-}
interface
uses Classes,SysUtils,C3File3DS,C3Types3DS,C3Const3DS,C3PayloadMemory,C3MaterialPacket;
type E3DSError=class(Exception);
procedure ShowError(ErrorMessage: String);
procedure ShowErrorFormatted(ErrorMessage: String; const Args: array of const);
procedure AddChild(Parent, Child: PChunk3DS);
procedure AddChildOrdered(Parent, Child: PChunk3DS);
function FindChunk(Top: PChunk3DS; Tag: Word): PChunk3DS;
function FindNextChunk(Local: PChunk3DS; Tag: Word): PChunk3DS;
procedure InitChunk(var Chunk: PChunk3DS);
procedure InitChunkList(var List: PChunklist3DS; Count: Integer);
procedure ReleaseChunk(var Chunk: PChunk3DS);
procedure ReleaseChunkList(var List: PChunkList3DS);
procedure UpdateMatEntryList(const Source: TFile3DS; var DB: TDatabase3DS);
procedure UpdateNamedObjectList(Source: TFile3DS; var DB: TDatabase3DS);
function GetMaterialCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
function FindMatEntryByIndex(Source: TFile3DS; DB: TDatabase3DS; Index: Integer): PChunk3DS;
procedure ReleaseMaterial(Mat: PMaterial3DS);
function GetChunkValue(Tag: Word): Integer;
function GetMaterialByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMaterial3DS;
function GetMeshCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;
function GetMeshMatCount(Current: PChunk3DS): Integer;
procedure RelMeshObjField(var Mesh : TMesh3DS; Field: Integer);
function InitMeshObjField(Field: Integer): TMesh3DS;
function InitMeshObj(VertexCount, FaceCount, InitFlags: Word): TMesh3DS;
procedure ReleaseMeshObj(Mesh: PMesh3DS);
function GetMeshEntryChunk(const Source: TFile3DS; Chunk: PChunk3DS): TMesh3DS;
function GetMeshByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMesh3DS;
procedure ReleaseLight(Light: PLight3DS);
procedure ReleaseCamera(Camera: PCamera3DS);
procedure ReleaseCameraMotion(Camera: PKFCamera3DS);
procedure ReleaseAmbientLightMotion(Light: PKFAmbient3DS);
procedure ReleaseObjectMotion(Obj: PKFMesh3DS);
procedure ReleaseOmnilightMotion(Light: PKFOmni3DS);
procedure ReleaseSpotlightMotion(Spot: PKFSpot3DS);
implementation
procedure ShowError(ErrorMessage: String);
begin
  raise E3DSError.Create(ErrorMessage);
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ShowErrorFormatted(ErrorMessage: String; const Args: array of const);
begin
  raise E3DSError.CreateFmt(ErrorMessage, Args);
end;

//----------------- global settings functions -------------------------------------------------------------------------
procedure AddChild(Parent, Child: PChunk3DS);

// AddChild puts the chunk at the end of the Sibling list

var Current : PChunk3DS;

begin
  if Parent.Children = nil then Parent.Children := Child
                           else
  begin
    Current := Parent.Children;
    while Assigned(Current.Sibling) do Current := Current.Sibling;
    Current.Sibling := Child;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure AddChildOrdered(Parent, Child: PChunk3DS);

// AddChildOrdered will insert the child among its siblings depending
// on the order of occurance set by the 3DS file.

var Current, Prev: PChunk3DS;
    ChildValue: Integer;

begin
  ChildValue := GetChunkValue(Child.Tag);

  if Parent.Children = nil then Parent.Children := Child
                           else
  begin
    Current := Parent.Children;
    Prev := nil;
    while Assigned(Current.Sibling) do
    begin
      if ChildValue > GetChunkValue(Current.Tag) then break;
      Prev := Current;
      Current := Current.Sibling;
    end;

    if ChildValue > GetChunkValue(Current.Tag) then
    begin
      Child.Sibling := Current;
      if Assigned(Prev) then Prev.Sibling := Child
                        else Parent.Children := Child;
    end
    else
    begin
      Child.Sibling := Current.Sibling;
      Current.Sibling := Child;
    end;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function FindChunk(Top: PChunk3DS; Tag: Word): PChunk3DS;

// searchs the given top Chunk and its children for a match

var Child, Match : PChunk3DS;

begin
  Result := nil;
  if Assigned(Top) then
    if Top.Tag = Tag then Result := Top
                     else
    begin
      Child := Top.Children;
      while Assigned(Child) do
      begin
        Match := FindChunk(Child, Tag);
        if Assigned(Match) then
        begin
          Result := Match;
          Break;
        end;
        Child := Child.Sibling;
      end;
    end;
end;

//---------------------------------------------------------------------------------------------------------------------
function FindNextChunk(Local: PChunk3DS; Tag: Word): PChunk3DS;

var Current : PChunk3DS;

begin
  Result := nil;
  Current := Local;
  while Assigned(Current) and (Result = nil) do
  begin
    if Current.Tag = Tag then Result := Current;
    Current := Current.Sibling;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure InitChunk(var Chunk: PChunk3DS);

// initializes and allocates memory for a chunk

begin
  New(Chunk);
  if Chunk = nil then ShowError(Error3DS_NO_MEM);

  // set default values
  with Chunk^ do
  begin
    Tag := NULL_CHUNK;
    Size := 0;
    Position := 0;
    Data.Dummy := nil;
    Sibling := nil;
    Children := nil;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure InitChunkList(var List: PChunklist3DS; Count: Integer);

begin
  if List = nil then
  begin
    List := AllocMem(SizeOf(TChunklist3DS));
    if List = nil then ShowError(Error3DS_NO_MEM);
  end;

  List.Count := Count;

  if Count > 0 then
  begin
    List.List := AllocMem(Count * SizeOf(TChunkListEntry3DS));
    if List.List = nil then ShowError(Error3DS_NO_MEM);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseChunk(var Chunk: PChunk3DS);

var Sibling: PChunk3DS;

begin
  // free memory associated with chunk and substructure
  while Assigned(Chunk) do
  begin
    Sibling := Chunk.Sibling;
    ReleaseChunk(Chunk.Children);
    FreeChunkData(Chunk);
    FreeMem(Chunk);
    Chunk := Sibling;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseChunkList(var List: PChunkList3DS);

var I : Integer;

begin
  if Assigned(List) then
  begin
    // tell the string management that we don't need these strings any longer
    for I := 0 to List.Count - 1 do List.List[I].Name := '';
    if Assigned(List.List) then FreeMem(List.List);
    FreeMem(List);
    List := nil;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure UpdateMatEntryList(const Source: TFile3DS; var DB: TDatabase3DS);

var Parent,
    MatName,
    MatEntry : PChunk3DS;
    I,
    MatCount : Integer;

begin
  if DB.MatlistDirty then
  begin
    ReleaseChunkList(DB.MatList);

    Parent := FindChunk(DB.TopChunk, MDATA);
    if Parent = nil then Parent := FindChunk(DB.TopChunk, MLIBMAGIC);

    MatCount := 0;
    if Assigned(Parent) then
    begin
      MatEntry := FindChunk(Parent, MAT_ENTRY);
      while Assigned(MatEntry) do
      begin
        MatEntry := FindNextChunk(MatEntry.Sibling, MAT_ENTRY);
        Inc(MatCount);
      end;
    end;

    InitChunkList(DB.MatList, MatCount);
    if Parent = nil then Exit;

    I := 0;
    MatEntry := FindChunk(Parent, MAT_ENTRY);
    while Assigned(MatEntry) do
    begin
      MatName := FindChunk(MatEntry, MAT_NAME);
      Source.ReadChunkData(MatName);
      DB.MatList.List[I].Chunk := MatEntry;
      DB.MatList.List[I].Name := MatName.Data.MatName^;
      MatEntry := FindNextChunk(MatEntry.Sibling, MAT_ENTRY);
      Inc(I);
    end;
    DB.MatlistDirty := False;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure UpdateNamedObjectList(Source: TFile3DS; var DB: TDatabase3DS);

var MDataChunk,
    Current: PChunk3DS;
    I: Integer;

begin
  if DB.ObjListDirty then
  begin
    ReleaseChunkList(DB.ObjList);

    MDataChunk := FindChunk(DB.TopChunk, MDATA);

    I := 0;
    if Assigned(MDataChunk) then
    begin
      Current := FindChunk(MDataChunk, NAMED_OBJECT);
      while Assigned(Current) do
      begin
        Inc(I);
        Current := FindNextChunk(Current.Sibling, NAMED_OBJECT);
      end;
    end;

    InitChunkList(DB.ObjList, I);
    if MDataChunk = nil then Exit;

    I := 0;
    Current := FindChunk(MDataChunk, NAMED_OBJECT);
    while Assigned(Current) do
    begin
      Source.ReadChunkData(Current);
      DB.ObjList.List[I].Chunk := Current;
      DB.ObjList.List[I].Name := Current.Data.NamedObject^;
      Current := FindNextChunk(Current.Sibling, NAMED_OBJECT);
      Inc(I);
    end;
    DB.ObjListDirty := False;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetMaterialCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;

begin
  UpdateMatEntryList(Source, DB);
  if DB.MatList = nil then Result := 0
                      else Result := DB.MatList.Count;
end;

//---------------------------------------------------------------------------------------------------------------------
function FindMatEntryByIndex(Source: TFile3DS; DB: TDatabase3DS; Index: Integer): PChunk3DS;

begin
  if DB.TopChunk = nil then ShowError(Error3DS_INVALID_DATABASE);
  if (DB.TopChunk.Tag <> MLIBMAGIC) and
     (DB.TopChunk.Tag <> M3DMAGIC)  and
     (DB.TopChunk.Tag <> CMAGIC)    then ShowError(Error3DS_WRONG_DATABASE);

   UpdateMatEntryList(Source, DB);
   if Index < DB.MatList.Count then Result := DB.MatList.List[Index].Chunk
                               else Result := nil;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseMaterial(Mat: PMaterial3DS);

begin
  if Assigned(Mat) then
  begin
    FreeMem(Mat.Texture.Map.Data);
    FreeMem(Mat.Texture.Mask.Data);
    FreeMem(Mat.Texture2.Map.Data);
    FreeMem(Mat.Texture2.Mask.Data);
    FreeMem(Mat.Opacity.Map.Data);
    FreeMem(Mat.Opacity.Mask.Data);
    FreeMem(Mat.Reflect.Mask.Data);
    FreeMem(Mat.Bump.Map.Data);
    FreeMem(Mat.Bump.Mask.Data);
    FreeMem(Mat.Specmap.Map.Data);
    FreeMem(Mat.SpecMap.Mask.Data);
    FreeMem(Mat.ShinMap.Map.Data);
    FreeMem(Mat.ShinMap.Mask.Data);
    FreeMem(Mat.IllumMap.Map.Data);
    FreeMem(Mat.IllumMap.Mask.Data);
    Dispose(Mat);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetChunkValue(Tag: Word): Integer;

// Computes a chunk weighting used to determine proper chunk order,
// higher values appear earlier in the parent than lower values

begin
  // only chunks where an explicit order matters are handled
  Result := 0;

  case Tag of
    NULL_CHUNK:
      Inc(Result);  // These should just be ignored
    SMAGIC:
      Inc(Result, 2);
    LMAGIC:
      Inc(Result, 3);
    M3DMAGIC:
      Inc(Result, 4);
    M3D_VERSION:
      Inc(Result, 5);
    MDATA:
      Inc(Result, 6);
    KFDATA:
      Inc(Result, 7);
    COLOR_24:
      Inc(Result, 8);
    LIN_COLOR_24:
      Inc(Result, 9);
    MESH_VERSION:
      Inc(Result, 10);
    MAT_ENTRY:
      Inc(Result, 11);
    KFHDR:
      Inc(Result, 12);
    MASTER_SCALE:
      Inc(Result, 13);
    VIEWPORT_LAYOUT:
      Inc(Result, 14);
    LO_SHADOW_BIAS:
      Inc(Result, 15);
    SHADOW_MAP_SIZE:
      Inc(Result, 16);
    SHADOW_FILTER:
      Inc(Result, 17);
    RAY_BIAS:
      Inc(Result, 18);
    O_CONSTS:
      Inc(Result, 19);
    AMBIENT_LIGHT:
      Inc(Result, 20);
    SOLID_BGND:
      Inc(Result, 21);
    BIT_MAP:
      Inc(Result, 22);
    V_GRADIENT:
      Inc(Result, 23);
    USE_BIT_MAP:
      Inc(Result, 24);
    USE_SOLID_BGND:
      Inc(Result, 25);
    USE_V_GRADIENT:
      Inc(Result, 26);
    FOG:
      Inc(Result, 27);
    LAYER_FOG:
      Inc(Result, 28);
    DISTANCE_CUE:
      Inc(Result, 29);
    DEFAULT_VIEW:
      Inc(Result, 30);
    NAMED_OBJECT:
      Inc(Result, 31);
    KFSEG:
      Inc(Result, 32);
    KFCURTIME:
      Inc(Result, 33);
    TARGET_NODE_TAG,
    L_TARGET_NODE_TAG,
    OBJECT_NODE_TAG,
    CAMERA_NODE_TAG,
    SPOTLIGHT_NODE_TAG:
      Inc(Result, 34);
    AMBIENT_NODE_TAG:
      Inc(Result, 35);
    N_TRI_OBJECT,
    N_CAMERA,
    N_DIRECT_LIGHT:
      Inc(Result);
    OBJ_HIDDEN:
      Inc(Result);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetMaterialByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMaterial3DS;

var Chunk : PChunk3DS;

begin
  FillChar(Result, SizeOf(Result), 0);

  Chunk := FindMatEntryByIndex(Source, DB, Index);
  if Assigned(Chunk) then Result := ReadMatEntryChunk(Source, Chunk)
                     else ShowErrorFormatted(Error3DS_INVALID_INDEX, [Index]);
end;

//----------------- mesh object handling ------------------------------------------------------------------------------
function GetMeshCount(const Source: TFile3DS; var DB: TDatabase3DS): Integer;

// returns the number of mesh objects referenced in the chunk list

var I: Integer;
    Chunk: PChunk3DS;

begin
  // update the index to named objects if the list has changed recently
  UpdateNamedObjectList(Source, DB);

  Result := 0;
  if DB.ObjList = nil then Exit;

  // scan through the list of named objects
  for I := 0 to DB.ObjList.Count - 1 do
  begin
    Chunk := FindChunk(DB.ObjList.List[I].Chunk, N_TRI_OBJECT);
    if Assigned(Chunk) then Inc(Result);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetMeshMatCount(Current: PChunk3DS): Integer;

// aids the GetMeshEntryChunk3DS in determining
// how many materials are defined within the mesh object

var Chunk: PChunk3DS;

begin
  Result := 0;
  Chunk := FindChunk(Current, MSH_MAT_GROUP);
  while Assigned(Chunk) do
  begin
    Chunk := FindNextChunk(Chunk.Sibling, MSH_MAT_GROUP);
    Inc(Result);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure RelMeshObjField(var Mesh : TMesh3DS; Field: Integer);

var I: Integer;

begin
  if ((Field and RelVertexArray3DS) <> 0) and
     Assigned(Mesh.VertexArray)           then
  begin
    FreeMem(Mesh.VertexArray);
    Mesh.VertexArray := nil;
  end;

  if ((Field and RelTextArray3DS) <> 0) and
     Assigned(Mesh.TextArray)           then
  begin
    FreeMem(Mesh.TextArray);
    Mesh.TextArray := nil;
  end;

  if ((Field and RelFaceArray3DS) <> 0) and
     Assigned(Mesh.FaceArray)           then
  begin
    FreeMem(Mesh.FaceArray);
    Mesh.FaceArray := nil;
  end;

  if ((Field and RelMatArray3DS) <> 0) and
     Assigned(Mesh.MatArray)           then
  begin
    for I := 0 to Mesh.NMats - 1 do
      if Assigned(Mesh.MatArray[I].FaceIndex) then
      begin
        FreeMem(Mesh.MatArray[I].FaceIndex);
        Mesh.MatArray[I].FaceIndex := nil;
      end;
    FreeMem(Mesh.MatArray);
    Mesh.MatArray := nil;
  end;

  if ((Field and RelSmoothArray3DS) <> 0) and
     Assigned(Mesh.SmoothArray)           then
  begin
    FreeMem(Mesh.SmoothArray);
    Mesh.SmoothArray := nil;
  end;

  if ((Field and RelProcData3DS) <> 0) and
     Assigned(Mesh.ProcData)           then
  begin
    FreeMem(Mesh.ProcData);
    Mesh.ProcData := nil;
  end;

  if ((Field and RelVFlagArray3DS) <> 0) and
     Assigned(Mesh.VFlagArray)           then
  begin
    FreeMem(Mesh.VFlagArray);
    Mesh.VFlagArray := nil;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function InitMeshObjField(Field: Integer): TMesh3DS;

var I: Integer;

begin
  with Result do
  begin
    // test to see if Vertices are being allocated
    if (Field and InitVertexArray3DS) <> 0 then
    begin
      // if the vertex count is 0 then free the array
      if NVertices = 0 then RelMeshObjField(Result, RelVertexArray3DS)
                       else
      begin
        // if this is the very first allocation
        if VertexArray = nil then
        begin
          // allocate the new block of memory
          VertexArray := AllocMem(NVertices * SizeOf(TPoint3DS));
          if VertexArray = nil then ShowError(Error3DS_NO_MEM);

          // this is done by AllocMem already
          // initialize the new block
          //for I := 0 to NVertices - 1 do VertexArray[I] := DefPoint3DS;
        end
        else // else this is an existing block
        begin
          // just resize it
          ReallocMem(VertexArray, SizeOf(TPoint3DS) * NVertices);
          if VertexArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitTextArray3DS) <> 0 then
    begin
      if NTextVerts = 0 then RelMeshObjField(Result, RelTextArray3DS)
                        else
      begin
        if TextArray = nil then
        begin
          TextArray := Allocmem(NTextVerts * SizeOf(TTexVert3DS));
          if TextArray = nil then ShowError(Error3DS_NO_MEM);

          for I := 0 to NTextVerts - 1 do TextArray[I] := DefTextVert3DS;
        end
        else
        begin
          Reallocmem(TextArray, SizeOf(TTexVert3DS) * NTextVerts);
          if TextArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitFaceArray3DS) <> 0 then
    begin
      if NFaces = 0 then RelMeshObjField(Result, RelFaceArray3DS)
                    else
      begin
        if FaceArray = nil then
        begin
          FaceArray := AllocMem(NFaces * SizeOf(TFace3DS));
          if FaceArray = nil then ShowError(Error3DS_NO_MEM);

          for I := 0  to NFaces - 1 do FaceArray[I] := DefFace3DS;
        end
        else
        begin
          ReallocMem(FaceArray, SizeOf(TFace3DS) * NFaces);
          if FaceArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitMatArray3DS) <> 0 then
    begin
      if NMats = 0 then RelMeshObjField(Result, RelMatArray3DS)
                   else
      begin
        if Matarray = nil then
        begin
          MatArray := AllocMem(NMats * SizeOf(TObjmat3DS));
          if MatArray = nil then ShowError(Error3DS_NO_MEM);

          for I := 0 to NMats - 1 do MatArray[I] := DefObjMat3DS;
        end
        else
        begin
          ReallocMem(MatArray, SizeOf(TObjmat3DS) * NMats);
          if MatArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitSmoothArray3DS) <> 0 then
    begin
      if NFaces = 0 then RelMeshObjField(Result, RelSmoothArray3DS)
                    else
      begin
        if SmoothArray = nil then
        begin
          SmoothArray := AllocMem(NFaces * SizeOf(Integer));
          if SmoothArray = nil then ShowError(Error3DS_NO_MEM);

          // done by AllocMem
          // for I := 0 to NFaces - 1 do SmoothArray[I] := 0;
        end
        else
        begin
          ReallocMem(SmoothArray, SizeOf(Integer) * NFaces);
          if SmoothArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitProcData3DS) <> 0 then
    begin
      if ProcSize = 0 then RelMeshObjField(Result, RelProcData3DS)
                      else
      begin
        if ProcData = nil then
        begin
          ProcData := AllocMem(ProcSize * SizeOf(Byte));
          if ProcData = nil then ShowError(Error3DS_NO_MEM);
        end
        else
        begin
          ReallocMem(ProcData, SizeOf(Byte) * ProcSize);
          if ProcData = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;

    if (Field and InitVFlagArray3DS) <> 0 then
    begin
      if NVertices = 0 then RelMeshObjField(Result, RelVFlagArray3DS)
                       else
      begin
        if VFlagArray = nil then
        begin
          VFlagArray := AllocMem(NVertices * SizeOf(Word));
          if VFlagArray = nil then ShowError(Error3DS_NO_MEM);
        end
        else
        begin
          ReallocMem(VFlagArray, SizeOf(Word) * NVertices);
          if VFlagArray = nil then ShowError(Error3DS_NO_MEM);
        end;
      end;
    end;
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function InitMeshObj(VertexCount, FaceCount, InitFlags: Word): TMesh3DS;

begin
  FillChar(Result, SizeOf(Result), 0);
  with Result do
  begin
    NVertices := VertexCount;
    Map.TileX := 1;
    Map.TileY := 1;
    Map.Scale := 1;
    Map.Matrix[0] := 1;
    Map.Matrix[4] := 1;
    Map.PW := 1;
    Map.PH := 1;
    Map.CH := 1;

    NFaces := FaceCount;

    Result := InitMeshObjField(InitVertexArray3DS or InitFaceArray3DS);

    if (InitFlags and InitTextArray3DS) <> 0 then
    begin
      NTextVerts := VertexCount;
      Result := InitMeshObjField(InitTextArray3DS);
    end;

    if (InitFlags and InitVFlagArray3DS) <> 0 then
    begin
      NVFlags := VertexCount;
      Result := InitMeshObjField(InitVFlagArray3DS);
    end;

    if (InitFlags and InitSmoothArray3DS) <> 0 then Result := InitMeshObjField(InitSmoothArray3DS);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseMeshObj(Mesh: PMesh3DS);

begin
  if Assigned(Mesh) then
  begin
    RelMeshObjField(Mesh^, RelAll3DS);
    Dispose(Mesh);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetMeshEntryChunk(const Source: TFile3DS; Chunk: PChunk3DS): TMesh3DS;

var NTriChunk,
    FaceArrayChunk,
    DataChunk,
    Current: PChunk3DS;
    I: Integer;

begin
  NTriChunk := FindNextChunk(Chunk.Children, N_TRI_OBJECT);
  if NTriChunk = nil then ShowError(Error3DS_WRONG_OBJECT);

  Result := InitMeshObj(0, 0, 0);

  with Result do
  begin
    // get the mesh name
    Source.ReadChunkData(Chunk);
    Name := Chunk.Data.NamedObject^;

    Current := NTriChunk.Children;
    while Assigned(Current) do
    begin
      case Current.Tag of
        POINT_ARRAY:
          begin
            Source.ReadChunkData(Current);
            NVertices := Current.Data.PointArray.Vertices;
            VertexArray := Current.Data.PointArray.PointList;
            // avoid freeing the just allocated memory
            Current.Data.PointArray.PointList := nil;
            FreeChunkData(Current);
          end;
        POINT_FLAG_ARRAY:
          begin
            Source.ReadChunkData(Current);
            NVFlags := Current.Data.PointFlagArray.Flags;
            VFlagArray := Current.Data.PointFlagArray.FlagList;
            Current.Data.PointFlagArray.FlagList := nil;
            FreeChunkData(Current);
          end;
        FACE_ARRAY:
          begin
            Source.ReadChunkData(Current);
            NFaces := Current.Data.FaceArray.Faces;
            FaceArray := Current.Data.FaceArray.FaceList;
            Current.Data.FaceArray.FaceList := nil;

            if Assigned(Current.Children) then
            begin
              // begin search for MESH_MAT_GROUP and SMOOTH_GROUP
              FaceArrayChunk := Current;

              // create a list of all mesh mat groups
              DataChunk := FindChunk(FaceArrayChunk, MSH_MAT_GROUP);
              if Assigned(DataChunk) then
              begin
                NMats := GetMeshMatCount(DataChunk);
                MatArray := AllocMem(NMats * SizeOf(TObjMat3DS));

                for I := 0 to NMats - 1 do
                begin
                  Source.ReadChunkData(DataChunk);
                  MatArray[I].Name := DataChunk.Data.MshMatGroup.MatName;
                  MatArray[I].NFaces := DataChunk.Data.MshMatGroup.Faces;
                  MatArray[I].FaceIndex := DataChunk.Data.MshMatGroup.FaceList;
                  DataChunk.Data.MshMatGroup.FaceList := nil;
                  FreeChunkData(DataChunk);
                  DataChunk := FindNextChunk(DataChunk.Sibling, MSH_MAT_GROUP);
                end;
              end;

              DataChunk := FindNextChunk(FaceArrayChunk.Children, SMOOTH_GROUP);
              if Assigned(DataChunk) then
              begin
                Source.ReadChunkData(DataChunk);
                SmoothArray := DataChunk.Data.SmoothGroup.GroupList;
                DataChunk.Data.SmoothGroup.GroupList := nil;
                FreeChunkData(DataChunk);
              end;

              DataChunk := FindNextChunk(FaceArrayChunk.Children, MSH_BOXMAP);
              if Assigned(DataChunk) then
              begin
                Source.ReadChunkData(DataChunk);
                for I := 0 to 5 do Boxmap[I] := DataChunk.Data.MshBoxmap[I];
                UseBoxmap := True;
                FreeChunkData(DataChunk);
              end;
            end;
            FreeChunkData(Current);
          end;
        TEX_VERTS:
          begin
            Source.ReadChunkData(Current);
            ntextverts := Current.Data.TexVerts.NumCoords;
            TextArray := Current.Data.TexVerts.TextVertList;
            Current.Data.TexVerts.TextVertList := nil;
            FreeChunkData(Current);
          end;
        MESH_MATRIX:
          begin
            Source.ReadChunkData(Current);
            LocMatrix := Current.Data.MeshMatrix^;
            FreeChunkData(Current);
          end;
        MESH_TEXTURE_INFO:
          begin
            UseMapInfo := True;
            Source.ReadChunkData(Current);
            Map.MapType := Current.Data.MeshTextureInfo.MapType;
            Map.TileX := Current.Data.MeshTextureInfo.XTiling;
            Map.TileY := Current.Data.MeshTextureInfo.YTiling;
            Map.CenX := Current.Data.MeshTextureInfo.IconPos.X;
            Map.CenY := Current.Data.MeshTextureInfo.IconPos.Y;
            Map.CenZ := Current.Data.MeshTextureInfo.IconPos.Z;
            Map.Scale := Current.Data.MeshTextureInfo.IconScaling;
            Map.Matrix := Current.Data.MeshTextureInfo.XMatrix;
            Map.PW := Current.Data.MeshTextureInfo.IconWidth;
            Map.PH := Current.Data.MeshTextureInfo.IconHeight;
            Map.CH := Current.Data.MeshTextureInfo.CylIconHeight;
            FreeChunkData(Current);
          end;
        PROC_NAME:
          begin
            Source.ReadChunkData(Current);
            ProcName := Current.Data.ProcName^;
            FreeChunkData(Current);
          end;
        PROC_DATA:
          begin
            Source.ReadChunkData(Current);
            ProcSize := Current.Data.IpasData.Size;
            ProcData := Current.Data.IpasData.Data;
            Current.Data.IpasData.Data := nil;
            FreeChunkData(Current);
          end;
        MESH_COLOR:
          begin
            Source.ReadChunkData(Current);
            MeshColor := Current.Data.MeshColor^;
            FreeChunkData(Current);
          end;
      end;
      Current := Current.Sibling;
    end;

    IsHidden := Assigned(FindNextChunk(Chunk.Children, OBJ_HIDDEN));
    IsVisLofter := Assigned(FindNextChunk(Chunk.Children, OBJ_VIS_LOFTER));
    IsNoCast := Assigned(FindNextChunk(Chunk.Children, OBJ_DOESNT_CAST));
    IsMatte := Assigned(FindNextChunk(Chunk.Children, OBJ_MATTE));
    IsFast := Assigned(FindNextChunk(Chunk.Children, OBJ_FAST));
    IsFrozen := Assigned(FindNextChunk(Chunk.Children, OBJ_FROZEN));
    IsNoRcvShad := Assigned(FindNextChunk(Chunk.Children, OBJ_DONT_RCVSHADOW));
    UseProc := Assigned(FindNextChunk(Chunk.Children, OBJ_PROCEDURAL));
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
function GetMeshByIndex(const Source: TFile3DS; var DB: TDatabase3DS; Index: Integer): TMesh3DS;

// fills a mesh structure from the (index)th mesh reference found in DB

var Current: PChunk3DS;
    I, Count: Integer;

begin
  FillChar(Result, SizeOf(Result), 0);

  if DB.TopChunk = nil then ShowError(Error3DS_INVALID_DATABASE);
  if (DB.TopChunk.Tag <> M3DMAGIC) and (DB.TopChunk.Tag <> CMAGIC) then ShowError(Error3DS_WRONG_DATABASE);

  // update the index to named objects if the list has changed recently
  UpdateNamedObjectList(Source, DB);

  // scan through the list of named objects
  Count := 0;
  for I := 0 to DB.ObjList.Count - 1 do
  begin
    // search each named object for a mesh chunk
    Current := FindChunk(DB.ObjList.List[I].Chunk, N_TRI_OBJECT);

    // if a mesh chunk is found
    if Assigned(Current) then
    begin
      // increment the running total
      Inc(Count);
      // if this is the (index)th mesh, fill out the structure
      if (Count - 1) = Index then
      begin
	Result := GetMeshEntryChunk(Source, DB.ObjList.List[I].Chunk);
        Break;
      end;
    end;
  end;
end;

//----------------- spot and omni light handling ----------------------------------------------------------------------
procedure ReleaseLight(Light: PLight3DS);

begin
  Light.Exclude.Free;
  Light.Exclude := nil;
  if Assigned(Light.Spot) then
  begin
    Light.Spot.Projector.Bitmap := '';
    FreeMem(Light.Spot);
  end;
  Dispose(Light);
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseCamera(Camera: PCamera3DS);

begin
  if Assigned(Camera) then
  begin
    Dispose(Camera);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseCameraMotion(Camera: PKFCamera3DS);

begin
  if Assigned(Camera) then
  begin
    with Camera^ do
    begin
      if Assigned(PKeys) then FreeMem(PKeys);
      if Assigned(Pos) then FreeMem(Pos);
      if Assigned(FKeys) then FreeMem(FKeys);
      if Assigned(FOV) then FreeMem(FOV);
      if Assigned(RKeys) then FreeMem(RKeys);
      if Assigned(Roll) then FreeMem(Roll);
      if Assigned(TKeys) then FreeMem(TKeys);
      if Assigned(TPos) then FreeMem(TPos);
    end;
    Dispose(Camera);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseAmbientLightMotion(Light: PKFAmbient3DS);

begin
  if Assigned(Light) then
  begin
    with Light^ do
    begin
      if Assigned(CKeys) then FreeMem(CKeys);
      if Assigned(Color) then FreeMem(Color);
    end;
    Dispose(Light);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseObjectMotion(Obj: PKFMesh3DS);

begin
  if Assigned(Obj) then
  begin
    with Obj^ do
    begin
      if Assigned(PKeys) then FreeMem(PKeys);
      if Assigned(Pos) then FreeMem(Pos);
      if Assigned(RKeys) then FreeMem(RKeys);
      if Assigned(Rot) then FreeMem(Rot);
      if Assigned(SKeys) then FreeMem(SKeys);
      if Assigned(Scale) then FreeMem(Scale);
      if Assigned(MKeys) then FreeMem(MKeys);
      if Assigned(Morph) then FreeMem(Morph);
      if Assigned(HKeys) then FreeMem(HKeys);
    end;
    Dispose(Obj);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseOmnilightMotion(Light: PKFOmni3DS);

begin
  if Assigned(Light) then
  begin
    with Light^ do
    begin
      if Assigned(PKeys) then FreeMem(PKeys);
      if Assigned(Pos) then FreeMem(Pos);
      if Assigned(CKeys) then FreeMem(CKeys);
      if Assigned(Color) then FreeMem(Color);
    end;
    Dispose(Light);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
procedure ReleaseSpotlightMotion(Spot: PKFSpot3DS);

begin
  if Assigned(Spot) then
  begin
    with Spot^ do
    begin
      if Assigned(PKeys) then FreeMem(PKeys);
      if Assigned(Pos) then FreeMem(Pos);
      if Assigned(CKeys) then FreeMem(CKeys);
      if Assigned(Color) then FreeMem(Color);
      if Assigned(HKeys) then FreeMem(HKeys);
      if Assigned(Hot) then FreeMem(Hot);
      if Assigned(FKeys) then FreeMem(FKeys);
      if Assigned(Fall) then FreeMem(Fall);
      if Assigned(RKeys) then FreeMem(RKeys);
      if Assigned(Roll) then FreeMem(Roll);
      if Assigned(TKeys) then FreeMem(TKeys);
      if Assigned(TPos) then FreeMem(TPos);
    end;
    Dispose(Spot);
  end;
end;

//---------------------------------------------------------------------------------------------------------------------
end.
