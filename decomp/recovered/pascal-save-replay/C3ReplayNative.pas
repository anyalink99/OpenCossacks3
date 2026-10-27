unit C3ReplayNative;
{ Only the explicit proved entries in project.json are installed.
  The native original retains allocation, stream reading and profile IO.
  Non-fixture calls fail closed instead of pretending to implement that code. }
interface
uses Classes, C3ReplayPackages;
type
  TXPathWorkersView = class;
  TXStateMachineView = class
    function FindState(const Name: AnsiString): Integer;
  end;
  TXTaggedView = class
    Unknown04: array[0..$13] of Byte;
    Context: TXStateMachineView;
  end;
  TXPlayerView = class
    Unknown04: array[0..$1f] of Byte;
    Context: TXStateMachineView;
  end;
  TXGameObjectView = class
    function SyncContext: TXStateMachineView;
  end;
  TXGUIView = class
    Unknown04: array[0..$2bb] of Byte;
    Context: TXStateMachineView;
  end;
  TXMapHolderView = class
    Workers: TXPathWorkersView;
    Unknown08: array[0..$4f] of Byte;
    Context: TXStateMachineView;
  end;
  TXPathWorkersView = class
    procedure Suspend;
    procedure Resume;
  end;
  TXReplayMetadataView = class
    procedure SaveToStream(Stream: TStream);
  end;
  TXPacketCollectionView = class
    Unknown04: array[0..7] of Byte;
    Count: Integer;
    function GetItem(Index: Integer): TXPackageView;
  end;
  TXScriptPackageView = class(TXPackageView)
  public
    function WriteSmallInt(const Value: SmallInt): Boolean;
    function WriteWord(const Value: Word): Boolean;
    function WriteString(const Value: AnsiString): Boolean;
    function WriteShortString(const Value: AnsiString): Boolean;
    function ReadBit: Boolean;
    function ReadBoolean: Boolean;
    function ReadByte: Byte;
    function ReadInteger: Integer;
    function ReadInt24: Integer;
    function ReadFloat: Single;
    function ReadSmallInt: SmallInt;
    function ReadWord: Word;
    function ReadString: AnsiString;
    function ReadShortString: AnsiString;
    function BeginReadBitFields: Boolean;
    function EndReadBitFields: Boolean;
    function ReadBytes(var Data; const Count: Integer): Boolean;
    function ReadPackedFloat(const MinValue, MaxValue: Single): Single;
    procedure SavePacketToStream(Stream: TStream);
    function ReadPackedFloatTo(var Value: Single; const MinValue, MaxValue: Single): Boolean;
    function WritePackedFloat(const Value, MinValue, MaxValue: Single): Boolean;
  end;
  TXReplayManagerView = class
    Unknown04: array[0..$f7] of Byte;
    Packages: TXPacketCollectionView;
    Cursor: Integer;
    Unknown104: Cardinal;
    CurrentTimestamp: Double;
    TotalTimestamp: Double;
    WritePackage: TXScriptPackageView;
    Unknown11C: array[0..11] of Byte;
    ReadPackage: TXScriptPackageView;
    Unknown12C: array[0..7] of Byte;
    Metadata: TXReplayMetadataView;
    Unknown138: Cardinal;
    Value13C, Value140, Value144: Integer;
    procedure SaveRecordToStream(Stream: TStream);
    procedure EndCustom;
    function BeginCustom(Context: TXStateMachineView; State: Integer): Boolean;
  end;
  TXProfileView = class
    ProfileName: AnsiString;
    function RootPath: AnsiString;
    function ResolveMap(const Name: AnsiString): AnsiString;
    function ResolveReplay(const Name: AnsiString): AnsiString;
    function ResolveCustom(const Name: AnsiString): AnsiString;
    procedure RefreshSaves;
    procedure RefreshReplays;
    procedure RefreshCustom;
    function SaveMapIndex(const Name: AnsiString): Integer;
  end;
  TXReplaySubView = class
    Unknown04: array[0..$57] of Byte;
    MapHolder: TXMapHolderView;
    Unknown60: array[0..11] of Byte;
    RecordManager: TXReplayManagerView;
    Unknown70: array[0..$79] of Byte;
    LoadNeeded: Boolean;
    UnknownEB: Byte;
    LoadFileName: AnsiString;
    UnknownF0: array[0..$9f] of Byte;
    Profile: TXProfileView;
    function GUI: TXGUIView;
    procedure SuspendUI;
    procedure ResumeUI;
    procedure WriteReplayContainer(Stream: TStream; const OriginalMap: AnsiString);
    procedure PrepareSave(HideGUI: Boolean);
    procedure SaveMapFile(const Name: AnsiString);
    procedure SaveReplayToFile(const Name, OriginalMap: AnsiString);
  end;
  TXReplayRootView = class
    Unknown04: array[0..$47] of Byte;
    SubManager: TXReplaySubView;
    CurrentContext: TXStateMachineView;
    function ResolveStateMachine(Handle: Integer): TXStateMachineView;
    function ResolveTagged(Handle: Integer): TXTaggedView;
    function ResolveGameObject(Handle: Integer): TXGameObjectView;
    function ResolvePlayer(Handle: Integer): TXPlayerView;
  end;
