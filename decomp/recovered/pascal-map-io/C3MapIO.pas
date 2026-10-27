unit C3MapIO;
interface
uses Classes, SysUtils, Graphics, C3MapNative, C3ReplayNative;
type
  TXMapIOView = class
    Unknown04: array[0..$33] of Byte;
    Name38: AnsiString;
    Unknown3C: Cardinal;
    Name40, Name44: AnsiString;
    Unknown48: array[0..7] of Byte;
    Scene: TXMapSceneView;
    Renderer: TXRendererView;
    Unknown58: Cardinal;
    MapState: TXMapStateView;
    Sprites: TXSpritesView;
    Unknown64: Cardinal;
    Selection: TXSelectionView;
    RecordManager: TXReplayManagerView;
    Unknown70: array[0..7] of Byte;
    Name78: AnsiString;
    CurrentMap: AnsiString;
    Header: AnsiString;
    Version: Integer;
    Unknown88: array[0..$57] of Byte;
    Timestamp: Double;
    UnknownE8: Word;
    LoadNeeded: Boolean;
    UnknownEB: Byte;
    LoadFileName: AnsiString;
    UnknownF0: Cardinal;
    FieldF4, FieldF8, FieldFC: AnsiString;
    Field100, Field104, Field108: Integer;
    Unknown10C: Cardinal;
    Field110: Double;
    Field118, Field11C, Field120: Integer;
    Field124, Field128, Field12C, Field130, Field134: AnsiString;
    Field138, Field13C, Field140, Field144, Field148: AnsiString;
    Field14C: Byte;
    Unknown14D: array[0..2] of Byte;
    Field150: AnsiString;
    Unknown154: array[0..$13] of Byte;
    StoredData: TXStoredDataView;
    Unknown16C: array[0..$27] of Byte;
    Snapshot: TBitmap;
    StoredRecordKind: Byte;
    Unknown199: array[0..$1e] of Byte;
    UseAlternateFile: Boolean;
    Unknown1B9: array[0..2] of Byte;
    SaveMode: Integer;
    function LoadingGUI: TXLoadingGUIView;
    procedure SuspendUI;
    procedure ResumeUI;
    procedure ResetForIO;
    procedure AfterLoad;
    procedure Progress(Sender: TObject);
    procedure PrepareSave(HideGUI: Boolean);
    function StoredObjects: TXEnvironmentView;
    procedure SaveMapStream(Stream: TStream);
    function LoadMapStream(Stream: TStream; Profile: AnsiString; Option: Boolean): Boolean;
    procedure SaveMapFile(const Name: AnsiString);
    function LoadMapFile(const Name: AnsiString; Profile: AnsiString; Option: Boolean): Boolean;
    procedure SaveMapState(Stream: TStream; RecordKind: Byte);
    procedure WriteReplayContainer(Stream: TStream; const OriginalMap: AnsiString);
  end;
var FixtureLoadResult: Boolean;
    EngineBuild: AnsiString;
    FixtureLastProfile: AnsiString;
    FixtureLastOption: Boolean;
implementation
function TXMapIOView.LoadingGUI: TXLoadingGUIView;
begin Result := C3MapNative.FixtureGUI; end;
procedure TXMapIOView.SuspendUI; begin Event('ui-;'); end;
procedure TXMapIOView.ResumeUI; begin Event('ui+;'); end;
procedure TXMapIOView.ResetForIO; begin Event('reset;'); end;
procedure TXMapIOView.AfterLoad; begin Event('afterload;'); end;
procedure TXMapIOView.Progress(Sender: TObject); begin Event('progress;'); end;
procedure TXMapIOView.PrepareSave(HideGUI: Boolean); begin Event('prepare;'); end;
function TXMapIOView.StoredObjects: TXEnvironmentView; begin Result := TXEnvironmentView(StoredData); end;
procedure TXMapIOView.SaveMapStream(Stream: TStream);
var Count, I: Integer; Scripts: TStrings; State: TXStateNameView;
begin
  if Stream <> nil then begin
    NativeMapMessage('Map saving...');
    Version := 1;
    Header := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', EngineBuild, Version]);
    WriteNativeString(Stream, Header);
    I := 32;
    Stream.Write(I, 4);
    Stream.Write(MapState.MapIdentity, 32);
    Sprites.Prepare;
    WriteNativeString(Stream, 'GameMapSnapShotBegin');
    if Snapshot.Empty then begin
      I := 0;
      Stream.Write(I, 4);
    end else begin
      I := 1;
      Stream.Write(I, 4);
      Snapshot.SaveToStream(Stream);
    end;
    WriteNativeString(Stream, 'GameMapSnapShotEnd');
    WriteNativeString(Stream, 'GameMapRecordBegin');
    Stream.Write(StoredRecordKind, 1);
    RecordManager.SaveRecordToStream(Stream);
    WriteNativeString(Stream, 'GameMapRecordEnd');
    WriteNativeString(Stream, 'GameMapBegin');
    Stream.Write(Timestamp, 8);
    Scripts := TStringList.Create;
    Sprites.ListScripts(Scripts, 2);
    Count := Scripts.Count;
    Stream.Write(Count, 4);
    for I := 0 to Count - 1 do WriteNativeString(Stream, Scripts[I]);
    Scripts.Destroy;
    WriteNativeString(Stream, Name38);
    WriteNativeString(Stream, Name78);
    WriteNativeString(Stream, Name40);
    WriteNativeString(Stream, Name44);
    NativeWritePadding(Stream, 80);
    GetMapRoot.SaveGlobals(Stream);
    Scene.SaveToStream(Stream);
    MapState.SaveToStream(Stream);
    WriteNativeString(Stream, 'EnvironmentBegin');
    StoredObjects.SaveToStream(Stream);
    WriteNativeString(Stream, 'EnvironmentEnd');
    Sprites.SaveToStream(Stream);
    State := Selection.Current;
    if State <> nil then WriteNativeString(Stream, State.Name)
    else begin
      State := Sprites.GetState(0);
      if State <> nil then WriteNativeString(Stream, State.Name)
      else WriteNativeString(Stream, '');
    end;
    StoredData.SaveToStream(Stream);
    GetMapRoot.SaveScripts(Stream);
    WriteNativeString(Stream, 'GameMapEnd');
    NativeMapMessage('Map saved');
  end;
