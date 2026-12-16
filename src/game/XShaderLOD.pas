unit XShaderLOD;

interface

uses Classes, OSWTexture, OSWPersistentClasses, OSWSerializer;

type
  TXPoolOption = (poNone, poLibMat, poFull); // @size $01

  TXShaderLOD = class(TObject) // @size $34
  public
    ShaderID: Integer; // @offset $04
    ShaderIDNoBones: Integer; // @offset $08
    ShaderIDIM: Integer; // @offset $0C
    MatDisableInIMMode: Boolean; // @offset $10
    NoRenderInIMMode: Boolean; // @offset $11
    MinDist: Single; // @offset $14
    MinDist2: Single; // @offset $18
    MaxDist: Single; // @offset $1C
    MaxDist2: Single; // @offset $20
    MinDistIM: Single; // @offset $24
    MinDistIM2: Single; // @offset $28
    MaxDistIM: Single; // @offset $2C
    MaxDistIM2: Single; // @offset $30
    procedure SetMinDist(Value: Single); // @addr $546540
    procedure SetMaxDist(Value: Single); // @addr $546568
    procedure SetMinDistIM(Value: Single); // @addr $546590
    procedure SetMaxDistIM(Value: Single); // @addr $5465B8
    constructor Create; // @addr $5465E0
    destructor Destroy; override;// @addr $546648
    procedure Assign(Source: TXShaderLOD); // @addr $546670
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $5466C0
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $54685C
  end;

  TXShaderLODList = class(TObject) // @size $34
  public
    Items: TPersistentObjectList; // @offset $04
    MinDist: Single; // @offset $08
    MinDist2: Single; // @offset $0C
    MaxDist: Single; // @offset $10
    MaxDist2: Single; // @offset $14
    MinDistIM: Single; // @offset $18
    MinDistIM2: Single; // @offset $1C
    MaxDistIM: Single; // @offset $20
    MaxDistIM2: Single; // @offset $24
    Enabled: Boolean; // @offset $28
    ChildPooled: TXPoolOption; // @offset $29
    ChildPoolMax: Single; // @offset $2C
    ChildPoolMax2: Single; // @offset $30
    procedure SetChildPoolMax(Value: Single); // @addr $5469B4
    constructor Create; // @addr $5469DC
    destructor Destroy; override;// @addr $546A54
    procedure Assign(Source: TXShaderLODList); // @addr $546A88
    procedure Clear; // @addr $546B10
    function Get(Index: Integer): TXShaderLOD; // @addr $546B1C
    function Add: TXShaderLOD; // @addr $546B28
    function Count: Integer; // @addr $546B4C
    procedure Delete(Index: Integer); // @unbound
    function GetIndByID(ID: Integer): Integer; // @addr $546B54
    function GetIndByDist(Distance2: Single): Integer; // @unbound
    function GetByDist(Distance2: Single): TXShaderLOD; // @addr $546B84
    function GetIndByDistIM(Distance2: Single): Integer; // @unbound
    function GetByDistIM(Distance2: Single): TXShaderLOD; // @addr $546BDC
    procedure CalcMinMax; // @addr $546C34
    procedure LoadFromStruct(Node: TOSWParserStruct); // @addr $546DBC
    procedure SaveToStruct(Node: TOSWParserStruct); // @addr $546F00
  end;

