unit XMeshObjectsLibrary;

interface

uses OSWState, Classes, SysUtils, OSWVectorFileObjects, OSWGeometry, OSWPersistentClasses, OSWVectorLists, OSWScene, OSWTexture;

type
  TXMeshObjectsLibrary = class;
  TXMeshObjectsData = class(TObject) // @size $2C
  public
    Handles: TPersistentObjectList; // @offset $04
    MeshObjects: TMeshObjectList; // @offset $08
    FileName: AnsiString; // @offset $0C
    LibraryOwner: TXMeshObjectsLibrary; // @offset $10
    RefCount: Integer; // @offset $14
    PooledPositions: TAffineVectorList; // @offset $18
    PooledNormals: TAffineVectorList; // @offset $1C
    PooledTexCoords: TAffineVectorList; // @offset $20
    PooledColors: TVectorList; // @offset $24
    PooledVertexCount: Integer; // @offset $28
    constructor Create(Mesh: TOSWBaseMesh; Owner: TXMeshObjectsLibrary; const Name: AnsiString); virtual; // @addr $55B634 @slot $00
    destructor Destroy; override;// @addr $55B6C4
    procedure AddRef; // @addr $55B730
    procedure Release; // @addr $55B740
  end;

  TXMeshObjectsLibrary = class(TObject) // @size $10
  public
    Items: TPersistentObjectList; // @offset $04
    Viewer: TOSWMemoryViewer; // @offset $08
    RenderItems: TPersistentObjectList; // @offset $0C
    constructor Create; virtual; // @addr $55B760 @slot $00
    destructor Destroy; override;// @addr $55B7CC
    procedure Clear; // @addr $55B810
    function Get(const Name: AnsiString): TXMeshObjectsData; overload; // @addr $55B850 @identity Find
    function Get(Index: Integer): TXMeshObjectsData; overload; // @addr $55B870 @identity GetItem
    function Add(Mesh: TOSWBaseMesh; const Name: AnsiString): TXMeshObjectsData; // @addr $55B884
    function IndexOfFileMeshObjects(const Name: AnsiString): Integer; // @addr $55B8AC
    function AddUniqEffect(Obj: TOSWObjectEffect): Boolean; // @addr $55B8F4
    procedure DoApplyEffects(var RCI: TRenderContextInfo); // @addr $55B954
    procedure DoUnApplyEffects(var RCI: TRenderContextInfo); // @addr $55B988
    procedure ClearEffects; // @addr $55B948
    function Count: Integer; // @unbound
    procedure Delete(const Name: AnsiString); overload; // @unbound
    procedure Delete(Index: Integer); overload; // @unbound
  end;

function NullMeshObjectsData: TXMeshObjectsData; // @addr $55B60C

implementation

uses OSWFileOSM, OSWFileLWO, OSWFileOSS, OSWFileObj;

var
  EmptyMeshData: TXMeshObjectsData; // @addr $9030BC

{ @routine $55B60C NullMeshObjectsData }
function NullMeshObjectsData: TXMeshObjectsData;
begin
  if not Assigned(EmptyMeshData) then EmptyMeshData := TXMeshObjectsData.Create(nil, nil, '');
  Result := EmptyMeshData;
end;
{ @end $55B60C }

{ @routine $55B634 TXMeshObjectsData_Create }
constructor TXMeshObjectsData.Create(Mesh: TOSWBaseMesh; Owner: TXMeshObjectsLibrary; const Name: AnsiString);
begin
  inherited Create;
  RefCount := 0;
  LibraryOwner := Owner;
  Handles := TPersistentObjectList.Create;
  MeshObjects := TMeshObjectList.CreateOwned(Mesh);
  FileName := Name;
  PooledPositions := nil;
  PooledNormals := nil;
  PooledTexCoords := nil;
  PooledColors := nil;
  PooledVertexCount := 0;
end;
{ @end $55B634 }

{ @routine $55B6C4 TXMeshObjectsData_Destroy }
destructor TXMeshObjectsData.Destroy;
var Owner: TXMeshObjectsLibrary;
begin
  Owner := LibraryOwner;
  LibraryOwner := nil;
  if Assigned(Owner) then Owner.Items.Remove(Self);
  Handles.CleanFree;
  MeshObjects.CleanFree;
  PooledPositions.Free;
  PooledNormals.Free;
  PooledTexCoords.Free;
  PooledColors.Free;
  inherited Destroy;
end;
{ @end $55B6C4 }

{ @routine $55B730 TXMeshObjectsData_AddRef }
procedure TXMeshObjectsData.AddRef;
begin
  if Assigned(Self) and (EmptyMeshData <> Self) then Inc(RefCount);
end;
{ @end $55B730 }

{ @routine $55B740 TXMeshObjectsData_Release }
procedure TXMeshObjectsData.Release;
begin
  if Assigned(Self) and (EmptyMeshData <> Self) then
  begin
    RefCount := RefCount - 1;
    if RefCount = 0 then Destroy;
  end;
