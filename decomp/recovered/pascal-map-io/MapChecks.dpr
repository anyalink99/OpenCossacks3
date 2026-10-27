program MapChecks;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, Graphics, C3MapIO, C3MapNative, C3ReplayNative, C3MapTags;
type
  TOwnedStream = class(TMemoryStream)
    destructor Destroy; override;
  end;
var Checks, Freed: Integer; Obj: TXMapIOView; GUI: TXLoadingGUIView;
    State: TXStateNameView;
procedure Check(Value: Boolean);
begin Inc(Checks); if not Value then raise Exception.CreateFmt('map check %d failed', [Checks]); end;
destructor TOwnedStream.Destroy;
begin Inc(Freed); inherited Destroy; end;
function GetInt(Stream: TStream): Integer;
begin Stream.ReadBuffer(Result, 4); end;
procedure CheckString(Stream: TStream; const Expected: AnsiString);
var N: Integer; S: AnsiString;
begin
  N := GetInt(Stream); Check(N = Length(Expected)); SetLength(S, N);
  if N <> 0 then Stream.ReadBuffer(S[1], N);
  Check(S = Expected);
end;
procedure CheckPadding(Stream: TStream; N: Integer);
var I: Integer; B: Byte;
begin for I := 1 to N do begin Stream.ReadBuffer(B, 1); Check(B = 0); end; end;
procedure Strings;
var Stream: TMemoryStream; S, R: AnsiString; I, J, N: Integer;
begin
  Stream := TMemoryStream.Create;
  try
    for I := 0 to 255 do begin
      SetLength(S, I);
      for J := 1 to I do S[J] := AnsiChar((J * 37 + I) and 255);
      Stream.Clear; WriteNativeString(Stream, S);
      Check(Stream.Size = I + 4); Stream.Position := 0; Check(GetInt(Stream) = I);
      for J := 1 to I do Check(PByte(Integer(Stream.Memory)+J+3)^ = Byte(S[J]));
      Stream.Position := 0; R := ReadNativeString(Stream); Check(R = S); Check(Stream.Position = Stream.Size);
    end;
    Check(ReadNativeString(nil) = ''); WriteNativeString(nil, 'unchanged');
    Stream.Clear; N := 123; Stream.WriteBuffer(N, 3); Stream.Position := 0;
    Check(ReadNativeString(Stream) = ''); Check(Stream.Position = 3);
    Stream.Clear; N := 4; Stream.WriteBuffer(N, 4); S := 'ab'; Stream.WriteBuffer(S[1], 2); Stream.Position := 0;
    R := ReadNativeString(Stream); Check(Length(R) = 4); Check(Copy(R, 1, 2) = 'ab');
    SetLength(S, 256); for I := 0 to 255 do S[I+1] := AnsiChar(I);
    R := NativeLowerCase(S); Check(Length(R) = 256);
    for I := 0 to 255 do begin
      N := I; if (I >= Ord('A')) and (I <= Ord('Z')) then Inc(N, 32);
      Check(Byte(R[I+1]) = N); Check(Byte(S[I+1]) = I);
    end;
    Check(NativeLowerCase('') = '');
  finally Stream.Free; end;
end;
procedure Sections;
var Stream: TMemoryStream; I, P, N: Integer; S: AnsiString;
begin
  Stream := TMemoryStream.Create;
  try
    for I := 0 to 63 do begin
      Stream.Clear; WriteNativeString(Stream, 'MiXeD'); Stream.Position := 0;
      Check(FindNativeSection(Stream, 'mixed', True)); Check(Stream.Position = 9);
      Stream.Position := 0; Check(FindNativeSection(Stream, 'mixed', False)); Check(Stream.Position = 0);
      Check(not FindNativeSection(Stream, 'other', True)); Check(Stream.Position = 0);
      Check(not FindNativeSection(Stream, 'different-length', True)); Check(Stream.Position = 0);
      Stream.Clear; S := 'junk-prefix'; Stream.WriteBuffer(S[1], Length(S)); P := Stream.Position;
      WriteNativeString(Stream, 'TaRgEt'); N := Stream.Position; S := 'tail'; Stream.WriteBuffer(S[1], 4);
      Stream.Position := 0; Check(SkipNativeSection(Stream, 'target')); Check(Stream.Position = N);
      Check(not SkipNativeSection(Stream, 'absent')); Check(Stream.Position = Stream.Size);
      Stream.Clear; N := 6; Stream.WriteBuffer(N, 4); S := 'tar'; Stream.WriteBuffer(S[1], 3);
      Stream.Position := 0; Check(not SkipNativeSection(Stream, 'target')); Check(Stream.Position = Stream.Size);
      Check(not SkipNativeSection(nil, 'x'));
    end;
  finally Stream.Free; end;