type
  TToPoolProc = function(const Distance2: Single; const Obj: TObject): Integer of object;
  TGetPoolList = function(const Distance2: Single): TPersistentObjectList of object;

  TXRenderShaderLOD = class(TObject) // @size $14
  public
    NormalShader: TObject; // @offset $04
    IMShader: TObject; // @offset $08
    NormalPool: TObject; // @offset $0C
    IMPool: TObject; // @offset $10
    constructor Create; // @addr $546FE0
  end;

  TXRenderShaderLODList = class(TObject) // @size $30
  public
    ShaderLODs: TXShaderLODList; // @offset $04
    Items: TPersistentObjectList; // @offset $08
    AddNormal: TToPoolProc; // @offset $10
    AddIM: TToPoolProc; // @offset $18
    GetNormal: TGetPoolList; // @offset $20
    GetIM: TGetPoolList; // @offset $28
    {$IFDEF FPC}
    FFastNormalObjects: TPersistentObjectList;
    FFastIMObjects: TPersistentObjectList;
    FFullNormalObjects: array[0..7] of TPersistentObjectList;
    FFullIMObjects: array[0..7] of TPersistentObjectList;
    {$ENDIF}
    constructor Create; // @addr $547578
    destructor Destroy; override; // @addr $5475E0
    function GetShaderLOD(Index: Integer): TXShaderLOD; // @addr $547610
    function GetRenderShaderLOD(Index: Integer): TXRenderShaderLOD; // @addr $547620
    function GetIndByDist(Distance2: Single): Integer; // @unbound
    function GetShaderLODByDist(Distance2: Single): TXShaderLOD; // @addr $54762C
    function GetIndByDistIM(Distance2: Single): Integer; // @unbound
    function GetShaderLODByDistIM(Distance2: Single): TXShaderLOD; // @addr $547640
    function CountLOD: Integer; // @addr $547654
    function LibMaterial: TOSWLibMaterial; // @addr $547668
    function GetMinDist2LowLOD: Single; // @addr $54769C
    function ToPoolLowLOD(Obj: TObject): Integer; // @addr $5476B8
    function IsNoRenderInIMModeExists: Boolean; // @addr $547014
    function ToPoolFast(const Distance2: Single; const Obj: TObject): Integer; // @addr $5472A8
    function ToPoolFastIM(const Distance2: Single; const Obj: TObject): Integer; // @addr $5472EC
    function ToPoolFastCtrlIM(const Distance2: Single; const Obj: TObject): Integer; // @addr $547330
    function ToPoolFull(const Distance2: Single; const Obj: TObject): Integer; // @addr $547138
    function ToPoolFullIM(const Distance2: Single; const Obj: TObject): Integer; // @addr $5471B0
    function ToPoolFullCtrlIM(const Distance2: Single; const Obj: TObject): Integer; // @addr $547228
    function GetPoolListFast(const Distance2: Single): TPersistentObjectList; // @addr $5474C8
    function GetPoolListFastIM(const Distance2: Single): TPersistentObjectList; // @addr $5474FC
    function GetPoolListFastCtrlIM(const Distance2: Single): TPersistentObjectList; // @addr $547530
    function GetPoolListFull(const Distance2: Single): TPersistentObjectList; // @addr $547384
    function GetPoolListFullIM(const Distance2: Single): TPersistentObjectList; // @addr $5473EC
    function GetPoolListFullCtrlIM(const Distance2: Single): TPersistentObjectList; // @addr $547454
    procedure SetShaderLODList(Value: TXShaderLODList); // @addr $547048
  end;

const
  cTXPoolOption: array[TXPoolOption] of AnsiString = ('poNone', 'poLibMat', 'poFull'); // @addr $8F6184

implementation

uses XRenderPool{$IFDEF EDITOR}, XConst{$ENDIF};

{ @routine $546540 TXShaderLOD_SetMinDist }
procedure TXShaderLOD.SetMinDist(Value: Single);
begin
  if Value <> MinDist then
  begin
    MinDist := Value;
    MinDist2 := Sqr(Value);
  end;
end;
{ @end $546540 }

{ @routine $546568 TXShaderLOD_SetMaxDist }
procedure TXShaderLOD.SetMaxDist(Value: Single);
begin
  if Value <> MaxDist then
  begin
    MaxDist := Value;
    MaxDist2 := Sqr(Value);
  end;
end;
{ @end $546568 }

{ @routine $546590 TXShaderLOD_SetMinDistIM }
procedure TXShaderLOD.SetMinDistIM(Value: Single);
begin
  if Value <> MinDistIM then
  begin
    MinDistIM := Value;
    MinDistIM2 := Sqr(Value);
  end;
end;
{ @end $546590 }

{ @routine $5465B8 TXShaderLOD_SetMaxDistIM }
procedure TXShaderLOD.SetMaxDistIM(Value: Single);
begin
  if Value <> MaxDistIM then
  begin
    MaxDistIM := Value;
    MaxDistIM2 := Sqr(Value);
  end;
end;
{ @end $5465B8 }

{ @routine $5465E0 TXShaderLOD_Create }
constructor TXShaderLOD.Create;
begin
  ShaderID := -1;
  ShaderIDNoBones := -1;
  ShaderIDIM := -2;
  MatDisableInIMMode := False;
  NoRenderInIMMode := False;
  MinDist := 0;
  MinDist2 := 0;
  MaxDist := 0;
  MaxDist2 := 0;
  MinDistIM := 0;
  MinDistIM2 := 0;
  MaxDistIM := 0;
  MaxDistIM2 := 0;
end;
{ @end $5465E0 }

{ @routine $546648 TXShaderLOD_Destroy }
destructor TXShaderLOD.Destroy;
begin
  inherited Destroy;
end;
{ @end $546648 }

{ @routine $546670 TXShaderLOD_Assign }
procedure TXShaderLOD.Assign(Source: TXShaderLOD);
begin
  ShaderID := Source.ShaderID;
  ShaderIDNoBones := Source.ShaderIDNoBones;
  ShaderIDIM := Source.ShaderIDIM;
  MatDisableInIMMode := Source.MatDisableInIMMode;
  NoRenderInIMMode := Source.NoRenderInIMMode;
  MinDist := Source.MinDist;
  MinDist2 := Source.MinDist2;
  MaxDist := Source.MaxDist;
  MaxDist2 := Source.MaxDist2;
  MinDistIM := Source.MinDistIM;
  MinDistIM2 := Source.MinDistIM2;
  MaxDistIM := Source.MaxDistIM;
  MaxDistIM2 := Source.MaxDistIM2;
end;
{ @end $546670 }

