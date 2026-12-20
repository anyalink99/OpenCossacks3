unit XCmd;
{$I oc3.inc}

{ Commands of the units and groups (native unit XCmd, code 0x848B34..0x8495D7; class TXCmd 0x848588,
  TXCmds 0x848A44). Field layout and published properties from port\decl\XCmd.pas; every routine written from the
  disassembly of decomp/game-g/cossacks.exe.
  Binary record of a command (Sub_00848D8C / Sub_00848FEC, strings through ValueReader 0x846A88 / 0x846A44):
  Name, ID (4), ButtonName, 11 flag bytes (Enable .. NeedTargetSky), the three string lists (count (4) + strings),
  ParentIndex (4), Priority (4), HasChildren (1), Hint, Description, HotKey, StateName, StateRun (1).
  TXCmds record: DefaultCmdIndex (4), count (4), the commands. }

interface

uses
  Classes, SysUtils, ValueReader;

type
  TXCmd = class(TCollectionItem)
  public
    FName: String;                               { 0C }
    FID: Integer;                                { 10 }
    FButtonName: String;                         { 14 }
    FEnable: Boolean;                            { 18 }
    FVisible: Boolean;                           { 19 }
    FNeedTargetArrowLine: Boolean;               { 1A }
    FNeedTargetStretchLine: Boolean;             { 1B }
    FNeedTargetUnit: Boolean;                    { 1C }
    FNeedTargetPlayableUnit: Boolean;            { 1D }
    FNeedTargetFriendUnit: Boolean;              { 1E }
    FNeedTargetEnemyUnit: Boolean;               { 1F }
    FNeedTargetTerrain: Boolean;                 { 20 }
    FNeedTargetWater: Boolean;                   { 21 }
    FNeedTargetSky: Boolean;                     { 22 }
    FNeedTargetClassificationUnits: TStrings;    { 24 }
    FNeedTargetBaseNameUnits: TStrings;          { 28 }
    FNeedChildrenBaseNameUnits: TStrings;        { 2C }
    FParentIndex: Integer;                       { 30 }
    FPriority: Integer;                          { 34 }
    FHasChildren: Boolean;                       { 38 }
    FHint: String;                               { 3C }
    FDescription: String;                        { 40 }
    FHotKey: String;                             { 44 }
    FStateName: String;                          { 48 }
    FStateRun: Boolean;                          { 4C }
    procedure SetNeedTargetClassificationUnits(Value: TStrings);   { 0x848BC4 }
    procedure SetNeedTargetBaseNameUnits(Value: TStrings);         { 0x848BD4 }
    procedure SetNeedChildrenBaseNameUnits(Value: TStrings);       { 0x848BE4 }
  public
    constructor Create(ACollection: TCollection); override;        { 0x848BF4 }
    destructor Destroy; override;                                  { 0x848C60 }
    procedure Assign(Source: TPersistent); override;               { 0x848CA4 }
    procedure Sub_00848B34;                                        { reset }
    procedure Sub_00848D8C(Stream: TStream);                       { save }
    procedure Sub_00848FEC(Stream: TStream);                       { load }
    function Sub_00849258(Obj: TObject): Boolean;                  { may target this object }
  published
    property Name: String read FName write FName;
    property ID: Integer read FID write FID;
    property ButtonName: String read FButtonName write FButtonName;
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
    property NeedTargetClassificationUnits: TStrings read FNeedTargetClassificationUnits
      write SetNeedTargetClassificationUnits;
    property NeedTargetBaseNameUnits: TStrings read FNeedTargetBaseNameUnits write SetNeedTargetBaseNameUnits;
    property NeedChildrenBaseNameUnits: TStrings read FNeedChildrenBaseNameUnits write SetNeedChildrenBaseNameUnits;
    property ParentIndex: Integer read FParentIndex write FParentIndex;
    property Priority: Integer read FPriority write FPriority;
    property HasChildren: Boolean read FHasChildren write FHasChildren;
    property Hint: String read FHint write FHint;
    property Description: String read FDescription write FDescription;
    property HotKey: String read FHotKey write FHotKey;
    property StateName: String read FStateName write FStateName;
    property StateRun: Boolean read FStateRun write FStateRun;
  end;

  TXCmds = class(TCollection)
  public
    FDefaultCmdIndex: Integer;                   { 18 }
    function GetDefaultCmdIndex: Integer;                          { 0x849430 }
    procedure SetDefaultCmdIndex(Value: Integer);                  { 0x849414 }
    function GetDefaultCmd: TXCmd;                                 { 0x849434 }
  public
    constructor Create;                                            { 0x84929C }
    destructor Destroy; override;                                  { 0x8492DC }
    procedure Assign(Source: TPersistent); override;               { 0x849304 }
    function Sub_00849334(Index: Integer): TXCmd;                  { command (nil out of range) }
    function Sub_0084935C: TXCmd;                                  { Add }
    function Sub_00849374(const AName: AnsiString): TXCmd;         { by name (SameText) }
    function Sub_008493C8(const AName: AnsiString): Integer;       { index by name (SameText) }
    procedure Sub_00849440(Stream: TStream); virtual;              { save (VMT +28) }
    procedure Sub_008494A4(Stream: TStream); virtual;              { load (VMT +2C) }
    function Sub_00849500(Cmd: TXCmd): Boolean;                    { has a command of that name }
    procedure Sub_00849518(Cmds: TXCmds);                          { add the missing commands of Cmds }
  published
    property DefaultCmdIndex: Integer read GetDefaultCmdIndex write SetDefaultCmdIndex;
    property DefaultCmd: TXCmd read GetDefaultCmd;
  end;

