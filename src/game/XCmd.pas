unit XCmd;

interface

uses Classes;

type
  TXCmd = class(TCollectionItem) // @size $50
  public
    FName: AnsiString; // @offset $0C
    FID: Integer; // @offset $10
    FButtonName: AnsiString; // @offset $14
    FEnable: Boolean; // @offset $18
    FVisible: Boolean; // @offset $19
    FNeedTargetArrowLine: Boolean; // @offset $1A
    FNeedTargetStretchLine: Boolean; // @offset $1B
    FNeedTargetUnit: Boolean; // @offset $1C
    FNeedTargetPlayableUnit: Boolean; // @offset $1D
    FNeedTargetFriendUnit: Boolean; // @offset $1E
    FNeedTargetEnemyUnit: Boolean; // @offset $1F
    FNeedTargetTerrain: Boolean; // @offset $20
    FNeedTargetWater: Boolean; // @offset $21
    FNeedTargetSky: Boolean; // @offset $22
    procedure SetNeedTargetClassificationUnits(Value: TStrings); // @addr $848BC4
  public
    FNeedTargetClassificationUnits: TStrings; // @offset $24
    procedure SetNeedTargetBaseNameUnits(Value: TStrings); // @addr $848BD4
  public
    FNeedTargetBaseNameUnits: TStrings; // @offset $28
    procedure SetNeedChildrenBaseNameUnits(Value: TStrings); // @addr $848BE4
  public
    FNeedChildrenBaseNameUnits: TStrings; // @offset $2C
    FParentIndex: Integer; // @offset $30
    FPriority: Integer; // @offset $34
    FHasChildren: Boolean; // @offset $38
    FHint: AnsiString; // @offset $3C
    FDescription: AnsiString; // @offset $40
    FHotKey: AnsiString; // @offset $44
    FStateName: AnsiString; // @offset $48
    FStateRun: Boolean; // @offset $4C
    procedure Prepare; // @addr $848B34
    constructor Create(Collection: TCollection); override; // @addr $848BF4 @slot $1C
    destructor Destroy; override; // @addr $848C60
    procedure Assign(Source: TPersistent); override; // @addr $848CA4
    procedure SaveToBinStream(Stream: TStream); // @addr $848D8C
    procedure LoadFromBinStream(Stream: TStream); // @addr $848FEC
    function IsValidTargetObject(Target: TObject): Boolean; // @addr $849258
  published
    property Name: AnsiString read FName write FName;
    property ID: Integer read FID write FID;
    property ButtonName: AnsiString read FButtonName write FButtonName;
    property Enable: Boolean read FEnable write FEnable;
    property Visible: Boolean read FVisible write FVisible;
    property NeedTargetArrowLine: Boolean read FNeedTargetArrowLine write FNeedTargetArrowLine;
    property NeedTargetStretchLine: Boolean read FNeedTargetStretchLine write FNeedTargetStretchLine;
    property NeedTargetUnit: Boolean read FNeedTargetUnit write FNeedTargetUnit;
    property NeedTargetPlayableUnit: Boolean read FNeedTargetPlayableUnit write FNeedTargetPlayableUnit;
    property NeedTargetFriendUnit: Boolean read FNeedTargetFriendUnit write FNeedTargetFriendUnit;
    property NeedTargetEnemyUnit: Boolean read FNeedTargetEnemyUnit write FNeedTargetEnemyUnit;
    property NeedTargetTerrain: Boolean read FNeedTargetTerrain write FNeedTargetTerrain;
    property NeedTargetWater: Boolean read FNeedTargetWater write FNeedTargetWater;
    property NeedTargetSky: Boolean read FNeedTargetSky write FNeedTargetSky;
    property NeedTargetClassificationUnits: TStrings read FNeedTargetClassificationUnits write SetNeedTargetClassificationUnits;
    property NeedTargetBaseNameUnits: TStrings read FNeedTargetBaseNameUnits write SetNeedTargetBaseNameUnits;
    property NeedChildrenBaseNameUnits: TStrings read FNeedChildrenBaseNameUnits write SetNeedChildrenBaseNameUnits;
    property ParentIndex: Integer read FParentIndex write FParentIndex;
    property Priority: Integer read FPriority write FPriority;
    property HasChildren: Boolean read FHasChildren write FHasChildren;
    property Hint: AnsiString read FHint write FHint;
    property Description: AnsiString read FDescription write FDescription;
    property HotKey: AnsiString read FHotKey write FHotKey;
    property StateName: AnsiString read FStateName write FStateName;
    property StateRun: Boolean read FStateRun write FStateRun;
  end;

  TXCmds = class(TCollection) // @size $1C
  public
    FDefaultCmdIndex: Integer; // @offset $18
    constructor Create; // @addr $84929C
    destructor Destroy; override; // @addr $8492DC
    procedure Assign(Source: TPersistent); override; // @addr $849304
    function GetItems(Index: Integer): TXCmd; // @addr $849334
    procedure SetItems(Index: Integer; Value: TXCmd); // @unbound
    function FindItemID(ID: Integer): TXCmd; // @unbound
    function FindAdd(const Name: AnsiString): TXCmd; // @unbound
    procedure SetToStrings(Strings: TStrings); // @unbound
    function Add: TXCmd; // @addr $84935C
    function FindName(const Name: AnsiString): TXCmd; // @addr $849374
    function FindIndex(const Name: AnsiString): Integer; // @addr $8493C8
    procedure SetDefaultCmdIndex(Value: Integer); // @addr $849414
    function GetDefaultCmdIndex: Integer; // @addr $849430
    procedure SaveToBinFile(const FileName: AnsiString); // @unbound
    procedure LoadFromBinFile(const FileName: AnsiString); // @unbound
    procedure SaveToBinStream(Stream: TStream); virtual; // @addr $849440 @slot $28
    procedure LoadFromBinStream(Stream: TStream); virtual; // @addr $8494A4 @slot $2C
    function ExistsCmd(Cmd: TXCmd): Boolean; // @addr $849500
    procedure AddUniqueCmd(Source: TXCmds); // @addr $849518
    function GetDefaultCmd: TXCmd; // @addr $849434
  published
    property DefaultCmdIndex: Integer read GetDefaultCmdIndex write SetDefaultCmdIndex;
    property DefaultCmd: TXCmd read GetDefaultCmd;
  end;

