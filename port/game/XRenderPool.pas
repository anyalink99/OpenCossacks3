unit XRenderPool;
{$I oc3.inc}

{ Render / shader pool collections (native code 0x545B88..0x5462EB, VMTs 0x5459CC..0x545B64): the render pools
  group objects by owner, library material and distance band; the shader pools group render pools by shader
  program; the LOD pool collection builds the per-LOD pool entries of an actor LOD list. Ported from this
  repository's decomp/ recovery and the disassembly of decomp/game-g/cossacks.exe. In-memory only. }

interface

uses
  OSWPersistentClasses, OSWTexture, XShaderLOD;

type
  TXPoolRenderEvent = procedure(var rci: TRenderContextInfo; Item: TObject) of object;

  { TXRenderPoolItem (VMT 0x5459CC, size $34) }
  TXRenderPoolItem = class(TObject)
  private
    FList: TPersistentObjectList;                { 04  queued objects }
    FOwner: TObject;                             { 08 }
    FLibMaterial: TOSWLibMaterial;               { 0C }
    FMinDist: Single;                            { 10 }
    FMinDistSqr: Single;                         { 14 }
    FMaxDist: Single;                            { 18 }
    FMaxDistSqr: Single;                         { 1C }
    FSimpleMinDistance: Single;                  { 20 }
    FSimpleMaxDistance: Single;                  { 24 }
    FOnRender: TXPoolRenderEvent;                { 28 }
    FOrder: Integer;                             { 30 }
  public
    constructor Create(AOwner: TObject; ALibMaterial: TOSWLibMaterial); virtual; { 0x545BD8 }
    destructor Destroy; override;                                                { 0x545C58 }
    procedure Sub_00545B88(Value: Single);                                       { SetMinDist }
    procedure Sub_00545BB0(Value: Single);                                       { SetMaxDist }
    property List: TPersistentObjectList read FList;
    property Owner: TObject read FOwner;
    property LibMaterial: TOSWLibMaterial read FLibMaterial;
    property MinDist: Single read FMinDist write Sub_00545B88;
    property MaxDist: Single read FMaxDist write Sub_00545BB0;
    { squared band limits, compared with squared distances }
    property MinDistance: Single read FMinDistSqr;
    property MaxDistance: Single read FMaxDistSqr;
    property SimpleMinDistance: Single read FSimpleMinDistance write FSimpleMinDistance;
    property SimpleMaxDistance: Single read FSimpleMaxDistance write FSimpleMaxDistance;
    property OnRender: TXPoolRenderEvent read FOnRender write FOnRender;
    property Order: Integer read FOrder write FOrder;
  end;

  { TXRenderPoolCollection (VMT 0x545A30, size 8) }
  TXRenderPoolCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04  TXRenderPoolItem }
  public
    constructor Create; virtual;                                                 { 0x545C88 }
    destructor Destroy; override;                                                { 0x545CCC }
    procedure Sub_00545CFC;                                                      { free all items }
    procedure Sub_00545D08;                                                      { empty the queues }
    function Sub_00545D34(AOwner: TObject; ALibMaterial: TOSWLibMaterial): TXRenderPoolItem;
    function Sub_00545D64(AOwner: TObject; ALibMaterial: TOSWLibMaterial; AMin, AMax: Single): TXRenderPoolItem;
    function Sub_00545DB8(AOwner: TObject; ALibMaterial: TOSWLibMaterial;
      AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
    function Sub_00545E0C(AOwner: TObject; ALibMaterial: TOSWLibMaterial; AMin, AMax: Single;
      AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
    function Sub_00545E7C(AOwner: TObject; ALibMaterial: TOSWLibMaterial; AMin, AMax, ASimpleMin,
      ASimpleMax: Single; AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
    property Items: TPersistentObjectList read FItems;
  end;

  { TXShaderPoolItem (VMT 0x545A98, size $10) }
  TXShaderPoolItem = class(TObject)
  private
    FPool: TXRenderPoolCollection;               { 04 }
    FShaderIndex: Integer;                       { 08 }
    FField0C: Boolean;                           { 0C }
    FField0D: Boolean;                           { 0D }
  public
    constructor Create; virtual;                                                 { 0x545EF8 }
    destructor Destroy; override;                                                { 0x545F44 }
    property Pool: TXRenderPoolCollection read FPool;
    property ShaderIndex: Integer read FShaderIndex write FShaderIndex;
    property Field0C: Boolean read FField0C write FField0C;
    property Field0D: Boolean read FField0D write FField0D;
  end;

  { TXShaderPoolCollection (VMT 0x545AFC, size 8) }
  TXShaderPoolCollection = class(TObject)
  private
    FItems: TPersistentObjectList;               { 04  TXShaderPoolItem }
  public
    constructor Create; virtual;                                                 { 0x545F74 }
    destructor Destroy; override;                                                { 0x545FB8 }
    procedure Sub_00545FE8;                                                      { free all items }
    function Sub_00545FF4(AShaderIndex: Integer): TXShaderPoolItem;
    function Sub_00546020(AShaderIndex: Integer): TXShaderPoolItem;              { find or add }
    property Items: TPersistentObjectList read FItems;
  end;

  { TXRenderShaderLODPoolCollection (VMT 0x545B64, size $10) }
  TXRenderShaderLODPoolCollection = class(TObject)
  private
    FShaderPool0: TXShaderPoolCollection;        { 04 }
    FShaderPool1: TXShaderPoolCollection;        { 08  simple (IM) mode }
    FItems: TPersistentObjectList;               { 0C  TXRenderShaderLODList }
  public
    constructor Create; virtual;                                                 { 0x546058 }
    destructor Destroy; override;                                                { 0x5460BC }
    procedure Sub_00546100;                                                      { free all items }
    function Sub_00546120(ALODs: TXShaderLODList; ALibMaterial: TObject): TXRenderShaderLODList;
    function Sub_00546174(ALODs: TXShaderLODList; ALibMaterial: TOSWLibMaterial; AOnRender,
      AOnRenderSimple: TXPoolRenderEvent; AOrder: Integer): TXRenderShaderLODList; overload;
    { the same with the simple-mode event given as its two native words (code, data) }
    function Sub_00546174(ALODs: TXShaderLODList; ALibMaterial: TOSWLibMaterial; AOnRender: TXPoolRenderEvent;
      ASimpleCode, ASimpleData: PtrInt; AOrder: Integer): TXRenderShaderLODList; overload;
    property ShaderPool0: TXShaderPoolCollection read FShaderPool0;
    property ShaderPool1: TXShaderPoolCollection read FShaderPool1;
    property Items: TPersistentObjectList read FItems;
  end;

implementation

{ TXRenderPoolItem }

procedure TXRenderPoolItem.Sub_00545B88(Value: Single);
begin
  if Value <> FMinDist then
  begin
    FMinDist := Value;
    FMinDistSqr := Value * Value;
  end;
end;

procedure TXRenderPoolItem.Sub_00545BB0(Value: Single);
begin
  if Value <> FMaxDist then
  begin
    FMaxDist := Value;
    FMaxDistSqr := Value * Value;
  end;
end;

constructor TXRenderPoolItem.Create(AOwner: TObject; ALibMaterial: TOSWLibMaterial);
begin
  FOwner := AOwner;
  FLibMaterial := ALibMaterial;
  FList := TPersistentObjectList.Create;
  FList.OwnsItems := False;
  FMinDist := 0;
  FMinDistSqr := 0;
  FMaxDist := 0;
  FMaxDistSqr := 0;
  FSimpleMinDistance := 0;
  FSimpleMaxDistance := 0;
  FOnRender := nil;
  FOrder := 0;
end;

destructor TXRenderPoolItem.Destroy;
begin
  FList.Sub_0089E1B4;
  inherited Destroy;
end;

{ TXRenderPoolCollection }

constructor TXRenderPoolCollection.Create;
begin
  FItems := TPersistentObjectList.Create;
  FItems.OwnsItems := False;
end;

destructor TXRenderPoolCollection.Destroy;
begin
  FItems.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TXRenderPoolCollection.Sub_00545CFC;
begin
  FItems.Clean;
end;

procedure TXRenderPoolCollection.Sub_00545D08;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
    TXRenderPoolItem(FItems.List^[I]).FList.Sub_0089E0F0(0);
end;

function TXRenderPoolCollection.Sub_00545D34(AOwner: TObject; ALibMaterial: TOSWLibMaterial): TXRenderPoolItem;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Result := TXRenderPoolItem(FItems.List^[I]);
    if (AOwner = Result.FOwner) and (ALibMaterial = Result.FLibMaterial) then
      Exit;
  end;
  Result := nil;
end;

function TXRenderPoolCollection.Sub_00545D64(AOwner: TObject; ALibMaterial: TOSWLibMaterial;
  AMin, AMax: Single): TXRenderPoolItem;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Result := TXRenderPoolItem(FItems.List^[I]);
    if (AOwner = Result.FOwner) and (Result.FLibMaterial = ALibMaterial) and (Result.FMinDist = AMin) and
      (Result.FMaxDist = AMax) then
      Exit;
  end;
  Result := nil;
end;

function TXRenderPoolCollection.Sub_00545DB8(AOwner: TObject; ALibMaterial: TOSWLibMaterial;
  AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
begin
  Result := Sub_00545D34(AOwner, ALibMaterial);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(AOwner, ALibMaterial);
    Result.FOnRender := AOnRender;
    FItems.Sub_0089DD90(Result);
  end;
end;

function TXRenderPoolCollection.Sub_00545E0C(AOwner: TObject; ALibMaterial: TOSWLibMaterial; AMin, AMax: Single;
  AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
begin
  Result := Sub_00545D64(AOwner, ALibMaterial, AMin, AMax);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(AOwner, ALibMaterial);
    Result.Sub_00545B88(AMin);
    Result.Sub_00545BB0(AMax);
    Result.FOnRender := AOnRender;
    FItems.Sub_0089DD90(Result);
  end;
end;

function TXRenderPoolCollection.Sub_00545E7C(AOwner: TObject; ALibMaterial: TOSWLibMaterial; AMin, AMax,
  ASimpleMin, ASimpleMax: Single; AOnRender: TXPoolRenderEvent): TXRenderPoolItem;
begin
  Result := Sub_00545D64(AOwner, ALibMaterial, AMin, AMax);
  if Result = nil then
  begin
    Result := TXRenderPoolItem.Create(AOwner, ALibMaterial);
    Result.Sub_00545B88(AMin);
    Result.Sub_00545BB0(AMax);
    Result.FSimpleMinDistance := ASimpleMin;
    Result.FSimpleMaxDistance := ASimpleMax;
    Result.FOnRender := AOnRender;
    FItems.Sub_0089DD90(Result);
  end;
end;

{ TXShaderPoolItem }

constructor TXShaderPoolItem.Create;
begin
  FPool := TXRenderPoolCollection.Create;
  FShaderIndex := -1;
  FField0C := False;
  FField0D := False;
end;

destructor TXShaderPoolItem.Destroy;
begin
  FPool.Free;
  inherited Destroy;
end;

{ TXShaderPoolCollection }

constructor TXShaderPoolCollection.Create;
begin
  FItems := TPersistentObjectList.Create;
  FItems.OwnsItems := False;
end;

destructor TXShaderPoolCollection.Destroy;
begin
  FItems.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TXShaderPoolCollection.Sub_00545FE8;
begin
  FItems.Clean;
end;

function TXShaderPoolCollection.Sub_00545FF4(AShaderIndex: Integer): TXShaderPoolItem;
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Result := TXShaderPoolItem(FItems.List^[I]);
    if AShaderIndex = Result.FShaderIndex then
      Exit;
  end;
  Result := nil;
end;

function TXShaderPoolCollection.Sub_00546020(AShaderIndex: Integer): TXShaderPoolItem;
begin
  Result := Sub_00545FF4(AShaderIndex);
  if Result = nil then
  begin
    Result := TXShaderPoolItem.Create;
    Result.FShaderIndex := AShaderIndex;
    FItems.Sub_0089DD90(Result);
  end;
end;

{ TXRenderShaderLODPoolCollection }

constructor TXRenderShaderLODPoolCollection.Create;
begin
  FShaderPool0 := TXShaderPoolCollection.Create;
  FShaderPool1 := TXShaderPoolCollection.Create;
  FItems := TPersistentObjectList.Create;
  FItems.OwnsItems := False;
end;

destructor TXRenderShaderLODPoolCollection.Destroy;
begin
  FShaderPool0.Destroy;
  FShaderPool1.Destroy;
  FItems.Sub_0089E1B4;
  inherited Destroy;
end;

procedure TXRenderShaderLODPoolCollection.Sub_00546100;
begin
  FShaderPool0.Sub_00545FE8;
  FShaderPool1.Sub_00545FE8;
  FItems.Clean;
end;

function TXRenderShaderLODPoolCollection.Sub_00546120(ALODs: TXShaderLODList;
  ALibMaterial: TObject): TXRenderShaderLODList;
var
  I: Integer;
  X: TXRenderShaderLODList;
begin
  Result := nil;
  for I := FItems.Count - 1 downto 0 do
  begin
    X := TXRenderShaderLODList(FItems.Sub_0089DF30(I));
    if (ALODs = X.LODList) and (X.Sub_00547668 = ALibMaterial) then
    begin
      Result := X;
      Break;
    end;
  end;
end;

function TXRenderShaderLODPoolCollection.Sub_00546174(ALODs: TXShaderLODList; ALibMaterial: TOSWLibMaterial;
  AOnRender, AOnRenderSimple: TXPoolRenderEvent; AOrder: Integer): TXRenderShaderLODList;
var
  I: Integer;
  E: TXRenderShaderLOD;
  G: TXShaderPoolItem;
begin
  Result := Sub_00546120(ALODs, ALibMaterial);
  if Result <> nil then
    Exit;
  Result := TXRenderShaderLODList.Create;
  Result.Sub_00547048(ALODs);
  for I := 0 to Result.Sub_00547654 - 1 do
  begin
    E := Result.Sub_00547620(I);
    E.Field04 := FShaderPool0.Sub_00546020(Result.Sub_00547610(I).ShaderID);
    E.PoolItem := TXShaderPoolItem(E.Field04).FPool.Sub_00545DB8(nil, ALibMaterial, AOnRender);
    TXRenderPoolItem(E.PoolItem).FOrder := AOrder;
    if Result.Sub_00547610(I).NoRenderInIMMode then
    begin
      E.Field08 := nil;
      E.PoolItemIM := nil;
    end
    else
    begin
      E.Field08 := FShaderPool1.Sub_00546020(Result.Sub_00547610(I).ShaderIDIM);
      G := TXShaderPoolItem(E.Field08);
      if Result.Sub_00547610(I).MatDisableInIMMode then
        E.PoolItemIM := G.FPool.Sub_00545DB8(nil, nil, AOnRenderSimple)
      else
      begin
        E.PoolItemIM := G.FPool.Sub_00545DB8(nil, ALibMaterial, AOnRenderSimple);
        TXRenderPoolItem(E.PoolItemIM).FOrder := AOrder;
      end;
    end;
  end;
  FItems.Sub_0089DD90(Result);
end;

function TXRenderShaderLODPoolCollection.Sub_00546174(ALODs: TXShaderLODList; ALibMaterial: TOSWLibMaterial;
  AOnRender: TXPoolRenderEvent; ASimpleCode, ASimpleData: PtrInt; AOrder: Integer): TXRenderShaderLODList;
var
  M: TMethod;
begin
  M.Code := Pointer(ASimpleCode);
  M.Data := Pointer(ASimpleData);
  Result := Sub_00546174(ALODs, ALibMaterial, AOnRender, TXPoolRenderEvent(M), AOrder);
end;

{ Initialization 0x5462E4 / finalization 0x5462B4 only count the unit references. }

end.
