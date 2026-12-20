unit XRenderPool;

interface

uses OSWPersistentClasses, OSWState, OSWTexture, XShaderLOD;

type
  TXRenderPoolItem = class;
  TRenderPool = procedure(var RCI: TRenderContextInfo; const Sender: TObject) of object;

  TXRenderPoolItem = class(TObject) // @size $34
  public
    Objects: TPersistentObjectList; // @offset $04
    Mesh: TObject; // @offset $08
    Material: TOSWLibMaterial; // @offset $0C
    MinDist: Single; // @offset $10
    MinDist2: Single; // @offset $14
    MaxDist: Single; // @offset $18
    MaxDist2: Single; // @offset $1C
    MinDistIM2: Single; // @offset $20
    MaxDistIM2: Single; // @offset $24
    RenderCallback: TRenderPool; // @offset $28
    RenderData: Integer; // @offset $30
    procedure SetMinDist(Value: Single); // @addr $545B88
    procedure SetMaxDist(Value: Single); // @addr $545BB0
    constructor Create(AMesh: TObject; AMaterial: TOSWLibMaterial); virtual; // @addr $545BD8 @slot $00
    destructor Destroy; override; // @addr $545C58
  end;

  TXRenderPoolCollection = class(TObject) // @size $08
  public
    Items: TPersistentObjectList; // @offset $04
    {$IFDEF FPC}
    FLastPool0: TXRenderPoolItem;
    FLastPool1: TXRenderPoolItem;
    {$ENDIF}
    destructor Destroy; override; // @addr $545CCC
    constructor Create; virtual; // @addr $545C88 @slot $00
    procedure Clear; // @addr $545CFC
    procedure ClearObjects; // @addr $545D08
    function PoolFor(Mesh: TObject; Material: TOSWLibMaterial): TXRenderPoolItem; overload; // @addr $545D34
    function PoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist: Single): TXRenderPoolItem; overload; // @addr $545D64 @identity PoolForRange
    function RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; Callback: TRenderPool): TXRenderPoolItem; overload; // @addr $545DB8
    function RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist: Single; Callback: TRenderPool): TXRenderPoolItem; overload; // @addr $545E0C @identity RequestPoolForRange
    function RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist, MinIM2, MaxIM2: Single; Callback: TRenderPool): TXRenderPoolItem; overload; // @addr $545E7C @identity RequestPoolForIMRange
  end;

  TXShaderPoolItem = class(TObject) // @size $10
  public
    Pools: TXRenderPoolCollection; // @offset $04
    ShaderID: Integer; // @offset $08
    InUse: Boolean; // @offset $0C
    Active: Boolean; // @offset $0D
    destructor Destroy; override; // @addr $545F44
    constructor Create; virtual; // @addr $545EF8 @slot $00
  end;

  TXShaderPoolCollection = class(TObject) // @size $08
  public
    Items: TPersistentObjectList; // @offset $04
    destructor Destroy; override; // @addr $545FB8
    constructor Create; virtual; // @addr $545F74 @slot $00
    procedure ClearObjects; // @unbound
    procedure Clear; // @addr $545FE8
    function GetByID(ID: Integer): TXShaderPoolItem; // @addr $545FF4
    function GetByIDOrAdd(ID: Integer): TXShaderPoolItem; // @addr $546020
  end;

  TXRenderShaderLODPoolCollection = class(TObject) // @size $10
  public
    NormalPools: TXShaderPoolCollection; // @offset $04
    IMPools: TXShaderPoolCollection; // @offset $08
    ShaderLists: TPersistentObjectList; // @offset $0C
    {$IFDEF FPC}
    FLastList0: TXRenderShaderLODList;
    FLastList1: TXRenderShaderLODList;
    {$ENDIF}
    destructor Destroy; override; // @addr $5460BC
    constructor Create; virtual; // @addr $546058 @slot $00
    procedure ClearObjects; // @unbound
    procedure Clear; // @addr $546100
    function PoolFor(Definition: TXShaderLODList; Material: TOSWLibMaterial): TXRenderShaderLODList; // @addr $546120
    function RequestPoolFor(Definition: TXShaderLODList; Material: TOSWLibMaterial; NormalRender, IMRender: TRenderPool; Data: Integer): TXRenderShaderLODList; // @addr $546174
  end;

implementation

{ @routine $545B88 TXRenderPoolItem_SetMinDist }
procedure TXRenderPoolItem.SetMinDist(Value: Single);
begin
  if Value <> MinDist then
  begin
    MinDist := Value;
    MinDist2 := Sqr(Value);
  end;
