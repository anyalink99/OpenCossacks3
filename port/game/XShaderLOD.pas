unit XShaderLOD;
{$I oc3.inc}

{ Shader levels of detail of an actor (native 0x00546540..0x0054772B): the LOD entries read from and written to the
  actor description, the LOD list with its distance bounds and the per-actor render dispatcher that puts a child
  into the render pool of the LOD matching its (squared) distance. Translated from this repository's decomp/
  recovery and checked against the disassembly of the game binary. "IM" entries are the simple-mode variants. }

interface

uses
  Classes, OSWPersistentClasses, OSWSerializer;

type
  TXShaderLOD = class(TObject)
  public { visibility only: fields read and written by XDScriptProject (0x6B5440 / 0x6B54F4) }
    FShaderID: Integer;                          { 04 }
    FShaderIDNoBones: Integer;                   { 08 }
    FShaderIDIM: Integer;                        { 0C }
    FMatDisableInIMMode: Boolean;                { 10 }
    FNoRenderInIMMode: Boolean;                  { 11 }
    FMinDist: Single;                            { 14 }
    FMinDistSqr: Single;                         { 18 }
    FMaxDist: Single;                            { 1C }
    FMaxDistSqr: Single;                         { 20 }
    FMinDistIM: Single;                          { 24 }
    FMinDistIMSqr: Single;                       { 28 }
    FMaxDistIM: Single;                          { 2C }
    FMaxDistIMSqr: Single;                       { 30 }
  public
    constructor Create;                                          { 0x005465E0 }
    destructor Destroy; override;                                { 0x00546648 }
    procedure Sub_00546540(Value: Single);                       { SetMinDist }
    procedure Sub_00546568(Value: Single);                       { SetMaxDist }
    procedure Sub_00546590(Value: Single);                       { SetMinDistIM }
    procedure Sub_005465B8(Value: Single);                       { SetMaxDistIM }
    procedure Sub_00546670(Source: TXShaderLOD);                 { Assign }
    procedure Sub_005466C0(Node: TOSWParserStruct);              { LoadFromNode }
    procedure Sub_0054685C(Node: TOSWParserStruct);              { SaveToNode }
    property ShaderID: Integer read FShaderID write FShaderID;
    property ShaderIDNoBones: Integer read FShaderIDNoBones write FShaderIDNoBones;
    property ShaderIDIM: Integer read FShaderIDIM write FShaderIDIM;
    property MatDisableInIMMode: Boolean read FMatDisableInIMMode write FMatDisableInIMMode;
    property NoRenderInIMMode: Boolean read FNoRenderInIMMode write FNoRenderInIMMode;
    property MinDist: Single read FMinDist write Sub_00546540;
    property MaxDist: Single read FMaxDist write Sub_00546568;
    property MinDistIM: Single read FMinDistIM write Sub_00546590;
    property MaxDistIM: Single read FMaxDistIM write Sub_005465B8;
    property MinDistSqr: Single read FMinDistSqr;
    property MaxDistSqr: Single read FMaxDistSqr;
    property MinDistIMSqr: Single read FMinDistIMSqr;
    property MaxDistIMSqr: Single read FMaxDistIMSqr;
    { offset-named aliases (field access of ported callers) }
    property Field4: Integer read FShaderID write FShaderID;
    property Field8: Integer read FShaderIDNoBones write FShaderIDNoBones;
    property FieldC: Integer read FShaderIDIM write FShaderIDIM;
    property Field10: Boolean read FMatDisableInIMMode write FMatDisableInIMMode;
    property Field11: Boolean read FNoRenderInIMMode write FNoRenderInIMMode;
    property Field14: Single read FMinDist write FMinDist;
    property Field18: Single read FMinDistSqr write FMinDistSqr;
    property Field1C: Single read FMaxDist write FMaxDist;
    property Field20: Single read FMaxDistSqr write FMaxDistSqr;
    property Field24: Single read FMinDistIM write FMinDistIM;
    property Field28: Single read FMinDistIMSqr write FMinDistIMSqr;
    property Field2C: Single read FMaxDistIM write FMaxDistIM;
    property Field30: Single read FMaxDistIMSqr write FMaxDistIMSqr;
  end;

  TXShaderLODList = class(TObject)
  public { visibility only: FMaxDist read by XDScriptProject (0x6B54F4) }
    FItems: TPersistentObjectList;               { 04 }
    FMinDist: Single;                            { 08 }
    FMinDistSqr: Single;                         { 0C }
    FMaxDist: Single;                            { 10 }
    FMaxDistSqr: Single;                         { 14 }
    FMinDistIM: Single;                          { 18 }
    FMinDistIMSqr: Single;                       { 1C }
    FMaxDistIM: Single;                          { 20 }
    FMaxDistIMSqr: Single;                       { 24 }
  public { read and written by XLODActor (0x562F24) }
    FEnabled: Boolean;                           { 28 }
    FChildPooled: Byte;                          { 29 index into cXShaderLODChildPooledNames }
    FChildPoolMax: Single;                       { 2C }
    FChildPoolMaxSqr: Single;                    { 30 }
  public
    constructor Create;                                          { 0x005469DC }
    destructor Destroy; override;                                { 0x00546A54 }
    procedure Sub_005469B4(Value: Single);                       { SetChildPoolMax }
    procedure Sub_00546A88(Source: TXShaderLODList);             { Assign }
    procedure Sub_00546B10;                                      { Clean }
    function Sub_00546B1C(Index: Integer): TXShaderLOD;          { Item }
    function Sub_00546B28: TXShaderLOD;                          { Add }
    function Sub_00546B4C: Integer;                              { Count }
    function Sub_00546B54(AShaderID: Integer): Integer;          { IndexOfShaderID }
    function Sub_00546B84(DistanceSqr: Single): TXShaderLOD;     { LOD of a squared distance }
    function Sub_00546BDC(DistanceSqr: Single): TXShaderLOD;     { simple-mode LOD of a squared distance }
    procedure Sub_00546C34;                                      { Refresh bounds }
    procedure Sub_00546DBC(Node: TOSWParserStruct);              { LoadFromNode }
    procedure Sub_00546F00(Node: TOSWParserStruct);              { SaveToNode }
    property Items: TPersistentObjectList read FItems;
    property Enabled: Boolean read FEnabled write FEnabled;
    property ChildPooled: Byte read FChildPooled write FChildPooled;
    property ChildPoolMax: Single read FChildPoolMax write Sub_005469B4;
    property MinDist: Single read FMinDist;
    property MaxDist: Single read FMaxDist;
    property MinDistIM: Single read FMinDistIM;
    property MaxDistIM: Single read FMaxDistIM;
    { offset-named aliases (field access of ported callers) }
    property Field8: Single read FMinDist write FMinDist;
    property FieldC: Single read FMinDistSqr write FMinDistSqr;
    property Field10: Single read FMaxDist write FMaxDist;
    property Field14: Single read FMaxDistSqr write FMaxDistSqr;
    property Field18: Single read FMinDistIM write FMinDistIM;
    property Field1C: Single read FMinDistIMSqr write FMinDistIMSqr;
    property Field20: Single read FMaxDistIM write FMaxDistIM;
    property Field24: Single read FMaxDistIMSqr write FMaxDistIMSqr;
    property Field28: Boolean read FEnabled write FEnabled;
    property Field29: Byte read FChildPooled write FChildPooled;
    property Field2C: Single read FChildPoolMax write FChildPoolMax;
    property Field30: Single read FChildPoolMaxSqr write FChildPoolMaxSqr;
  end;

  { per LOD entry of an actor: the render pool items of the normal and of the simple mode }
  TXRenderShaderLOD = class(TObject)
  private
    FField04: TObject;                           { 04 }
    FField08: TObject;                           { 08 }
    FPoolItem: TObject;                          { 0C TXRenderPoolItem }
    FPoolItemIM: TObject;                        { 10 TXRenderPoolItem }
  public
    constructor Create;                                          { 0x00546FE0 }
    property Field04: TObject read FField04 write FField04;
    property Field08: TObject read FField08 write FField08;
    property PoolItem: TObject read FPoolItem write FPoolItem;
    property PoolItemIM: TObject read FPoolItemIM write FPoolItemIM;
    property FieldC: TObject read FPoolItem write FPoolItem;
    property Field10: TObject read FPoolItemIM write FPoolItemIM;
  end;

  TXShaderLODRenderEvent = function(AObject: TObject; DistanceSqr: Single): Integer of object;
  TXShaderLODPoolEvent = function(DistanceSqr: Single): TPersistentObjectList of object;

  TXRenderShaderLODList = class(TObject)
  private
    FLODList: TXShaderLODList;                   { 04 }
    FItems: TPersistentObjectList;               { 08 TXRenderShaderLOD }
    FOnRender: TXShaderLODRenderEvent;           { 10 }
    FOnRenderSimple: TXShaderLODRenderEvent;     { 18 }
    FOnGetPool: TXShaderLODPoolEvent;            { 20 }
    FOnGetPoolSimple: TXShaderLODPoolEvent;      { 28 }
  public
    constructor Create;                                          { 0x00547578 }
    destructor Destroy; override;                                { 0x005475E0 }
    function Sub_00547014: Boolean;                              { any LOD with NoRenderInIMMode }
    procedure Sub_00547048(Value: TXShaderLODList);              { SetLODList }
    function Sub_00547138(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_005471B0(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_00547228(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_005472A8(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_005472EC(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_00547330(AObject: TObject; DistanceSqr: Single): Integer;
    function Sub_00547384(DistanceSqr: Single): TPersistentObjectList;
    function Sub_005473EC(DistanceSqr: Single): TPersistentObjectList;
    function Sub_00547454(DistanceSqr: Single): TPersistentObjectList;
    function Sub_005474C8(DistanceSqr: Single): TPersistentObjectList;
    function Sub_005474FC(DistanceSqr: Single): TPersistentObjectList;
    function Sub_00547530(DistanceSqr: Single): TPersistentObjectList;
    function Sub_00547610(Index: Integer): TXShaderLOD;
    function Sub_00547620(Index: Integer): TXRenderShaderLOD;
    function Sub_0054762C(DistanceSqr: Single): TXShaderLOD;
    function Sub_00547640(DistanceSqr: Single): TXShaderLOD;
    function Sub_00547654: Integer;                              { LOD count, 0 without a list }
    function Sub_00547668: TObject;                              { library material of the first pool item }
    function Sub_0054769C: Single;                               { squared start distance of the last LOD }
    function Sub_005476B8(AObject: TObject): Integer;            { adds to the pool of the last LOD }
    property LODList: TXShaderLODList read FLODList write Sub_00547048;
    property Items: TPersistentObjectList read FItems;
    property OnRender: TXShaderLODRenderEvent read FOnRender write FOnRender;
    property OnRenderSimple: TXShaderLODRenderEvent read FOnRenderSimple write FOnRenderSimple;
    property OnGetPool: TXShaderLODPoolEvent read FOnGetPool write FOnGetPool;
    property OnGetPoolSimple: TXShaderLODPoolEvent read FOnGetPoolSimple write FOnGetPoolSimple;
  end;

var
  { 0x008F6184 }
  cXShaderLODChildPooledNames: array[0..2] of AnsiString = ('poNone', 'poLibMat', 'poFull');

implementation

uses XRenderPool;

function PoolList(Item: TObject): TPersistentObjectList; inline;
begin
  Result := TXRenderPoolItem(Item).List;
end;

{ TXShaderLOD }

constructor TXShaderLOD.Create;
begin
  inherited Create;
  FShaderID := -1;
  FShaderIDNoBones := -1;
  FShaderIDIM := -2;
  FMatDisableInIMMode := False;
  FNoRenderInIMMode := False;
  FMinDist := 0;
  FMinDistSqr := 0;
  FMaxDist := 0;
  FMaxDistSqr := 0;
  FMinDistIM := 0;
  FMinDistIMSqr := 0;
  FMaxDistIM := 0;
  FMaxDistIMSqr := 0;
end;

destructor TXShaderLOD.Destroy;
begin
  inherited Destroy;
end;

procedure TXShaderLOD.Sub_00546540(Value: Single);
begin
  if Value = FMinDist then
    Exit;
  FMinDist := Value;
  FMinDistSqr := Value * Value;
end;

procedure TXShaderLOD.Sub_00546568(Value: Single);
begin
  if Value = FMaxDist then
    Exit;
  FMaxDist := Value;
  FMaxDistSqr := Value * Value;
end;

procedure TXShaderLOD.Sub_00546590(Value: Single);
begin
  if Value = FMinDistIM then
    Exit;
  FMinDistIM := Value;
  FMinDistIMSqr := Value * Value;
end;

procedure TXShaderLOD.Sub_005465B8(Value: Single);
begin
  if Value = FMaxDistIM then
    Exit;
  FMaxDistIM := Value;
  FMaxDistIMSqr := Value * Value;
end;

procedure TXShaderLOD.Sub_00546670(Source: TXShaderLOD);
begin
  FShaderID := Source.FShaderID;
  FShaderIDNoBones := Source.FShaderIDNoBones;
  FShaderIDIM := Source.FShaderIDIM;
  FMatDisableInIMMode := Source.FMatDisableInIMMode;
  FNoRenderInIMMode := Source.FNoRenderInIMMode;
  FMinDist := Source.FMinDist;
  FMinDistSqr := Source.FMinDistSqr;
  FMaxDist := Source.FMaxDist;
  FMaxDistSqr := Source.FMaxDistSqr;
  FMinDistIM := Source.FMinDistIM;
  FMinDistIMSqr := Source.FMinDistIMSqr;
  FMaxDistIM := Source.FMaxDistIM;
  FMaxDistIMSqr := Source.FMaxDistIMSqr;
end;

procedure TXShaderLOD.Sub_005466C0(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  FShaderID := Node.Sub_00896A8C('ShaderID', -1);
  FShaderIDNoBones := Node.Sub_00896A8C('ShaderIDNoBones', -1);
  FShaderIDIM := Node.Sub_00896A8C('ShaderIDIM', -2);
  FMatDisableInIMMode := Node.Sub_008967B4('MatDisableInIMMode', False);
  FNoRenderInIMMode := Node.Sub_008967B4('NoRenderInIMMode', False);
  Sub_00546540(Node.Sub_00896B1C('MinDist', 0));
  Sub_00546568(Node.Sub_00896B1C('MaxDist', 0));
  Sub_00546590(Node.Sub_00896B1C('MinDistIM', 0));
  Sub_005465B8(Node.Sub_00896B1C('MaxDistIM', 0));
end;

procedure TXShaderLOD.Sub_0054685C(Node: TOSWParserStruct);
begin
  if Node = nil then
    Exit;
  Node.Sub_008970B0('ShaderID', FShaderID);
  Node.Sub_008970B0('ShaderIDNoBones', FShaderIDNoBones);
  Node.Sub_008970B0('ShaderIDIM', FShaderIDIM);
  Node.Sub_00896E90('MatDisableInIMMode', FMatDisableInIMMode);
  Node.Sub_00896E90('NoRenderInIMMode', FNoRenderInIMMode);
  Node.Sub_0089713C('MinDist', FMinDist);
  Node.Sub_0089713C('MaxDist', FMaxDist);
  Node.Sub_0089713C('MinDistIM', FMinDistIM);
  Node.Sub_0089713C('MaxDistIM', FMaxDistIM);
end;

{ TXShaderLODList }

constructor TXShaderLODList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FMinDist := 0;
  FMinDistSqr := 0;
  FMaxDist := 0;
  FMaxDistSqr := 0;
  FMinDistIM := 0;
  FMinDistIMSqr := 0;
  FMaxDistIM := 0;
  FMaxDistIMSqr := 0;
  FEnabled := False;
  FChildPooled := 0;
  FChildPoolMax := 0;
  FChildPoolMaxSqr := 0;
end;

destructor TXShaderLODList.Destroy;
begin
  Sub_00546B10;
  FItems.Free;
  inherited Destroy;
end;

procedure TXShaderLODList.Sub_005469B4(Value: Single);
begin
  if Value = FChildPoolMax then
    Exit;
  FChildPoolMax := Value;
  FChildPoolMaxSqr := Value * Value;
end;

procedure TXShaderLODList.Sub_00546A88(Source: TXShaderLODList);
var
  I: Integer;
begin
  Sub_00546B10;
  for I := 0 to Source.Sub_00546B4C - 1 do
    Sub_00546B28.Sub_00546670(Source.Sub_00546B1C(I));
  FMinDist := Source.FMinDist;
  FMinDistSqr := Source.FMinDistSqr;
  FMaxDist := Source.FMaxDist;
  FMaxDistSqr := Source.FMaxDistSqr;
  FMinDistIM := Source.FMinDistIM;
  FMinDistIMSqr := Source.FMinDistIMSqr;
  FMaxDistIM := Source.FMaxDistIM;
  FMaxDistIMSqr := Source.FMaxDistIMSqr;
  FEnabled := Source.FEnabled;
  FChildPooled := Source.FChildPooled;
  FChildPoolMax := Source.FChildPoolMax;
  FChildPoolMaxSqr := Source.FChildPoolMaxSqr;
end;

procedure TXShaderLODList.Sub_00546B10;
begin
  FItems.Clean;
end;

function TXShaderLODList.Sub_00546B1C(Index: Integer): TXShaderLOD;
begin
  Result := TXShaderLOD(FItems.List^[Index]);
end;

function TXShaderLODList.Sub_00546B28: TXShaderLOD;
begin
  Result := TXShaderLOD.Create;
  FItems.Add(Result);
end;

function TXShaderLODList.Sub_00546B4C: Integer;
begin
  Result := FItems.Count;
end;

function TXShaderLODList.Sub_00546B54(AShaderID: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := FItems.Count - 1 downto 0 do
    if AShaderID = TXShaderLOD(FItems.List^[I]).FShaderID then
    begin
      Result := I;
      Break;
    end;
end;

function TXShaderLODList.Sub_00546B84(DistanceSqr: Single): TXShaderLOD;
var
  I: Integer;
begin
  if (DistanceSqr >= FMinDistSqr) and (DistanceSqr < FMaxDistSqr) then
  begin
    Result := nil;
    for I := FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FItems.List^[I]).FMinDistSqr then
      begin
        Result := TXShaderLOD(FItems.List^[I]);
        Break;
      end;
  end
  else
    Result := nil;
end;

function TXShaderLODList.Sub_00546BDC(DistanceSqr: Single): TXShaderLOD;
var
  I: Integer;
begin
  if (DistanceSqr >= FMinDistIMSqr) and (DistanceSqr < FMaxDistIMSqr) then
  begin
    Result := nil;
    for I := FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FItems.List^[I]).FMinDistIMSqr then
      begin
        Result := TXShaderLOD(FItems.List^[I]);
        Break;
      end;
  end
  else
    Result := nil;
end;

procedure TXShaderLODList.Sub_00546C34;
var
  I: Integer;
  L: TXShaderLOD;
begin
  if FItems.Count > 0 then
  begin
    L := TXShaderLOD(FItems.List^[0]);
    FMinDist := L.FMinDist;
    FMinDistSqr := L.FMinDistSqr;
    FMaxDist := L.FMaxDist;
    FMaxDistSqr := L.FMaxDistSqr;
    FMinDistIM := L.FMinDistIM;
    FMinDistIMSqr := L.FMinDistIMSqr;
    FMaxDistIM := L.FMaxDistIM;
    FMaxDistIMSqr := L.FMaxDistIMSqr;
    for I := FItems.Count - 1 downto 0 do
    begin
      L := TXShaderLOD(FItems.List^[I]);
      if L.FMinDist < FMinDist then
      begin
        FMinDist := L.FMinDist;
        FMinDistSqr := L.FMinDistSqr;
      end;
      if L.FMaxDist > FMaxDist then
      begin
        FMaxDist := L.FMaxDist;
        FMaxDistSqr := L.FMaxDistSqr;
      end;
      if L.FMinDistIM < FMinDistIM then
      begin
        FMinDistIM := L.FMinDistIM;
        FMinDistIMSqr := L.FMinDistIMSqr;
      end;
      if L.FMaxDistIM > FMaxDistIM then
      begin
        FMaxDistIM := L.FMaxDistIM;
        FMaxDistIMSqr := L.FMaxDistIMSqr;
      end;
    end;
  end
  else
  begin
    FMinDist := 0;
    FMinDistSqr := 0;
    FMaxDist := 0;
    FMaxDistSqr := 0;
    FMinDistIM := 0;
    FMinDistIMSqr := 0;
    FMaxDistIM := 0;
    FMaxDistIMSqr := 0;
  end;
end;

procedure TXShaderLODList.Sub_00546DBC(Node: TOSWParserStruct);
var
  L: TOSWParserStruct;
  I: Integer;
begin
  Sub_00546B10;
  if Node <> nil then
  begin
    FEnabled := Node.Sub_008967B4('Enabled', False);
    FChildPooled := Sub_00895358(cXShaderLODChildPooledNames, Node.Sub_00896BAC('ChildPooled', ''), 0);
    Sub_005469B4(Node.Sub_00896B1C('ChildPoolMax', 0));
    L := Node.Sub_008959F8('List');
    if L <> nil then
      for I := 0 to L.Sub_008959B0 - 1 do
        Sub_00546B28.Sub_005466C0(L.Sub_00895D5C(I));
  end;
  Sub_00546C34;
end;

procedure TXShaderLODList.Sub_00546F00(Node: TOSWParserStruct);
var
  N: TOSWParserStruct;
  I: Integer;
begin
  if Node = nil then
    Exit;
  Node.Sub_00896E90('Enabled', FEnabled);
  Node.Sub_008971C4('ChildPooled', cXShaderLODChildPooledNames[FChildPooled]);
  Node.Sub_0089713C('ChildPoolMax', FChildPoolMax);
  N := Node.Sub_00895430('List');
  for I := 0 to Sub_00546B4C - 1 do
    Sub_00546B1C(I).Sub_0054685C(N.Sub_00895430('*'));
end;

{ TXRenderShaderLOD }

constructor TXRenderShaderLOD.Create;
begin
  inherited Create;
  FField04 := nil;
  FField08 := nil;
  FPoolItem := nil;
  FPoolItemIM := nil;
end;

{ TXRenderShaderLODList }

constructor TXRenderShaderLODList.Create;
begin
  inherited Create;
  FItems := TPersistentObjectList.Create;
  FLODList := nil;
  FOnRender := Sub_005472A8;
  FOnRenderSimple := Sub_005472EC;
  FOnGetPool := Sub_005474C8;
  FOnGetPoolSimple := Sub_005474FC;
end;

destructor TXRenderShaderLODList.Destroy;
begin
  FItems.Sub_0089E1B4;
  inherited Destroy;
end;

function TXRenderShaderLODList.Sub_00547014: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to FLODList.FItems.Count - 1 do
    if TXShaderLOD(FLODList.FItems.List^[I]).FNoRenderInIMMode then
    begin
      Result := True;
      Break;
    end;
end;

procedure TXRenderShaderLODList.Sub_00547048(Value: TXShaderLODList);
var
  I: Integer;
  HasNoRender: Boolean;
begin
  FLODList := Value;
  FItems.Clean;
  if FLODList <> nil then
  begin
    FItems.Count := FLODList.Sub_00546B4C;
    for I := 0 to FLODList.Sub_00546B4C - 1 do
      FItems.List^[I] := TXRenderShaderLOD.Create;
  end;
  HasNoRender := Sub_00547014;
  if FItems.Count > 1 then
  begin
    FOnRender := Sub_00547138;
    FOnGetPool := Sub_00547384;
    if HasNoRender then
    begin
      FOnRenderSimple := Sub_00547228;
      FOnGetPoolSimple := Sub_00547454;
    end
    else
    begin
      FOnRenderSimple := Sub_005471B0;
      FOnGetPoolSimple := Sub_005473EC;
    end;
  end
  else
  begin
    FOnRender := Sub_005472A8;
    FOnGetPool := Sub_005474C8;
    if HasNoRender then
    begin
      FOnRenderSimple := Sub_00547330;
      FOnGetPoolSimple := Sub_00547530;
    end
    else
    begin
      FOnRenderSimple := Sub_005472EC;
      FOnGetPoolSimple := Sub_005474FC;
    end;
  end;
end;

{ The index of the matching LOD stays undefined when no LOD start distance is reached (as in the game). }
function TXRenderShaderLODList.Sub_00547138(AObject: TObject; DistanceSqr: Single): Integer;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistSqr) and (DistanceSqr < FLODList.FMaxDistSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistSqr then
      begin
        Result := I;
        Break;
      end;
    PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItem).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_005471B0(AObject: TObject; DistanceSqr: Single): Integer;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistIMSqr then
      begin
        Result := I;
        Break;
      end;
    PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItemIM).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_00547228(AObject: TObject; DistanceSqr: Single): Integer;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistIMSqr then
      begin
        Result := I;
        if TXShaderLOD(FLODList.FItems.List^[I]).FNoRenderInIMMode then
          Exit;
        Break;
      end;
    PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItemIM).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_005472A8(AObject: TObject; DistanceSqr: Single): Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistSqr) and (DistanceSqr < FLODList.FMaxDistSqr) then
  begin
    Result := 0;
    PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItem).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_005472EC(AObject: TObject; DistanceSqr: Single): Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    Result := 0;
    PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItemIM).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_00547330(AObject: TObject; DistanceSqr: Single): Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    Result := 0;
    if not TXShaderLOD(FLODList.FItems.List^[Result]).FNoRenderInIMMode then
      PoolList(TXRenderShaderLOD(FItems.List^[Result]).FPoolItemIM).Add(AObject);
  end
  else
    Result := -1;