end;
procedure ResetCallbacks;
begin
  C3MapNative.FixtureEvents := ''; FixtureRaiseAt := ''; FixtureFileAllowed := True;
  FixtureExists := True; FixtureOpenStream := nil; GUI.Panel.Active := 0;
  Obj.CurrentMap := ''; Obj.LoadNeeded := True; Obj.LoadFileName := 'pending';
end;
procedure FileCallbacks;
var Raised: Boolean; F: Integer; Keep: TStream; I: Integer;
begin
  for I := 0 to 31 do begin
    ResetCallbacks; FixtureFileAllowed := False; Obj.SaveMapFile('blocked');
    Check(C3MapNative.FixtureEvents = 'canwrite;'); Check(Obj.CurrentMap = '');
    ResetCallbacks; Freed := 0; FixtureOpenStream := TOwnedStream.Create;
    Obj.UseAlternateFile := False; Obj.SaveMapFile('save');
    Check(Freed = 1); Check(FixtureProgressData = Pointer(Obj)); Check(FixtureProgressCode <> nil); Check(Obj.CurrentMap = 'save'); Check(FixtureMode = $FFFF);
    Check(Pos('canwrite;ui-;workers-;range;range100;translate;status;start;open;wrap;message;', C3MapNative.FixtureEvents) = 1);
    Check(Pos('message;finish;workers+;ui+;', C3MapNative.FixtureEvents) > 0);
    ResetCallbacks; FixtureOpenStream := TOwnedStream.Create; GUI.Panel.Active := 1;
    Obj.UseAlternateFile := True; Obj.SaveMapFile('alt');
    Check(Pos('render-;reset;openalt;', C3MapNative.FixtureEvents) > 0);
    ResetCallbacks; FixtureOpenStream := TOwnedStream.Create; FixtureRaiseAt := 'message;'; Raised := False; F := Freed;
    try Obj.SaveMapFile('error'); except Raised := True; end;
    Check(Raised); Check(Freed = F+1); Check(Obj.CurrentMap = '');
    Check(Pos('message;finish;workers+;ui+;', C3MapNative.FixtureEvents) > 0);
    ResetCallbacks; FixtureRaiseAt := 'open;'; Raised := False; Obj.UseAlternateFile := False;
    try Obj.SaveMapFile('open-error'); except Raised := True; end;
    Check(Raised); Check(Pos('finish;', C3MapNative.FixtureEvents) = 0);
    ResetCallbacks; FixtureExists := False; Check(not Obj.LoadMapFile('missing', 'profile', True));
    Check(not Obj.LoadNeeded); Check(Obj.LoadFileName = ''); Check(C3MapNative.FixtureEvents = 'exists;');
    ResetCallbacks; FixtureOpenStream := TOwnedStream.Create; FixtureLoadResult := True;
    Check(Obj.LoadMapFile('load', 'owned-profile', True)); Check(Obj.CurrentMap = 'load');
    Check(FixtureLastProfile = 'owned-profile'); Check(FixtureLastOption); Check(FixtureMode = $20);
    Check(not Obj.LoadNeeded); Check(Obj.LoadFileName = '');
    Check(Pos('load;finishload;afterload;workers+;ui+;', C3MapNative.FixtureEvents) > 0);
    ResetCallbacks; FixtureOpenStream := TOwnedStream.Create; FixtureRaiseAt := 'load;'; Raised := False; F := Freed;
    try Obj.LoadMapFile('error', 'owned-profile', False); except Raised := True; end;
    Check(Raised); Check(Freed = F+1); Check(Obj.LoadNeeded); Check(Obj.LoadFileName = 'pending');
  end;
  { A failed cleanup callback skips later cleanup, as in the native code. }
  ResetCallbacks; Keep := TOwnedStream.Create; FixtureOpenStream := Keep;
  FixtureRaiseAt := 'finish;'; Raised := False; F := Freed;
  try Obj.SaveMapFile('cleanup-error'); except Raised := True; end;
  Check(Raised); Check(Freed = F); Check(Pos('workers+;', C3MapNative.FixtureEvents) = 0);
  FixtureLastWrapper.Free; FixtureRaiseAt := '';