implementation

uses XMisc, SysUtils, XGameObject, OSWApplicationFileIO;

{ @routine $848B34 TXCmd_Prepare }
procedure TXCmd.Prepare;
begin
  FName := '';
  FID := 0;
  FButtonName := '';
  FEnable := False;
  FVisible := False;
  FNeedTargetArrowLine := False;
  FNeedTargetStretchLine := False;
  FNeedTargetUnit := False;
  FNeedTargetPlayableUnit := False;
  FNeedTargetFriendUnit := False;
  FNeedTargetEnemyUnit := False;
  FNeedTargetTerrain := False;
  FNeedTargetWater := False;
  FNeedTargetSky := False;
  FNeedTargetClassificationUnits.Clear;
  FNeedTargetBaseNameUnits.Clear;
  FNeedChildrenBaseNameUnits.Clear;
  FParentIndex := 0;
  FPriority := 0;
  FHasChildren := False;
  FHint := '';
  FDescription := '';
  FHotKey := '';
  FStateName := '';
  FStateRun := False;
end;
{ @end $848B34 }

{ @routine $848BC4 TXCmd_SetNeedTargetClassificationUnits }
procedure TXCmd.SetNeedTargetClassificationUnits(Value: TStrings);
begin
  FNeedTargetClassificationUnits.Assign(Value);
end;
{ @end $848BC4 }

{ @routine $848BD4 TXCmd_SetNeedTargetBaseNameUnits }
procedure TXCmd.SetNeedTargetBaseNameUnits(Value: TStrings);
begin
  FNeedTargetBaseNameUnits.Assign(Value);
end;
{ @end $848BD4 }

{ @routine $848BE4 TXCmd_SetNeedChildrenBaseNameUnits }
procedure TXCmd.SetNeedChildrenBaseNameUnits(Value: TStrings);
begin
  FNeedChildrenBaseNameUnits.Assign(Value);
end;
{ @end $848BE4 }

