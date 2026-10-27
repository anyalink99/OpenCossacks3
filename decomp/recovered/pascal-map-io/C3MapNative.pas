unit C3MapNative;
interface
uses Classes, SysUtils, Math;
type
  TMapIdentity = string[32];
  TMapProgressEvent = TNotifyEvent;
  TOSWProgressStream = class(TStream)
  private
    FStream: TStream;
    FProgress: TMapProgressEvent;
  public
    constructor Create(Stream: TStream; Progress: TMapProgressEvent);
    destructor Destroy; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
  end;
  TXWorkersView = class
    procedure Suspend;
    procedure Resume;
  end;
  TXMapSceneView = class
    Unknown04: array[0..$103] of Byte;
    Language: TObject;
    procedure SaveToStream(Stream: TStream);
  end;
  TXRendererView = class
    procedure Stop;
  end;
  TXMapStateView = class
    Workers: TXWorkersView;
    Unknown08: array[0..$53] of Byte;
    LoadStatus, SaveStatus: AnsiString;
    MapIdentity: TMapIdentity;
    procedure SaveToStream(Stream: TStream);
  end;
  TXStateNameView = class
    Unknown04: array[0..7] of Byte;
    Name: AnsiString;
  end;
  TXSelectionView = class
    Unknown04: array[0..$103] of Byte;
    Current: TXStateNameView;
  end;
  TXSpritesView = class
    procedure Prepare;
    procedure ListScripts(List: TStrings; Mode: Byte);
    procedure SaveToStream(Stream: TStream);
    procedure SavePartial(Stream: TStream; Mode: Integer);
    function GetState(Index: Integer): TXStateNameView;
  end;
  TXEnvironmentView = class
    procedure SaveToStream(Stream: TStream);
  end;
  TXStoredDataView = class
    procedure SaveToStream(Stream: TStream);
  end;
  TXMapRootView = class
    procedure SaveScripts(Stream: TStream);
    procedure SaveGlobals(Stream: TStream);
  end;
  TXPanelView = class
    Unknown04: array[0..$4b] of Byte;
    Active: Integer;
  end;
  TXProgressView = class
  public
    procedure BeginRange;
    procedure AddRange(Value: Integer);
    procedure Start;
    procedure Finish;
    procedure FinishLoad;
    procedure Reserved000; virtual; abstract;
    procedure Reserved004; virtual; abstract;
    procedure Reserved008; virtual; abstract;
    procedure Reserved00C; virtual; abstract;
    procedure Reserved010; virtual; abstract;
    procedure Reserved014; virtual; abstract;
    procedure Reserved018; virtual; abstract;
    procedure Reserved01C; virtual; abstract;
    procedure Reserved020; virtual; abstract;
    procedure Reserved024; virtual; abstract;
    procedure Reserved028; virtual; abstract;
    procedure Reserved02C; virtual; abstract;
    procedure Reserved030; virtual; abstract;
    procedure Reserved034; virtual; abstract;
    procedure Reserved038; virtual; abstract;
    procedure Reserved03C; virtual; abstract;
    procedure Reserved040; virtual; abstract;
    procedure Reserved044; virtual; abstract;
    procedure Reserved048; virtual; abstract;
    procedure Reserved04C; virtual; abstract;
    procedure Reserved050; virtual; abstract;
    procedure Reserved054; virtual; abstract;
    procedure Reserved058; virtual; abstract;
    procedure Reserved05C; virtual; abstract;
    procedure Reserved060; virtual; abstract;
    procedure Reserved064; virtual; abstract;
    procedure Reserved068; virtual; abstract;
    procedure Reserved06C; virtual; abstract;
    procedure Reserved070; virtual; abstract;
    procedure Reserved074; virtual; abstract;
    procedure Reserved078; virtual; abstract;
    procedure Reserved07C; virtual; abstract;
    procedure Reserved080; virtual; abstract;
    procedure Reserved084; virtual; abstract;
    procedure Reserved088; virtual; abstract;
    procedure Reserved08C; virtual; abstract;
    procedure Reserved090; virtual; abstract;
    procedure Reserved094; virtual; abstract;
    procedure Reserved098; virtual; abstract;
    procedure Reserved09C; virtual; abstract;
    procedure Reserved0A0; virtual; abstract;
    procedure Reserved0A4; virtual; abstract;
    procedure Reserved0A8; virtual; abstract;
    procedure Reserved0AC; virtual; abstract;
    procedure Reserved0B0; virtual; abstract;
    procedure Reserved0B4; virtual; abstract;
    procedure Reserved0B8; virtual; abstract;
    procedure Reserved0BC; virtual; abstract;
    procedure Reserved0C0; virtual; abstract;
    procedure Reserved0C4; virtual; abstract;
    procedure Reserved0C8; virtual; abstract;
    procedure Reserved0CC; virtual; abstract;
    procedure Reserved0D0; virtual; abstract;
    procedure Reserved0D4; virtual; abstract;
    procedure Reserved0D8; virtual; abstract;
    procedure Reserved0DC; virtual; abstract;
    procedure Reserved0E0; virtual; abstract;
    procedure Reserved0E4; virtual; abstract;
    procedure Reserved0E8; virtual; abstract;
    procedure Reserved0EC; virtual; abstract;
    procedure Reserved0F0; virtual; abstract;
    procedure Reserved0F4; virtual; abstract;
    procedure Reserved0F8; virtual; abstract;
    procedure Reserved0FC; virtual; abstract;
    procedure Reserved100; virtual; abstract;
    procedure Reserved104; virtual; abstract;
    procedure Reserved108; virtual; abstract;
    procedure Reserved10C; virtual; abstract;
    procedure Reserved110; virtual; abstract;
    procedure Reserved114; virtual; abstract;
    procedure Reserved118; virtual; abstract;
    procedure Reserved11C; virtual; abstract;
    procedure Reserved120; virtual; abstract;
    procedure Reserved124; virtual; abstract;
    procedure Reserved128; virtual; abstract;
    procedure Reserved12C; virtual; abstract;
    procedure Reserved130; virtual; abstract;
    procedure Reserved134; virtual; abstract;
    procedure Reserved138; virtual; abstract;
    procedure Reserved13C; virtual; abstract;
    procedure Reserved140; virtual; abstract;
    procedure Reserved144; virtual; abstract;
    procedure Reserved148; virtual; abstract;
    procedure Reserved14C; virtual; abstract;
    procedure Reserved150; virtual; abstract;
    procedure Reserved154; virtual; abstract;
    procedure Reserved158; virtual; abstract;
    procedure Reserved15C; virtual; abstract;
    procedure Reserved160; virtual; abstract;
    procedure Reserved164; virtual; abstract;
    procedure Reserved168; virtual; abstract;
    procedure Reserved16C; virtual; abstract;
    procedure SetStatus(const Value: AnsiString); virtual;
  end;
  TXLoadingGUIView = class
    Unknown04: array[0..$57] of Byte;
    Panel: TXPanelView;
    Unknown60: array[0..$db] of Byte;
    Progress: TXProgressView;
  end;