end;
{ @end $545B88 }

{ @routine $545BB0 TXRenderPoolItem_SetMaxDist }
procedure TXRenderPoolItem.SetMaxDist(Value: Single);
begin
  if Value <> MaxDist then
  begin
    MaxDist := Value;
    MaxDist2 := Sqr(Value);
  end;
end;
{ @end $545BB0 }

{ @routine $545BD8 TXRenderPoolItem_Create }
constructor TXRenderPoolItem.Create(AMesh: TObject; AMaterial: TOSWLibMaterial);
begin
  Mesh := AMesh;
  Material := AMaterial;
  Objects := TPersistentObjectList.Create;
  Objects.ReleaseStorageOnClear := False;
  MinDist := 0;
  MinDist2 := 0;
  MaxDist := 0;
  MaxDist2 := 0;
  MinDistIM2 := 0;
  MaxDistIM2 := 0;
  RenderCallback := nil;
  RenderData := 0;
end;
{ @end $545BD8 }

{ @routine $545C58 TXRenderPoolItem_Destroy }
destructor TXRenderPoolItem.Destroy;
begin
  Objects.CleanFree;
  inherited;
end;
{ @end $545C58 }

{ @routine $545C88 TXRenderPoolCollection_Create }
constructor TXRenderPoolCollection.Create;
begin
  Items := TPersistentObjectList.Create;
  Items.ReleaseStorageOnClear := False;
end;
{ @end $545C88 }

{ @routine $545CCC TXRenderPoolCollection_Destroy }
destructor TXRenderPoolCollection.Destroy;
begin
  Items.CleanFree;
  inherited;
end;
{ @end $545CCC }

{ @routine $545CFC TXRenderPoolCollection_Clear }
procedure TXRenderPoolCollection.Clear;
begin
  {$IFDEF FPC}
  FLastPool0 := nil;
  FLastPool1 := nil;
  {$ENDIF}
  Items.Clean;
end;
{ @end $545CFC }

{ @routine $545D08 TXRenderPoolCollection_ClearObjects }
procedure TXRenderPoolCollection.ClearObjects;
var
  I: Integer;
begin
  for I := Items.Count - 1 downto 0 do
    TXRenderPoolItem(Items.List^[I]).Objects.Count := 0;
end;
{ @end $545D08 }

{ @routine $545D34 TXRenderPoolCollection_PoolFor }
function TXRenderPoolCollection.PoolFor(Mesh: TObject; Material: TOSWLibMaterial): TXRenderPoolItem;
var
  I: Integer;
begin
  {$IFDEF FPC}
  if (FLastPool0 <> nil) and (FLastPool0.Mesh = Mesh) and (FLastPool0.Material = Material) then
  begin
    Result := FLastPool0;
    Exit;
  end;
  if (FLastPool1 <> nil) and (FLastPool1.Mesh = Mesh) and (FLastPool1.Material = Material) then
  begin
    Result := FLastPool1;
    FLastPool1 := FLastPool0;
    FLastPool0 := Result;
    Exit;
  end;
  {$ENDIF}
  for I := Items.Count - 1 downto 0 do
  begin
    Result := TXRenderPoolItem(Items.List^[I]);
    if (Mesh = Result.Mesh) and (Result.Material = Material) then
    begin
      {$IFDEF FPC}
      FLastPool1 := FLastPool0;
      FLastPool0 := Result;
      {$ENDIF}
      Exit;
    end;
  end;
  Result := nil;
end;
{ @end $545D34 }

{ @routine $545D64 TXRenderPoolCollection_PoolForRange }
function TXRenderPoolCollection.PoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist: Single): TXRenderPoolItem; // @identity PoolForRange
var
  I: Integer;
begin
  {$IFDEF FPC}
  if (FLastPool0 <> nil) and (FLastPool0.Mesh = Mesh) and (FLastPool0.Material = Material) and
     (FLastPool0.MinDist = MinDist) and (FLastPool0.MaxDist = MaxDist) then
  begin
    Result := FLastPool0;
    Exit;
  end;
  if (FLastPool1 <> nil) and (FLastPool1.Mesh = Mesh) and (FLastPool1.Material = Material) and
     (FLastPool1.MinDist = MinDist) and (FLastPool1.MaxDist = MaxDist) then
  begin
    Result := FLastPool1;
    FLastPool1 := FLastPool0;
    FLastPool0 := Result;
    Exit;
  end;
  {$ENDIF}
  for I := Items.Count - 1 downto 0 do
  begin
    Result := TXRenderPoolItem(Items.List^[I]);
    if (Mesh = Result.Mesh) and (Result.Material = Material) and (Result.MinDist = MinDist) and (Result.MaxDist = MaxDist) then
    begin
      {$IFDEF FPC}
      FLastPool1 := FLastPool0;
      FLastPool0 := Result;
      {$ENDIF}
      Exit;
    end;
  end;
  Result := nil;