end;
procedure CheckRecord(Stream: TStream);
var B: Byte; D: Double;
begin
  Stream.ReadBuffer(B, 1); Check(B = $4D); Stream.ReadBuffer(D, 8); Check(D = 1.25);
  Check(GetInt(Stream) = $10203040); Check(GetInt(Stream) = -1); Check(GetInt(Stream) = 7);
  CheckPadding(Stream, 96); Check(GetInt(Stream) = 0);
end;
procedure MapState;
var Stream: TMemoryStream; Picture: TBitmap; Writer, Mode, Kind, Pick, I: Integer; B: Byte; D: Double;
begin
  Stream := TMemoryStream.Create; Picture := TBitmap.Create;
  try
    for Writer := 0 to 1 do for Mode := 0 to 1 do for Kind := 0 to 2 do for Pick := 0 to 2 do begin
      ResetCallbacks; Stream.Clear; Obj.SaveMode := Mode; Obj.Timestamp := 2.5;
      Obj.Snapshot.Assign(nil);
      if Pick = 2 then begin Obj.Snapshot.Width := 2; Obj.Snapshot.Height := 2; Obj.Snapshot.Canvas.Pixels[0,0] := $654321; end;
      Obj.Selection.Current := nil; C3MapNative.FixtureState := nil;
      if Pick = 1 then Obj.Selection.Current := State;
      if Pick = 2 then C3MapNative.FixtureState := State;
      Obj.Name38 := 'name'; Obj.Name78 := 'path'; Obj.Name40 := 'author'; Obj.Name44 := 'text';
      Obj.FieldF4 := 'f4'; Obj.FieldF8 := 'f8'; Obj.FieldFC := 'fc';
      Obj.Field100 := 100; Obj.Field104 := -104; Obj.Field108 := 108;
      Obj.Field110 := 1.5; Obj.Field118 := 118; Obj.Field11C := 119; Obj.Field120 := 120;
      Obj.Field124 := '124'; Obj.Field128 := '128'; Obj.Field12C := '12c'; Obj.Field130 := '130'; Obj.Field134 := '134';
      Obj.Field138 := '138'; Obj.Field13C := '13c'; Obj.Field140 := '140'; Obj.Field144 := '144'; Obj.Field148 := '148';
      Obj.Field14C := 123; Obj.Field150 := '150';
      if Writer = 0 then Obj.SaveMapState(Stream, Kind)
      else begin Obj.StoredRecordKind := Kind; Obj.SaveMapStream(Stream); end;
      Stream.Position := 0;
      Check(Obj.Version = 1); CheckString(Stream, 'OSWMap13.Map.Ver[0.0]Build.Ver[fixture]Core.Ver[1]');
      Check(GetInt(Stream) = 32);
      for I := 0 to 31 do begin Stream.ReadBuffer(B, 1); Check(B = I); end;
      CheckString(Stream, 'GameMapSnapShotBegin'); Check(GetInt(Stream) = Ord(Pick = 2));
      if Pick = 2 then begin Picture.LoadFromStream(Stream); Check(Picture.Width = 2); Check(Picture.Canvas.Pixels[0,0] = $654321); end;
      CheckString(Stream, 'GameMapSnapShotEnd');
      CheckString(Stream, 'GameMapRecordBegin'); Stream.ReadBuffer(B, 1); Check(B = Kind); CheckRecord(Stream);
      CheckString(Stream, 'GameMapRecordEnd'); CheckString(Stream, 'GameMapBegin');
      Stream.ReadBuffer(D, 8); Check(D = 2.5);
      if (Kind = 2) and (Writer = 0) then Check(GetInt(Stream) = 0)
      else begin Check(GetInt(Stream) = 2); CheckString(Stream, 'script-a'); CheckString(Stream, 'script-b'); end;
      CheckString(Stream, 'name'); CheckString(Stream, 'path'); CheckString(Stream, 'author'); CheckString(Stream, 'text');
      if Writer = 0 then Check(GetInt(Stream) = Mode) else Check(GetInt(Stream) = 0);
      CheckPadding(Stream, 76);
      if (Mode > 0) and (Writer = 0) then begin
        CheckString(Stream, 'f4'); CheckString(Stream, 'f8'); CheckString(Stream, 'fc');
        Check(GetInt(Stream) = 100); Check(GetInt(Stream) = -104); Check(GetInt(Stream) = 108);
        Stream.ReadBuffer(D, 8); Check(D = 1.5);
        Check(GetInt(Stream) = 118); Check(GetInt(Stream) = 119); Check(GetInt(Stream) = 120);
        CheckString(Stream, '124'); CheckString(Stream, '128'); CheckString(Stream, '12c'); CheckString(Stream, '130'); CheckString(Stream, '134');
        CheckString(Stream, '138'); CheckString(Stream, '13c'); CheckString(Stream, '140'); CheckString(Stream, '144'); CheckString(Stream, '148');
        Stream.ReadBuffer(B, 1); Check(B = 123); CheckString(Stream, '150');
      end else begin CheckString(Stream, 'EnvironmentBegin'); CheckString(Stream, 'EnvironmentEnd'); end;
      if Pick = 0 then CheckString(Stream, '') else CheckString(Stream, 'selected');
      CheckString(Stream, 'GameMapEnd'); Check(Stream.Position = Stream.Size);
    end;
    Obj.SaveMapState(nil, 2);
    Obj.SaveMapStream(nil);
  finally Picture.Free; Stream.Free; end;
