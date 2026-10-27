unit C3ReplayAPI;
interface
uses C3ReplayNative;
function RecordCustomWriteBit(const Value: Boolean): Boolean; stdcall;
function RecordCustomWriteBoolean(const Value: Boolean): Boolean; stdcall;
function RecordCustomWriteByte(const Value: Byte): Boolean; stdcall;
function RecordCustomWriteInteger(const Value: Integer): Boolean; stdcall;
function RecordCustomWriteInt24(const Value: Integer): Boolean; stdcall;
function RecordCustomWriteFloat(const Value: Single): Boolean; stdcall;
function RecordCustomWriteSmallInt(const Value: SmallInt): Boolean; stdcall;
function RecordCustomWriteWord(const Value: Word): Boolean; stdcall;
function RecordCustomWriteString(const Value: AnsiString): Boolean; stdcall;
function RecordCustomWriteShortString(const Value: AnsiString): Boolean; stdcall;
function RecordCustomReadBit: Boolean; stdcall;
function RecordCustomReadBoolean: Boolean; stdcall;
function RecordCustomReadByte: Byte; stdcall;
function RecordCustomReadInteger: Integer; stdcall;
function RecordCustomReadInt24: Integer; stdcall;
function RecordCustomReadFloat: Single; stdcall;
function RecordCustomReadSmallInt: SmallInt; stdcall;
function RecordCustomReadWord: Word; stdcall;
function RecordCustomReadString: AnsiString; stdcall;
function RecordCustomReadShortString: AnsiString; stdcall;
function RecordCustomWriteBeginBitFields: Boolean; stdcall;
function RecordCustomWriteEndBitFields: Boolean; stdcall;
function RecordCustomBeginReadBitFields: Boolean; stdcall;
function RecordCustomEndReadBitFields: Boolean; stdcall;
function RecordCustomGetReadPackageSize: Integer; stdcall;
function RecordCustomGetWritePackageSize: Integer; stdcall;
function RecordCustomReadBuffer(var Data; const Count: Integer): Boolean; stdcall;
function RecordCustomWriteBuffer(const Data; const Count: Integer): Boolean; stdcall;
function RecordCustomReadPackedFloat(const MinValue, MaxValue: Single): Single; stdcall;
function RecordCustomWritePackedFloat(const Value, MinValue, MaxValue: Single): Boolean; stdcall;
procedure RecordCustomEnd; stdcall;
procedure UserProfileLoadMap(const Name: AnsiString); stdcall;
procedure UserProfileLoadReplay(const Name: AnsiString); stdcall;
procedure UserProfileLoadCustom(const Name: AnsiString); stdcall;
function UserProfileSaveMapIndex(const Name: AnsiString): Integer; stdcall;
function RecordCustomBegin(const State: AnsiString): Boolean; stdcall;
function RecordCustomBeginGUI(const State: AnsiString): Boolean; stdcall;
function RecordCustomBeginMap(const State: AnsiString): Boolean; stdcall;
function RecordCustomBeginStateMachine(const Handle: Integer; const State: AnsiString): Boolean; stdcall;
function RecordCustomBeginTagObject(const Handle: Integer; const State: AnsiString): Boolean; stdcall;

procedure UserProfileSaveMap(const Name: AnsiString); stdcall;
procedure UserProfileSaveMapExt(const Name: AnsiString; const HideGUI: Boolean); stdcall;
procedure UserProfileSaveCustom(const Name: AnsiString); stdcall;
procedure UserProfileSaveCustomExt(const Name: AnsiString; const HideGUI: Boolean); stdcall;
procedure UserProfileSaveReplay(const Name, OriginalMap: AnsiString); stdcall;
implementation
function RecordCustomWriteBit(const Value: Boolean): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteBit(Value)
  else Result := False;
end;

function RecordCustomWriteBoolean(const Value: Boolean): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteBoolean(Value)
  else Result := False;
end;

function RecordCustomWriteByte(const Value: Byte): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteByte(Value)
  else Result := False;
end;

function RecordCustomWriteInteger(const Value: Integer): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteInteger(Value)
  else Result := False;
end;

function RecordCustomWriteInt24(const Value: Integer): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteInt24(Value)
  else Result := False;
end;

function RecordCustomWriteFloat(const Value: Single): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteFloat(Value)
  else Result := False;
end;

function RecordCustomWriteSmallInt(const Value: SmallInt): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteSmallInt(Value)
  else Result := False;
end;

function RecordCustomWriteWord(const Value: Word): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteWord(Value)
  else Result := False;
end;