{ @routine $848BF4 TXCmd_Create }
constructor TXCmd.Create(Collection: TCollection);
begin
  inherited Create(Collection);
  FNeedTargetClassificationUnits := TStringList.Create;
  FNeedTargetBaseNameUnits := TStringList.Create;
  FNeedChildrenBaseNameUnits := TStringList.Create;
  Prepare;
end;
{ @end $848BF4 }

{ @routine $848C60 TXCmd_Destroy }
destructor TXCmd.Destroy;
begin
  FNeedTargetClassificationUnits.Destroy;
  FNeedTargetBaseNameUnits.Destroy;
  FNeedChildrenBaseNameUnits.Destroy;
  inherited Destroy;
end;
{ @end $848C60 }

{ @routine $848CA4 TXCmd_Assign }
procedure TXCmd.Assign(Source: TPersistent);
begin
  if Source is TXCmd then
    with TXCmd(Source) do
    begin
      Self.FName := FName;
      Self.FID := FID;
      Self.FButtonName := FButtonName;
      Self.FEnable := FEnable;
      Self.FVisible := FVisible;
      Self.FNeedTargetArrowLine := FNeedTargetArrowLine;
      Self.FNeedTargetStretchLine := FNeedTargetStretchLine;
      Self.FNeedTargetUnit := FNeedTargetUnit;
      Self.FNeedTargetPlayableUnit := FNeedTargetPlayableUnit;
      Self.FNeedTargetFriendUnit := FNeedTargetFriendUnit;
      Self.FNeedTargetEnemyUnit := FNeedTargetEnemyUnit;
      Self.FNeedTargetTerrain := FNeedTargetTerrain;
      Self.FNeedTargetWater := FNeedTargetWater;
      Self.FNeedTargetSky := FNeedTargetSky;
      Self.FNeedTargetClassificationUnits.Assign(FNeedTargetClassificationUnits);
      Self.FNeedTargetBaseNameUnits.Assign(FNeedTargetBaseNameUnits);
      Self.FNeedChildrenBaseNameUnits.Assign(FNeedChildrenBaseNameUnits);
      Self.FParentIndex := FParentIndex;
      Self.FPriority := FPriority;
      Self.FHasChildren := FHasChildren;
      Self.FHint := FHint;
      Self.FDescription := FDescription;
      Self.FHotKey := FHotKey;
      Self.FStateName := FStateName;
      Self.FStateRun := FStateRun;
    end;
end;
{ @end $848CA4 }

{ @routine $848D8C TXCmd_SaveToBinStream }
procedure TXCmd.SaveToBinStream(Stream: TStream);
var
  I, ItemCount: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    SaveStrStream(Stream, FName);
    Stream.Write(FID, SizeOf(FID));
    SaveStrStream(Stream, FButtonName);
    Stream.Write(FEnable, SizeOf(FEnable));
    Stream.Write(FVisible, SizeOf(FVisible));
    Stream.Write(FNeedTargetArrowLine, SizeOf(FNeedTargetArrowLine));
    Stream.Write(FNeedTargetStretchLine, SizeOf(FNeedTargetStretchLine));
    Stream.Write(FNeedTargetUnit, SizeOf(FNeedTargetUnit));
    Stream.Write(FNeedTargetPlayableUnit, SizeOf(FNeedTargetPlayableUnit));
    Stream.Write(FNeedTargetFriendUnit, SizeOf(FNeedTargetFriendUnit));
    Stream.Write(FNeedTargetEnemyUnit, SizeOf(FNeedTargetEnemyUnit));
    Stream.Write(FNeedTargetTerrain, SizeOf(FNeedTargetTerrain));
    Stream.Write(FNeedTargetWater, SizeOf(FNeedTargetWater));
    Stream.Write(FNeedTargetSky, SizeOf(FNeedTargetSky));
    ItemCount := FNeedTargetClassificationUnits.Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := FNeedTargetClassificationUnits[I];
      SaveStrStream(Stream, Text);
    end;
    ItemCount := FNeedTargetBaseNameUnits.Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := FNeedTargetBaseNameUnits[I];
      SaveStrStream(Stream, Text);
    end;
    ItemCount := FNeedChildrenBaseNameUnits.Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := FNeedChildrenBaseNameUnits[I];
      SaveStrStream(Stream, Text);
    end;
    Stream.Write(FParentIndex, SizeOf(FParentIndex));
    Stream.Write(FPriority, SizeOf(FPriority));
    Stream.Write(FHasChildren, SizeOf(FHasChildren));
    SaveStrStream(Stream, FHint);
    SaveStrStream(Stream, FDescription);
    SaveStrStream(Stream, FHotKey);
    SaveStrStream(Stream, FStateName);
    Stream.Write(FStateRun, SizeOf(FStateRun));
  end;