end;

function TXRenderShaderLODList.Sub_00547384(DistanceSqr: Single): TPersistentObjectList;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistSqr) and (DistanceSqr < FLODList.FMaxDistSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistSqr then
      begin
        Result := PoolList(TXRenderShaderLOD(FItems.List^[I]).FPoolItem);
        Break;
      end;
  end
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_005473EC(DistanceSqr: Single): TPersistentObjectList;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistIMSqr then
      begin
        Result := PoolList(TXRenderShaderLOD(FItems.List^[I]).FPoolItemIM);
        Break;
      end;
  end
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_00547454(DistanceSqr: Single): TPersistentObjectList;
var
  I: Integer;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
  begin
    for I := FLODList.FItems.Count - 1 downto 0 do
      if DistanceSqr >= TXShaderLOD(FLODList.FItems.List^[I]).FMinDistIMSqr then
      begin
        if TXShaderLOD(FLODList.FItems.List^[I]).FNoRenderInIMMode then
          Result := nil
        else
          Result := PoolList(TXRenderShaderLOD(FItems.List^[I]).FPoolItemIM);
        Break;
      end;
  end
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_005474C8(DistanceSqr: Single): TPersistentObjectList;
begin
  if (DistanceSqr >= FLODList.FMinDistSqr) and (DistanceSqr < FLODList.FMaxDistSqr) then
    Result := PoolList(TXRenderShaderLOD(FItems.List^[0]).FPoolItem)
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_005474FC(DistanceSqr: Single): TPersistentObjectList;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) then
    Result := PoolList(TXRenderShaderLOD(FItems.List^[0]).FPoolItemIM)
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_00547530(DistanceSqr: Single): TPersistentObjectList;
begin
  if (DistanceSqr >= FLODList.FMinDistIMSqr) and (DistanceSqr < FLODList.FMaxDistIMSqr) and
    not TXShaderLOD(FLODList.FItems.List^[0]).FNoRenderInIMMode then
    Result := PoolList(TXRenderShaderLOD(FItems.List^[0]).FPoolItemIM)
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_00547610(Index: Integer): TXShaderLOD;
begin
  Result := TXShaderLOD(FLODList.FItems.List^[Index]);
