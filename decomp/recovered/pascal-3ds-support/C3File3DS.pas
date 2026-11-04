unit C3File3DS;
{ GLScene File3DS adaptation. Only explicitly proved methods are installed.
  Native child services and ReadChunkData are uninstalled fixture boundaries.
  All four source destructors are fixture-only; native destructors stay installed. }
{$ALIGN ON}{$MINENUMSIZE 4}{$R-}
interface
uses Classes, C3Types3DS;
type
 TFile3DS=class;
 TLoadProgress=procedure(StreamPos,StreamMax:Longint) of object;
 TMaterialList=class
 public
  FOwner:TFile3DS; FLocalList:TList;
  constructor Create(AOwner:TFile3DS); virtual;
  destructor Destroy; override;
  procedure ClearList;
  function GetCount:Integer;
  function GetMaterial(Index:Integer):PMaterial3DS;
  function GetMaterialByName(const Name:String):PMaterial3DS;
  property Count:Integer read GetCount;
 end;
 TObjectList=class
 public
  FOwner:TFile3DS; FMeshList,FOmniList,FSpotList,FCameraList:TList;
  constructor Create(AOwner:TFile3DS); virtual;
  destructor Destroy; override;
  procedure ClearLists;
  function GetMeshObjectCount:Integer;
  function GetMesh(Index:Integer):PMesh3DS;
  property MeshCount:Integer read GetMeshObjectCount;
 end;
 TKeyFramer=class
 public
  FOwner:TFile3DS;
  FMeshMotionList,FOmniMotionList,FSpotMotionList,FCameraMotionList:TList;
  FAmbientMotion:PKFAmbient3DS;
  constructor Create(AOwner:TFile3DS); virtual;
  destructor Destroy; override;
  procedure ClearLists;
 end;
 TFile3DS=class
 public
  FNodeList:PNodeList; FDatabase:TDatabase3DS;
  FStream:TStream; FOwnStream:Boolean;
  FMaterialList:TMaterialList; FObjectList:TObjectList; FKeyFramer:TKeyFramer;
  FFileName:String; FOnLoadProgress:TLoadProgress;
  constructor Create; virtual;
  constructor CreateFromFile(const FileName:String); virtual;
  destructor Destroy; override;
  procedure AddToNodeList(Chunk: PChunk3DS);
  procedure AssignParentNames;
  procedure CheckListNodeIDs;
  function FindNodeByID(ID: SmallInt): PNodeList;
  function GetChunkNodeID(Chunk: PChunk3DS): SmallInt;
  function IsNode(Tag: Word): Boolean;
  procedure KFAddParentName(Chunk: PChunk3DS; Name: String);
  procedure MakeNode(var Node: PNodeList);
  procedure ParseDatabase;
  procedure ReadXDataEntryChildren(Parent: PChunk3DS);
  procedure ReleaseNodeList;
  procedure ReleaseStream;
  procedure CreateDatabase;
  procedure InitDatabase;
  procedure ClearLists;
  procedure LoadFromStream(const aStream : TStream);
  procedure ReadChildren(Parent: PChunk3DS);
  procedure ReleaseDatabase;
  function InitChunkData(Chunk: PChunk3DS): Pointer;
  function ReadByte: Byte;
  function ReadShort: SmallInt;
  function ReadCardinal: Cardinal;
  function ReadInteger: Integer;
  function ReadSingle: Single;
  function ReadWord: Word;
  procedure ReadData(Size: Integer; Data: Pointer);
  function ReadString: String;
  procedure ReadHeader(var ChunkType: Word; var ChunkSize: Cardinal);
  function ReadPoint: TPoint3DS;
  function ReadTrackHeader: TTrackHeader3DS;
  function ReadKeyHeader: TKeyHeader3DS;
  procedure SeekChild(Chunk: PChunk3DS);
  procedure ReadChunkData(Chunk:PChunk3DS); { native boundary; never installed }
 end;
implementation
uses C3Const3DS,C3Utils3DS,SysUtils;
constructor TMaterialList.Create(AOwner: TFile3DS);

begin
  FOwner := AOwner;
  FLocalList := TList.Create;
end;

destructor TMaterialList.Destroy;

begin
  FLocalList.Free;
  inherited Destroy;
end;

procedure TMaterialList.ClearList;

var I : Integer;
    Mat : PMaterial3DS;

begin
  for I := 0 to FLocalList.Count - 1 do
    if FLocalList[I] <> nil then
    begin
      Mat := FLocalList[I];
      // free structure data
      ReleaseMaterial(Mat);
    end;
  FLocalList.Count := 0;
end;

function TMaterialList.GetCount: Integer;

begin
  if (FLocalList.Count = 0)          and
     (FOwner.FDatabase.MatListDirty) then FLocalList.Count := GetMaterialCount(FOwner, FOwner.FDatabase);;
  Result := FLocalList.Count;
end;

function TMaterialList.GetMaterial(Index: Integer): PMaterial3DS;

var NewEntry: PMaterial3DS;

begin
  Result := nil;
  if Count = 0 then Exit; // force reading the list if it was modified

  if FLocalList[Index] = nil then
  begin
    New(NewEntry);
    FillChar(NewEntry^, SizeOf(NewEntry^), 0);
    NewEntry^ := GetMaterialByIndex(FOwner, FOwner.FDatabase, Index);
    FLocalList[Index] := NewEntry;
  end;
  Result := FLocalList[Index];
end;

function TMaterialList.GetMaterialByName(const Name: String): PMaterial3DS;

var Entry: PMaterial3DS;
    Index: Integer;