function CanWriteFile(const Name: AnsiString): Boolean;
function NativeFileExists(const Name: AnsiString): Boolean;
function OpenMapFile(const Name: AnsiString; Mode: Word; Shared: Boolean): TStream;
function OpenMapFileAlt(const Name: AnsiString; Mode: Word; Shared: Boolean): TStream;
function Translate(Language: TObject; const Key: AnsiString): AnsiString;
function ReadNativeString(Stream: TStream): AnsiString;
function NativeLowerCase(const Value: AnsiString): AnsiString;
function NativeMapMessage(const Value: AnsiString): AnsiString;
procedure WriteNativeString(Stream: TStream; Value: AnsiString);
function FindNativeSection(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean = True): Boolean;
{ Compiler-only literal adapter. Its native binding requires the proof's pinned
  immortal AnsiString target; it is not a general PChar native entry. }
function FindNativeLiteralSection(Stream: TStream; Name: PChar; AdvanceOnMatch: Boolean): Boolean;
function SkipNativeSection(Stream: TStream; Name: AnsiString): Boolean;
function GetMapRoot: TXMapRootView;
procedure NativeWritePadding(Stream: TStream; Count: Integer);
var FixtureEvents: AnsiString;
    FixtureGUI: TXLoadingGUIView;
    FixtureOpenStream: TStream;
    FixtureFileAllowed, FixtureExists: Boolean;
    FixtureRaiseAt: AnsiString;
    FixtureStatus: AnsiString;
    FixtureFileName: AnsiString;
    FixtureMode: Word;
    FixtureRoot: TXMapRootView;
    FixtureState: TXStateNameView;
    FixtureScripts: TStrings;
    FixtureLastWrapper: TStream;
    FixtureProgressCode, FixtureProgressData: Pointer;
