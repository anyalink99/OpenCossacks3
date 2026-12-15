unit OSWInstancePool;

interface

uses OSWPersistentClasses, OSWTexture, OSWScene, OSWState;

type
  TInstancePool = procedure(var RCI: TRenderContextInfo; const Sender: TObject) of object;

  TOSWInstancePoolItem = class(TObject) // @size $18
  public
    Instances: TPersistentObjectList; // @offset $04
    Key: TOSWLibMaterial; // @offset $08
    OnInstancePool: TInstancePool; // @offset $10
    constructor Create(AKey: TOSWLibMaterial); virtual; // @addr $541550 @slot $00
    destructor Destroy; override; // @addr $5415A8
  end;

  TInstancePoolMode = (ipmNone, ipmPrepare); // @size $01

  TOSWInstancePoolCollection = class(TObject) // @size $0C
  public
    Items: TPersistentObjectList; // @offset $04
    Mode: TInstancePoolMode; // @offset $08
    constructor Create; virtual; // @addr $5415D8 @slot $00
    destructor Destroy; override; // @addr $54161C
    procedure Clean; // @addr $541650
    procedure Clear; // @addr $54165C
    function PoolFor(Key: TOSWLibMaterial): TOSWInstancePoolItem; // @addr $541688
    function RequestPoolFor(Key: TOSWLibMaterial): TOSWInstancePoolItem; // @addr $5416B4
    procedure AddInstance(Key: TOSWLibMaterial; Instance: TOSWBaseSceneObject); // @addr $5416EC
    procedure BeginPrepare; // @addr $54170C
    procedure EndPrepare; // @addr $54171C
  end;

implementation

{ @routine $541550 TOSWInstancePoolItem_Create }
constructor TOSWInstancePoolItem.Create(AKey: TOSWLibMaterial);
begin
  Key := AKey;
  Instances := TPersistentObjectList.Create;
  Instances.ReleaseStorageOnClear := False;
  OnInstancePool := nil;
end;
{ @end $541550 }

{ @routine $5415A8 TOSWInstancePoolItem_Destroy }
destructor TOSWInstancePoolItem.Destroy;
begin
  Instances.CleanFree;
  inherited Destroy;
end;
{ @end $5415A8 }

{ @routine $5415D8 TOSWInstancePoolCollection_Create }
constructor TOSWInstancePoolCollection.Create;
begin
  Items := TPersistentObjectList.Create;
  Items.ReleaseStorageOnClear := False;
end;
{ @end $5415D8 }

{ @routine $54161C TOSWInstancePoolCollection_Destroy }
destructor TOSWInstancePoolCollection.Destroy;
begin
  Clean;
  Items.Free;
  inherited Destroy;
end;
{ @end $54161C }

{ @routine $541650 TOSWInstancePoolCollection_Clean }
procedure TOSWInstancePoolCollection.Clean;
begin
  Items.Clean;
end;
{ @end $541650 }

{ @routine $54165C TOSWInstancePoolCollection_Clear }
procedure TOSWInstancePoolCollection.Clear;
var
  Index: Integer;
begin
  for Index := Items.Count - 1 downto 0 do
    TOSWInstancePoolItem(Items.List^[Index]).Instances.SetCount(0);
end;
{ @end $54165C }

{ @routine $541688 TOSWInstancePoolCollection_PoolFor }
function TOSWInstancePoolCollection.PoolFor(Key: TOSWLibMaterial): TOSWInstancePoolItem;
var
  Index: Integer;
begin
  for Index := Items.Count - 1 downto 0 do
  begin
    Result := TOSWInstancePoolItem(Items.List^[Index]);
    if Result.Key = Key then Exit;
  end;
  Result := nil;
end;
{ @end $541688 }

{ @routine $5416B4 TOSWInstancePoolCollection_RequestPoolFor }
function TOSWInstancePoolCollection.RequestPoolFor(Key: TOSWLibMaterial): TOSWInstancePoolItem;
begin
  Result := PoolFor(Key);
  if Result = nil then
  begin
    Result := TOSWInstancePoolItem.Create(Key);
    Items.Add(Result);
  end;
end;
{ @end $5416B4 }

{ @routine $5416EC TOSWInstancePoolCollection_AddInstance }
procedure TOSWInstancePoolCollection.AddInstance(Key: TOSWLibMaterial; Instance: TOSWBaseSceneObject);
begin
  RequestPoolFor(Key).Instances.Add(Instance);
end;
{ @end $5416EC }

{ @routine $54170C TOSWInstancePoolCollection_BeginPrepare }
procedure TOSWInstancePoolCollection.BeginPrepare;
begin
  Clear;
  Mode := ipmPrepare;
end;
{ @end $54170C }

{ @routine $54171C TOSWInstancePoolCollection_EndPrepare }
procedure TOSWInstancePoolCollection.EndPrepare;
begin
  Mode := ipmNone;
end;
{ @end $54171C }

// @unit-initialization $541754
// @unit-finalization $541724
initialization
finalization
end.