begin
  Result := nil;
  for Index := 0 to Count - 1 do
  begin
    Entry := GetMaterial(Index);
    if Entry = nil then Continue;
    if CompareText(Entry.Name, Name) = 0 then
    begin
      Result := Entry;
      Break;
    end;
  end;
end;

//----------------- TObjectList ---------------------------------------------------------------------------------------

constructor TObjectList.Create(AOwner: TFile3DS);

begin
  FOwner := AOwner;
  FMeshList := TList.Create;
  FOmniList := TList.Create;
  FSpotList := TList.Create;
  FCameraList := TList.Create;
end;

destructor TObjectList.Destroy;

begin
  ClearLists;
  FMeshList.Free;
  FOmniList.Free;
  FSpotList.Free;
  FCameraList.Free;
  inherited Destroy;
end;

procedure TObjectList.ClearLists;

var I : Integer;

begin
  for I := 0 to FMeshList.Count - 1 do ReleaseMeshObj(FMeshList[I]);
  FMeshList.Clear;

  for I := 0 to FOmniList.Count - 1 do ReleaseLight(FOmniList[I]);
  FOmniList.Clear;

  for I := 0 to FSpotList.Count - 1 do ReleaseLight(FSpotList[I]);
  FSpotList.Clear;

  for I := 0 to FCameraList.Count - 1 do ReleaseCamera(FCameraList[I]);
  FCameraList.Clear;
end;

function TObjectList.GetMeshObjectCount: Integer;

begin
  if FMeshList.Count = 0 then FMeshList.Count := GetMeshCount(FOwner, FOwner.FDatabase);
  Result := FMeshList.Count;
end;

function TObjectList.GetMesh(Index: Integer): PMesh3DS;

var NewEntry : PMesh3DS;

begin
  Result := nil;
  if MeshCount = 0 then Exit; // force reading the list if it was modified

  if FMeshList[Index] = nil then
  begin
    New(NewEntry);
    FillChar(NewEntry^, SizeOf(NewEntry^), 0);
    NewEntry^ := GetMeshByIndex(FOwner, FOwner.FDatabase, Index);
    FMeshList[Index] := NewEntry;
  end;
  Result := FMeshList[Index];
end;

constructor TKeyFramer.Create(AOwner: TFile3DS);

begin
  FOwner := AOwner;
  FMeshMotionList := TList.Create;
  FOmniMotionList := TList.Create;
  FSpotMotionList := TList.Create;
  FCameraMotionList := TList.Create;
end;

destructor TKeyFramer.Destroy;

begin
  ClearLists;
  FMeshMotionList.Free;
  FOmniMotionList.Free;
  FSpotMotionList.Free;
  FCameraMotionList.Free;
  inherited;
end;

procedure TKeyFramer.ClearLists;

var I: Integer;

begin
  for I := 0 to FMeshMotionList.Count - 1 do ReleaseObjectMotion(FMeshMotionList[I]);
  FMeshMotionList.Clear;

  for I := 0 to FOmniMotionList.Count - 1 do ReleaseOmnilightMotion(FOmniMotionList[I]);
  FOmniMotionList.Clear;

  for I := 0 to FSpotMotionList.Count - 1 do ReleaseSpotlightMotion(FSpotMotionList[I]);
  FSpotMotionList.Clear;

  for I := 0 to FCameraMotionList.Count - 1 do ReleaseCameraMotion(FCameraMotionList[I]);
  FCameraMotionList.Clear;

  if assigned(FAmbientMotion) then ReleaseAmbientLightMotion(FAmbientMotion);
  FAmbientMotion := nil;
end;

//----------------- TFile3DS ------------------------------------------------------------------------------------------

constructor TFile3DS.Create;

begin
  FMaterialList := TMaterialList.Create(Self);
  FObjectList := TObjectList.Create(Self);
  FKeyFramer := TKeyFramer.Create(Self);
end;

// CreateFromFile
//

constructor TFile3DS.CreateFromFile(const FileName: String);
begin
   Create;
   FFileName:=FileName;
   FStream:=CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite);
   InitDatabase;
   CreateDatabase;
end;


destructor TFile3DS.Destroy;
begin
   FKeyFramer.Free;
   FObjectList.Free;
   FMaterialList.Free;
   ReleaseDatabase;
   ReleaseStream;
   inherited Destroy;
end;

procedure TFile3DS.AddToNodeList(Chunk: PChunk3DS);

// create a node, put node in list and fill-in structure

var NewNode: PNodeList;
    HdrChunk,
    InstChunk: PChunk3DS;

begin
  MakeNode(NewNode);
  if NewNode = nil then Exit;

  HdrChunk := FindChunk(Chunk, NODE_HDR);
  if HdrChunk = nil then Exit;

  ReadChunkData(HdrChunk);
  if HdrChunk = nil then Exit;

  // fill in node Data
  NewNode.Name := HdrChunk.Data.NodeHdr.ObjName;
  NewNode.ID := GetChunkNodeID(Chunk);
  NewNode.Tag := Chunk.Tag;
  NewNode.ParentID := HdrChunk.Data.NodeHdr.ParentIndex;
  NewNode.Next := nil;
  NewNode.Inst := '';

  // check for instance
  if Chunk.Tag = OBJECT_NODE_TAG then
  begin
    InstChunk := FindChunk(Chunk, INSTANCE_NAME);
    if assigned(InstChunk) then
    begin
      ReadChunkData(InstChunk);
      NewNode.Inst := InstChunk.Data.InstanceName^;
      FreeChunkData(InstChunk);
    end;
  end;
  FreeChunkData(HdrChunk);