{ @routine $5466C0 TXShaderLOD_LoadFromStruct }
procedure TXShaderLOD.LoadFromStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    ShaderID := Node.ReadAsInteger('ShaderID', -1);
    ShaderIDNoBones := Node.ReadAsInteger('ShaderIDNoBones', -1);
    ShaderIDIM := Node.ReadAsInteger('ShaderIDIM', -2);
    MatDisableInIMMode := Node.ReadAsBoolean('MatDisableInIMMode', False);
    NoRenderInIMMode := Node.ReadAsBoolean('NoRenderInIMMode', False);
    SetMinDist(Node.ReadAsSingle('MinDist', 0));
    SetMaxDist(Node.ReadAsSingle('MaxDist', 0));
    SetMinDistIM(Node.ReadAsSingle('MinDistIM', 0));
    SetMaxDistIM(Node.ReadAsSingle('MaxDistIM', 0));
{$IFDEF EDITOR}
    SetMinDist(MinDist * vConstLODFactor);
    SetMaxDist(MaxDist * vConstLODFactor);
    SetMinDistIM(MinDistIM * vConstLODFactor);
    SetMaxDistIM(MaxDistIM * vConstLODFactor);
{$ENDIF}
  end;
end;
{ @end $5466C0 }

{ @routine $54685C TXShaderLOD_SaveToStruct }
procedure TXShaderLOD.SaveToStruct(Node: TOSWParserStruct);
begin
  if Assigned(Node) then
  begin
    Node.WriteAsInteger('ShaderID', ShaderID);
    Node.WriteAsInteger('ShaderIDNoBones', ShaderIDNoBones);
    Node.WriteAsInteger('ShaderIDIM', ShaderIDIM);
    Node.WriteAsBoolean('MatDisableInIMMode', MatDisableInIMMode);
    Node.WriteAsBoolean('NoRenderInIMMode', NoRenderInIMMode);
    Node.WriteAsSingle('MinDist', MinDist);
    Node.WriteAsSingle('MaxDist', MaxDist);
    Node.WriteAsSingle('MinDistIM', MinDistIM);
    Node.WriteAsSingle('MaxDistIM', MaxDistIM);
  end;
end;
{ @end $54685C }

{ @routine $5469B4 TXShaderLODList_SetChildPoolMax }
procedure TXShaderLODList.SetChildPoolMax(Value: Single);
begin
  if Value <> ChildPoolMax then
  begin
    ChildPoolMax := Value;
    ChildPoolMax2 := Sqr(Value);
  end;
end;
{ @end $5469B4 }

{ @routine $5469DC TXShaderLODList_Create }
constructor TXShaderLODList.Create;
begin
  Items := TPersistentObjectList.Create;
  MinDist := 0;
  MinDist2 := 0;
  MaxDist := 0;
  MaxDist2 := 0;
  MinDistIM := 0;
  MinDistIM2 := 0;
  MaxDistIM := 0;
  MaxDistIM2 := 0;
  Enabled := False;
  ChildPooled := poNone;
  ChildPoolMax := 0;
  ChildPoolMax2 := 0;
end;
{ @end $5469DC }

{ @routine $546A54 TXShaderLODList_Destroy }
destructor TXShaderLODList.Destroy;
begin
  Clear;
  Items.Free;
  inherited Destroy;
end;
{ @end $546A54 }

{ @routine $546A88 TXShaderLODList_Assign }
procedure TXShaderLODList.Assign(Source: TXShaderLODList);
var I: Integer;
begin
  Clear;
  for I := 0 to Source.Count - 1 do Add.Assign(Source.Get(I));
  MinDist := Source.MinDist;
  MinDist2 := Source.MinDist2;
  MaxDist := Source.MaxDist;
  MaxDist2 := Source.MaxDist2;
  MinDistIM := Source.MinDistIM;
  MinDistIM2 := Source.MinDistIM2;
  MaxDistIM := Source.MaxDistIM;
  MaxDistIM2 := Source.MaxDistIM2;
  Enabled := Source.Enabled;
  ChildPooled := Source.ChildPooled;
  ChildPoolMax := Source.ChildPoolMax;
  ChildPoolMax2 := Source.ChildPoolMax2;
end;
{ @end $546A88 }

{ @routine $546B10 TXShaderLODList_Clear }
procedure TXShaderLODList.Clear;
begin
  Items.Clean;
end;
{ @end $546B10 }

{ @routine $546B1C TXShaderLODList_Get }
function TXShaderLODList.Get(Index: Integer): TXShaderLOD;
begin
  Result := TXShaderLOD(Items.List^[Index]);
end;
{ @end $546B1C }

{ @routine $546B28 TXShaderLODList_Add }
function TXShaderLODList.Add: TXShaderLOD;
begin
  Result := TXShaderLOD.Create;
  Items.Add(Result);
end;
{ @end $546B28 }

{ @routine $546B4C TXShaderLODList_Count }
function TXShaderLODList.Count: Integer;
begin
  Result := Items.Count;
end;
{ @end $546B4C }