procedure Event(const Name: AnsiString);
implementation
procedure Event(const Name: AnsiString);
begin
  FixtureEvents := FixtureEvents + Name;
  if FixtureRaiseAt = Name then raise Exception.Create('Owned map callback failure');
end;
constructor TOSWProgressStream.Create(Stream: TStream; Progress: TMapProgressEvent);
begin inherited Create; FStream := Stream; FProgress := Progress; FixtureProgressCode := TMethod(Progress).Code; FixtureProgressData := TMethod(Progress).Data; FixtureLastWrapper := Self; Event('wrap;'); end;
destructor TOSWProgressStream.Destroy;
begin if FixtureLastWrapper = Self then FixtureLastWrapper := nil; FStream.Free; inherited Destroy; end;
function TOSWProgressStream.Read(var Buffer; Count: Longint): Longint;
begin Result := FStream.Read(Buffer, Count); end;
function TOSWProgressStream.Write(const Buffer; Count: Longint): Longint;
begin Result := FStream.Write(Buffer, Count); end;
function TOSWProgressStream.Seek(Offset: Longint; Origin: Word): Longint;
begin Result := FStream.Seek(Offset, Origin); end;
procedure TXWorkersView.Suspend; begin Event('workers-;'); end;
procedure TXWorkersView.Resume; begin Event('workers+;'); end;
procedure TXRendererView.Stop; begin Event('render-;'); end;
procedure TXMapSceneView.SaveToStream(Stream: TStream); begin Event('scene;'); end;
procedure TXMapStateView.SaveToStream(Stream: TStream); begin Event('bounds;'); end;
procedure TXSpritesView.Prepare; begin Event('sprites-prepare;'); end;
procedure TXSpritesView.ListScripts(List: TStrings; Mode: Byte);
begin Event('scripts;'); if FixtureScripts <> nil then List.Assign(FixtureScripts); end;
procedure TXSpritesView.SaveToStream(Stream: TStream); begin Event('sprites;'); end;
procedure TXSpritesView.SavePartial(Stream: TStream; Mode: Integer); begin Event('sprites-partial;'); end;
function TXSpritesView.GetState(Index: Integer): TXStateNameView;
begin Event('state;'); Result := FixtureState; end;
procedure TXEnvironmentView.SaveToStream(Stream: TStream); begin Event('environment;'); end;
procedure TXStoredDataView.SaveToStream(Stream: TStream); begin Event('stored;'); end;
procedure TXMapRootView.SaveScripts(Stream: TStream); begin Event('root-scripts;'); end;
procedure TXMapRootView.SaveGlobals(Stream: TStream); begin Event('root-globals;'); end;
function GetMapRoot: TXMapRootView; begin Result := FixtureRoot; end;
procedure NativeWritePadding(Stream: TStream; Count: Integer);
var Zero: Byte; I: Integer;
begin Zero := 0; for I := 1 to Count do Stream.WriteBuffer(Zero, 1); end;
procedure TXProgressView.BeginRange; begin Event('range;'); end;
procedure TXProgressView.AddRange(Value: Integer); begin Event('range'+IntToStr(Value)+';'); end;
procedure TXProgressView.Start; begin Event('start;'); end;
procedure TXProgressView.Finish; begin Event('finish;'); end;
procedure TXProgressView.FinishLoad; begin Event('finishload;'); end;
procedure TXProgressView.SetStatus(const Value: AnsiString);
begin FixtureStatus := Value; Event('status;'); end;
function CanWriteFile(const Name: AnsiString): Boolean;
begin Event('canwrite;'); FixtureFileName := Name; Result := FixtureFileAllowed; end;
function NativeFileExists(const Name: AnsiString): Boolean;
begin Event('exists;'); FixtureFileName := Name; Result := FixtureExists; end;
function OpenMapFile(const Name: AnsiString; Mode: Word; Shared: Boolean): TStream;
begin Event('open;'); FixtureFileName := Name; FixtureMode := Mode; Result := FixtureOpenStream; end;
function OpenMapFileAlt(const Name: AnsiString; Mode: Word; Shared: Boolean): TStream;
begin Event('openalt;'); FixtureFileName := Name; FixtureMode := Mode; Result := FixtureOpenStream; end;
function Translate(Language: TObject; const Key: AnsiString): AnsiString;
begin Event('translate;'); Result := Key; end;
function ReadNativeString(Stream: TStream): AnsiString;
var N: Integer;
begin
  Result := '';
  if Stream <> nil then
    if Stream.Read(N, 4) = 4 then begin
      SetLength(Result, N);
      Stream.Read(Pointer(Result)^, N);
    end;
