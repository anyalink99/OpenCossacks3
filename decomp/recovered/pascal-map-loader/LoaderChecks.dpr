program LoaderChecks;
{$APPTYPE CONSOLE}
uses SysUtils, Classes, Graphics, C3MapNative, C3MapLoadNative;
type
  TOwnedGUI = class(TLoadGUI)
    procedure ProgressFrame(const Times: TLoadTimes); override;
  end;
  TOwnedMisc = class(TLoadVirtual)
    procedure Clear; override;
  end;
var
  Checks, ModeToRestore, ProgressCalls, Renders, Cells, Frames: Integer;
  Owned: TList;
  Project: TLoadProject;
  GUI: TOwnedGUI;
  Viewer: TLoadViewer;
  Scene: TLoadScene;
  Root: TLoadRoot;
  Tools: TLoadTools;
  Misc: TOwnedMisc;
  Environment: TLoadEnvironment;
  After: TLoadAfter;
  Camera: TLoadCamera;
  State, OtherState: TLoadState;
  Profile: TLoadOwner;
  ObjectItem: TLoadObject;
  CacheItem: TLoadRenderList;
  Material: TLoadMaterial;
  BitmapItem: TLoadBitmapItem;
  Events, RaiseAt: AnsiString;
  EnablePrepare: Boolean;
  Delta: Single;
  WantState, HasBuffer, ValidateRCI: Boolean;
procedure Check(B: Boolean);
begin Inc(Checks); if not B then raise Exception.CreateFmt('loader check %d failed', [Checks]); end;
function Keep(Obj: TObject): TObject;
begin Owned.Add(Obj); Result := Obj; end;
function Collection(Count: Integer): TCollection;
var I: Integer;
begin Result := TCollection(Keep(TCollection.Create(TCollectionItem))); for I := 1 to Count do Result.Add; end;
procedure TOwnedGUI.ProgressFrame(const Times: TLoadTimes);
begin Inc(Frames); Check(Times.DeltaTime = Delta); Check(Times.NewTime = Project.Timestamp); end;
procedure TOwnedMisc.Clear;
begin Events := Events+'misc.clear;'; end;
function Hook(const Name: AnsiString; Instance: TObject; A,B: Integer): Integer;
var R: ^TLoadRenderContext;
begin
  Events := Events+Name+';';
  if RaiseAt = Name then raise Exception.Create('Owned callback failure');
  Result := 0;
  if Name = 'TLoadProject.GUI' then Result := Integer(GUI)
  else if Name = 'TLoadProject.Viewer' then Result := Integer(Viewer)
  else if Name = 'TLoadProject.SceneRoot' then Result := Integer(Scene)
  else if Name = 'TLoadProject.Tools' then Result := Integer(Tools)
  else if Name = 'TLoadProject.Misc' then Result := Integer(Misc)
  else if Name = 'TLoadProject.World' then Result := Integer(ObjectItem)
  else if Name = 'TLoadProject.Environment' then Result := Integer(Environment)
  else if Name = 'TLoadProject.Camera' then Result := Integer(Camera)
  else if Name = 'TLoadProject.After' then Result := Integer(After)
  else if Name = 'GetLoadRoot' then Result := Integer(Root)
  else if Name = 'TLoadProject.RestoreMode' then begin Check(A=ModeToRestore); Check(B=0); Project.Mode := A; end
  else if Name = 'TLoadRecord.Profile' then Result := Integer(Profile)
  else if Name = 'TLoadSprites.FindState' then begin if WantState then Result := Integer(State); end
  else if Name = 'TLoadSprites.StateByName' then Result := Integer(OtherState)
  else if Name = 'TLoadSprites.Count' then Result := 1
  else if Name = 'TLoadSprites.Item' then begin Check(A=0); Result := Integer(State); end
  else if Name = 'TLoadObjects.Item' then begin Check(A=0); Result := Integer(ObjectItem); end
  else if Name = 'TLoadRenderCacheList.Item' then begin Check(A=0); Result := Integer(CacheItem); end
  else if Name = 'TLoadMaterials.Item' then begin Check(A=0); Result := Integer(Material); end
  else if Name = 'TLoadBitmapList.Item' then begin Check(A=0); Result := Integer(BitmapItem); end
  else if Name = 'TLoadObject.Required' then Result := 1
  else if Name = 'TLoadEnvironment.HasSky' then Result := 1
  else if Name = 'TLoadProgress.Update' then begin Inc(ProgressCalls); Check((A>=1)and(A<=3)); Check((B>=0)and(B<=100)); Result := 1; end
  else if Name = 'TLoadTexture.PrepareCell' then begin Inc(Cells); Check((A=0)and((B=0)or(B=1))); end
  else if (Name = 'TLoadObject.PrepareRender')or(Name = 'TLoadObject.PrepareScene') then begin
    Inc(Renders); R := Pointer(A);
    if ValidateRCI then begin
      Check(R^.Viewer=Viewer); Check(R^.DPI=96); Check(R^.Width=800); Check(R^.Height=600);
      Check(R^.Radius=1); Check(R^.Depth=11); Check(R^.CameraPosition[0]=10); Check(R^.Position[0]=10);
      Check(R^.CameraDirection[0]=10); Check(R^.Direction[0]=10); Check(R^.CameraVector[0]=17);
      Check(R^.Matrix=@Viewer.Buffer.Matrix); Check(R^.Flag100); Check(not R^.Flag101); Check(R^.Flag102);
    end;
  end;