end;

procedure TFile3DS.AssignParentNames;

// traverse keyframe data and assign parent names to its own chunk PARENT_NAME
// which is a child of NODE_HDR

var Chunk,
    KfDataChunk,
    HdrChunk,
    NameChunk,
    IdChunk: PChunk3DS;
    I: Integer;
    IDNode,
    IDParentNode: PNodeList;
    Name, Inst: String;

begin
  KfDataChunk := FindChunk(FDatabase.TopChunk, KFDATA);
  if KfDataChunk = nil then Exit;

  // Find chunks in KFRAMER
  for I := 1 to NodeTagCount do
  begin
    Chunk := FindChunk(KfDataChunk, NodeTags[I]);
    while assigned(Chunk) do
    begin
      HdrChunk := FindChunk(Chunk, NODE_HDR);
      if assigned(HdrChunk) then
      begin
        IDChunk := FindChunk(Chunk, NODE_ID);
        if assigned(IDChunk) then
        begin
          ReadChunkData(IDChunk);
          if assigned(IDChunk.Data.KFID) then
          begin
            // Find table entry for node of interest
            IDNode := FindNodeByID(IDChunk.Data.KfID^);
            // no ID (bad) or no parent (ok)
            if assigned(IDNode) and (IDNode.ParentID <> - 1) then
            begin
              // find table entry for parent
              IDParentNode := FindNodeByID(IDNode.ParentID);
              if assigned(IDParentNode) then
              begin
                Name := IDParentNode.Name;
                Inst := IDParentNode.Inst;
              end;

              if Length(Name) > 0 then
              begin
                // concatenate names if there is an inst name
                if Length(Inst) > 0 then Name := Name + '.' + Inst;

                // if PARENT chunk exists, copy into it
                NameChunk := FindChunk(HdrChunk, PARENT_NAME);
                if assigned(NameChunk) then
                begin
                  ReadChunkData(NameChunk);
                  if assigned(NameChunk.Data.InstanceName) then NameChunk.Data.InstanceName^ := Name;
                end
                else KFAddParentName(HdrChunk, Name); // create PARENT_NAME chunk
              end;
            end;
          end;
        end;
      end;
      Chunk := FindNextChunk(Chunk.Sibling, NodeTags[I]);
    end;
  end;
end;

procedure TFile3DS.CheckListNodeIDs;

// Earlier versions (pre 3) of 3dStudio had no node ids, they simply used the order
// in which they came along, if so put in NODE IDs. Assuming that if one node
// has no ID the whole list get renumbered.

var ID: PNodeList;
    Index: SmallInt;

begin
  ID := FNodeList;

  while assigned(ID) do
  begin
    if (ID.ID = KNoID) then // if somebody has no ID renumber list
    begin
      Index := 0;
      ID := FNodeList;
      while assigned(ID) do
      begin
        ID.ID := Index;
        Inc(Index);
        ID := ID.Next;
      end;
      break;
    end;
    ID := ID.Next;
  end;
end;

function TFile3DS.FindNodeByID(ID: SmallInt): PNodeList;

begin
  Result := FNodeList;
  while assigned(Result) do
  begin
    if Result.ID = ID then Break;
    Result := Result.Next;
  end;
end;

function TFile3DS.GetChunkNodeID(Chunk: PChunk3DS): SmallInt;

var IDChunk : PChunk3DS;

begin
  Result := KNoID;
  IDChunk := FindChunk(Chunk, NODE_ID);
  if assigned(IDChunk) then
  begin
    ReadChunkData(IDChunk);
    if assigned(IDChunk.Data.KFID) then Result := IDChunk.Data.KFID^;
    FreeChunkData(IDChunk);
  end;
end;

function TFile3DS.IsNode(Tag: Word): Boolean;

var I : Integer;

begin
  Result := False;
  for I := 1 to NodeTagCount do
    if Tag = NodeTags[I] then
    begin
      Result := True;
      Break;
    end;
end;

procedure TFile3DS.KFAddParentName(Chunk: PChunk3DS; Name: String);

var Temp : PChunk3DS;
    Data : PInstanceName;

begin
  InitChunk(Temp);
  Temp.Tag := PARENT_NAME;
  Data := InitChunkData(Temp);

  Data^ := Name;
  AddChildOrdered(Chunk, Temp);
end;

procedure TFile3DS.MakeNode(var Node: PNodeList);

// add node to linked list (uninitialized)

var ID : PNodeList;

begin
  ID := FNodeList;
  Node := AllocMem(SizeOf(TNodeList));
  if assigned(Node) then
  begin
    // first node ?
    if ID = nil then FNodeList := Node
                else // add to list
    begin
      while assigned(ID.Next) do ID := ID.Next;
      ID.Next := Node;
    end;
  end;
end;

procedure TFile3DS.ParseDatabase;

var Chunk, KfDataChunk : PChunk3DS;

begin
  KfDataChunk := FindChunk(FDatabase.TopChunk, KFDATA);
  if assigned(KfDataChunk) then
  begin
    Chunk := KfDataChunk.Children;
    while assigned(Chunk) do
    begin
      if IsNode(Chunk.Tag) then AddToNodeList(Chunk);
      Chunk := Chunk.Sibling;
    end;
    CheckListNodeIDs;
  end;
end;

procedure TFile3DS.ReadXDataEntryChildren(Parent: PChunk3DS);

var ParentBody: Cardinal;
    Child: PChunk3DS;