var
  { PORT: TODO the test of 0x849258 on the target is "Obj is TXGameObject (class 0x7C3160) and Obj.[+C8] <> nil and
    not Obj.Sub_007C7EAC"; XGameObject is not ported yet, its port sets this hook (nil = the object is no game
    object). }
  XCmdPlayableTargetHook: function(Obj: TObject; out HasOwner, Playable: Boolean): Boolean = nil;

implementation

{ TXCmd }

{ 0x848BF4 }
constructor TXCmd.Create(ACollection: TCollection);
begin
  inherited Create(ACollection);
  FNeedTargetClassificationUnits := TStringList.Create;
  FNeedTargetBaseNameUnits := TStringList.Create;
  FNeedChildrenBaseNameUnits := TStringList.Create;
  Sub_00848B34;
end;

{ 0x848C60 }
destructor TXCmd.Destroy;
begin
  FNeedTargetClassificationUnits.Free;
  FNeedTargetBaseNameUnits.Free;
  FNeedChildrenBaseNameUnits.Free;
  inherited Destroy;
end;

{ 0x848B34 }
procedure TXCmd.Sub_00848B34;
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

{ 0x848BC4 }
procedure TXCmd.SetNeedTargetClassificationUnits(Value: TStrings);
begin
  FNeedTargetClassificationUnits.Assign(Value);
end;

{ 0x848BD4 }
procedure TXCmd.SetNeedTargetBaseNameUnits(Value: TStrings);
begin
  FNeedTargetBaseNameUnits.Assign(Value);
end;

{ 0x848BE4 }
procedure TXCmd.SetNeedChildrenBaseNameUnits(Value: TStrings);
begin
  FNeedChildrenBaseNameUnits.Assign(Value);
end;

{ 0x848CA4 }
procedure TXCmd.Assign(Source: TPersistent);
var
  C: TXCmd;
