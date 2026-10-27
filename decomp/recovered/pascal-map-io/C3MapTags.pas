unit C3MapTags;
{ Borrowed native prefixes and owned fixture boundaries. Only the script entry
  is installed; lookup, state-name and manager facade bodies are not installed. }
interface
uses SysUtils;
type
  TTagContextView = class
    function FindStateData(Name: Pointer): Integer;
  end;
  TTaggedContextView = class
    Unknown04: array[0..$13] of Byte;
    Context: TTagContextView;
  end;
  TPlayerContextView = class
    Unknown04: array[0..$1f] of Byte;
    Context: TTagContextView;
  end;
  TGameContextView = class
    function SyncContext: TTagContextView;
  end;
  TTagRecordView = class
    function BeginCustom(Context: TTagContextView; State: Integer): Boolean;
  end;
  TTagSubView = class
    Unknown04: array[0..$67] of Byte;
    RecordManager: TTagRecordView;
  end;
  TTagRootView = class
    Unknown04: array[0..$47] of Byte;
    SubManager: TTagSubView;
    function ResolveTagged(Handle: Integer): TObject;
    function ResolveGameObject(Handle: Integer): TObject;
    function ResolvePlayer(Handle: Integer): TObject;
  end;
function GetTagRoot: TTagRootView;
function RecordCustomBeginTagObject(const Handle: Integer; const State: AnsiString): Boolean; stdcall;
var FixtureRoot: TTagRootView;
    FixtureTagged: TTaggedContextView;
    FixturePlayer: TPlayerContextView;
    FixtureGame: TGameContextView;
    FixtureContext, FixtureSeenContext: TTagContextView;
    FixtureKind, FixtureHandle, FixtureState, FixtureBegins, FixtureSyncCalls: Integer;
    FixtureRootCalls, FixtureLookupCalls: Integer;
    FixtureBeginResult: Boolean;
implementation
function GetTagRoot: TTagRootView;
begin Inc(FixtureRootCalls); Result := FixtureRoot; end;
function TTagRootView.ResolveTagged(Handle: Integer): TObject;
begin
  Inc(FixtureLookupCalls);
  if (Handle = FixtureHandle) and (FixtureKind = 1) then Result := FixtureTagged else Result := nil;
end;
function TTagRootView.ResolveGameObject(Handle: Integer): TObject;
begin
  Inc(FixtureLookupCalls);
  if (Handle = FixtureHandle) and (FixtureKind = 2) then Result := FixtureGame else Result := nil;
end;
function TTagRootView.ResolvePlayer(Handle: Integer): TObject;
begin
  Inc(FixtureLookupCalls);
  if (Handle = FixtureHandle) and (FixtureKind = 3) then Result := FixturePlayer else Result := nil;
end;
function TTagContextView.FindStateData(Name: Pointer): Integer;
begin Result := Length(AnsiString(Name)); end;
function TGameContextView.SyncContext: TTagContextView;
begin Inc(FixtureSyncCalls); Result := FixtureContext; end;
function TTagRecordView.BeginCustom(Context: TTagContextView; State: Integer): Boolean;
begin Inc(FixtureBegins); FixtureSeenContext := Context; FixtureState := State; Result := FixtureBeginResult; end;
function RecordCustomBeginTagObject(const Handle: Integer; const State: AnsiString): Boolean; stdcall;
var Obj: TObject; LocalHandle: Integer; StateData: Pointer;
begin
  StateData := Pointer(State);
  LocalHandle := Handle;
  Obj := GetTagRoot.ResolveTagged(LocalHandle);
  if Obj <> nil then
    Result := GetTagRoot.SubManager.RecordManager.BeginCustom(TTaggedContextView(Obj).Context, TTaggedContextView(Obj).Context.FindStateData(StateData))
  else begin
    Obj := GetTagRoot.ResolveGameObject(LocalHandle);
    if Obj <> nil then
      GetTagRoot.SubManager.RecordManager.BeginCustom(TGameContextView(Obj).SyncContext, TGameContextView(Obj).SyncContext.FindStateData(StateData))
    else begin
      Obj := GetTagRoot.ResolvePlayer(LocalHandle);
      if Obj <> nil then
        GetTagRoot.SubManager.RecordManager.BeginCustom(TPlayerContextView(Obj).Context, TPlayerContextView(Obj).Context.FindStateData(StateData))
      else Result := False;
    end;
  end;
end;
end.