begin
  SeekChild(Parent);
  ParentBody := Parent.Position + Parent.Size;

  // satisfy the D4 compiler by castГ­ng the (longint) position to a cardinal
  while Cardinal(FStream.Position) < ParentBody do
  begin
    Child := nil;
    InitChunk(Child);
    Child.Position := FStream.Position;
    ReadHeader(Child.Tag, Child.Size);
    // Validate the child chunk...
    // First, is it a valid header?
    case Child.Tag of
      XDATA_APPNAME,
      XDATA_STRING,
      XDATA_FLOAT,
      XDATA_DOUBLE,
      XDATA_SHORT,
      XDATA_LONG,
      XDATA_VOID,
      XDATA_GROUP,
      XDATA_RFU6,
      XDATA_RFU5,
      XDATA_RFU4,
      XDATA_RFU3,
      XDATA_RFU2,
      XDATA_RFU1:
        begin
          // second, does the size fit inside the XDATA_ENTRY chunk?
          if (Child.Position + Child.Size) <= ParentBody then
          begin
             // chances are its a good subchunk, so add it in
             AddChild(Parent, Child);
             ReadXDataEntryChildren(Child);
          end
          else ReleaseChunk(Child);
        end
    else // must not be a valid chunk, seek to the end of the parent then
      begin
        ReleaseChunk(Child);
        FStream.Position := ParentBody;
      end;
    end;
  end;
end;

procedure TFile3DS.ReleaseNodeList;

var Next: PNodeList;

begin
  while assigned(FNodeList) do
  begin
    Next := FNodeList.Next;
    Dispose(FNodeList);
    FNodeList := Next;
  end;
end;

// ReleaseStream
//

procedure TFile3DS.ReleaseStream;
begin
   if FOwnStream then
      FreeAndNil(FStream)
   else FStream:=nil;
   FOwnStream:=False;
end;

procedure TFile3DS.CreateDatabase;

begin
  with FDatabase do
  begin
    InitChunk(TopChunk);
    FStream.Position := 0;
    ReadHeader(TopChunk.Tag, TopChunk.Size);

    // test header to determine whether it is a top level chunk type
    if (TopChunk.Tag = M3DMAGIC)  or
       (TopChunk.Tag = CMAGIC)    or
       (TopChunk.Tag = MLIBMAGIC) then
    begin
      // gw: set needed max value for ProgressBar
      if Assigned(FOnLoadProgress) then
      FOnLoadProgress(0, FStream.Size);
      // read database structure
      ReadChildren(TopChunk);
      ParseDatabase;
      AssignParentNames;
      ReleaseNodeList;
    end;
  end;
end;

procedure TFile3DS.InitDatabase;

begin
  with FDatabase do
  begin
    TopChunk := nil;
    ObjListDirty := True;
    MatListDirty := True;
    NodeListDirty := True;
    ObjList := nil;
    MatList := nil;
    NodeList := nil;
  end;
end;

procedure TFile3DS.ClearLists;

begin
  FMaterialList.ClearList;
  FObjectList.ClearLists;
  FKeyframer.ClearLists;
  ReleaseDatabase;
end;

// LoadFromFile
//

procedure TFile3DS.LoadFromStream(const aStream : TStream);
begin
   ReleaseStream;
   ClearLists;
   FFileName:='';
   FStream:=aStream;
   InitDatabase;
   CreateDatabase;
end;

procedure TFile3DS.ReadChildren(Parent: PChunk3DS);

var ParentBody: Integer;
    Child: PChunk3DS;

begin
  SeekChild(Parent);
  ParentBody := Parent.Position + Parent.Size;
  while FStream.Position < ParentBody do
  begin
    Child := nil;
    InitChunk(Child);
    // gw: set ProgressBar current position
    if Assigned(FOnLoadProgress) then
    FOnLoadProgress(FStream.Position, 0);

    Child.Position := FStream.Position;
    ReadHeader(Child.Tag, Child.Size);
    AddChild(Parent, Child);
    if Child.Tag = XDATA_ENTRY then ReadXDataEntryChildren(Child)
                               else ReadChildren(Child);
  end;
end;

procedure TFile3DS.ReleaseDatabase;

begin
  with FDatabase do
  begin
    if assigned(TopChunk) then ReleaseChunk(TopChunk);
    if assigned(ObjList) then ReleaseChunkList(ObjList);
    if assigned(MatList) then ReleaseChunkList(MatList);
    if assigned(NodeList) then ReleaseChunkList(NodeList);
  end;
end;

function TFile3DS.InitChunkData(Chunk: PChunk3DS): Pointer;