end;
function TXMapIOView.LoadMapStream(Stream: TStream; Profile: AnsiString; Option: Boolean): Boolean;
begin
  Event('load;'); FixtureLastProfile := Profile; FixtureLastOption := Option;
  Result := FixtureLoadResult;
end;
procedure TXMapIOView.SaveMapState(Stream: TStream; RecordKind: Byte);
var I, Count: Integer; Scripts: TStrings; State: TXStateNameView;
begin
  if Stream <> nil then begin
    Version := 1;
    Header := Format('OSWMap13.Map.Ver[%s]Build.Ver[%s]Core.Ver[%d]', ['0.0', EngineBuild, Version]);
    WriteNativeString(Stream, Header);
    I := 32;
    Stream.Write(I, 4);
    Stream.Write(MapState.MapIdentity, 32);
    Sprites.Prepare;
    WriteNativeString(Stream, 'GameMapSnapShotBegin');
    if Snapshot.Empty then PrepareSave(True);
    if Snapshot.Empty then begin
      I := 0;
      Stream.Write(I, 4);
    end else begin
      I := 1;
      Stream.Write(I, 4);
      Snapshot.SaveToStream(Stream);
    end;
    WriteNativeString(Stream, 'GameMapSnapShotEnd');
    WriteNativeString(Stream, 'GameMapRecordBegin');
    Stream.Write(RecordKind, 1);
    RecordManager.SaveRecordToStream(Stream);
    WriteNativeString(Stream, 'GameMapRecordEnd');
    WriteNativeString(Stream, 'GameMapBegin');
    Stream.Write(Timestamp, 8);
    Scripts := TStringList.Create;
    if RecordKind <> 2 then Sprites.ListScripts(Scripts, 2);
    Count := Scripts.Count;
    Stream.Write(Count, 4);
    for I := 0 to Count - 1 do WriteNativeString(Stream, Scripts[I]);
    Scripts.Destroy;
    WriteNativeString(Stream, Name38);
    WriteNativeString(Stream, Name78);
    WriteNativeString(Stream, Name40);
    WriteNativeString(Stream, Name44);
    Stream.Write(SaveMode, 4);
    NativeWritePadding(Stream, 76);
    if SaveMode > 0 then begin
      WriteNativeString(Stream, FieldF4);
      WriteNativeString(Stream, FieldF8);
      WriteNativeString(Stream, FieldFC);
      Stream.Write(Field100, 4);
      Stream.Write(Field104, 4);
      Stream.Write(Field108, 4);
      Stream.Write(Field110, 8);
      Stream.Write(Field118, 4);
      Stream.Write(Field11C, 4);
      Stream.Write(Field120, 4);
      WriteNativeString(Stream, Field124);
      WriteNativeString(Stream, Field128);
      WriteNativeString(Stream, Field12C);
      WriteNativeString(Stream, Field130);
      WriteNativeString(Stream, Field134);
      WriteNativeString(Stream, Field138);
      WriteNativeString(Stream, Field13C);
      WriteNativeString(Stream, Field140);
      WriteNativeString(Stream, Field144);
      WriteNativeString(Stream, Field148);
      Stream.Write(Field14C, 1);
      WriteNativeString(Stream, Field150);
      State := Selection.Current;
      if State <> nil then WriteNativeString(Stream, State.Name)
      else begin
        State := Sprites.GetState(0);
        if State <> nil then WriteNativeString(Stream, State.Name)
        else WriteNativeString(Stream, '');
      end;
    end else begin
      GetMapRoot.SaveGlobals(Stream);
      Scene.SaveToStream(Stream);
      MapState.SaveToStream(Stream);
      WriteNativeString(Stream, 'EnvironmentBegin');
      StoredObjects.SaveToStream(Stream);
      WriteNativeString(Stream, 'EnvironmentEnd');
      if RecordKind = 2 then Sprites.SavePartial(Stream, 0)
      else Sprites.SaveToStream(Stream);
      State := Selection.Current;
      if State <> nil then WriteNativeString(Stream, State.Name)
      else begin
        State := Sprites.GetState(0);
        if State <> nil then WriteNativeString(Stream, State.Name)
        else WriteNativeString(Stream, '');
      end;
      StoredData.SaveToStream(Stream);
      GetMapRoot.SaveScripts(Stream);
    end;
    WriteNativeString(Stream, 'GameMapEnd');
  end;