end;
{ @end $545D64 }

{ @routine $545DB8 TXRenderPoolCollection_RequestPoolFor }
function TXRenderPoolCollection.RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; Callback: TRenderPool): TXRenderPoolItem;
begin
  Result := PoolFor(Mesh, Material);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(Mesh, Material);
    Result.RenderCallback := Callback;
    Items.Add(Result);
  end;
end;
{ @end $545DB8 }

{ @routine $545E0C TXRenderPoolCollection_RequestPoolForRange }
function TXRenderPoolCollection.RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist: Single; Callback: TRenderPool): TXRenderPoolItem; // @identity RequestPoolForRange
begin
  Result := PoolFor(Mesh, Material, MinDist, MaxDist);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(Mesh, Material);
    Result.SetMinDist(MinDist);
    Result.SetMaxDist(MaxDist);
    Result.RenderCallback := Callback;
    Items.Add(Result);
  end;
end;
{ @end $545E0C }

{ @routine $545E7C TXRenderPoolCollection_RequestPoolForIMRange }
function TXRenderPoolCollection.RequestPoolFor(Mesh: TObject; Material: TOSWLibMaterial; MinDist, MaxDist, MinIM2, MaxIM2: Single; Callback: TRenderPool): TXRenderPoolItem; // @identity RequestPoolForIMRange
begin
  Result := PoolFor(Mesh, Material, MinDist, MaxDist);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(Mesh, Material);
    Result.SetMinDist(MinDist);
    Result.SetMaxDist(MaxDist);
    Result.MinDistIM2 := MinIM2;
    Result.MaxDistIM2 := MaxIM2;
    Result.RenderCallback := Callback;
    Items.Add(Result);
  end;
end;
{ @end $545E7C }

{ @routine $545EF8 TXShaderPoolItem_Create }
constructor TXShaderPoolItem.Create;
begin
  Pools := TXRenderPoolCollection.Create;
  ShaderID := -1;
  InUse := False;
  Active := False;
end;
{ @end $545EF8 }

{ @routine $545F44 TXShaderPoolItem_Destroy }
destructor TXShaderPoolItem.Destroy;
begin
  Pools.Free;
  inherited;
end;
{ @end $545F44 }

{ @routine $545F74 TXShaderPoolCollection_Create }
constructor TXShaderPoolCollection.Create;
begin
  Items := TPersistentObjectList.Create;
  Items.ReleaseStorageOnClear := False;
end;
{ @end $545F74 }

{ @routine $545FB8 TXShaderPoolCollection_Destroy }
destructor TXShaderPoolCollection.Destroy;
begin
  Items.CleanFree;
  inherited;
end;
{ @end $545FB8 }

{ @routine $545FE8 TXShaderPoolCollection_Clear }
procedure TXShaderPoolCollection.Clear;
begin
  Items.Clean;
end;
{ @end $545FE8 }

procedure TXShaderPoolCollection.ClearObjects;
var
  I: Integer;
begin
  for I := Items.Count - 1 downto 0 do
    TXShaderPoolItem(Items.List^[I]).Pools.ClearObjects;
end;

{ @routine $545FF4 TXShaderPoolCollection_GetByID }
function TXShaderPoolCollection.GetByID(ID: Integer): TXShaderPoolItem;
var
  I: Integer;
begin
  for I := Items.Count - 1 downto 0 do
  begin
    Result := TXShaderPoolItem(Items.List^[I]);
    if ID = Result.ShaderID then Exit;
  end;
  Result := nil;
end;
{ @end $545FF4 }

{ @routine $546020 TXShaderPoolCollection_GetByIDOrAdd }
function TXShaderPoolCollection.GetByIDOrAdd(ID: Integer): TXShaderPoolItem;
begin
  Result := nil;
  Result := GetByID(ID);
  if Result = nil then
  begin
    Result := TXShaderPoolItem.Create;
    Result.ShaderID := ID;
    Items.Add(Result);
  end;
end;
{ @end $546020 }