begin
  case Chunk.Tag of
    COLOR_F:
      Chunk.Data.ColorF := AllocMem(SizeOf(TColorF));
    LIN_COLOR_F:
      Chunk.Data.LinColorF := AllocMem(SizeOf(TLinColorF));
    COLOR_24:
      Chunk.Data.Color24 := AllocMem(SizeOf(TColor24));
    LIN_COLOR_24:
      Chunk.Data.LinColor24 := AllocMem(SizeOf(TLinColor24));
    INT_PERCENTAGE:
      Chunk.Data.IntPercentage := AllocMem(SizeOf(TIntPercentage));
    FLOAT_PERCENTAGE:
      Chunk.Data.FloatPercentage := AllocMem(SizeOf(TFloatPercentage));
    MAT_MAPNAME:
      Chunk.Data.MatMapname := AllocMem(SizeOf(TMatMapname));
    M3D_VERSION:
      Chunk.Data.M3dVersion := AllocMem(SizeOf(TM3dVersion));
    MESH_VERSION:
      Chunk.Data.MeshVersion := AllocMem(SizeOf(TMeshVersion));
    MASTER_SCALE:
      Chunk.Data.MasterScale := AllocMem(SizeOf(TMasterScale));
    LO_SHADOW_BIAS:
      Chunk.Data.LoShadowBias := AllocMem(SizeOf(TLoShadowBias));
    SHADOW_FILTER:
      Chunk.Data.ShadowFilter := AllocMem(SizeOf(TShadowFilter));
    SHADOW_RANGE:
      Chunk.Data.ShadowRange := AllocMem(SizeOf(TShadowRange));
    HI_SHADOW_BIAS:
      Chunk.Data.HiShadowBias := AllocMem(SizeOf(THiShadowBias));
    RAY_BIAS:
      Chunk.Data.RayBias := AllocMem(SizeOf(TRayBias));
    SHADOW_MAP_SIZE:
      Chunk.Data.ShadowMapSize := AllocMem(SizeOf(TShadowMapSize));
    SHADOW_SAMPLES:
      Chunk.Data.ShadowSamples := AllocMem(SizeOf(TShadowSamples));
    O_CONSTS:
      Chunk.Data.OConsts := AllocMem(SizeOf(TOConsts));
    BIT_MAP:
      Chunk.Data.BitMapName := AllocMem(SizeOf(TBitMapName));
    V_GRADIENT:
      Chunk.Data.VGradient := AllocMem(SizeOf(TVGradient));
    FOG:
      Chunk.Data.Fog := AllocMem(SizeOf(TFog));
    LAYER_FOG:
      Chunk.Data.LayerFog := AllocMem(SizeOf(TLayerFog));
    DISTANCE_CUE:
      Chunk.Data.DistanceCue := AllocMem(SizeOf(TDistanceCue));
    VIEW_TOP,
    VIEW_BOTTOM,
    VIEW_LEFT,
    VIEW_RIGHT,
    VIEW_FRONT,
    VIEW_BACK:
      Chunk.Data.ViewStandard := AllocMem(SizeOf(TViewStandard));
    VIEW_USER:
      Chunk.Data.ViewUser := AllocMem(SizeOf(TViewUser));
    VIEW_CAMERA:
      Chunk.Data.ViewCamera := AllocMem(SizeOf(TViewCamera));
    MAT_NAME:
      Chunk.Data.MatName := AllocMem(SizeOf(TMatName));
    MAT_SHADING:
      Chunk.Data.MatShading := AllocMem(SizeOf(TMatShading));
    MAT_ACUBIC:
      Chunk.Data.MatAcubic := AllocMem(SizeOf(TMatAcubic));
    MAT_SXP_TEXT_DATA,
    MAT_SXP_TEXT2_DATA,
    MAT_SXP_OPAC_DATA,
    MAT_SXP_BUMP_DATA,
    MAT_SXP_SPEC_DATA,
    MAT_SXP_SHIN_DATA,
    MAT_SXP_SELFI_DATA,
    MAT_SXP_TEXT_MASKDATA,
    MAT_SXP_TEXT2_MASKDATA,
    MAT_SXP_OPAC_MASKDATA,
    MAT_SXP_BUMP_MASKDATA,
    MAT_SXP_SPEC_MASKDATA,
    MAT_SXP_SHIN_MASKDATA,
    MAT_SXP_SELFI_MASKDATA,
    MAT_SXP_REFL_MASKDATA,
    PROC_DATA:
      Chunk.Data.IpasData := AllocMem(SizeOf(TIpasData));
    MAT_WIRESIZE:
      Chunk.Data.MatWireSize := AllocMem(SizeOf(TMatWireSize));
    MAT_MAP_TILING:
      Chunk.Data.MatMapTiling := AllocMem(SizeOf(TMatMapTiling));
    MAT_MAP_TEXBLUR:
      Chunk.Data.MatMapTexblur := AllocMem(SizeOf(TMatMapTexblur));
    MAT_MAP_USCALE:
      Chunk.Data.MatMapUScale := AllocMem(SizeOf(TMatMapUScale));
    MAT_MAP_VSCALE:
      Chunk.Data.MatMapVScale := AllocMem(SizeOf(TMatMapVScale));
    MAT_MAP_UOFFSET:
      Chunk.Data.MatMapUOffset := AllocMem(SizeOf(TMatMapUOffset));
    MAT_MAP_VOFFSET:
      Chunk.Data.MatMapVOffset := AllocMem(SizeOf(TMatMapVOffset));
    MAT_MAP_ANG:
      Chunk.Data.MatMapAng := AllocMem(SizeOf(TMatMapAng));
    MAT_MAP_COL1:
      Chunk.Data.MatMapCol1 := AllocMem(SizeOf(TMatMapCol1));
    MAT_MAP_COL2:
      Chunk.Data.MatMapCol2 := AllocMem(SizeOf(TMatMapCol2));
    MAT_MAP_RCOL:
      Chunk.Data.MatMapRCol := AllocMem(SizeOf(TMatMapRCol));
    MAT_MAP_GCOL:
      Chunk.Data.MatMapGCol := AllocMem(SizeOf(TMatMapGCol));
    MAT_MAP_BCOL:
      Chunk.Data.MatMapBCol := AllocMem(SizeOf(TMatMapBCol));
    MAT_BUMP_PERCENT:
      Chunk.Data.MatBumpPercent := AllocMem(SizeOf(TMatBumpPercent));
    NAMED_OBJECT:
      Chunk.Data.NamedObject := AllocMem(SizeOf(TNamedObject));
    POINT_ARRAY:
      Chunk.Data.PointArray := AllocMem(SizeOf(TPointArray));
    POINT_FLAG_ARRAY       :
      Chunk.Data.PointFlagArray := AllocMem(SizeOf(TPointFlagArray));
    FACE_ARRAY:
      Chunk.Data.FaceArray := AllocMem(SizeOf(TFaceArray));
    MSH_MAT_GROUP:
      Chunk.Data.MshMatGroup := AllocMem(SizeOf(TMshMatGroup));
    MSH_BOXMAP:
      Chunk.Data.MshBoxmap := AllocMem(SizeOf(TMshBoxmap));
    SMOOTH_GROUP:
      Chunk.Data.SmoothGroup := AllocMem(SizeOf(TSmoothGroup));
    TEX_VERTS:
      Chunk.Data.TexVerts := AllocMem(SizeOf(TTexVerts));
    MESH_MATRIX:
      Chunk.Data.MeshMatrix := AllocMem(SizeOf(TMeshMatrix));
    MESH_COLOR:
      Chunk.Data.MeshColor := AllocMem(SizeOf(TMeshColor));
    MESH_TEXTURE_INFO:
      Chunk.Data.MeshTextureInfo := AllocMem(SizeOf(TMeshTextureInfo));
    PROC_NAME:
      Chunk.Data.ProcName := AllocMem(SizeOf(TProcName));
    N_DIRECT_LIGHT:
      Chunk.Data.NDirectLight := AllocMem(SizeOf(TNDirectLight));
    DL_EXCLUDE:
      Chunk.Data.DlExclude := AllocMem(SizeOf(TDlExclude));
    DL_INNER_RANGE:
      Chunk.Data.DlInnerRange := AllocMem(SizeOf(TDlInnerRange));
    DL_OUTER_RANGE:
      Chunk.Data.DlOuterRange := AllocMem(SizeOf(TDlOuterRange));
    DL_MULTIPLIER:
      Chunk.Data.DlMultiplier := AllocMem(SizeOf(TDlMultiplier));
    DL_SPOTLIGHT:
      Chunk.Data.DlSpotlight := AllocMem(SizeOf(TDlSpotlight));
    DL_LOCAL_SHADOW2:
      Chunk.Data.DlLocalShadow2 := AllocMem(SizeOf(TDlLocalShadow2));
    DL_SPOT_ROLL:
      Chunk.Data.DlSpotRoll := AllocMem(SizeOf(TDlSpotRoll));
    DL_SPOT_ASPECT:
      Chunk.Data.DlSpotAspect := AllocMem(SizeOf(TDlSpotAspect));
    DL_SPOT_PROJECTOR:
      Chunk.Data.DlSpotProjector := AllocMem(SizeOf(TDlSpotProjector));
    DL_RAY_BIAS:
      Chunk.Data.DlRayBias := AllocMem(SizeOf(TDlRayBias));
    N_CAMERA:
      Chunk.Data.NCamera := AllocMem(SizeOf(TNCamera));
    CAM_RANGES:
      Chunk.Data.CamRanges := AllocMem(SizeOf(TCamRanges));
    VIEWPORT_LAYOUT:
      Chunk.Data.ViewportLayout := AllocMem(SizeOf(TViewportLayout));
    VIEWPORT_SIZE:
      Chunk.Data.ViewportSize := AllocMem(SizeOf(TViewportSize));
    VIEWPORT_DATA_3,
    VIEWPORT_DATA:
      Chunk.Data.ViewportData := AllocMem(SizeOf(TViewportData));
    XDATA_ENTRY:
      Chunk.Data.XDataEntry := AllocMem(SizeOf(TXDataEntry));
    XDATA_APPNAME:
      Chunk.Data.XDataAppName := AllocMem(SizeOf(TXDataAppName));
    XDATA_STRING:
      Chunk.Data.XDataString := AllocMem(SizeOf(TXDataString));
    KFHDR:
      Chunk.Data.KFHdr := AllocMem(SizeOf(TKFHdr));
    KFSEG:
      Chunk.Data.KFSeg := AllocMem(SizeOf(TKFSeg));
    KFCURTIME:
      Chunk.Data.KFCurtime := AllocMem(SizeOf(TKFCurtime));
    NODE_ID:
      Chunk.Data.KFId := AllocMem(SizeOf(TKFId));
    NODE_HDR:
      Chunk.Data.NodeHdr := AllocMem(SizeOf(TNodeHdr));
    PIVOT:
      Chunk.Data.Pivot := AllocMem(SizeOf(TPivot));
    INSTANCE_NAME,
    PARENT_NAME:
      Chunk.Data.InstanceName := AllocMem(SizeOf(TInstanceName));
    MORPH_SMOOTH:
      Chunk.Data.MorphSmooth := AllocMem(SizeOf(TMorphSmooth));
    BOUNDBOX:
      Chunk.Data.BoundBox := AllocMem(SizeOf(TBoundBox));
    POS_TRACK_TAG:
      Chunk.Data.PosTrackTag := AllocMem(SizeOf(TPosTrackTag));
    COL_TRACK_TAG:
      Chunk.Data.ColTrackTag := AllocMem(SizeOf(TColTrackTag));
    ROT_TRACK_TAG:
      Chunk.Data.RotTrackTag := AllocMem(SizeOf(TRotTrackTag));
    SCL_TRACK_TAG:
      Chunk.Data.ScaleTrackTag := AllocMem(SizeOf(TScaleTrackTag));
    MORPH_TRACK_TAG:
      Chunk.Data.MorphTrackTag := AllocMem(SizeOf(TMorphTrackTag));
    FOV_TRACK_TAG:
      Chunk.Data.FovTrackTag := AllocMem(SizeOf(TFovTrackTag));
    ROLL_TRACK_TAG:
      Chunk.Data.RollTrackTag := AllocMem(SizeOf(TRollTrackTag));
    HOT_TRACK_TAG:
      Chunk.Data.HotTrackTag := AllocMem(SizeOf(THotTrackTag));
    FALL_TRACK_TAG:
      Chunk.Data.FallTrackTag := AllocMem(SizeOf(TFallTrackTag));
    HIDE_TRACK_TAG:
      Chunk.Data.HideTrackTag := AllocMem(SizeOf(THideTrackTag));
    M3DMAGIC,                // Chunks who consist entirely of children
    MLIBMAGIC,
    MDATA,
    AMBIENT_LIGHT,
    SOLID_BGND,
    DEFAULT_VIEW,
    MAT_ENTRY,
    MAT_AMBIENT,
    MAT_DIFFUSE,
    MAT_SPECULAR,
    MAT_SHININESS,
    MAT_SHIN2PCT,
    MAT_SHIN3PCT,
    MAT_TRANSPARENCY,
    MAT_XPFALL,
    MAT_REFBLUR,
    MAT_SELF_ILPCT,
    MAT_TEXMAP,
    MAT_TEXMASK,
    MAT_TEX2MAP,
    MAT_TEX2MASK,
    MAT_OPACMAP,
    MAT_OPACMASK,
    MAT_REFLMAP,
    MAT_REFLMASK,
    MAT_BUMPMAP,
    MAT_BUMPMASK,
    MAT_SPECMAP,
    MAT_SPECMASK,
    MAT_SHINMAP,
    MAT_SHINMASK,
    MAT_SELFIMAP,
    MAT_SELFIMASK,
    N_TRI_OBJECT,
    KFDATA,
    AMBIENT_NODE_TAG,
    OBJECT_NODE_TAG,
    CAMERA_NODE_TAG,
    TARGET_NODE_TAG,
    LIGHT_NODE_TAG,
    SPOTLIGHT_NODE_TAG,
    L_TARGET_NODE_TAG,
    CMAGIC,
    XDATA_SECTION,
    XDATA_GROUP:
      Chunk.Data.Dummy := nil;
  else // A truely hideous thing to do but it helps with unknown chunks
      // Don't mess with dataless chunks
    if Chunk.Size > 6 then Chunk.Data.Dummy := AllocMem(Chunk.Size - 6)
                      else Chunk.Data.Dummy := nil;
  end; // end of case
  Result := Chunk.Data.Dummy; // returns the pointer should someone want it