end;
{ @end $55B740 }

{ @routine $55B760 TXMeshObjectsLibrary_Create }
constructor TXMeshObjectsLibrary.Create;
begin
  inherited Create;
  Items := TPersistentObjectList.Create;
  Items.ReleaseStorageOnClear := False;
  Viewer := TOSWMemoryViewer.Create(nil);
  RenderItems := TPersistentObjectList.Create;
end;
{ @end $55B760 }

{ @routine $55B7CC TXMeshObjectsLibrary_Destroy }
destructor TXMeshObjectsLibrary.Destroy;
begin
  Clear;
  Items.Free;
  Viewer.Free;
  RenderItems.Free;
  inherited Destroy;
end;
{ @end $55B7CC }

{ @routine $55B810 TXMeshObjectsLibrary_Clear }
procedure TXMeshObjectsLibrary.Clear;
var I: Integer;
begin
  for I := Items.Count - 1 downto 0 do
  begin
    TXMeshObjectsData(Items.Get(I)).LibraryOwner := nil;
    TXMeshObjectsData(Items.Get(I)).Release;
  end;
  Items.Clear;
end;
{ @end $55B810 }

{ @routine $55B850 TXMeshObjectsLibrary_Find }
function TXMeshObjectsLibrary.Get(const Name: AnsiString): TXMeshObjectsData; // @identity Find
var I: Integer;
begin
  I := IndexOfFileMeshObjects(Name);
  if I >= 0 then Result := Get(I) else Result := nil;
end;
{ @end $55B850 }

{ @routine $55B870 TXMeshObjectsLibrary_GetItem }
function TXMeshObjectsLibrary.Get(Index: Integer): TXMeshObjectsData; // @identity GetItem
begin
  Result := TXMeshObjectsData(Items.Get(Index));
end;
{ @end $55B870 }

{ @routine $55B884 TXMeshObjectsLibrary_Add }
function TXMeshObjectsLibrary.Add(Mesh: TOSWBaseMesh; const Name: AnsiString): TXMeshObjectsData;
begin
  Result := TXMeshObjectsData.Create(Mesh, Self, Name);
  Items.Add(Result);
end;
{ @end $55B884 }

function TXMeshObjectsLibrary.Count: Integer;
begin
  Result := Items.Count;
end;

procedure TXMeshObjectsLibrary.Delete(const Name: AnsiString);
var
  Index: Integer;
begin
  Index := IndexOfFileMeshObjects(Name);
  if Index >= 0 then Delete(Index);
end;

procedure TXMeshObjectsLibrary.Delete(Index: Integer);
var
  Data: TXMeshObjectsData;
begin
  if (Index >= 0) and (Index < Items.Count) then
  begin
    Data := TXMeshObjectsData(Items.Get(Index));
    Data.LibraryOwner := nil;
    Items.Delete(Index);
    Data.Release;
  end;
end;

{ @routine $55B8AC TXMeshObjectsLibrary_IndexOfFileMeshObjects }
function TXMeshObjectsLibrary.IndexOfFileMeshObjects(const Name: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to Items.Count - 1 do
    if SameText(TXMeshObjectsData(Items.Get(I)).FileName, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $55B8AC }

{ @routine $55B8F4 TXMeshObjectsLibrary_AddUniqEffect }
function TXMeshObjectsLibrary.AddUniqEffect(Obj: TOSWObjectEffect): Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to RenderItems.Count - 1 do
    if TObject(RenderItems.Get(I)).ClassType = Obj.ClassType then Exit;
  RenderItems.Add(Obj);
  Result := True;
end;
{ @end $55B8F4 }

{ @routine $55B948 TXMeshObjectsLibrary_ClearEffects }
procedure TXMeshObjectsLibrary.ClearEffects;
begin
  RenderItems.SetCount(0);
end;
{ @end $55B948 }

{ @routine $55B954 TXMeshObjectsLibrary_DoApplyEffects }
procedure TXMeshObjectsLibrary.DoApplyEffects(var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to RenderItems.Count - 1 do
    TOSWObjectEffect(RenderItems.List^[I]).DoApplyDrawArrays(RCI);
end;
{ @end $55B954 }

{ @routine $55B988 TXMeshObjectsLibrary_DoUnApplyEffects }
procedure TXMeshObjectsLibrary.DoUnApplyEffects(var RCI: TRenderContextInfo);
var
  I: Integer;
begin
  for I := 0 to RenderItems.Count - 1 do
    TOSWObjectEffect(RenderItems.List^[I]).DoUnApplyDrawArrays(RCI);
end;
{ @end $55B988 }

// @unit-initialization $55BA00
// @unit-finalization $55B9BC
initialization
  EmptyMeshData := nil;
finalization
  if EmptyMeshData <> nil then
    EmptyMeshData.Free;
end.