{ @routine $546058 TXRenderShaderLODPoolCollection_Create }
constructor TXRenderShaderLODPoolCollection.Create;
begin
  NormalPools := TXShaderPoolCollection.Create;
  IMPools := TXShaderPoolCollection.Create;
  ShaderLists := TPersistentObjectList.Create;
  ShaderLists.ReleaseStorageOnClear := False;
end;
{ @end $546058 }

{ @routine $5460BC TXRenderShaderLODPoolCollection_Destroy }
destructor TXRenderShaderLODPoolCollection.Destroy;
begin
  NormalPools.Destroy;
  IMPools.Destroy;
  ShaderLists.CleanFree;
  inherited;
end;
{ @end $5460BC }

{ @routine $546100 TXRenderShaderLODPoolCollection_Clear }
procedure TXRenderShaderLODPoolCollection.Clear;
begin
  {$IFDEF FPC}
  FLastList0 := nil;
  FLastList1 := nil;
  {$ENDIF}
  NormalPools.Clear;
  IMPools.Clear;
  ShaderLists.Clean;
end;
{ @end $546100 }

procedure TXRenderShaderLODPoolCollection.ClearObjects;
begin
  NormalPools.ClearObjects;
  IMPools.ClearObjects;
end;

{ @routine $546120 TXRenderShaderLODPoolCollection_PoolFor }
function TXRenderShaderLODPoolCollection.PoolFor(Definition: TXShaderLODList; Material: TOSWLibMaterial): TXRenderShaderLODList;
var
  I: Integer;
  Item: TXRenderShaderLODList;
begin
  {$IFDEF FPC}
  if (FLastList0 <> nil) and (FLastList0.ShaderLODs = Definition) and (FLastList0.LibMaterial = Material) then
  begin
    Result := FLastList0;
    Exit;
  end;
  if (FLastList1 <> nil) and (FLastList1.ShaderLODs = Definition) and (FLastList1.LibMaterial = Material) then
  begin
    Result := FLastList1;
    FLastList1 := FLastList0;
    FLastList0 := Result;
    Exit;
  end;
  {$ENDIF}
  Result := nil;
  for I := ShaderLists.Count - 1 downto 0 do
  begin
    Item := TXRenderShaderLODList(ShaderLists.List^[I]);
    if (Definition = Item.ShaderLODs) and (Item.LibMaterial = Material) then
    begin
      Result := Item;
      {$IFDEF FPC}
      FLastList1 := FLastList0;
      FLastList0 := Item;
      {$ENDIF}
      Break;
    end;
  end;
end;
{ @end $546120 }

{ @routine $546174 TXRenderShaderLODPoolCollection_RequestPoolFor }
function TXRenderShaderLODPoolCollection.RequestPoolFor(Definition: TXShaderLODList; Material: TOSWLibMaterial; NormalRender, IMRender: TRenderPool; Data: Integer): TXRenderShaderLODList;
var
  I: Integer;
  Item: TXRenderShaderLODList;
  LOD: TXRenderShaderLOD;
begin
  Item := PoolFor(Definition, Material);
  if Item = nil then
  begin
    Item := TXRenderShaderLODList.Create;
    Item.SetShaderLODList(Definition);
    for I := 0 to Item.CountLOD - 1 do
    begin
      LOD := Item.GetRenderShaderLOD(I);
      LOD.NormalShader := NormalPools.GetByIDOrAdd(Item.GetShaderLOD(I).ShaderID);
      LOD.NormalPool := TXShaderPoolItem(LOD.NormalShader).Pools.RequestPoolFor(nil, Material, NormalRender);
      TXRenderPoolItem(LOD.NormalPool).RenderData := Data;
      if Item.GetShaderLOD(I).NoRenderInIMMode then
      begin
        LOD.IMShader := nil;
        LOD.IMPool := nil;
      end
      else
      begin
        LOD.IMShader := IMPools.GetByIDOrAdd(Item.GetShaderLOD(I).ShaderIDIM);
        if Item.GetShaderLOD(I).MatDisableInIMMode then
          LOD.IMPool := TXShaderPoolItem(LOD.IMShader).Pools.RequestPoolFor(nil, nil, IMRender)
        else
        begin
          LOD.IMPool := TXShaderPoolItem(LOD.IMShader).Pools.RequestPoolFor(nil, Material, IMRender);
          TXRenderPoolItem(LOD.IMPool).RenderData := Data;
        end;
      end;
    end;
    ShaderLists.Add(Item);
  end;
  Result := Item;
end;
{ @end $546174 }

// @unit-initialization $5462E4
// @unit-finalization $5462B4
initialization
finalization
end.