procedure TXShaderLODList.Delete(Index: Integer);
begin
  Items.DeleteAndFree(Index);
end;

{ @routine $546B54 TXShaderLODList_GetIndByID }
function TXShaderLODList.GetIndByID(ID: Integer): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  Levels: PPointerObjectList;
  {$ENDIF}
begin
  Result := -1;
  {$IFDEF FPC}
  Levels := Items.List;
  for I := Items.Count - 1 downto 0 do
    if TXShaderLOD(Levels^[I]).ShaderID = ID then
    begin
      Result := I;
      Break;
    end;
  {$ELSE}
  for I := Items.Count - 1 downto 0 do
    if TXShaderLOD(Items.List^[I]).ShaderID = ID then
    begin
      Result := I;
      Break;
    end;
  {$ENDIF}
end;
{ @end $546B54 }

{ @routine $546B84 TXShaderLODList_GetByDist }
function TXShaderLODList.GetByDist(Distance2: Single): TXShaderLOD;
var
  I: Integer;
  {$IFDEF FPC}
  Levels: PPointerObjectList;
  LOD: TXShaderLOD;
  {$ENDIF}
begin
  if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
  begin
    Result := nil;
    {$IFDEF FPC}
    Levels := Items.List;
    for I := Items.Count - 1 downto 0 do
    begin
      LOD := TXShaderLOD(Levels^[I]);
      if Distance2 >= LOD.MinDist2 then
      begin
        Result := LOD;
        Break;
      end;
    end;
    {$ELSE}
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Items.List^[I]).MinDist2 then
      begin
        Result := TXShaderLOD(Items.List^[I]);
        Break;
      end;
    {$ENDIF}
  end
  else Result := nil;
end;
{ @end $546B84 }

function TXShaderLODList.GetIndByDist(Distance2: Single): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  Levels: PPointerObjectList;
  {$ENDIF}
begin
  if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
  begin
    Result := -1;
    {$IFDEF FPC}
    Levels := Items.List;
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDist2 then
      begin
        Result := I;
        Break;
      end;
    {$ELSE}
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Items.List^[I]).MinDist2 then
      begin
        Result := I;
        Break;
      end;
    {$ENDIF}
  end
  else Result := -1;
end;

{ @routine $546BDC TXShaderLODList_GetByDistIM }
function TXShaderLODList.GetByDistIM(Distance2: Single): TXShaderLOD;
var
  I: Integer;
  {$IFDEF FPC}
  Levels: PPointerObjectList;
  LOD: TXShaderLOD;
  {$ENDIF}
begin
  if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
  begin
    Result := nil;
    {$IFDEF FPC}
    Levels := Items.List;
    for I := Items.Count - 1 downto 0 do
    begin
      LOD := TXShaderLOD(Levels^[I]);
      if Distance2 >= LOD.MinDistIM2 then
      begin
        Result := LOD;
        Break;
      end;
    end;
    {$ELSE}
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Items.List^[I]).MinDistIM2 then
      begin
        Result := TXShaderLOD(Items.List^[I]);
        Break;
      end;
    {$ENDIF}
  end
  else Result := nil;
end;
{ @end $546BDC }

function TXShaderLODList.GetIndByDistIM(Distance2: Single): Integer;
var
  I: Integer;
  {$IFDEF FPC}
  Levels: PPointerObjectList;
  {$ENDIF}
begin
  if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
  begin
    Result := -1;
    {$IFDEF FPC}
    Levels := Items.List;
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
      begin
        Result := I;
        Break;
      end;
    {$ELSE}
    for I := Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Items.List^[I]).MinDistIM2 then
      begin
        Result := I;
        Break;
      end;
    {$ENDIF}
  end
  else Result := -1;
end;

{ @routine $546C34 TXShaderLODList_CalcMinMax }
procedure TXShaderLODList.CalcMinMax;
var I: Integer;
begin
  if Items.Count > 0 then
  begin
    MinDist := TXShaderLOD(Items.List^[0]).MinDist;
    MinDist2 := TXShaderLOD(Items.List^[0]).MinDist2;
    MaxDist := TXShaderLOD(Items.List^[0]).MaxDist;
    MaxDist2 := TXShaderLOD(Items.List^[0]).MaxDist2;
    MinDistIM := TXShaderLOD(Items.List^[0]).MinDistIM;
    MinDistIM2 := TXShaderLOD(Items.List^[0]).MinDistIM2;
    MaxDistIM := TXShaderLOD(Items.List^[0]).MaxDistIM;
    MaxDistIM2 := TXShaderLOD(Items.List^[0]).MaxDistIM2;
    for I := Items.Count - 1 downto 0 do
    begin
      if TXShaderLOD(Items.List^[I]).MinDist < MinDist then
      begin
        MinDist := TXShaderLOD(Items.List^[I]).MinDist;
        MinDist2 := TXShaderLOD(Items.List^[I]).MinDist2;
      end;
      if TXShaderLOD(Items.List^[I]).MaxDist > MaxDist then
      begin
        MaxDist := TXShaderLOD(Items.List^[I]).MaxDist;
        MaxDist2 := TXShaderLOD(Items.List^[I]).MaxDist2;
      end;
      if TXShaderLOD(Items.List^[I]).MinDistIM < MinDistIM then
      begin
        MinDistIM := TXShaderLOD(Items.List^[I]).MinDistIM;
        MinDistIM2 := TXShaderLOD(Items.List^[I]).MinDistIM2;
      end;
      if TXShaderLOD(Items.List^[I]).MaxDistIM > MaxDistIM then
      begin
        MaxDistIM := TXShaderLOD(Items.List^[I]).MaxDistIM;
        MaxDistIM2 := TXShaderLOD(Items.List^[I]).MaxDistIM2;
      end;
    end;
  end
  else
  begin
    MinDist := 0;
    MinDist2 := 0;
    MaxDist := 0;
    MaxDist2 := 0;
    MinDistIM := 0;
    MinDistIM2 := 0;
    MaxDistIM := 0;
    MaxDistIM2 := 0;
  end;