end;
procedure TXMapIOView.SaveMapFile(const Name: AnsiString);
var Stream: TStream;
begin
  if CanWriteFile(Name) then begin
    SuspendUI;
    MapState.Workers.Suspend;
    LoadingGUI.Progress.BeginRange;
    LoadingGUI.Progress.AddRange(100);
    LoadingGUI.Progress.SetStatus(Translate(Scene.Language, MapState.SaveStatus));
    LoadingGUI.Progress.Start;
    if LoadingGUI.Panel.Active <> 0 then begin
      Renderer.Stop;
      ResetForIO;
    end;
    if UseAlternateFile then Stream := OpenMapFileAlt(Name, $FFFF, True)
    else Stream := OpenMapFile(Name, $FFFF, True);
    if Stream <> nil then Stream := TOSWProgressStream.Create(Stream, Progress);
    try
      SaveMapStream(Stream);
      CurrentMap := Name;
    finally
      LoadingGUI.Progress.Finish;
      Stream.Free;
      MapState.Workers.Resume;
      ResumeUI;
    end;
  end;
end;
function TXMapIOView.LoadMapFile(const Name: AnsiString; Profile: AnsiString; Option: Boolean): Boolean;
var Stream: TStream; FileName: AnsiString;
begin
  Result := False;
  FileName := Copy(Name, 1, Length(Name));
  if NativeFileExists(FileName) then begin
    SuspendUI;
    MapState.Workers.Suspend;
    LoadingGUI.Progress.BeginRange;
    LoadingGUI.Progress.AddRange(65);
    LoadingGUI.Progress.AddRange(25);
    LoadingGUI.Progress.AddRange(5);
    LoadingGUI.Progress.AddRange(5);
    LoadingGUI.Progress.SetStatus(Translate(Scene.Language, MapState.LoadStatus));
    LoadingGUI.Progress.Start;
    if LoadingGUI.Panel.Active <> 0 then begin
      Renderer.Stop;
      ResetForIO;
    end;
    Stream := OpenMapFileAlt(FileName, $20, True);
    if Stream <> nil then Stream := TOSWProgressStream.Create(Stream, Progress);
    try
      CurrentMap := FileName;
      Result := LoadMapStream(Stream, Profile, Option);
    finally
      Stream.Free;
      LoadingGUI.Progress.FinishLoad;
      AfterLoad;
      MapState.Workers.Resume;
      ResumeUI;
    end;
  end;
  LoadNeeded := False;
  LoadFileName := '';
end;
procedure TXMapIOView.WriteReplayContainer(Stream: TStream; const OriginalMap: AnsiString);
var Count: Integer; Picture: TBitmap; Header: AnsiString; Source: TStream;
    Kind: Byte; Bounds: array[0..32] of Byte;
begin
  if not NativeFileExists(OriginalMap) then begin
    SaveMapState(Stream, 2);
    Exit;
  end;
  try
    Source := OpenMapFile(OriginalMap, 0, True);
    if Source = nil then Exit;
    Header := ReadNativeString(Source);
    if Pos('OSWMap13', Header) = 0 then Exit;
    WriteNativeString(Stream, Header);
    Source.Read(Count, 4);
    Source.Read(Bounds, 32);
    Stream.Write(Count, 4);
    Stream.Write(Bounds, 32);
    if FindNativeSection(Source, 'GameMapSnapShotBegin', True) then begin
      WriteNativeString(Stream, 'GameMapSnapShotBegin');
      Source.Read(Count, 4);
      Stream.Write(Count, 4);
      if Count <> 0 then begin
        Picture := nil;
        try
          Picture := TBitmap.Create;
          Picture.LoadFromStream(Source);
          Picture.SaveToStream(Stream);
        finally
          Picture.Free;
        end;
      end;
      WriteNativeString(Stream, 'GameMapSnapShotEnd');
      SkipNativeSection(Source, 'GameMapSnapShotEnd');
    end;
    WriteNativeString(Stream, 'GameMapRecordBegin');
    Kind := 2;
    Stream.Write(Kind, 1);
    RecordManager.SaveRecordToStream(Stream);
    WriteNativeString(Stream, 'GameMapRecordEnd');
    if FindNativeLiteralSection(Source, 'GameMapRecordBegin', True) then
      SkipNativeSection(Source, 'GameMapRecordEnd');
    Stream.CopyFrom(Source, Source.Size - Source.Position);
  finally
    Source.Free;
  end;
end;
end.