end;

function TFile3DS.ReadByte: Byte;

begin
  FStream.ReadBuffer(Result, 1);
end;

function TFile3DS.ReadShort: SmallInt;

begin
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

function TFile3DS.ReadCardinal: Cardinal;

begin
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

function TFile3DS.ReadInteger: Integer;

begin
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

function TFile3DS.ReadSingle: Single;

begin
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

function TFile3DS.ReadWord: Word;

begin
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

procedure TFile3DS.ReadData(Size: Integer; Data: Pointer);
begin
   FStream.ReadBuffer(Data^, Size);
end;

function TFile3DS.ReadString: String;

var Len: Integer;
    Buffer: array[Byte] of Char;

begin
  Len := 0;
  repeat
    FStream.Read(Buffer[Len], 1);
    Inc(Len);
  until Buffer[Len - 1] = #0;
  SetString(Result, Buffer, Len - 1); // not the null byte
end;

procedure TFile3DS.ReadHeader(var ChunkType: Word; var ChunkSize: Cardinal);

begin
  ChunkType := ReadWord;
  ChunkSize := ReadCardinal;
end;

function TFile3DS.ReadPoint: TPoint3DS;

begin
  Result := DefPoint3DS;
  FStream.ReadBuffer(Result, SizeOf(Result));