end;
{ @end $546C34 }

{ @routine $546DBC TXShaderLODList_LoadFromStruct }
procedure TXShaderLODList.LoadFromStruct(Node: TOSWParserStruct);
var I: Integer; LODs: TOSWParserStruct;
begin
  Clear;
  if Assigned(Node) then
  begin
    Enabled := Node.ReadAsBoolean('Enabled', False);
    ChildPooled := TXPoolOption(GetEnumByName(cTXPoolOption, Node.ReadAsString('ChildPooled', ''), Ord(poNone)));
    SetChildPoolMax(Node.ReadAsSingle('ChildPoolMax', 0));
{$IFDEF EDITOR}
    SetChildPoolMax(ChildPoolMax * vConstLODFactor);
{$ENDIF}
    LODs := Node.GetChild('List');
    if Assigned(LODs) then
      for I := 0 to LODs.GetCount - 1 do Add.LoadFromStruct(LODs.GetChildByIndex(I));
  end;
  CalcMinMax;
end;
{ @end $546DBC }

{ @routine $546F00 TXShaderLODList_SaveToStruct }
procedure TXShaderLODList.SaveToStruct(Node: TOSWParserStruct);
var I: Integer; LODs: TOSWParserStruct;
begin
  if Assigned(Node) then
  begin
    Node.WriteAsBoolean('Enabled', Enabled);
    Node.WriteAsString('ChildPooled', cTXPoolOption[ChildPooled]);
    Node.WriteAsSingle('ChildPoolMax', ChildPoolMax);
    LODs := Node.AddChild('List');
    for I := 0 to Count - 1 do Get(I).SaveToStruct(LODs.AddChild('*'));
  end;
end;
{ @end $546F00 }

{ @routine $546FE0 TXRenderShaderLOD_Create }
constructor TXRenderShaderLOD.Create;
begin
  NormalShader := nil;
  IMShader := nil;
  NormalPool := nil;
  IMPool := nil;
end;
{ @end $546FE0 }

{ @routine $547014 TXRenderShaderLODList_IsNoRenderInIMModeExists }
function TXRenderShaderLODList.IsNoRenderInIMModeExists: Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to ShaderLODs.Items.Count - 1 do
    if TXShaderLOD(ShaderLODs.Items.List^[I]).NoRenderInIMMode then
    begin
      Result := True;
      Break;
    end;
end;
{ @end $547014 }

{ @routine $547048 TXRenderShaderLODList_SetShaderLODList }
procedure TXRenderShaderLODList.SetShaderLODList(Value: TXShaderLODList);
var
  I: Integer;
  Hidden: Boolean;
begin
  ShaderLODs := Value;
  Items.Clean;
  {$IFDEF FPC}
  FFastNormalObjects := nil;
  FFastIMObjects := nil;
  FillChar(FFullNormalObjects, SizeOf(FFullNormalObjects), 0);
  FillChar(FFullIMObjects, SizeOf(FFullIMObjects), 0);
  {$ENDIF}
  if ShaderLODs <> nil then
  begin
    Items.Count := ShaderLODs.Count;
    for I := 0 to ShaderLODs.Count - 1 do Items.List^[I] := TXRenderShaderLOD.Create;
  end;
  Hidden := IsNoRenderInIMModeExists;
  if Items.Count > 1 then
  begin
    AddNormal := ToPoolFull;
    GetNormal := GetPoolListFull;
    if Hidden then
    begin
      AddIM := ToPoolFullCtrlIM;
      GetIM := GetPoolListFullCtrlIM;
    end
    else
    begin
      AddIM := ToPoolFullIM;
      GetIM := GetPoolListFullIM;
    end;
  end
  else
  begin
    AddNormal := ToPoolFast;
    GetNormal := GetPoolListFast;
    if Hidden then
    begin
      AddIM := ToPoolFastCtrlIM;
      GetIM := GetPoolListFastCtrlIM;
    end
    else
    begin
      AddIM := ToPoolFastIM;
      GetIM := GetPoolListFastIM;
    end;
  end;