end;
procedure Setup;
var I: Integer; G: TOwnedGUI;
begin
  Owned := TList.Create;
  Project := TLoadProject(Keep(TLoadProject.Create));
  Project.Scene := TLoadScene(Keep(TLoadScene.Create)); Scene := Project.Scene;
  Project.MapState := TLoadMap(Keep(TLoadMap.Create));
  Project.MapState.Workers := TLoadWorkers(Keep(TLoadWorkers.Create));
  Project.MapState.Options := TLoadMisc(Keep(TLoadMisc.Create));
  Project.MapState.World := TLoadWorld(Keep(TLoadWorld.Create));
  Project.MapState.Cache := TLoadCache(Keep(TLoadCache.Create));
  Project.Sprites := TLoadSprites(Keep(TLoadSprites.Create));
  Project.Sprites.Container := TLoadTools(Keep(TLoadTools.Create));
  Project.Sprites.Container.Cache := TLoadCache(Keep(TLoadCache.Create));
  Project.Selection := TLoadSelection(Keep(TLoadSelection.Create));
  Project.RecordManager := TLoadRecord(Keep(TLoadRecord.Create));
  Project.Owner58 := TLoadOwner(Keep(TLoadOwner.Create));
  Project.Object64 := TLoadObject(Keep(TLoadObject.Create));
  Project.Renderer := TXRendererView(Keep(TXRendererView.Create));
  Project.Snapshot := TBitmap(Keep(TBitmap.Create));
  Project.StoredData := TXStoredDataView(Keep(TXStoredDataView.Create));
  GUI := TOwnedGUI(Keep(TOwnedGUI.Create));
  GUI.Panel := TLoadPanel(Keep(TLoadPanel.Create));
  GUI.ChildE8 := TLoadObject(Keep(TLoadObject.Create));
  GUI.ChildEC := TLoadObject(Keep(TLoadObject.Create));
  GUI.Child148 := TLoadObject(Keep(TLoadObject.Create));
  GUI.Progress := TLoadProgress(Keep(TLoadProgress.Create));
  GUI.ChildB8 := TOwnedGUI(Keep(TOwnedGUI.Create));
  GUI.Child11C := TOwnedGUI(Keep(TOwnedGUI.Create));
  Project.Owner58.GUI := GUI;
  Viewer := TLoadViewer(Keep(TLoadViewer.Create));
  Viewer.Buffer := TLoadBuffer(Keep(TLoadBuffer.Create));
  Viewer.Buffer.Context := TLoadContext(Keep(TLoadContext.Create));
  Viewer.Buffer.CameraData := TLoadRenderData(Keep(TLoadRenderData.Create));
  Viewer.Buffer.CameraData.Vector[0] := 17;
  Viewer.Buffer.Width := 800; Viewer.Buffer.Height := 600; Viewer.Buffer.Flag110 := True;
  Tools := TLoadTools(Keep(TLoadTools.Create)); Tools.List := TLoadList(Keep(TLoadList.Create));
  Misc := TOwnedMisc(Keep(TOwnedMisc.Create));
  Environment := TLoadEnvironment(Keep(TLoadEnvironment.Create));
  Environment.Sky := TLoadObject(Keep(TLoadObject.Create)); Environment.Ground := TLoadObject(Keep(TLoadObject.Create));
  After := TLoadAfter(Keep(TLoadAfter.Create)); After.Cache := TLoadCache(Keep(TLoadCache.Create));
  Camera := TLoadCamera(Keep(TLoadCamera.Create)); Camera.NearValue := 1; Camera.FarValue := 10;
  Root := TLoadRoot(Keep(TLoadRoot.Create));
  Profile := TLoadOwner(Keep(TLoadOwner.Create)); Profile.Name := 'record-profile';
  State := TLoadState(Keep(TLoadState.Create)); OtherState := TLoadState(Keep(TLoadState.Create));
  State.Cache24 := TLoadCache(Keep(TLoadCache.Create)); State.Cache28 := TLoadCache(Keep(TLoadCache.Create));
  Scene.Container5C := TLoadContainer(Keep(TLoadContainer.Create)); Scene.Container5C.Cache := TLoadCache(Keep(TLoadCache.Create));
  Scene.Container68 := TLoadContainer(Keep(TLoadContainer.Create)); Scene.Container68.Cache := TLoadCache(Keep(TLoadCache.Create));
  Scene.Cache160 := TLoadCache(Keep(TLoadCache.Create));
  Scene.Object20 := TLoadObject(Keep(TLoadObject.Create)); Scene.Object88 := TLoadObject(Keep(TLoadObject.Create));
  Scene.ObjectE8 := TLoadObject(Keep(TLoadObject.Create)); Scene.ObjectE8.Flag15C := True; Scene.ObjectE8.Flag64 := True;
  Scene.Texture := TLoadTexture(Keep(TLoadTexture.Create)); Scene.Texture.Width := 1; Scene.Texture.Height := 2;
  Scene.Materials := TLoadMaterials(Collection(1)); Scene.Objects := TLoadObjects(Collection(1)); Scene.Caches := TLoadRenderCacheList(Collection(1));
  ObjectItem := TLoadObject(Keep(TLoadObject.Create)); ObjectItem.Flag15 := True; ObjectItem.ObjectData := ObjectItem;
  Project.MapState.Workers.Current := ObjectItem;
  CacheItem := TLoadRenderList(Keep(TLoadRenderList.Create)); CacheItem.Cache := TLoadCache(Keep(TLoadCache.Create));
  Material := TLoadMaterial(Keep(TLoadMaterial.Create)); Material.Picture := TLoadPicture(Keep(TLoadPicture.Create));
  Material.Picture.Items := TLoadBitmapList(Collection(1));
  BitmapItem := TLoadBitmapItem(Keep(TLoadBitmapItem.Create)); BitmapItem.Enabled := True;
  Delta := 0.25; DeltaTime := @Delta; PrepareEnabled := @EnablePrepare;
  LoadFixtureHook := Hook;