end;
procedure Replay;
var Source, Output: TMemoryStream; Picture: TBitmap; N, I, Tail, F: Integer; B: Byte;
    Payload, Whole: AnsiString;
begin
  Output := TMemoryStream.Create; Picture := TBitmap.Create;
  try
    for Tail := 0 to 1 do for I := 0 to 1 do begin
      ResetCallbacks; Output.Clear; Source := TOwnedStream.Create;
      WriteNativeString(Source, 'OSWMap13.Map.Ver[owned]'); N := 32; Source.WriteBuffer(N, 4);
      Source.WriteBuffer(Obj.MapState.MapIdentity, 32);
      WriteNativeString(Source, 'GameMapSnapShotBegin'); Source.WriteBuffer(I, 4);
      if I <> 0 then begin Picture.Width := 2; Picture.Height := 2; Picture.Canvas.Pixels[0,0] := $123456; Picture.SaveToStream(Source); end;
      WriteNativeString(Source, 'GameMapSnapShotEnd');
      WriteNativeString(Source, 'GameMapRecordBegin'); B := 0; Source.WriteBuffer(B, 1);
      Obj.RecordManager.SaveRecordToStream(Source); WriteNativeString(Source, 'GameMapRecordEnd');
      Payload := 'opaque-map-state'; if Tail <> 0 then Source.WriteBuffer(Payload[1], Length(Payload));
      SetLength(Whole, Source.Size); Move(Source.Memory^, Whole[1], Length(Whole));
      Source.Position := 0; FixtureOpenStream := Source; F := Freed;
      Obj.WriteReplayContainer(Output, 'owned-memory-map'); Check(Freed = F+1);
      Output.Position := 0; CheckString(Output, 'OSWMap13.Map.Ver[owned]'); Check(GetInt(Output) = 32);
      for N := 0 to 31 do begin Output.ReadBuffer(B, 1); Check(B = N); end;
      CheckString(Output, 'GameMapSnapShotBegin'); Check(GetInt(Output) = I);
      if I <> 0 then begin Picture.LoadFromStream(Output); Check(Picture.Width = 2); Check(Picture.Height = 2); Check(Picture.Canvas.Pixels[0,0] = $123456); end;
      CheckString(Output, 'GameMapSnapShotEnd'); CheckString(Output, 'GameMapRecordBegin');
      Output.ReadBuffer(B, 1); Check(B = 2); CheckRecord(Output); CheckString(Output, 'GameMapRecordEnd');
      if Tail = 0 then Payload := Whole;
      Check(Output.Size - Output.Position = Length(Payload));
      for N := 1 to Length(Payload) do begin Output.ReadBuffer(B, 1); Check(B = Byte(Payload[N])); end;
    end;
    ResetCallbacks; Source := TOwnedStream.Create; WriteNativeString(Source, 'bad-header'); Source.Position := 0;
    FixtureOpenStream := Source; Output.Clear; F := Freed; Obj.WriteReplayContainer(Output, 'bad');
    Check(Freed = F+1); Check(Output.Size = 0);
    ResetCallbacks; Output.Clear; Obj.WriteReplayContainer(Output, 'nil-stream'); Check(Output.Size = 0);
    ResetCallbacks; FixtureExists := False; Output.Clear; Obj.WriteReplayContainer(Output, 'fallback');
    Output.Position := 0; CheckString(Output, 'OSWMap13.Map.Ver[0.0]Build.Ver[fixture]Core.Ver[1]');
  finally Picture.Free; Output.Free; end;
end;
procedure Tags;
var Root: TTagRootView; Sub: TTagSubView; Manager: TTagRecordView; Context: TTagContextView;
    Tagged: TTaggedContextView; Player: TPlayerContextView; Game: TGameContextView;
    Kind, I: Integer; S: AnsiString; Got: Boolean;