end;
{ @end $547048 }

{ @routine $547138 TXRenderShaderLODList_ToPoolFull }
function TXRenderShaderLODList.ToPoolFull(const Distance2: Single; const Obj: TObject): Integer;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  Objs: TPersistentObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDist2) and (Distance2 < SList.MaxDist2) then
  begin
    Result := 0;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDist2 then
      begin
        Result := I;
        Break;
      end;
    if Cardinal(Result) < 8 then
    begin
      Objs := FFullNormalObjects[Result];
      if Objs = nil then
      begin
        Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).NormalPool).Objects;
        FFullNormalObjects[Result] := Objs;
      end;
    end
    else
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).NormalPool).Objects;
    Objs.Add(Obj);
  end
  else Result := -1;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDist2 then
        begin
          Result := I;
          Break;
        end;
      TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).NormalPool).Objects.Add(Obj);
    end
    else Result := -1;
  {$ENDIF}
end;
{ @end $547138 }

{ @routine $5471B0 TXRenderShaderLODList_ToPoolFullIM }
function TXRenderShaderLODList.ToPoolFullIM(const Distance2: Single; const Obj: TObject): Integer;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  Objs: TPersistentObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := 0;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
      begin
        Result := I;
        Break;
      end;
    if Cardinal(Result) < 8 then
    begin
      Objs := FFullIMObjects[Result];
      if Objs = nil then
      begin
        Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).IMPool).Objects;
        FFullIMObjects[Result] := Objs;
      end;
    end
    else
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).IMPool).Objects;
    Objs.Add(Obj);
  end
  else Result := -1;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
        begin
          Result := I;
          Break;
        end;
      TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).IMPool).Objects.Add(Obj);
    end
    else Result := -1;
  {$ENDIF}
end;
{ @end $5471B0 }

{ @routine $547228 TXRenderShaderLODList_ToPoolFullCtrlIM }
function TXRenderShaderLODList.ToPoolFullCtrlIM(const Distance2: Single; const Obj: TObject): Integer;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  LOD: TXShaderLOD;
  Objs: TPersistentObjectList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := 0;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
    begin
      LOD := TXShaderLOD(Levels^[I]);
      if Distance2 >= LOD.MinDistIM2 then
      begin
        Result := I;
        if LOD.NoRenderInIMMode then Exit;
        Break;
      end;
    end;
    if Cardinal(Result) < 8 then
    begin
      Objs := FFullIMObjects[Result];
      if Objs = nil then
      begin
        Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).IMPool).Objects;
        FFullIMObjects[Result] := Objs;
      end;
    end
    else
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).IMPool).Objects;
    Objs.Add(Obj);
  end
  else Result := -1;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
        begin
          Result := I;
          if TXShaderLOD(Levels^[I]).NoRenderInIMMode then Exit;
          Break;
        end;
      TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).IMPool).Objects.Add(Obj);
    end
    else Result := -1;
  {$ENDIF}
end;
{ @end $547228 }

{ @routine $5472A8 TXRenderShaderLODList_ToPoolFast }
function TXRenderShaderLODList.ToPoolFast(const Distance2: Single; const Obj: TObject): Integer;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
  Objs: TPersistentObjectList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDist2) and (Distance2 < SList.MaxDist2) then
  begin
    Result := 0;
    Objs := FFastNormalObjects;
    if Objs = nil then
    begin
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).NormalPool).Objects;
      FFastNormalObjects := Objs;
    end;
    Objs.Add(Obj);
  end
  else Result := -1;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
    begin
      Result := 0;
      TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).NormalPool).Objects.Add(Obj);
    end
    else Result := -1;
end;
{$ENDIF}
{ @end $5472A8 }

{ @routine $5472EC TXRenderShaderLODList_ToPoolFastIM }
function TXRenderShaderLODList.ToPoolFastIM(const Distance2: Single; const Obj: TObject): Integer;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
  Objs: TPersistentObjectList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := 0;
    Objs := FFastIMObjects;
    if Objs = nil then
    begin
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).IMPool).Objects;
      FFastIMObjects := Objs;
    end;
    Objs.Add(Obj);
  end
  else Result := -1;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Result := 0;
      TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).IMPool).Objects.Add(Obj);
    end
    else Result := -1;
end;
{$ENDIF}
{ @end $5472EC }

{ @routine $547330 TXRenderShaderLODList_ToPoolFastCtrlIM }
function TXRenderShaderLODList.ToPoolFastCtrlIM(const Distance2: Single; const Obj: TObject): Integer;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
  Objs: TPersistentObjectList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := 0;
    if not TXShaderLOD(SList.Items.List^[0]).NoRenderInIMMode then
    begin
      Objs := FFastIMObjects;
      if Objs = nil then
      begin
        Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).IMPool).Objects;
        FFastIMObjects := Objs;
      end;
      Objs.Add(Obj);
    end;
  end
  else Result := -1;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Result := 0;
      if not TXShaderLOD(Items.List^[Result]).NoRenderInIMMode then
        TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[Result]).IMPool).Objects.Add(Obj);
    end
    else Result := -1;