begin
  if Source is TXCmd then
  begin
    C := TXCmd(Source);
    FName := C.FName;
    FID := C.FID;
    FButtonName := C.FButtonName;
    FEnable := C.FEnable;
    FVisible := C.FVisible;
    FNeedTargetArrowLine := C.FNeedTargetArrowLine;
    FNeedTargetStretchLine := C.FNeedTargetStretchLine;
    FNeedTargetUnit := C.FNeedTargetUnit;
    FNeedTargetPlayableUnit := C.FNeedTargetPlayableUnit;
    FNeedTargetFriendUnit := C.FNeedTargetFriendUnit;
    FNeedTargetEnemyUnit := C.FNeedTargetEnemyUnit;
    FNeedTargetTerrain := C.FNeedTargetTerrain;
    FNeedTargetWater := C.FNeedTargetWater;
    FNeedTargetSky := C.FNeedTargetSky;
    FNeedTargetClassificationUnits.Assign(C.FNeedTargetClassificationUnits);
    FNeedTargetBaseNameUnits.Assign(C.FNeedTargetBaseNameUnits);
    FNeedChildrenBaseNameUnits.Assign(C.FNeedChildrenBaseNameUnits);
    FParentIndex := C.FParentIndex;
    FPriority := C.FPriority;
    FHasChildren := C.FHasChildren;
    FHint := C.FHint;
    FDescription := C.FDescription;
    FHotKey := C.FHotKey;
    FStateName := C.FStateName;
    FStateRun := C.FStateRun;
  end;
end;

procedure WriteStringList(Stream: TStream; L: TStrings);
var
  N, I: Integer;
begin
  N := L.Count;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_00846A88(Stream, L[I]);
end;

procedure ReadStringList(Stream: TStream; L: TStrings);
var
  N, I: Integer;
begin
  L.Clear;
  Stream.Read(N, 4);
  for I := 1 to N do
    L.Add(Sub_00846A44(Stream));
end;