function ExtractNativeFilePath(const Name: AnsiString): AnsiString;
procedure EnsureNativeDirectory(const Name: AnsiString);
function OpenNativeFile(const Name: AnsiString; Mode: Word; Option: Boolean): TStream;
procedure WriteZeroPadding(Stream: TStream; Count: Integer);
function GetReplayRoot: TXReplayRootView;
var FixtureRoot: TXReplayRootView;
    FixtureProfileRoot: AnsiString;
    CustomDirectory: AnsiString = '\customs\';
    FixtureContext: TXStateMachineView;
    FixtureGUI: TXGUIView;
    FixturePackets: array of TXScriptPackageView;
    FixtureEvents: AnsiString;
    FixtureFailWrite, FixtureFailOpen: Boolean;
    FixtureLastContext: TXStateMachineView;
    FixtureLastState: Integer;
    FixtureCustomEnds: Integer;
    FixtureLastFileName, FixtureLastDirectory: AnsiString;
    FixtureHideGUI, FixtureFailDirectory: Boolean;
implementation
uses SysUtils;
type TFixtureReplayStream = class(TMemoryStream)
  destructor Destroy; override;
end;
destructor TFixtureReplayStream.Destroy;
begin FixtureEvents := FixtureEvents + 'F'; inherited; end;
function RoundSingle(const Value: Single): Integer;
begin Result := Round(Value); end;
procedure NativeOnly(const Name: AnsiString);
begin raise Exception.Create('Native boundary is not a fixture implementation: '+Name); end;
function GetReplayRoot: TXReplayRootView;
begin Result := FixtureRoot; end;
procedure TXReplayManagerView.EndCustom;
begin Inc(FixtureCustomEnds); end;
function TXProfileView.ResolveMap(const Name: AnsiString): AnsiString;
begin
  Result := Trim(RootPath + ProfileName + '\saves\' + Name);
  if not SameText('.map', Copy(Name, Length(Name)-3, 4)) then Result := Result + '.map';
end;
function TXProfileView.ResolveReplay(const Name: AnsiString): AnsiString;
begin
  Result := Trim(RootPath + ProfileName + '\replays\' + Name);
  if not SameText('.rep', Copy(Name, Length(Name)-3, 4)) then Result := Result + '.rep';
end;
function TXProfileView.ResolveCustom(const Name: AnsiString): AnsiString;
begin
  Result := Trim(RootPath + ProfileName + CustomDirectory + Name);
  if not SameText('.map', Copy(Name, Length(Name)-3, 4)) then Result := Result + '.map';
end;
function TXProfileView.SaveMapIndex(const Name: AnsiString): Integer;
begin NativeOnly('TXUserProfile.SaveMapIndex'); Result := 0; end;
function TXScriptPackageView.WriteSmallInt(const Value: SmallInt): Boolean;
begin NativeOnly('WriteSmallInt'); Result := False; end;
function TXScriptPackageView.WriteWord(const Value: Word): Boolean;
begin NativeOnly('WriteWord'); Result := False; end;
function TXScriptPackageView.WriteString(const Value: AnsiString): Boolean;
begin NativeOnly('WriteString'); Result := False; end;
function TXScriptPackageView.WriteShortString(const Value: AnsiString): Boolean;
begin NativeOnly('WriteShortString'); Result := False; end;
function TXScriptPackageView.ReadBit: Boolean;
begin NativeOnly('ReadBit'); Result := False; end;
function TXScriptPackageView.ReadBoolean: Boolean;
begin NativeOnly('ReadBoolean'); Result := False; end;
function TXScriptPackageView.ReadByte: Byte;
begin NativeOnly('ReadByte'); Result := 0; end;
function TXScriptPackageView.ReadInteger: Integer;
begin NativeOnly('ReadInteger'); Result := 0; end;
function TXScriptPackageView.ReadInt24: Integer;
begin NativeOnly('ReadInt24'); Result := 0; end;
function TXScriptPackageView.ReadFloat: Single;
begin NativeOnly('ReadFloat'); Result := 0; end;
function TXScriptPackageView.ReadSmallInt: SmallInt;
begin NativeOnly('ReadSmallInt'); Result := 0; end;
function TXScriptPackageView.ReadWord: Word;
begin NativeOnly('ReadWord'); Result := 0; end;
function TXScriptPackageView.ReadString: AnsiString;
begin NativeOnly('ReadString'); Result := ''; end;
function TXScriptPackageView.ReadShortString: AnsiString;
begin NativeOnly('ReadShortString'); Result := ''; end;
function TXScriptPackageView.BeginReadBitFields: Boolean;
begin NativeOnly('BeginReadBitFields'); Result := False; end;
function TXScriptPackageView.EndReadBitFields: Boolean;
begin NativeOnly('EndReadBitFields'); Result := False; end;
function TXScriptPackageView.ReadBytes(var Data; const Count: Integer): Boolean;
begin NativeOnly('ReadBytes'); Result := False; end;
function TXScriptPackageView.ReadPackedFloat(const MinValue, MaxValue: Single): Single;
begin ReadPackedFloatTo(Result, MinValue, MaxValue); end;
function TXScriptPackageView.WritePackedFloat(const Value, MinValue, MaxValue: Single): Boolean;
var Normalized: Single; PackedValue: Word;
begin
  Normalized := (Value - MinValue) / (MaxValue - MinValue);
  if Normalized > 1 then Normalized := 1
  else if Normalized < 0 then Normalized := 0;
  PackedValue := RoundSingle(Normalized * 65535);
  Result := WriteBytes(PackedValue, 2);
end;

function TXStateMachineView.FindState(const Name: AnsiString): Integer;
begin Result := Length(Name); end;
function TXGameObjectView.SyncContext: TXStateMachineView;
begin NativeOnly('SyncContext'); Result := nil; end;
function TXReplayManagerView.BeginCustom(Context: TXStateMachineView; State: Integer): Boolean;
begin FixtureLastContext := Context; FixtureLastState := State; Result := True; end;
function TXReplaySubView.GUI: TXGUIView;
begin Result := FixtureGUI; end;
function TXReplayRootView.ResolveStateMachine(Handle: Integer): TXStateMachineView;
begin if Handle = 1 then Result := FixtureContext else Result := nil; end;
function TXReplayRootView.ResolveTagged(Handle: Integer): TXTaggedView;
begin Result := nil; end;
function TXReplayRootView.ResolveGameObject(Handle: Integer): TXGameObjectView;
begin Result := nil; end;
function TXReplayRootView.ResolvePlayer(Handle: Integer): TXPlayerView;
begin Result := nil; end;
function TXProfileView.RootPath: AnsiString;
begin Result := FixtureProfileRoot; end;
function TXScriptPackageView.ReadPackedFloatTo(var Value: Single; const MinValue, MaxValue: Single): Boolean;
begin NativeOnly('ReadPackedFloatTo'); Result := False; end;

procedure TXPathWorkersView.Suspend;
begin FixtureEvents := FixtureEvents + 'S'; end;
procedure TXPathWorkersView.Resume;
begin FixtureEvents := FixtureEvents + 'R'; end;
procedure TXReplayMetadataView.SaveToStream(Stream: TStream);
const Value: Byte = $4D;
begin Stream.Write(Value, 1); end;
function TXPacketCollectionView.GetItem(Index: Integer): TXPackageView;
begin Result := FixturePackets[Index]; end;
procedure TXScriptPackageView.SavePacketToStream(Stream: TStream);
const Value: Byte = $AB;
begin Stream.Write(Value, 1); end;
procedure TXReplaySubView.SuspendUI;
begin FixtureEvents := FixtureEvents + 'U'; end;
procedure TXReplaySubView.ResumeUI;
begin FixtureEvents := FixtureEvents + 'u'; end;
procedure TXReplaySubView.WriteReplayContainer(Stream: TStream; const OriginalMap: AnsiString);
const Value: Byte = $42;
begin
  FixtureEvents := FixtureEvents + 'W';
  if FixtureFailWrite then raise Exception.Create('Injected write failure');
  Stream.Write(Value, 1);
end;
function OpenNativeFile(const Name: AnsiString; Mode: Word; Option: Boolean): TStream;
begin
  if (Mode <> $FFFF) or Option then raise Exception.Create('Unexpected fixture file mode');
  FixtureEvents := FixtureEvents + 'O';
  if FixtureFailOpen then raise Exception.Create('Injected open failure');
  Result := TFixtureReplayStream.Create;
end;
procedure WriteZeroPadding(Stream: TStream; Count: Integer);
var Zero, I: Integer;
begin
  Zero := 0;
  for I := 1 to Count div 4 do Stream.Write(Zero, 4);
  I := Count mod 4;
  if I > 0 then Stream.Write(Zero, I);
end;
procedure TXReplaySubView.SaveReplayToFile(const Name, OriginalMap: AnsiString);
var Stream: TStream;
begin
  SuspendUI;
  MapHolder.Workers.Suspend;
  Stream := OpenNativeFile(Name, $FFFF, False);
  try
    WriteReplayContainer(Stream, OriginalMap);
  finally
    Stream.Free;
    MapHolder.Workers.Resume;
    ResumeUI;
  end;
end;
procedure TXReplayManagerView.SaveRecordToStream(Stream: TStream);
var N, I: Integer; Packet: TXScriptPackageView;
begin
  Metadata.SaveToStream(Stream);
  Stream.Write(CurrentTimestamp, 8);
  Stream.Write(Value13C, 4);
  Stream.Write(Value140, 4);
  Stream.Write(Value144, 4);
  WriteZeroPadding(Stream, $60);
  I := Packages.Count;
  Stream.Write(I, 4);
  N := 0;
  for I := 0 to Packages.Count - 1 do begin
    Packet := TXScriptPackageView(Packages.GetItem(I));
    N := Packet.PacketTag;
    Stream.Write(N, 4);
    Packet.SavePacketToStream(Stream);
  end;
end;

procedure TXProfileView.RefreshSaves;
begin FixtureEvents := FixtureEvents + 'M'; end;
procedure TXProfileView.RefreshReplays;
begin FixtureEvents := FixtureEvents + 'R'; end;
procedure TXProfileView.RefreshCustom;
begin FixtureEvents := FixtureEvents + 'C'; end;
procedure TXReplaySubView.PrepareSave(HideGUI: Boolean);
begin FixtureEvents := FixtureEvents + 'H'; FixtureHideGUI := HideGUI; end;
procedure TXReplaySubView.SaveMapFile(const Name: AnsiString);
begin
  FixtureEvents := FixtureEvents + 'B'; FixtureLastFileName := Name;
  if FixtureFailWrite then raise Exception.Create('Injected map write failure');
end;
function ExtractNativeFilePath(const Name: AnsiString): AnsiString;
begin Result := ExtractFilePath(Name); end;
procedure EnsureNativeDirectory(const Name: AnsiString);
begin
  FixtureEvents := FixtureEvents + 'D'; FixtureLastDirectory := Name;
  if FixtureFailDirectory then raise Exception.Create('Injected directory failure');
end;
end.