end;
procedure Reset;
begin
  Events := ''; RaiseAt := ''; ProgressCalls:=0; Cells:=0; Renders:=0; Frames:=0;
  Project.Mode:=2; ModeToRestore:=2; Project.LoadNeeded:=True; Project.LoadFileName:='pending';
  Project.MapState.Identity:='id'; Project.MapState.Options.Enabled:=True;
  Project.RecordManager.HasProfile:=False; Project.Timestamp:=42; WantState:=True;
  GUI.Enabled:=True; GUI.Panel.Active:=1; Project.Name78:='map-name';
end;
procedure PutInt(S:TStream; N:Integer); begin S.WriteBuffer(N,4); end;
function Input(Kind:Integer; IncludeMap:Boolean=True; Legacy:Boolean=False):TMemoryStream;
var ID:TMapIdentity; I:Integer; D:Double; B:Byte; Z:array[0..75]of Byte;
begin
  Result:=TMemoryStream.Create;
  WriteNativeString(Result,'OSWMap13.Core.Ver[17]');
  if not Legacy then begin PutInt(Result,32); ID:='id'; Result.WriteBuffer(ID,32); end;
  WriteNativeString(Result,'GameMapSnapShotBegin');PutInt(Result,0);WriteNativeString(Result,'GameMapSnapShotEnd');
  WriteNativeString(Result,'GameMapRecordBegin');B:=2;Result.WriteBuffer(B,1);WriteNativeString(Result,'GameMapRecordEnd');
  if not IncludeMap then begin Result.Position:=0;Exit;end;
  WriteNativeString(Result,'GameMapBegin');D:=9;Result.WriteBuffer(D,8);
  PutInt(Result,1);WriteNativeString(Result,'script');
  WriteNativeString(Result,'title');WriteNativeString(Result,'MAP-NAME');WriteNativeString(Result,'name40');WriteNativeString(Result,'name44');
  PutInt(Result,Kind);FillChar(Z,SizeOf(Z),0);Result.WriteBuffer(Z,SizeOf(Z));
  if Kind>0 then begin
    for I:=1 to 3 do WriteNativeString(Result,'field');
    for I:=1 to 3 do PutInt(Result,I);
    D:=2.5;Result.WriteBuffer(D,8);
    for I:=1 to 3 do PutInt(Result,I+3);
    for I:=1 to 10 do WriteNativeString(Result,'data');
    B:=7;Result.WriteBuffer(B,1);WriteNativeString(Result,'tail');WriteNativeString(Result,'state');
  end else begin
    WriteNativeString(Result,'EnvironmentBegin');WriteNativeString(Result,'EnvironmentEnd');WriteNativeString(Result,'state');
  end;
  WriteNativeString(Result,'GameMapEnd');Result.Position:=0;