end;
{$ENDIF}
{ @end $547330 }

{ @routine $547384 TXRenderShaderLODList_GetPoolListFull }
function TXRenderShaderLODList.GetPoolListFull(const Distance2: Single): TPersistentObjectList;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDist2) and (Distance2 < SList.MaxDist2) then
  begin
    Result := nil;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDist2 then
      begin
        if Cardinal(I) < 8 then
        begin
          Result := FFullNormalObjects[I];
          if Result = nil then
          begin
            Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).NormalPool).Objects;
            FFullNormalObjects[I] := Result;
          end;
        end
        else
          Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).NormalPool).Objects;
        Break;
      end;
  end
  else Result := nil;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDist2 then
        begin
          Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[I]).NormalPool).Objects;
          Break;
        end;
    end
    else Result := nil;
  {$ENDIF}
end;
{ @end $547384 }

{ @routine $5473EC TXRenderShaderLODList_GetPoolListFullIM }
function TXRenderShaderLODList.GetPoolListFullIM(const Distance2: Single): TPersistentObjectList;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := nil;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
      if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
      begin
        if Cardinal(I) < 8 then
        begin
          Result := FFullIMObjects[I];
          if Result = nil then
          begin
            Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).IMPool).Objects;
            FFullIMObjects[I] := Result;
          end;
        end
        else
          Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).IMPool).Objects;
        Break;
      end;
  end
  else Result := nil;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
        begin
          Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[I]).IMPool).Objects;
          Break;
        end;
    end
    else Result := nil;
  {$ENDIF}
end;
{ @end $5473EC }

{ @routine $547454 TXRenderShaderLODList_GetPoolListFullCtrlIM }
function TXRenderShaderLODList.GetPoolListFullCtrlIM(const Distance2: Single): TPersistentObjectList;
var
  I: Integer;
  Levels: PPointerObjectList;
  {$IFDEF FPC}
  SList: TXShaderLODList;
  LOD: TXShaderLOD;
  {$ENDIF}
begin
  {$IFDEF FPC}
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := nil;
    Levels := SList.Items.List;
    for I := SList.Items.Count - 1 downto 0 do
    begin
      LOD := TXShaderLOD(Levels^[I]);
      if Distance2 >= LOD.MinDistIM2 then
      begin
        if LOD.NoRenderInIMMode then Result := nil
        else if Cardinal(I) < 8 then
        begin
          Result := FFullIMObjects[I];
          if Result = nil then
          begin
            Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).IMPool).Objects;
            FFullIMObjects[I] := Result;
          end;
        end
        else
          Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[I]).IMPool).Objects;
        Break;
      end;
    end;
  end
  else Result := nil;
  {$ELSE}
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Levels := Items.List;
      for I := Items.Count - 1 downto 0 do
        if Distance2 >= TXShaderLOD(Levels^[I]).MinDistIM2 then
        begin
          if TXShaderLOD(Levels^[I]).NoRenderInIMMode then Result := nil
          else Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[I]).IMPool).Objects;
          Break;
        end;
    end
    else Result := nil;
  {$ENDIF}
end;
{ @end $547454 }

{ @routine $5474C8 TXRenderShaderLODList_GetPoolListFast }
function TXRenderShaderLODList.GetPoolListFast(const Distance2: Single): TPersistentObjectList;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDist2) and (Distance2 < SList.MaxDist2) then
  begin
    Result := FFastNormalObjects;
    if Result = nil then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).NormalPool).Objects;
      FFastNormalObjects := Result;
    end;
  end
  else Result := nil;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDist2) and (Distance2 < MaxDist2) then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[0]).NormalPool).Objects;
    end
    else Result := nil;
end;
{$ENDIF}
{ @end $5474C8 }

{ @routine $5474FC TXRenderShaderLODList_GetPoolListFastIM }
function TXRenderShaderLODList.GetPoolListFastIM(const Distance2: Single): TPersistentObjectList;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) then
  begin
    Result := FFastIMObjects;
    if Result = nil then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).IMPool).Objects;
      FFastIMObjects := Result;
    end;
  end
  else Result := nil;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[0]).IMPool).Objects;
    end
    else Result := nil;
end;
{$ENDIF}
{ @end $5474FC }

{ @routine $547530 TXRenderShaderLODList_GetPoolListFastCtrlIM }
function TXRenderShaderLODList.GetPoolListFastCtrlIM(const Distance2: Single): TPersistentObjectList;
{$IFDEF FPC}
var
  SList: TXShaderLODList;
begin
  SList := ShaderLODs;
  if (Distance2 >= SList.MinDistIM2) and (Distance2 < SList.MaxDistIM2) and not TXShaderLOD(SList.Items.List^[0]).NoRenderInIMMode then
  begin
    Result := FFastIMObjects;
    if Result = nil then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[0]).IMPool).Objects;
      FFastIMObjects := Result;
    end;
  end
  else Result := nil;