end;
{ @end $848D8C }

{ @routine $848FEC TXCmd_LoadFromBinStream }
procedure TXCmd.LoadFromBinStream(Stream: TStream);
var
  I, ItemCount: Integer;
  Text: AnsiString;
begin
  if Stream <> nil then
  begin
    FName := LoadStrStream(Stream);
    Stream.Read(FID, SizeOf(FID));
    FButtonName := LoadStrStream(Stream);
    Stream.Read(FEnable, SizeOf(FEnable));
    Stream.Read(FVisible, SizeOf(FVisible));
    Stream.Read(FNeedTargetArrowLine, SizeOf(FNeedTargetArrowLine));
    Stream.Read(FNeedTargetStretchLine, SizeOf(FNeedTargetStretchLine));
    Stream.Read(FNeedTargetUnit, SizeOf(FNeedTargetUnit));
    Stream.Read(FNeedTargetPlayableUnit, SizeOf(FNeedTargetPlayableUnit));
    Stream.Read(FNeedTargetFriendUnit, SizeOf(FNeedTargetFriendUnit));
    Stream.Read(FNeedTargetEnemyUnit, SizeOf(FNeedTargetEnemyUnit));
    Stream.Read(FNeedTargetTerrain, SizeOf(FNeedTargetTerrain));
    Stream.Read(FNeedTargetWater, SizeOf(FNeedTargetWater));
    Stream.Read(FNeedTargetSky, SizeOf(FNeedTargetSky));
    FNeedTargetClassificationUnits.Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := LoadStrStream(Stream);
      FNeedTargetClassificationUnits.Add(Text);
    end;
    FNeedTargetBaseNameUnits.Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := LoadStrStream(Stream);
      FNeedTargetBaseNameUnits.Add(Text);
    end;
    FNeedChildrenBaseNameUnits.Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Text := LoadStrStream(Stream);
      FNeedChildrenBaseNameUnits.Add(Text);
    end;
    Stream.Read(FParentIndex, SizeOf(FParentIndex));
    Stream.Read(FPriority, SizeOf(FPriority));
    Stream.Read(FHasChildren, SizeOf(FHasChildren));
    FHint := LoadStrStream(Stream);
    FDescription := LoadStrStream(Stream);
    FHotKey := LoadStrStream(Stream);
    FStateName := LoadStrStream(Stream);
    Stream.Read(FStateRun, SizeOf(FStateRun));
  end;
end;
{ @end $848FEC }

{ @routine $849258 TXCmd_IsValidTargetObject }
function TXCmd.IsValidTargetObject(Target: TObject): Boolean;
begin
  Result := True;
  if (Target <> nil) and (Target is TXGameObject) then
    with TXGameObject(Target) do
      if (FObjectData <> nil) and Self.FNeedTargetPlayableUnit and not GetPlayableObject then Result := False;
end;
{ @end $849258 }

{ @routine $84929C TXCmds_Create }
constructor TXCmds.Create;
begin
  inherited Create(TXCmd);
  FDefaultCmdIndex := 0;
end;
{ @end $84929C }

{ @routine $8492DC TXCmds_Destroy }
destructor TXCmds.Destroy;
begin
  inherited Destroy;
end;
{ @end $8492DC }

{ @routine $849304 TXCmds_Assign }
procedure TXCmds.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXCmds) then
    FDefaultCmdIndex := TXCmds(Source).FDefaultCmdIndex;
end;
{ @end $849304 }

procedure TXCmds.SetItems(Index: Integer; Value: TXCmd);
begin
  if (Index >= 0) and (Index < Count) then inherited SetItem(Index, Value);
end;

{ @routine $849334 TXCmds_GetItems }
function TXCmds.GetItems(Index: Integer): TXCmd;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXCmd(inherited GetItem(Index))
  else
    Result := nil;