end;

function TFile3DS.ReadTrackHeader: TTrackHeader3DS;

begin
  Result := DefTrackHeader3DS;
  Result.Flags := ReadWord;
  Result.nu1 := ReadCardinal;
  Result.nu2 := ReadCardinal;
  Result.KeyCount := ReadCardinal;
end;

function TFile3DS.ReadKeyHeader: TKeyHeader3DS;

begin
  Result := DefKeyHeader3DS;
  Result.time := ReadCardinal;
  Result.rflags := ReadWord;
  if (Result.rflags and KeyUsesTension3DS) > 0 then Result.tension := ReadSingle;
  if (Result.rflags and KeyUsesCont3DS) > 0 then Result.continuity := ReadSingle;
  if (Result.rflags and KeyUsesBias3DS) > 0 then Result.bias := ReadSingle;
  if (Result.rflags and KeyUsesEaseTo3DS) > 0 then Result.easeto := ReadSingle;
  if (Result.rflags and KeyUsesEaseFrom3DS) > 0 then Result.easefrom := ReadSingle;
end;

procedure TFile3DS.SeekChild(Chunk: PChunk3DS);

// Function skips to next Chunk on disk by seeking the next file position

var Offset : Integer;
    Dummy: String;

begin
  Offset := 0;
  case Chunk.Tag of
    M3DMAGIC,
    SMAGIC,
    LMAGIC,
    MATMAGIC,
    MLIBMAGIC,
    MDATA,
    AMBIENT_LIGHT,
    SOLID_BGND,
    DEFAULT_VIEW,
    MAT_ENTRY,
    MAT_AMBIENT,
    MAT_DIFFUSE,
    MAT_SPECULAR,
    MAT_SHININESS,
    MAT_SHIN2PCT,
    MAT_SHIN3PCT,
    MAT_TRANSPARENCY,
    MAT_XPFALL,
    MAT_REFBLUR,
    MAT_SELF_ILPCT,
    MAT_TEXMAP,
    MAT_TEXMASK,
    MAT_TEX2MAP,
    MAT_TEX2MASK,
    MAT_OPACMAP,
    MAT_OPACMASK,
    MAT_REFLMAP,
    MAT_REFLMASK,
    MAT_BUMPMAP,
    MAT_BUMPMASK,
    MAT_SPECMAP,
    MAT_SPECMASK,
    MAT_SHINMAP,
    MAT_SHINMASK,
    MAT_SELFIMAP,
    MAT_SELFIMASK,
    N_TRI_OBJECT,
    XDATA_SECTION,
    XDATA_ENTRY,
    KFDATA,
    OBJECT_NODE_TAG,
    CAMERA_NODE_TAG,
    TARGET_NODE_TAG,
    LIGHT_NODE_TAG,
    SPOTLIGHT_NODE_TAG,
    L_TARGET_NODE_TAG,
    AMBIENT_NODE_TAG,
    CMAGIC :
      ; // do nothing
    M3D_VERSION:
      Offset := SizeOf(Integer);
    COLOR_F:
      Offset := 3 * SizeOf(Single);
    COLOR_24:
      Offset := 3 * SizeOf(Byte);
    INT_PERCENTAGE:
      Offset := SizeOf(SmallInt);
    FLOAT_PERCENTAGE:
      Offset := SizeOf(Single);
    MAT_MAPNAME:
      Dummy := ReadString;
    MESH_VERSION:
      Offset := SizeOf(Integer);
    MASTER_SCALE:
      Offset := SizeOf(Single);
    LO_SHADOW_BIAS:
      Offset := SizeOf(Single);
    HI_SHADOW_BIAS:
      Offset := SizeOf(Single);
    SHADOW_MAP_SIZE:
      Offset := SizeOf(SmallInt);
    SHADOW_SAMPLES:
      Offset := SizeOf(SmallInt);
    O_CONSTS:
      Offset := 12;
    V_GRADIENT:
      Offset := SizeOf(Single);
    NAMED_OBJECT:
      Dummy := ReadString;
    BIT_MAP:
      Dummy := ReadString;
    FOG:
      Offset := 4 * SizeOf(Single);
    LAYER_FOG         :
      Offset := 3 * SizeOf(Single) + SizeOf(Integer);
    DISTANCE_CUE:
      Offset := 4 * SizeOf(Single);
    N_DIRECT_LIGHT:
      Offset := 12;
    DL_SPOTLIGHT:
      Offset := 12 + 2 * SizeOf(Single);
    N_CAMERA:
      Offset := 24 + 2 * SizeOf(Single);
    VIEWPORT_LAYOUT:
      Offset := 7 * SizeOf(SmallInt);
    VIEW_TOP,
    VIEW_BOTTOM,
    VIEW_LEFT,
    VIEW_RIGHT,
    VIEW_FRONT,
    VIEW_BACK:
      Offset := 12 + SizeOf(Single);
    VIEW_USER:
      Offset := 12 + 4 * SizeOf(Single);
    VIEW_CAMERA:
      Dummy := ReadString;
    MAT_NAME:
      Dummy := ReadString;
    MAT_ACUBIC:
      Offset := 2 * SizeOf(Byte) + 2 * SizeOf(Integer) + SizeOf(SmallInt);
    POINT_ARRAY,
    POINT_FLAG_ARRAY:
      Offset := Chunk.Size - 6;
    FACE_ARRAY:
      Offset := ReadWord * SizeOf(SmallInt) * 4;
    MSH_MAT_GROUP:
      Offset := Chunk.Size - 6;
    SMOOTH_GROUP:
      Offset := Chunk.Size - 6;
    TEX_VERTS:
      Offset := Chunk.Size - 6;
    MESH_MATRIX:
      Offset := 12 * SizeOf(Single);
    MESH_TEXTURE_INFO:
      Offset := Chunk.Size - 6;
    PROC_NAME:
      Dummy := ReadString;
    DL_LOCAL_SHADOW2:
      Offset := 2 * SizeOf(Single) + SizeOf(SmallInt);
    KFHDR:
      begin
        ReadShort;
        Dummy := ReadString;
        ReadInteger;
      end;
    KFSEG:
      Offset := 2 * SizeOf(Integer);
    KFCURTIME:
      Offset := SizeOf(Integer);
    NODE_HDR:
      begin
        Dummy := ReadString;
        Offset := 2 * SizeOf(SmallInt) + SizeOf(SmallInt);
      end;
    NODE_ID:
      Offset := SizeOf(SmallInt);
    PIVOT:
      Offset := 12;
    INSTANCE_NAME:
      Dummy := ReadString;
    MORPH_SMOOTH:
      Offset := SizeOf(Single);
    BOUNDBOX:
      Offset := 24;
    VPDATA:
      Offset := SizeOf(Integer);
  else
    Offset := Chunk.Size - 6;
  end;
  FStream.Seek(Offset, soFromCurrent);
end;

procedure TFile3DS.ReadChunkData(Chunk:PChunk3DS);
begin FixtureReadChunkData(Self,Chunk); end;

end.