function RecordCustomWriteString(const Value: AnsiString): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteString(Value)
  else Result := False;
end;

function RecordCustomWriteShortString(const Value: AnsiString): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteShortString(Value)
  else Result := False;
end;

function RecordCustomReadBit: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadBit
  else Result := False;
end;

function RecordCustomReadBoolean: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadBoolean
  else Result := False;
end;

function RecordCustomReadByte: Byte; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadByte
  else Result := 0;
end;

function RecordCustomReadInteger: Integer; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadInteger
  else Result := 0;
end;

function RecordCustomReadInt24: Integer; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadInt24
  else Result := 0;
end;

function RecordCustomReadFloat: Single; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadFloat
  else Result := 0;
end;

function RecordCustomReadSmallInt: SmallInt; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadSmallInt
  else Result := 0;
end;

function RecordCustomReadWord: Word; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadWord
  else Result := 0;
end;

function RecordCustomReadString: AnsiString; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadString
  else Result := '';
end;

function RecordCustomReadShortString: AnsiString; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadShortString
  else Result := '';
end;

function RecordCustomWriteBeginBitFields: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.BeginBitFields
  else Result := False;
end;

function RecordCustomWriteEndBitFields: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.EndBitFields
  else Result := False;
end;

function RecordCustomBeginReadBitFields: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.BeginReadBitFields
  else Result := False;
end;

function RecordCustomEndReadBitFields: Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.EndReadBitFields
  else Result := False;
end;

function RecordCustomGetReadPackageSize: Integer; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.DataSize
  else Result := 0;
end;

function RecordCustomGetWritePackageSize: Integer; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.DataSize
  else Result := 0;
end;

function RecordCustomReadBuffer(var Data; const Count: Integer): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadBytes(Data, Count)
  else Result := False;
end;

function RecordCustomWriteBuffer(const Data; const Count: Integer): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WriteBytes(Data, Count)
  else Result := False;
end;

function RecordCustomReadPackedFloat(const MinValue, MaxValue: Single): Single; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.ReadPackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.ReadPackage.ReadPackedFloat(MinValue, MaxValue)
  else Result := 0;
end;

function RecordCustomWritePackedFloat(const Value, MinValue, MaxValue: Single): Boolean; stdcall;
begin
  if GetReplayRoot.SubManager.RecordManager.WritePackage <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.WritePackage.WritePackedFloat(Value, MinValue, MaxValue)
  else Result := False;
end;

procedure RecordCustomEnd; stdcall;
begin GetReplayRoot.SubManager.RecordManager.EndCustom; end;

procedure UserProfileLoadMap(const Name: AnsiString); stdcall;
begin
  GetReplayRoot.SubManager.LoadFileName := GetReplayRoot.SubManager.Profile.ResolveMap(Name);
  GetReplayRoot.SubManager.LoadNeeded := True;
end;

procedure UserProfileLoadReplay(const Name: AnsiString); stdcall;
begin
  GetReplayRoot.SubManager.LoadFileName := GetReplayRoot.SubManager.Profile.ResolveReplay(Name);
  GetReplayRoot.SubManager.LoadNeeded := True;
end;

procedure UserProfileLoadCustom(const Name: AnsiString); stdcall;
begin
  GetReplayRoot.SubManager.LoadFileName := GetReplayRoot.SubManager.Profile.ResolveCustom(Name);
  GetReplayRoot.SubManager.LoadNeeded := True;
end;

function UserProfileSaveMapIndex(const Name: AnsiString): Integer; stdcall;
begin Result := GetReplayRoot.SubManager.Profile.SaveMapIndex(Name); end;
function RecordCustomBegin(const State: AnsiString): Boolean; stdcall;
begin
  Result := GetReplayRoot.SubManager.RecordManager.BeginCustom(GetReplayRoot.CurrentContext, GetReplayRoot.CurrentContext.FindState(State));
end;
function RecordCustomBeginGUI(const State: AnsiString): Boolean; stdcall;
begin
  Result := GetReplayRoot.SubManager.RecordManager.BeginCustom(GetReplayRoot.SubManager.GUI.Context, GetReplayRoot.SubManager.GUI.Context.FindState(State));
end;
function RecordCustomBeginMap(const State: AnsiString): Boolean; stdcall;
begin
  Result := GetReplayRoot.SubManager.RecordManager.BeginCustom(GetReplayRoot.SubManager.MapHolder.Context, GetReplayRoot.SubManager.MapHolder.Context.FindState(State));