end;
procedure Run;
var S:TMemoryStream; I,J:Integer; Raised:Boolean; R:TLoadRenderContext; T:TLoadTimes; SavedBuffer:TLoadBuffer;
begin
  Check(SizeOf(R)=264);Check(SizeOf(T)=16);
  Check(Integer(@R.CameraPosition)-Integer(@R)=8);Check(Integer(@R.Matrix)-Integer(@R)=$38);
  Check(Integer(@R.CameraVector)-Integer(@R)=$F0);Check(Integer(@R.Flag100)-Integer(@R)=$100);
  Check(Integer(@Project.Mode)-Integer(Project)=$74);Check(Integer(@Project.FlagF1)-Integer(Project)=$F1);
  Check(Integer(@Project.MapState.Identity)-Integer(Project.MapState)=$64);
  Reset;Check(not Project.LoadMapStream(nil,'profile',False));Check(not Project.LoadNeeded);Check(Project.LoadFileName='');Check(Events='');
  for I:=0 to 7 do begin
    Reset;EnablePrepare:=(I and 1)<>0;WantState:=(I and 2)<>0;Project.RecordManager.HasProfile:=(I and 4)<>0;
    ValidateRCI:=EnablePrepare;S:=Input(0);
    try
      Check(Project.LoadMapStream(S,'profile',False));Check(Project.Version=17);Check(Project.StoredRecordKind=2);
      Check(Project.MapState.Workers.Enabled);Check(Project.MapState.Options.Enabled);Check(Project.Mode=2);
      Check(Project.Name38='title');Check(Project.Name40='name40');Check(Project.Name44='name44');Check(Frames=3);
      if EnablePrepare then begin Check(Cells=2);Check(Renders=2);Check(ProgressCalls=8);end else begin Check(Cells=0);Check(Renders=0);end;
      Check(Pos('TLoadPanel.BeginUpdate;TLoadProject.GUI;TLoadPanel.BeginLock;',Events)>0);
      Check(Pos('TLoadPanel.EndLock;TLoadProject.GUI;TLoadPanel.EndUpdate;',Events)>0);
    finally S.Free;end;
  end;
  for I:=1 to 8 do begin
    Reset;EnablePrepare:=True;S:=Input(I);
    try
      Check(Project.LoadMapStream(S,'profile',False));Check(Project.FlagF1);Check(Project.FieldF4='field');Check(Project.Field150='tail');
      Check(Project.Field110=2.5);Check(Project.Field14C=7);Check(Project.Field120=6);Check(Frames=0);Check(Cells=0);
      Check(Pos('TLoadProject.RecreateGame;',Events)>0);Check(Pos('TLoadRecord.Finish;',Events)>0);
    finally S.Free;end;
  end;
  Reset;S:=Input(0,False);try Check(not Project.LoadMapStream(S,'profile',False));Check(Project.Version=17);finally S.Free;end;
  Reset;EnablePrepare:=False;S:=Input(0);try Check(Project.LoadMapStream(S,'profile',True));Check(Pos('TLoadMap.Load;',Events)>0);Check(Pos('TLoadProject.LoadMapName;',Events)=0);finally S.Free;end;
  Reset;EnablePrepare:=False;S:=Input(0,True,True);
  try Check(Project.LoadMapStream(S,'profile',False));Check(Pos('TLoadMap.Reset;',Events)>0);Check(Project.Name38='title');finally S.Free;end;
  Reset;S:=TMemoryStream.Create;
  try WriteNativeString(S,'unsupported.Core.Ver[bad]');S.Position:=0;Check(Project.LoadMapStream(S,'profile',False));Check(Project.Version=0);Check(Frames=3);finally S.Free;end;
  Reset;S:=Input(0);SavedBuffer:=Viewer.Buffer;Viewer.Buffer:=nil;
  try Check(Project.LoadMapStream(S,'profile',False));Check(Frames=0);Check(Pos('TLoadGUI.Reset;',Events)>0);finally Viewer.Buffer:=SavedBuffer;S.Free;end;
  Reset;EnablePrepare:=True;ValidateRCI:=True;S:=Input(0);RaiseAt:='TLoadObject.PrepareRender';Raised:=False;
  try
    try Project.LoadMapStream(S,'profile',False);except Raised:=True;end;
    Check(Raised);Check(Pos('TLoadPanel.EndUpdate;',Events)>0);Check(Pos('TLoadRecord.Finish;',Events)=0);
  finally S.Free;end;
  for J:=0 to 1 do begin
    Reset;S:=Input(J);RaiseAt:='TLoadProject.RestoreMode';Raised:=False;
    try
      try Project.LoadMapStream(S,'profile',False);except Raised:=True;end;
      Check(Raised);Check(Pos('TLoadPanel.EndLock;',Events)>0);Check(Pos('TLoadPanel.EndUpdate;',Events)>0);
    finally S.Free;end;
  end;
end;
var I:Integer;
begin
  Setup;
  try Run;WriteLn('loader checks ',Checks);
  finally LoadFixtureHook:=nil;for I:=Owned.Count-1 downto 0 do TObject(Owned[I]).Free;Owned.Free;end;
end.