{ 0x848D8C }
procedure TXCmd.Sub_00848D8C(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  Sub_00846A88(Stream, FName);
  Stream.Write(FID, 4);
  Sub_00846A88(Stream, FButtonName);
  Stream.Write(FEnable, 1);
  Stream.Write(FVisible, 1);
  Stream.Write(FNeedTargetArrowLine, 1);
  Stream.Write(FNeedTargetStretchLine, 1);
  Stream.Write(FNeedTargetUnit, 1);
  Stream.Write(FNeedTargetPlayableUnit, 1);
  Stream.Write(FNeedTargetFriendUnit, 1);
  Stream.Write(FNeedTargetEnemyUnit, 1);
  Stream.Write(FNeedTargetTerrain, 1);
  Stream.Write(FNeedTargetWater, 1);
  Stream.Write(FNeedTargetSky, 1);
  WriteStringList(Stream, FNeedTargetClassificationUnits);
  WriteStringList(Stream, FNeedTargetBaseNameUnits);
  WriteStringList(Stream, FNeedChildrenBaseNameUnits);
  Stream.Write(FParentIndex, 4);
  Stream.Write(FPriority, 4);
  Stream.Write(FHasChildren, 1);
  Sub_00846A88(Stream, FHint);
  Sub_00846A88(Stream, FDescription);
  Sub_00846A88(Stream, FHotKey);
  Sub_00846A88(Stream, FStateName);
  Stream.Write(FStateRun, 1);
end;

{ 0x848FEC }
procedure TXCmd.Sub_00848FEC(Stream: TStream);
begin
  if Stream = nil then
    Exit;
  FName := Sub_00846A44(Stream);
  Stream.Read(FID, 4);
  FButtonName := Sub_00846A44(Stream);
  Stream.Read(FEnable, 1);
  Stream.Read(FVisible, 1);
  Stream.Read(FNeedTargetArrowLine, 1);
  Stream.Read(FNeedTargetStretchLine, 1);
  Stream.Read(FNeedTargetUnit, 1);
  Stream.Read(FNeedTargetPlayableUnit, 1);
  Stream.Read(FNeedTargetFriendUnit, 1);
  Stream.Read(FNeedTargetEnemyUnit, 1);
  Stream.Read(FNeedTargetTerrain, 1);
  Stream.Read(FNeedTargetWater, 1);
  Stream.Read(FNeedTargetSky, 1);
  ReadStringList(Stream, FNeedTargetClassificationUnits);
  ReadStringList(Stream, FNeedTargetBaseNameUnits);
  ReadStringList(Stream, FNeedChildrenBaseNameUnits);
  Stream.Read(FParentIndex, 4);
  Stream.Read(FPriority, 4);
  Stream.Read(FHasChildren, 1);
  FHint := Sub_00846A44(Stream);
  FDescription := Sub_00846A44(Stream);
  FHotKey := Sub_00846A44(Stream);
  FStateName := Sub_00846A44(Stream);
  Stream.Read(FStateRun, 1);
end;

{ 0x849258 }
function TXCmd.Sub_00849258(Obj: TObject): Boolean;
var
  HasOwner, Playable: Boolean;
begin
  Result := True;
  if (Obj <> nil) and Assigned(XCmdPlayableTargetHook) and XCmdPlayableTargetHook(Obj, HasOwner, Playable) then
    if HasOwner and FNeedTargetPlayableUnit and not Playable then
      Result := False;
end;

{ TXCmds }

{ 0x84929C }
constructor TXCmds.Create;
begin
  inherited Create(TXCmd);
  FDefaultCmdIndex := 0;
end;

{ 0x8492DC }
destructor TXCmds.Destroy;
begin
  inherited Destroy;
end;

{ 0x849304 }
procedure TXCmds.Assign(Source: TPersistent);
begin
  inherited Assign(Source);
  if (Source <> nil) and (Source is TXCmds) then
    FDefaultCmdIndex := TXCmds(Source).FDefaultCmdIndex;
end;

{ 0x849334 }
function TXCmds.Sub_00849334(Index: Integer): TXCmd;
begin
  if (Index >= 0) and (Index < Count) then
    Result := TXCmd(Items[Index])
  else
    Result := nil;
end;

{ 0x84935C }
function TXCmds.Sub_0084935C: TXCmd;
begin
  Result := Add as TXCmd;
end;

{ 0x849374 }
function TXCmds.Sub_00849374(const AName: AnsiString): TXCmd;
var
  I: Integer;
begin
  Result := nil;
  for I := 0 to Count - 1 do
    if SameText(Sub_00849334(I).FName, AName) then
    begin
      Result := Sub_00849334(I);
      Break;
    end;
end;

{ 0x8493C8 }
function TXCmds.Sub_008493C8(const AName: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Count - 1 do
    if SameText(Sub_00849334(I).FName, AName) then
    begin
      Result := I;
      Break;
    end;
end;

{ 0x849414 }
procedure TXCmds.SetDefaultCmdIndex(Value: Integer);
begin
  if (Value < Count) and (Value >= 0) then
    FDefaultCmdIndex := Value;
end;

{ 0x849430 }
function TXCmds.GetDefaultCmdIndex: Integer;
begin
  Result := FDefaultCmdIndex;
end;

{ 0x849434 }
function TXCmds.GetDefaultCmd: TXCmd;
begin
  Result := Sub_00849334(FDefaultCmdIndex);
end;

{ 0x849440 }
procedure TXCmds.Sub_00849440(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  Stream.Write(FDefaultCmdIndex, 4);
  N := Count;
  Stream.Write(N, 4);
  for I := 0 to N - 1 do
    Sub_00849334(I).Sub_00848D8C(Stream);
end;

{ 0x8494A4 }
procedure TXCmds.Sub_008494A4(Stream: TStream);
var
  N, I: Integer;
begin
  if Stream = nil then
    Exit;
  Stream.Read(FDefaultCmdIndex, 4);
  Clear;
  Stream.Read(N, 4);
  for I := 1 to N do
    Sub_0084935C.Sub_00848FEC(Stream);
end;

{ 0x849500 }
function TXCmds.Sub_00849500(Cmd: TXCmd): Boolean;
begin
  Result := Sub_00849374(Cmd.FName) <> nil;
end;

{ 0x849518 }
procedure TXCmds.Sub_00849518(Cmds: TXCmds);
var
  I: Integer;
  C: TXCmd;
begin
  if Cmds = nil then
    Exit;
  for I := 0 to Cmds.Count - 1 do
    if not Sub_00849500(Cmds.Sub_00849334(I)) then
    begin
      C := Sub_0084935C;
      C.Assign(Cmds.Sub_00849334(I));
      if Cmds.Sub_00849334(I).Index = Cmds.GetDefaultCmdIndex then
        SetDefaultCmdIndex(C.Index);
    end;
end;

end.