end;
function RecordCustomBeginStateMachine(const Handle: Integer; const State: AnsiString): Boolean; stdcall;
var Context: TXStateMachineView;
begin
  Context := GetReplayRoot.ResolveStateMachine(Handle);
  if Context <> nil then
    Result := GetReplayRoot.SubManager.RecordManager.BeginCustom(Context, Context.FindState(State))
  else Result := False;
end;
function RecordCustomBeginTagObject(const Handle: Integer; const State: AnsiString): Boolean; stdcall;
var Obj: TObject; ContextOrHandle: Integer; StateData: Pointer;
begin
  StateData := Pointer(State);
  ContextOrHandle := Handle;
  Obj := GetReplayRoot.ResolveTagged(ContextOrHandle);
  if Obj <> nil then begin
    ContextOrHandle := Integer(TXTaggedView(Obj).Context);
    Result := GetReplayRoot.SubManager.RecordManager.BeginCustom(TXStateMachineView(ContextOrHandle), TXStateMachineView(ContextOrHandle).FindState(AnsiString(StateData)));
  end else begin
    Obj := GetReplayRoot.ResolveGameObject(ContextOrHandle);
    if Obj <> nil then begin
      ContextOrHandle := Integer(Obj);
      GetReplayRoot.SubManager.RecordManager.BeginCustom(TXGameObjectView(ContextOrHandle).SyncContext, TXGameObjectView(ContextOrHandle).SyncContext.FindState(AnsiString(StateData)));
    end else begin
      Obj := GetReplayRoot.ResolvePlayer(ContextOrHandle);
      if Obj <> nil then begin
        ContextOrHandle := Integer(TXPlayerView(Obj).Context);
        GetReplayRoot.SubManager.RecordManager.BeginCustom(TXStateMachineView(ContextOrHandle), TXStateMachineView(ContextOrHandle).FindState(AnsiString(StateData)));
      end else Result := False;
    end;
  end;
end;
procedure UserProfileSaveMap(const Name: AnsiString); stdcall;
begin
  try
    EnsureNativeDirectory(ExtractNativeFilePath(GetReplayRoot.SubManager.Profile.ResolveMap(Name)));
    GetReplayRoot.SubManager.PrepareSave(True);
    GetReplayRoot.SubManager.SaveMapFile(GetReplayRoot.SubManager.Profile.ResolveMap(Name));
    GetReplayRoot.SubManager.Profile.RefreshSaves;
  except
  end;
end;

procedure UserProfileSaveMapExt(const Name: AnsiString; const HideGUI: Boolean); stdcall;
begin
  try
    EnsureNativeDirectory(ExtractNativeFilePath(GetReplayRoot.SubManager.Profile.ResolveMap(Name)));
    GetReplayRoot.SubManager.PrepareSave(HideGUI);
    GetReplayRoot.SubManager.SaveMapFile(GetReplayRoot.SubManager.Profile.ResolveMap(Name));
    GetReplayRoot.SubManager.Profile.RefreshSaves;
  except
  end;
end;

procedure UserProfileSaveCustom(const Name: AnsiString); stdcall;
begin
  try
    EnsureNativeDirectory(ExtractNativeFilePath(GetReplayRoot.SubManager.Profile.ResolveCustom(Name)));
    GetReplayRoot.SubManager.PrepareSave(True);
    GetReplayRoot.SubManager.SaveMapFile(GetReplayRoot.SubManager.Profile.ResolveCustom(Name));
    GetReplayRoot.SubManager.Profile.RefreshCustom;
  except
  end;
end;

procedure UserProfileSaveCustomExt(const Name: AnsiString; const HideGUI: Boolean); stdcall;
begin
  try
    EnsureNativeDirectory(ExtractNativeFilePath(GetReplayRoot.SubManager.Profile.ResolveCustom(Name)));
    GetReplayRoot.SubManager.PrepareSave(HideGUI);
    GetReplayRoot.SubManager.SaveMapFile(GetReplayRoot.SubManager.Profile.ResolveCustom(Name));
    GetReplayRoot.SubManager.Profile.RefreshCustom;
  except
  end;
end;

procedure UserProfileSaveReplay(const Name, OriginalMap: AnsiString); stdcall;
begin
  try
    EnsureNativeDirectory(ExtractNativeFilePath(GetReplayRoot.SubManager.Profile.ResolveReplay(Name)));
    GetReplayRoot.SubManager.PrepareSave(True);
    GetReplayRoot.SubManager.SaveReplayToFile(GetReplayRoot.SubManager.Profile.ResolveReplay(Name), OriginalMap);
    GetReplayRoot.SubManager.Profile.RefreshReplays;
  except
  end;
end;
end.