end;

function TXRenderShaderLODList.Sub_00547620(Index: Integer): TXRenderShaderLOD;
begin
  Result := TXRenderShaderLOD(FItems.List^[Index]);
end;

function TXRenderShaderLODList.Sub_0054762C(DistanceSqr: Single): TXShaderLOD;
begin
  Result := FLODList.Sub_00546B84(DistanceSqr);
end;

function TXRenderShaderLODList.Sub_00547640(DistanceSqr: Single): TXShaderLOD;
begin
  Result := FLODList.Sub_00546BDC(DistanceSqr);
end;

function TXRenderShaderLODList.Sub_00547654: Integer;
begin
  if FLODList <> nil then
    Result := FLODList.Sub_00546B4C
  else
    Result := 0;
end;

function TXRenderShaderLODList.Sub_00547668: TObject;
begin
  if (Sub_00547654 > 0) and (Sub_00547620(0).FPoolItem <> nil) then
    Result := TXRenderPoolItem(Sub_00547620(0).FPoolItem).LibMaterial
  else
    Result := nil;
end;

function TXRenderShaderLODList.Sub_0054769C: Single;
begin
  Result := TXShaderLOD(FLODList.FItems.List^[FLODList.FItems.Count - 1]).FMinDistSqr;
end;

function TXRenderShaderLODList.Sub_005476B8(AObject: TObject): Integer;
var
  I: Integer;
begin
  I := FLODList.FItems.Count - 1;
  PoolList(TXRenderShaderLOD(FItems.List^[I]).FPoolItem).Add(AObject);
  Result := I;
end;

end.
