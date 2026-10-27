function TLoadProject.LoadMapStream(Stream: TStream; Profile: AnsiString; Fast: Boolean): Boolean;
var
  SavedTime: Double;
  Value, Path1, Path2: AnsiString;
  I, Count, LoadKind: Integer;
  OldMode: Byte;
  Context: TLoadContext;
  Identity: TMapIdentity;
  RCI: TLoadRenderContext;
  Times: TLoadTimes;
  State: TLoadState;
  J: Integer;
  Done: Integer;
  Items: TLoadBitmapList;
  Current: TLoadObject;
begin
  Result := False;
  LoadNeeded := False;
  LoadFileName := '';
  if Stream = nil then Exit;
  BeforeLoad;
  OldMode := Mode;
  if Mode = 2 then begin Selection.Reset; ResetMode; end;
  Mode := 0;
  Scene.Object88.Clear;
  RecordManager.Reset;
  GUI.ChildE8.ResetE8;
  GUI.ChildEC.ResetEC;
  Header := ReadNativeString(Stream);
  Version := 0;
  I := Pos('Core.Ver', Header);
  if I > 0 then begin
    I := I + 1 + 8;
    J := PosEx(']', Header, I);
    if J > 0 then Version := StrToIntDef(Copy(Header, I, J-I), 0);
  end;
  if Pos('OSWMap13', Header) > 0 then begin
    StoredRecordKind := 0;
    I := Stream.Position;
    Stream.Read(Count, 4);
    if Count = 32 then begin
      Stream.Read(Identity, 32);
      Fast := Fast and (MapState.Identity = Identity);
      MapState.Identity := Identity;
    end else begin
      Fast := False;
      MapState.Reset;
      Stream.Seek(I, soFromBeginning);
    end;
    MapState.Workers.Enabled := False;
    Tools.List.Clear;
    Sprites.Reset;
    Misc; ResetGlobal;
    Misc; ClearGlobal;
    if not Fast then begin
      Context := nil;
      if Viewer.Buffer <> nil then begin
        if CurrentContext = nil then Context := Viewer.Buffer.Context;
        if Context <> nil then Context.Activate;
      end;
      ClearWorld(World);
      MapState.World.Clear;
      Misc.Clear;
      Scene.Container68.Cache.Clear;
      Scene.Materials.Clear;
      SceneRoot.Texture.Clear;
      ClearSceneObject(Scene.Object20);
      Scene.Cache160.Clear;
      Scene.Container5C.Cache.Clear;
      Scene.Caches.Clear;
      Scene.Objects.Clear;
      Scene.Objects.Finish;
      if Context <> nil then Context.Deactivate;
    end;
    if FindNativeSection(Stream, 'GameMapSnapShotBegin', True) then begin
      Stream.Read(I, 4);
      if I = 0 then begin Snapshot.Width := 0; Snapshot.Height := 0; end
      else Snapshot.LoadFromStream(Stream);
      SkipNativeSection(Stream, 'GameMapSnapShotEnd');
    end;
    if FindNativeSection(Stream, 'GameMapRecordBegin', True) then begin
      Stream.Read(StoredRecordKind, 1);
      RecordManager.Load(Stream);
      SkipNativeSection(Stream, 'GameMapRecordEnd');
    end;
    if not SkipNativeSection(Stream, 'GameMapBegin') then Exit;
    Stream.Read(SavedTime, 8);
    Selection.SetState(nil);
    Selection.Clear;
    ResetObject64(Object64);
    if not Fast then begin
      Stream.Read(Count, 4);
      for I := 0 to Count-1 do Value := ReadNativeString(Stream);
      Name38 := ReadNativeString(Stream);
      Value := ReadNativeString(Stream);
      Path1 := NormalizePath(Value);
      Path2 := NormalizePath(Name78);
      if not SameText(Path1, Path2) then LoadMapName(Name78);
      Name40 := ReadNativeString(Stream);
      Name44 := ReadNativeString(Stream);
      Stream.Read(LoadKind, 4);
      Stream.Seek(Int64(76), soCurrent);
      if LoadKind > 0 then begin
        FieldF4 := ReadNativeString(Stream);
        FieldF8 := ReadNativeString(Stream);
        FieldFC := ReadNativeString(Stream);
        Stream.Read(Field100, 4);
        Stream.Read(Field104, 4);
        Stream.Read(Field108, 4);
        Stream.Read(Field110, 8);
        Stream.Read(Field118, 4);
        Stream.Read(Field11C, 4);
        Stream.Read(Field120, 4);
        Field124 := ReadNativeString(Stream);
        Field128 := ReadNativeString(Stream);
        Field12C := ReadNativeString(Stream);
        Field130 := ReadNativeString(Stream);
        Field134 := ReadNativeString(Stream);
        Field138 := ReadNativeString(Stream);
        Field13C := ReadNativeString(Stream);
        Field140 := ReadNativeString(Stream);
        Field144 := ReadNativeString(Stream);
        Field148 := ReadNativeString(Stream);
        Stream.Read(Field14C, 1);
        Field150 := ReadNativeString(Stream);
        Value := ReadNativeString(Stream);
      end else begin GetLoadRoot.LoadGlobals(Stream); Scene.Load(Stream); end;
    end;
    if LoadKind > 0 then begin FlagF1 := True; RecreateGame(True); end
    else begin
      MapState.Load(Stream, Fast);
      if SkipNativeSection(Stream, 'EnvironmentBegin') then Environment.Load(Stream);
      SkipNativeSection(Stream, 'EnvironmentEnd');
      Result := MapState.Options.Enabled;
      MapState.Options.Enabled := False;
      Sprites.Load(Stream, Fast);
      Value := ReadNativeString(Stream);
      if RecordManager.HasProfile then State := Sprites.FindState(RecordManager.Profile.Name)
      else begin
        State := Sprites.FindState(Profile);
        if State = nil then State := Sprites.StateByName(Value);
      end;
      if State <> nil then State.Activate(2);
      Selection.SetState(State);
      ResetStored(StoredData, Stream);
      MapState.Options.Enabled := Result;
      FinalizeState;
      GetLoadRoot.LoadScripts(Stream);
    end;
    MapState.Workers.Enabled := True;
    FinalizeMap;
    SkipNativeSection(Stream, 'GameMapEnd');
    if LoadKind > 0 then begin
      try
        GUI.Panel.BeginUpdate;
        GUI.Panel.BeginLock;
        RestoreMode(OldMode, False);
      finally
        GUI.Panel.EndLock;
        GUI.Panel.EndUpdate;
      end;
      RecordManager.Finish;
      if Mode = 2 then begin After; FinishMode; end;
      Result := True;
      Exit;
    end;
    Current := MapState.Workers.Current;
    if Current <> nil then Current.Invalidate;
    After.Cache.Reset;
    MapState.Cache.Reset;
    Sprites.Container.Cache.Reset;
    for I := Sprites.Count-1 downto 0 do begin
      Sprites.Item(I).Cache24.Reset;
      Sprites.Item(I).Cache28.Reset;
    end;
    Context := nil;
    if (not Fast) and (Viewer.Buffer <> nil) then begin
      if CurrentContext = nil then Context := Viewer.Buffer.Context;
      if Context <> nil then Context.Activate;
      FillChar(RCI, SizeOf(RCI), 0);
      RCI.Viewer := Viewer;
      RCI.Flag61 := Viewer.Flag54;
      RCI.Flag62 := Viewer.Flag55;
      RCI.Flag100 := Viewer.Buffer.Flag110;
      RCI.Flag60 := False;
      RCI.CameraVector := Viewer.Buffer.CameraData.Vector;
      RCI.CameraPosition := Camera.AbsolutePosition;
      RCI.CameraDirection := Camera.AbsoluteDirection;
      RCI.Position := RCI.CameraPosition;
      RCI.Direction := RCI.CameraDirection;
      RCI.Radius := 1;
      RCI.Depth := Camera.NearValue + Camera.FarValue;
      RCI.Width := Viewer.Buffer.Width;
      RCI.Height := Viewer.Buffer.Height;
      RCI.DPI := 96;
      RCI.Matrix := @Viewer.Buffer.Matrix;
      RCI.State := Viewer.Buffer.State;
      RCI.Flag101 := False;
      RCI.Flag102 := True;
    end;
    if (not Fast) and (Viewer.Buffer <> nil) and PrepareEnabled^ then begin
      SceneRoot.Texture.BeginPrepare;
      Count := SceneRoot.Texture.Width * SceneRoot.Texture.Height;
      Done := 0;
      for I := SceneRoot.Texture.Width-1 downto 0 do
        for J := SceneRoot.Texture.Height-1 downto 0 do begin
          SceneRoot.Texture.PrepareCell(I, J);
          Inc(Done);
          if GUI.Progress.Update(2, NativeRound(Done/Count*100)) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
        end;
      if SceneRoot.ObjectE8.Flag15C and SceneRoot.ObjectE8.Flag64 then SceneRoot.ObjectE8.PrepareScene(RCI);
    end;
    Sprites.Finish;
    MapState.Finish;
    MapState.Rebuild;
    BeforeRestoreMode;
    try
      GUI.Panel.BeginUpdate;
      GUI.Panel.BeginLock;
      RestoreMode(OldMode, False);
    finally
      GUI.Panel.EndLock;
      GUI.Panel.EndUpdate;
    end;
    if (not Fast) and (Viewer.Buffer <> nil) and PrepareEnabled^ then begin
      try
        Count := TCollection(Scene.Caches).Count;
        for I := 0 to TCollection(Scene.Objects).Count-1 do begin
          if Scene.Objects.Item(I).Flag15 then Scene.Objects.Item(I).ResetFlag(True);
          if Scene.Objects.Item(I).Required then Inc(Count);
        end;
        Done := 0;
        for I := 0 to TCollection(Scene.Objects).Count-1 do
          if Scene.Objects.Item(I).Required then begin
            Scene.Objects.Item(I).ObjectData.PrepareRender(RCI);
            Inc(Done);
            if GUI.Progress.Update(1, NativeRound(Done/Count*100)) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
          end;
        Scene.Container5C.Cache.Prepare;
        Scene.Cache160.Prepare;
        for I := 0 to TCollection(Scene.Caches).Count-1 do begin
          Inc(Done);
          Scene.Caches.Item(I).Cache.Prepare;
          if GUI.Progress.Update(1, NativeRound(Done/Count*100)) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
        end;
        if Environment.HasSky then Environment.Sky.PrepareTexture;
        Environment.Ground.PrepareTexture;
        if GUI.Progress.Update(1,100) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
      finally
      end;
      if GUI.Progress.Update(2,100) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
      Count := 0;
      for I := TCollection(Scene.Materials).Count-1 downto 0 do begin
        Items := Scene.Materials.Item(I).Picture.Items;
        for J := TCollection(Items).Count-1 downto 0 do if Items.Item(J).Enabled then Inc(Count);
      end;
      Done := 0;
      for I := TCollection(Scene.Materials).Count-1 downto 0 do begin
        Items := Scene.Materials.Item(I).Picture.Items;
        for J := TCollection(Items).Count-1 downto 0 do begin
          Items.Item(J).SetEnabled(Items.Item(J).Enabled);
          if Items.Item(J).Enabled then begin
            Inc(Done);
            if GUI.Progress.Update(3, NativeRound(Done/Count*100)) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
          end;
        end;
      end;
      if GUI.Progress.Update(3,100) and (GUI.Panel.Active <> 0) then begin Renderer.Stop; Refresh; end;
    end;
    if Context <> nil then Context.Deactivate;
  end;
  if Viewer.Buffer = nil then GUI.Child11C.Reset
  else begin
    Renderer.Stop; Refresh;
    Times.DeltaTime := DeltaTime^;
    Times.NewTime := Timestamp;
    GUI.ChildB8.ProgressFrame(Times);
    GUI.Child11C.Flag190 := False;
    GUI.Child11C.ProgressFrame(Times);
    Renderer.Stop; Refresh;
    Result := Owner58.GUI.Enabled;
    GUI.Enabled := False;
    GUI.ProgressFrame(Times);
    GUI.Enabled := Result;
    GUI.Child148.Update148;
    Context := nil;
    if CurrentContext = nil then Context := Viewer.Buffer.Context;
    if Context <> nil then Context.Activate;
    Scene.Objects.Finish;
    if Context <> nil then Context.Deactivate;
  end;
  RecordManager.Finish;
  if Mode = 2 then begin After; FinishMode; end;
  Result := True;
end;