end;
{ @end $849334 }

{ @routine $84935C TXCmds_Add }
function TXCmds.Add: TXCmd;
begin
  Result := inherited Add as TXCmd;
end;
{ @end $84935C }

function TXCmds.FindItemID(ID: Integer): TXCmd;
begin
  Result := inherited FindItemID(ID) as TXCmd;
end;

{ @routine $849374 TXCmds_FindName }
function TXCmds.FindName(const Name: AnsiString): TXCmd;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := GetItems(I);
      Break;
    end;
end;
{ @end $849374 }

{ @routine $8493C8 TXCmds_FindIndex }
function TXCmds.FindIndex(const Name: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(GetItems(I).FName, Name) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $8493C8 }

function TXCmds.FindAdd(const Name: AnsiString): TXCmd;
begin
  Result := FindName(Name);
  if Result = nil then
  begin
    Result := Add;
    Result.Name := Name;
  end;
end;

procedure TXCmds.SetToStrings(Strings: TStrings);
var
  I: Integer;
begin
  Strings.BeginUpdate;
  Strings.Clear;
  for I := 0 to Count - 1 do Strings.Add(GetItems(I).Name);
  Strings.EndUpdate;
end;

{ @routine $849414 TXCmds_SetDefaultCmdIndex }
procedure TXCmds.SetDefaultCmdIndex(Value: Integer);
begin
  if (Value < Count) and (Value >= 0) then
    FDefaultCmdIndex := Value;
end;
{ @end $849414 }

{ @routine $849430 TXCmds_GetDefaultCmdIndex }
function TXCmds.GetDefaultCmdIndex: Integer;
begin
  Result := FDefaultCmdIndex;
end;
{ @end $849430 }

{ @routine $849434 TXCmds_GetDefaultCmd }
function TXCmds.GetDefaultCmd: TXCmd;
begin
  Result := GetItems(FDefaultCmdIndex);
end;
{ @end $849434 }

procedure TXCmds.SaveToBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToBinStream(Stream);
  finally
    Stream.Free;
  end;
end;

{ @routine $849440 TXCmds_SaveToBinStream }
procedure TXCmds.SaveToBinStream(Stream: TStream);
var
  I, ItemCount: Integer;
begin
  if Stream <> nil then
  begin
    Stream.Write(FDefaultCmdIndex, SizeOf(FDefaultCmdIndex));
    ItemCount := Count;
    Stream.Write(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
      GetItems(I).SaveToBinStream(Stream);
  end;
end;
{ @end $849440 }

procedure TXCmds.LoadFromBinFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  if FileStreamExists(FileName) then
  begin
    Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

{ @routine $8494A4 TXCmds_LoadFromBinStream }
procedure TXCmds.LoadFromBinStream(Stream: TStream);
var
  I, ItemCount: Integer;
  Cmd: TXCmd;
begin
  if Stream <> nil then
  begin
    Stream.Read(FDefaultCmdIndex, SizeOf(FDefaultCmdIndex));
    Clear;
    Stream.Read(ItemCount, SizeOf(ItemCount));
    for I := 0 to ItemCount - 1 do
    begin
      Cmd := Add;
      Cmd.LoadFromBinStream(Stream);
    end;
  end;
end;
{ @end $8494A4 }

{ @routine $849500 TXCmds_ExistsCmd }
function TXCmds.ExistsCmd(Cmd: TXCmd): Boolean;
begin
  Result := FindName(Cmd.FName) <> nil;
end;
{ @end $849500 }

{ @routine $849518 TXCmds_AddUniqueCmd }
procedure TXCmds.AddUniqueCmd(Source: TXCmds);
var
  I: Integer;
  Cmd: TXCmd;
begin
  if Source <> nil then
    for I := 0 to Source.Count - 1 do
      if not ExistsCmd(Source.GetItems(I)) then
      begin
        Cmd := Add;
        Cmd.Assign(Source.GetItems(I));
        if Source.GetItems(I).Index = Source.GetDefaultCmdIndex then
          SetDefaultCmdIndex(Cmd.Index);
      end;
end;
{ @end $849518 }

// @unit-initialization $8495D0
// @unit-finalization $8495A0
initialization
end.