end;
function NativeLowerCase(const Value: AnsiString): AnsiString;
var C: AnsiChar; N: Integer; Source, Dest: array[0..0] of PChar;
begin
  { Two independent addressable cursors preserve the native D7 stack layout.
    They borrow the input and managed Result buffers; no pointer owns storage. }
  N := Length(Value);
  SetLength(Result, N);
  Source[0] := Pointer(Value);
  Dest[0] := Pointer(Result);
  while N <> 0 do begin
    C := Source[0]^;
    if (C >= 'A') and (C <= 'Z') then Inc(C, 32);
    Dest[0]^ := C;
    Inc(Source[0]); Inc(Dest[0]); Dec(N);
  end;
end;
function NativeMapMessage(const Value: AnsiString): AnsiString;
begin Event('message;'); Result := Value; end;
procedure WriteNativeString(Stream: TStream; Value: AnsiString);
var N: Integer;
begin
  if Stream <> nil then begin
    N := Length(Value);
    Stream.Write(N, 4);
    Stream.Write(Pointer(Value)^, N);
  end;
end;
function FindNativeSection(Stream: TStream; Name: AnsiString; AdvanceOnMatch: Boolean): Boolean;
var Position, Count: Integer; Value: AnsiString;
begin
  Result := False;
  Position := Stream.Position;
  Count := 0;
  Stream.Read(Count, 4);
  if Length(Name) = Count then begin
    SetLength(Value, Count);
    Stream.Read(Value[1], Count);
    Result := SameText(Value, Name);
  end;
  if not (AdvanceOnMatch and Result) then Stream.Position := Position;
end;
function SkipNativeSection(Stream: TStream; Name: AnsiString): Boolean;
var Count, Position, ReadCount, MarkerLength: Integer; Value: AnsiString;
begin
  Result := False;
  MarkerLength := Length(Name);
  if Stream <> nil then
    while Stream.Position < Stream.Size do begin
      Stream.Read(Count, 4);
      if MarkerLength = Count then begin
        Position := Stream.Position;
        ReadCount := Min(Int64(MarkerLength), Stream.Size - Stream.Position);
        SetLength(Value, ReadCount);
        Stream.Read(Pointer(Value)^, ReadCount);
        if NativeLowerCase(Name) = NativeLowerCase(Value) then begin
          Result := True;
          Break;
        end;
        Stream.Position := Position - 4 + 1;
      end else
        if Stream.Position < Stream.Size then
          Stream.Position := Stream.Position - 4 + 1;
    end;
end;
function FindNativeLiteralSection(Stream: TStream; Name: PChar; AdvanceOnMatch: Boolean): Boolean;
begin Result := FindNativeSection(Stream, AnsiString(Name), AdvanceOnMatch); end;
end.