begin
  Root := TTagRootView.Create; Sub := TTagSubView.Create; Manager := TTagRecordView.Create;
  Context := TTagContextView.Create; Tagged := TTaggedContextView.Create;
  Player := TPlayerContextView.Create; Game := TGameContextView.Create;
  try
    Root.SubManager := Sub; Sub.RecordManager := Manager; Tagged.Context := Context; Player.Context := Context;
    C3MapTags.FixtureRoot := Root; C3MapTags.FixtureTagged := Tagged; C3MapTags.FixturePlayer := Player;
    C3MapTags.FixtureGame := Game; C3MapTags.FixtureContext := Context; C3MapTags.FixtureHandle := 7;
    for Kind := 0 to 3 do for I := 0 to 63 do begin
      S := StringOfChar(AnsiChar(I), I); C3MapTags.FixtureKind := Kind;
      C3MapTags.FixtureBeginResult := Odd(I); C3MapTags.FixtureBegins := 0;
      C3MapTags.FixtureSyncCalls := 0; C3MapTags.FixtureRootCalls := 0; C3MapTags.FixtureLookupCalls := 0;
      if Kind < 2 then begin
        Got := RecordCustomBeginTagObject(7, S);
        if Kind = 0 then Check(not Got) else Check(Got = Odd(I));
      end else RecordCustomBeginTagObject(7, S); { native return byte is unassigned }
      if Kind = 0 then begin
        Check(C3MapTags.FixtureBegins = 0); Check(C3MapTags.FixtureRootCalls = 3); Check(C3MapTags.FixtureLookupCalls = 3);
      end else begin
        Check(C3MapTags.FixtureBegins = 1); Check(C3MapTags.FixtureSeenContext = Context);
        Check(C3MapTags.FixtureState = Length(S)); Check(C3MapTags.FixtureRootCalls = Kind + 1);
        Check(C3MapTags.FixtureLookupCalls = Kind);
      end;
      if Kind = 2 then Check(C3MapTags.FixtureSyncCalls = 2) else Check(C3MapTags.FixtureSyncCalls = 0);
    end;
    Check(not RecordCustomBeginTagObject(0, 'missing-handle'));
  finally
    C3MapTags.FixtureRoot := nil; Game.Free; Player.Free; Tagged.Free; Context.Free; Manager.Free; Sub.Free; Root.Free;
  end;
end;
var I: Integer;
begin
  Obj := TXMapIOView.Create; GUI := TXLoadingGUIView.Create; State := TXStateNameView.Create;
  Obj.Scene := TXMapSceneView.Create; Obj.Renderer := TXRendererView.Create; Obj.MapState := TXMapStateView.Create;
  Obj.MapState.Workers := TXWorkersView.Create; Obj.Sprites := TXSpritesView.Create; Obj.Selection := TXSelectionView.Create;
  Obj.StoredData := TXStoredDataView.Create; Obj.Snapshot := TBitmap.Create;
  Obj.RecordManager := TXReplayManagerView.Create; Obj.RecordManager.Metadata := TXReplayMetadataView.Create;
  Obj.RecordManager.Packages := TXPacketCollectionView.Create; Obj.RecordManager.CurrentTimestamp := 1.25;
  Obj.RecordManager.Value13C := $10203040; Obj.RecordManager.Value140 := -1; Obj.RecordManager.Value144 := 7;
  GUI.Panel := TXPanelView.Create; GUI.Progress := TXProgressView.Create;
  C3MapNative.FixtureGUI := GUI; C3MapNative.FixtureRoot := TXMapRootView.Create;
  C3MapNative.FixtureScripts := TStringList.Create; C3MapNative.FixtureScripts.Add('script-a'); C3MapNative.FixtureScripts.Add('script-b');
  EngineBuild := 'fixture'; State.Name := 'selected';
  for I := 0 to 31 do PByte(Integer(@Obj.MapState.MapIdentity)+I)^ := I;
  try
    Strings; Sections; FileCallbacks; MapState; Replay; Tags;
    Writeln('map checks ', Checks);
  finally
    C3MapNative.FixtureScripts.Free; C3MapNative.FixtureRoot.Free; GUI.Progress.Free; GUI.Panel.Free; GUI.Free;
    Obj.RecordManager.Packages.Free; Obj.RecordManager.Metadata.Free; Obj.RecordManager.Free;
    Obj.Snapshot.Free; Obj.StoredData.Free; Obj.Selection.Free; Obj.Sprites.Free;
    Obj.MapState.Workers.Free; Obj.MapState.Free; Obj.Renderer.Free; Obj.Scene.Free; State.Free; Obj.Free;
  end;
end.