end;
{$ELSE}
begin
  with ShaderLODs do
    if (Distance2 >= MinDistIM2) and (Distance2 < MaxDistIM2) and not TXShaderLOD(ShaderLODs.Items.List^[0]).NoRenderInIMMode then
    begin
      Result := TXRenderPoolItem(TXRenderShaderLOD(Self.Items.List^[0]).IMPool).Objects;
    end
    else Result := nil;
end;
{$ENDIF}
{ @end $547530 }

{ @routine $547578 TXRenderShaderLODList_Create }
constructor TXRenderShaderLODList.Create;
begin
  Items := TPersistentObjectList.Create;
  ShaderLODs := nil;
  AddNormal := ToPoolFast;
  AddIM := ToPoolFastIM;
  GetNormal := GetPoolListFast;
  GetIM := GetPoolListFastIM;
  {$IFDEF FPC}
  FFastNormalObjects := nil;
  FFastIMObjects := nil;
  FillChar(FFullNormalObjects, SizeOf(FFullNormalObjects), 0);
  FillChar(FFullIMObjects, SizeOf(FFullIMObjects), 0);
  {$ENDIF}
end;
{ @end $547578 }

{ @routine $5475E0 TXRenderShaderLODList_Destroy }
destructor TXRenderShaderLODList.Destroy;
begin
  Items.CleanFree;
  inherited;
end;
{ @end $5475E0 }

{ @routine $547610 TXRenderShaderLODList_GetShaderLOD }
function TXRenderShaderLODList.GetShaderLOD(Index: Integer): TXShaderLOD;
begin
  Result := TXShaderLOD(ShaderLODs.Items.List^[Index]);
end;
{ @end $547610 }

{ @routine $547620 TXRenderShaderLODList_GetRenderShaderLOD }
function TXRenderShaderLODList.GetRenderShaderLOD(Index: Integer): TXRenderShaderLOD;
begin
  Result := TXRenderShaderLOD(Items.List^[Index]);
end;
{ @end $547620 }

function TXRenderShaderLODList.GetIndByDist(Distance2: Single): Integer;
begin
  Result := ShaderLODs.GetIndByDist(Distance2);
end;

{ @routine $54762C TXRenderShaderLODList_GetShaderLODByDist }
function TXRenderShaderLODList.GetShaderLODByDist(Distance2: Single): TXShaderLOD;
begin
  Result := ShaderLODs.GetByDist(Distance2);
end;
{ @end $54762C }

function TXRenderShaderLODList.GetIndByDistIM(Distance2: Single): Integer;
begin
  Result := ShaderLODs.GetIndByDistIM(Distance2);
end;

{ @routine $547640 TXRenderShaderLODList_GetShaderLODByDistIM }
function TXRenderShaderLODList.GetShaderLODByDistIM(Distance2: Single): TXShaderLOD;
begin
  Result := ShaderLODs.GetByDistIM(Distance2);
end;
{ @end $547640 }

{ @routine $547654 TXRenderShaderLODList_CountLOD }
function TXRenderShaderLODList.CountLOD: Integer;
begin
  if ShaderLODs <> nil then Result := ShaderLODs.Count else Result := 0;
end;
{ @end $547654 }

{ @routine $547668 TXRenderShaderLODList_LibMaterial }
function TXRenderShaderLODList.LibMaterial: TOSWLibMaterial;
begin
  if (CountLOD > 0) and (GetRenderShaderLOD(0).NormalPool <> nil) then Result := TXRenderPoolItem(GetRenderShaderLOD(0).NormalPool).Material else Result := nil;
end;
{ @end $547668 }

{ @routine $54769C TXRenderShaderLODList_GetMinDist2LowLOD }
function TXRenderShaderLODList.GetMinDist2LowLOD: Single;
var
  Definition: TXShaderLODList;
begin
  Definition := ShaderLODs;
  Result := TXShaderLOD(Definition.Items.List^[Definition.Items.Count - 1]).MinDist2;
end;
{ @end $54769C }

{ @routine $5476B8 TXRenderShaderLODList_ToPoolLowLOD }
function TXRenderShaderLODList.ToPoolLowLOD(Obj: TObject): Integer;
{$IFDEF FPC}
var
  Objs: TPersistentObjectList;
begin
  Result := ShaderLODs.Items.Count - 1;
  if Cardinal(Result) < 8 then
  begin
    Objs := FFullNormalObjects[Result];
    if Objs = nil then
    begin
      Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).NormalPool).Objects;
      FFullNormalObjects[Result] := Objs;
    end;
  end
  else
    Objs := TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).NormalPool).Objects;
  Objs.Add(Obj);
end;
{$ELSE}
begin
  Result := ShaderLODs.Items.Count - 1;
  TXRenderPoolItem(TXRenderShaderLOD(Items.List^[Result]).NormalPool).Objects.Add(Obj);
end;
{$ENDIF}
{ @end $5476B8 }

// @unit-initialization $547724
// @unit-finalization $5476DC
initialization
finalization
end.
